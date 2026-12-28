#!/usr/bin/env python3
"""Owner external-intent smoke on the already installed disposable candidate.

Actual framework launch, visible editor and status; screenshots are retained,
not claimed as decoded ImageView/independent geometry or C67 evidence.
"""
import argparse
import hashlib
import json
from pathlib import Path
import shlex
import subprocess
import time
import xml.etree.ElementTree as ET

PKG = "org.algebraicvarietyexplorer"
COMPONENT = PKG + "/.AVEActivity"
ACTION = PKG + ".action.RESTORE_EXACT_SURFACE"
EXTRA = PKG + ".extra.EXACT_SURFACE_V1"
SOURCE = ("isomorphisms/ib@e45d4cd328aab363b74160e0fe9878e4eb77c504:"
          "tests/fixtures/arxiv_site/html/2401.00001")
DOC = "cb39fd3ab307be7dc6e96d8bd1ec2807935a491360d2a1eb5ac91226ab29ccd8"
FORMULA = "x^4 - x*y^3 - z^4 + z = 0"
SPARSE = "+1:4,0,0;-1:1,3,0;-1:0,0,4;+1:0,0,1"
WIRE = "|".join(("AVE-EXACT-1", SOURCE, "2401.00001", "math[1]", DOC, "real", "W=1",
                 FORMULA, SPARSE, "65x65", "height=2", "yaw=0", "pitch=0", "zoom=1",
                 "OG_1X1", "unit-sphere", "default", "math-bottom-up"))
SPHERE = "x^2+y^2+z^2-0.64"
ACCEPTED = "Exact fixture restored (65x65 OG_1X1)"
REFUSED = "Exact fixture refused: invalid or unrecognized source binding"


def require(condition, detail):
    if not condition:
        raise RuntimeError(detail)


def mutations():
    fields = WIRE.split("|")
    edits = {"wrong-sign": (7, FORMULA.replace("- z^4", "+ z^4")),
             "wrong-exponent": (7, FORMULA.replace("y^3", "y^2")),
             "wrong-source": (4, "0"*64), "wrong-chart": (6, "W=0"),
             "wrong-domain": (5, "complex"), "wrong-settings": (13, "zoom=1.5"),
             "bad-version": (0, "AVE-EXACT-2"), "wrong-sparse": (8, SPARSE.replace("-1:0,0,4", "+1:0,0,4"))}
    for name, (index, replacement) in edits.items():
        mutant = fields.copy()
        mutant[index] = replacement
        yield name, ["--es", EXTRA, "|".join(mutant)]
    yield "malformed", ["--es", EXTRA, "{not valid JSON"]
    yield "missing", []
    yield "wrong-type", ["--ei", EXTRA, "1"]
    yield "oversized", ["--es", EXTRA, WIRE + "x"*1024]


def node_text(root, identifier):
    matches = [n for n in root.iter("node") if n.get("resource-id") == PKG + ":id/" + identifier]
    require(len(matches) == 1, "expected one visible "+identifier)
    return matches[0].get("text", "")


class Smoke:
    def __init__(self, adb, serial, out):
        self.adb = [str(adb), "-s", serial]
        self.out = out
        self.out.mkdir(parents=True, exist_ok=False)
        self.counter = 0

    def run(self, *args, binary=False, timeout=40):
        result = subprocess.run(self.adb+list(args), capture_output=True, timeout=timeout)
        require(result.returncode == 0, f"adb failure: {args[0]} {result.stderr!r}")
        return result.stdout if binary else result.stdout.decode("utf-8", errors="replace")

    def shell(self, *args):
        return self.run("shell", shlex.join(args))

    def stop(self):
        self.shell("am", "force-stop", PKG)

    def launch(self, label, action, extras=(), warm=False):
        args = ["am", "start", "-W", "-n", COMPONENT, "-a", action]
        if warm:
            args += ["-f", "0x20000000"]  # FLAG_ACTIVITY_SINGLE_TOP
        args += list(extras)
        self.counter += 1
        log = self.shell(*args)
        case = self.out / label
        case.mkdir()
        (case/"applied-argv.json").write_text(json.dumps(args, indent=2)+"\n")
        (case/"launch.txt").write_text(log)
        require("Status: ok" in log and "Error:" not in log, "framework start failed: "+label)
        if warm:
            require("intent has been delivered" in log.lower(), "warm launch was not delivered to running top instance")
        else:
            require("intent has been delivered" not in log.lower(), "cold launch reused Activity")
        return case

    def observe(self, case, formula, status, exact=True):
        deadline = time.monotonic()+90
        remote = f"/sdcard/ave-exact-smoke-{self.counter}.xml"
        last = ""
        while time.monotonic() < deadline:
            try:
                self.shell("rm", "-f", remote)
                self.shell("uiautomator", "dump", remote)
                data = self.run("exec-out", "cat", remote, binary=True)
                root = ET.fromstring(data)
                actual_formula, actual_status = node_text(root,"formula"),node_text(root,"status")
                last = actual_formula+" / "+actual_status
                (case/"latest.xml").write_bytes(data)
                ok = actual_status == status if exact else actual_status.startswith(status)
                if actual_formula == formula and ok:
                    shot = self.run("exec-out", "screencap", "-p", binary=True)
                    require(shot.startswith(b"\x89PNG\r\n\x1a\n"), "no screenshot")
                    (case/"screen.png").write_bytes(shot)
                    (case/"observed.json").write_text(json.dumps({
                        "editor":actual_formula,"status":actual_status,
                        "screenshot_sha256":hashlib.sha256(shot).hexdigest(),
                        "scope":"external intent and visible UI; screenshot not raw Bitmap"
                    },indent=2)+"\n")
                    print("PASS owner external intent:",case.name,flush=True)
                    return
            except (ET.ParseError, RuntimeError, subprocess.TimeoutExpired) as error:
                last = str(error)
            time.sleep(1)
        raise RuntimeError("timed out waiting for "+case.name+": "+last)

    def test(self):
        positive = ["--es",EXTRA,WIRE]
        self.stop()
        self.observe(self.launch("cold-invalid",ACTION,["--es",EXTRA,"invalid"]),SPHERE,REFUSED)
        self.stop()
        self.observe(self.launch("cold-exact",ACTION,positive),FORMULA,ACCEPTED)
        self.stop()
        self.observe(self.launch("ordinary-baseline","android.intent.action.MAIN"),SPHERE,"Degree ",False)
        self.observe(self.launch("warm-exact",ACTION,positive,True),FORMULA,ACCEPTED)
        for name, extras in mutations():
            self.observe(self.launch(name,ACTION,extras,True),FORMULA,REFUSED)
            # A fresh accepted state before every refusal prevents a stale refusal
            # from satisfying the next case. No direct application callback.
            self.observe(self.launch("recover-"+name,ACTION,positive,True),FORMULA,ACCEPTED)
        self.stop()
        print("PASS: owner external exact-intent smoke; raw Bitmap/recreation/stale/C67 NOT_RUN",flush=True)


def main():
    p=argparse.ArgumentParser()
    p.add_argument("adb",type=Path)
    p.add_argument("serial")
    p.add_argument("out",type=Path)
    args=p.parse_args()
    smoke=Smoke(args.adb,args.serial,args.out)
    try:
        smoke.test()
    finally:
        smoke.stop()


if __name__=="__main__":
    main()
