#!/usr/bin/env bash
set -euo pipefail

readonly APP_ID=org.algebraicvarietyexplorer
readonly REPO_ROOT=/workspace/algebraic-variety-explorer-mobile
readonly FDROIDDATA_REVISION=4498e27635a1c3b737510342c1f2355c25ce0211
readonly FDROIDSERVER_REVISION=6af4c4216e43d0fcb29e33919cd0fe8fef7e7400
readonly SOURCE_REPO="${SOURCE_REPO:-https://github.com/isomorphismes/algebraic-variety-explorer-mobile.git}"
readonly SOURCE_REVISION="${SOURCE_REVISION:?SOURCE_REVISION is required}"
source "$REPO_ROOT/ci/release-values.sh"

readonly BUILD_ID="$APP_ID:$AVE_VERSION_CODE"
readonly WORK_ROOT="$(mktemp -d /tmp/ave-fdroiddata.XXXXXX)"
readonly DATA="$WORK_ROOT/fdroiddata"
readonly SERVER="$WORK_ROOT/fdroidserver"
readonly ORIGINAL_METADATA="$WORK_ROOT/original-metadata.yml"

chmod 0755 "$WORK_ROOT"
cleanup() {
    if [[ -L /home/vagrant/fdroiddata ]]; then
        rm /home/vagrant/fdroiddata
    fi
    rm -f "/home/vagrant/metadata/$APP_ID.yml"
    rm -rf "/home/vagrant/build/$APP_ID"
    rm -rf "$WORK_ROOT"
}
trap cleanup EXIT

git clone --filter=blob:none https://gitlab.com/fdroid/fdroiddata.git "$DATA"
git -C "$DATA" checkout --detach "$FDROIDDATA_REVISION"
git clone --filter=blob:none https://gitlab.com/fdroid/fdroidserver.git "$SERVER"
git -C "$SERVER" checkout --detach "$FDROIDSERVER_REVISION"

