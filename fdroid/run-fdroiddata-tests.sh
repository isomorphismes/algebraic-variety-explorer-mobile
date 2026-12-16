#!/usr/bin/env bash
set -euo pipefail

readonly REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
readonly OUTPUT_DIR_INPUT="${FDROID_OUTPUT_DIR:-$REPO_ROOT/build/fdroiddata}"
readonly BUILDSERVER_DIGEST=sha256:dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2
readonly IMAGE="${FDROID_BUILDSERVER_IMAGE:-registry.gitlab.com/fdroid/fdroidserver@$BUILDSERVER_DIGEST}"
readonly SOURCE_REVISION="${SOURCE_REVISION:-$(git -C "$REPO_ROOT" rev-parse HEAD)}"
readonly SOURCE_REPO="${SOURCE_REPO:-https://github.com/isomorphismes/algebraic-variety-explorer-mobile.git}"

command -v docker >/dev/null 2>&1 || {
    printf 'fdroiddata: docker is required\n' >&2
    exit 1
}
[[ "$SOURCE_REVISION" =~ ^[0-9a-f]{40}$ ]]
[[ "$BUILDSERVER_DIGEST" =~ ^sha256:[0-9a-f]{64}$ && "$IMAGE" =~ ^[a-z0-9][a-z0-9._:/-]*@"$BUILDSERVER_DIGEST"$ ]] || {
    printf 'fdroiddata: buildserver must use the reviewed digest %s\n' "$BUILDSERVER_DIGEST" >&2
    exit 1
}

remote_refs="$(git ls-remote "$SOURCE_REPO")"
grep -q "^$SOURCE_REVISION[[:space:]]" <<< "$remote_refs" || {
    printf 'fdroiddata: source revision is not the tip of a public ref: %s\n' "$SOURCE_REVISION" >&2
    exit 1
}

mkdir -p "$OUTPUT_DIR_INPUT"
readonly OUTPUT_DIR="$(cd "$OUTPUT_DIR_INPUT" && pwd)"

# Acquire the exact input before invoking the source build. A missing manifest
# must stop here, even if an older image is present on the runner.
docker pull --platform linux/amd64 "$IMAGE"
docker image inspect --format '{{.Id}} {{.Os}}/{{.Architecture}}' "$IMAGE" > "$OUTPUT_DIR/buildserver-image.txt"
grep -Ex 'sha256:[0-9a-f]{64} linux/amd64' "$OUTPUT_DIR/buildserver-image.txt"
printf 'image %s\nsource %s\n' "$IMAGE" "$SOURCE_REVISION" >> "$OUTPUT_DIR/buildserver-image.txt"

docker run --rm --pull=never --platform linux/amd64 \
    --volume "$REPO_ROOT:/workspace/algebraic-variety-explorer-mobile:ro" \
    --volume "$OUTPUT_DIR:/output" \
    --env SOURCE_REPO="$SOURCE_REPO" \
    --env SOURCE_REVISION="$SOURCE_REVISION" \
    "$IMAGE" \
    /workspace/algebraic-variety-explorer-mobile/fdroid/test-inside-buildserver.sh