cp "$REPO_ROOT/org.algebraicvarietyexplorer.yml.template" "$DATA/metadata/$APP_ID.yml"
cp "$REPO_ROOT"/fdroid/srclibs/*.yml "$DATA/srclibs/"
sed -i "s|^Repo: .*|Repo: $SOURCE_REPO|" "$DATA/metadata/$APP_ID.yml"
sed -i \
    "/^  - versionName: $AVE_VERSION_NAME$/,/^    commit: / s|^    commit: .*|    commit: $SOURCE_REVISION|" \
    "$DATA/metadata/$APP_ID.yml"
cp "$DATA/metadata/$APP_ID.yml" "$ORIGINAL_METADATA"

export PATH="$SERVER:$PATH"
export PYTHONPATH="$SERVER:$SERVER/examples"
export PYTHONUNBUFFERED=true
export serverwebroot=/tmp
export ANDROID_HOME=/opt/android-sdk

cd "$DATA"
chmod 0600 config.yml
find config -type f -name '*.yml' -exec chmod 0600 {} +

apt-get update
apt-get install -y --no-install-recommends \
    jq \
    openjdk-21-jdk-headless \
    python3-markdown-it \
    python3-pip \
    sudo

fdroid lint "$APP_ID"
fdroid rewritemeta "$APP_ID"
diff -u "$ORIGINAL_METADATA" "metadata/$APP_ID.yml"

# Pin the schema CLI and Click together. check-jsonschema 0.38.1 uses the
# generic click.ParamType API added in Click 8.4; Debian's older system Click
# otherwise satisfies the loose dependency but fails at import time. Ignore the
# Debian package's missing pip RECORD instead of trying to uninstall it.
python3 -m pip install --quiet --break-system-packages --ignore-installed \
    check-jsonschema==0.38.1 \
    click==8.4.2
check-jsonschema --schemafile schemas/metadata.json "metadata/$APP_ID.yml"

cp "metadata/$APP_ID.yml" "$WORK_ROOT/before-redirect.yml"
tools/rewrite-git-redirects.py "$APP_ID"
cmp "$WORK_ROOT/before-redirect.yml" "metadata/$APP_ID.yml"

python3 tools/check-fastlane.py "$APP_ID" > "$WORK_ROOT/fastlane.json"
python3 - "$WORK_ROOT/fastlane.json" <<'PY'
import json
import sys

reports = json.load(open(sys.argv[1], encoding="utf-8"))
bad = [report for report in reports if report.get("severity") in {"critical", "major"}]
for report in reports:
    print(f"{report.get('severity')}: {report.get('description')}")
if bad:
    raise SystemExit("F-Droid Fastlane checks reported critical or major problems")
PY

update-alternatives --set java /usr/lib/jvm/java-21-openjdk-amd64/bin/java
sdkmanager "platform-tools" "build-tools;31.0.0"
if [[ -f /etc/profile.d/bsenv.sh ]]; then
    # shellcheck disable=SC1091
    source /etc/profile.d/bsenv.sh
fi
readonly HOME_VAGRANT="${home_vagrant:-/home/vagrant}"
test -d "$HOME_VAGRANT"
git -C "$HOME_VAGRANT/gradlew-fdroid" pull --ff-only

mkdir -p "$DATA/build" "$DATA/logs" "$DATA/tmp" "$DATA/unsigned"
mkdir -p "$HOME_VAGRANT/.android" "$HOME_VAGRANT/.gradle" "$HOME_VAGRANT/metadata"
rm -rf "$HOME_VAGRANT/build"
cp -R "$DATA/build" "$HOME_VAGRANT/build"
ln -sfn "$DATA/tmp" "$HOME_VAGRANT/tmp"
ln -sfn "$DATA/srclibs" "$HOME_VAGRANT/srclibs"
cp "metadata/$APP_ID.yml" "$HOME_VAGRANT/metadata/"
chown -R vagrant "$HOME_VAGRANT" "$DATA"

run_fdroid() {
    sudo --preserve-env --user vagrant env \
        PATH="$SERVER:$PATH" \
        PYTHONPATH="$SERVER:$SERVER/examples" \
        PYTHONUNBUFFERED=true \
        TERM="${TERM:-dumb}" \
        HOME="$HOME_VAGRANT" \
        fdroid "$@"
}

cd "$HOME_VAGRANT"
ln -s "$DATA" "$HOME_VAGRANT/fdroiddata"
run_fdroid fetchsrclibs "$BUILD_ID" --verbose
rm "$HOME_VAGRANT/fdroiddata"
(unset CI; run_fdroid build --verbose --test --refresh-scanner --on-server "$BUILD_ID")

readonly APK="$DATA/tmp/${APP_ID}_${AVE_VERSION_CODE}.apk"
readonly SOURCE_TARBALL="$DATA/tmp/${APP_ID}_${AVE_VERSION_CODE}_src.tar.gz"
test -s "$APK"
test -s "$SOURCE_TARBALL"
fdroid scanner --verbose --exit-code "$APK"
readonly BUILT_SOURCE="$HOME_VAGRANT/build/$APP_ID"
readonly BUILT_GREASE="$BUILT_SOURCE/.build/fdroid-tools/runtime/.build/grease/bin/grease"
test -x "$BUILT_GREASE"
export AVE_UNSIGNED_INSPECTOR="$BUILT_SOURCE/.build/reproducible-source/build-1/inspect-unsigned"
test -x "$AVE_UNSIGNED_INSPECTOR"
ANDROID_SDK_ROOT=/opt/android-sdk AVE_GREASE="$BUILT_GREASE" "$REPO_ROOT/ci/verify-apk.sh" unsigned "$APK"
ANDROID_SDK_ROOT=/opt/android-sdk AVE_GREASE="$BUILT_GREASE" "$REPO_ROOT/ci/self-test-apk.sh" "$APK"
androguard axml "$APK" -o "$WORK_ROOT/AndroidManifest.xml"
if grep -Eq 'android:debuggable="true"|android:testOnly="true"|android:usesCleartextTraffic="true"' \
    "$WORK_ROOT/AndroidManifest.xml"; then
    printf 'fdroiddata: APK manifest contains a forbidden release/debug attribute\n' >&2
    exit 1
fi
cd "$DATA"
tools/audit-gradle.py "$APP_ID"

cp "$APK" "$SOURCE_TARBALL" /output/
mkdir -p /output/reproducible-source
cp "$BUILT_SOURCE/.build/reproducible-source/"run-*.apk \
    "$BUILT_SOURCE/.build/reproducible-source/result.tsv" \
    "$BUILT_SOURCE/.build/reproducible-source/artifacts.sha256" /output/reproducible-source/
cp -R "$BUILT_SOURCE/.build/reproducible-source/build-1/package/evidence" /output/reproducible-source/build-1-evidence
cp -R "$BUILT_SOURCE/.build/reproducible-source/build-2/package/evidence" /output/reproducible-source/build-2-evidence
cp "$BUILT_SOURCE/.build/fdroid-tools/result.tsv" /output/source-tools-result.tsv
sha256sum "/output/${APP_ID}_${AVE_VERSION_CODE}.apk" \
    > "/output/${APP_ID}_${AVE_VERSION_CODE}.apk.sha256"
sha256sum "/output/${APP_ID}_${AVE_VERSION_CODE}_src.tar.gz" \
    > "/output/${APP_ID}_${AVE_VERSION_CODE}_src.tar.gz.sha256"
printf 'fdroiddata: production-like build passed at %s / %s\n' \
    "$FDROIDDATA_REVISION" "$FDROIDSERVER_REVISION"
