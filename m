Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1541.1798760512796202649
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FthUfg07;
 spf=pass (domain: gmail.com, ip: 209.85.160.178, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5603d476bc8so95514651cf.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760512; x=1799365312; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z3NfzVipnvkARsRRitVO3VhdPm6taMv+V0b5nF3GOI=;
        b=FthUfg07665MyASIGSuTJuZUkmCVFgpMNZZKQtGiQwqKQygSWvWf9N56kzlJtdgdqn
         ZPrzFzA8XtQKVual2s4jMcdWctnV/Xcv3ut7INt4OJxpKtcdXDto3GtM5lG1dMLg755x
         gxboVNYzvxqkOoL1SPPBg4DARnx3nTsRL7a/u9tv61TNMUsks7NO6HCQDn/Rupd4pNSj
         v8NMDu54ua0upCC7YOMRMNXBZOmDxX2GtHrp6H8+oMPdRbYFXeIz7GCX4qaJtHHFFMWi
         VJKf6N0lSmmM47UVqjRFIaNaEPkiWTMLxj4JBNPvf7XNEsQEkNrV7qaSsuZ3/l2trT/Y
         5Aqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760512; x=1799365312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+Z3NfzVipnvkARsRRitVO3VhdPm6taMv+V0b5nF3GOI=;
        b=ejtmnAVSaGn41FXrHLNjJsLiwZqI09qPefzHTxHUkOaEun0ZtcMNxLtq6XuYL0liuT
         lIbY0tCJyepE4VxOsmYzjVLGu3DDGANJAqEX1o4p23caOyV9UjrYLq6J07DWwneRO9eW
         UBcNaHz9c6XohHOU+ehTOtbFggBUnK5Mhb4bwXxvHKE/rrh7PTbMNh0Xqc+USrjiTTbO
         tD/JAXkpz+UKFOo5xyJd0zRIxgdIJJW3albVW78DJG0QPentjR+NEGaeeVUyGsBNJ9sU
         FOB4PyTdRLUDpbhAUqAvltQygzSC9EYdQzbBxujExgjCuatN6PUO5MkLnYuruo+nkh9z
         CswQ==
X-Gm-Message-State: AB4q+uH+pWr0lS11QONLoKJVAz7x/Na4kirHXLghc5GzvzS1aMoQ4ncO
	iiutZheoD7pd9dzQhPDyRfqpm2gnJbMR9JY9nU1TQvMzN6EmaLRfuh0o5oojY6tP
X-Gm-Gg: AZFdTZeYKKjBLqcx/d9sdyB7WM3z283Yl987TMG7QDC/RN/h0R4lWrgCp7615MVL+TY
	/MMRC9G75nwBDmE4FzrHSA1Xb+Q7ysyuj1vgfk+xw8UiaMD3UxydbKWNhrvW4SKAlvwLJ6uX2ms
	/gS43QP+Ww/6ICANjTWzjra8eVkjBGZvTojqRop3RwApI5xTTno9bCWoaQ9+cdkaSiTw7SWt5PS
	BT1k/CnJjLsYbZkZKl3U+Etj0kWlF4JMP7qWwkwEGoz+ROJpa5vJm/Vztz00rn5Ue9gs0+vn5O8
	+o/VU/NZz6xJ/uNxOsRkVRqwlGrM1ay1cQSQkIp+0M4xNT/vY5SYHeCK0E4CpvtLnMK56oyMxsg
	c3XRhATzXHovxGDSmvklRt0a+Hh/ncl/fILKFbbIZUJZd7FUATYdYPQj5JbjyVXRWhzT6DalPcK
	CkyYA2PKxhbZOC2Yrs2Zvi8B2M1Rpx4N61dL9OGEf9AwajI7pqil5lBPWc2aITadZ8uiyYpaVWz
	up7gx+uhJgLrf2p3kT6YksikDKARYF/d6GLb+QcUbzZVTF8zzrvPTbVmLyvrQnPMFs04A4+KVTh
	721Ucjh7YPXZhNgJE9C8wcNTaIHmqvLNTlr4blQqHac2DVabkziYrck3zqLGKZurgMb8gdma/ia
	duwqdQlauUDq/bC50ZzVSvh5L03pjuSQkOYyEHfcfFO5eUIfjpaFU
X-Received: by 2002:a05:622a:64a:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5608f4632d0mr533146481cf.17.1798760511582;
        Thu, 31 Dec 2026 15:41:51 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.49
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:50 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 6/8] scripts: add dt2kconfig.py to draft hardware fragments
Date: Thu, 31 Dec 2026 18:41:27 -0500
Message-ID: <20261231234129.1310423-7-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5872
Content-Type: text/plain; charset="utf-8"

It maps each node of a board's device tree to the Kconfig symbol of the
driver that binds it (noting the .dts or .dtsi that introduced the
node), so that a SoC or board fragment can be drafted from the device
tree and then reviewed.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README                |   5 +
 scripts/dt2kconfig.py | 287 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 292 insertions(+)
 create mode 100755 scripts/dt2kconfig.py

diff --git a/README b/README
index 08f26708c606..e861a2acf38c 100644
--- a/README
+++ b/README
@@ -284,6 +284,11 @@ Notes:
 	selected type is composed at build time. Changing the hardware
 	fragments can stop a board booting.
 
+	scripts/dt2kconfig.py drafts the hardware fragments for a new machine
+	from its device tree, naming for each node the Kconfig symbol of the
+	driver that binds it. The draft needs review: drivers bound other
+	than through a compatible string have to be added by hand.
+
 	To add or remove options on top, use the usual linux-yocto mechanisms:
 	kernel-cache features in KERNEL_FEATURES, or .cfg fragments added to
 	linux-yocto's SRC_URI from a bbappend in your own layer. Both are
diff --git a/scripts/dt2kconfig.py b/scripts/dt2kconfig.py
new file mode 100755
index 000000000000..834773503303
--- /dev/null
+++ b/scripts/dt2kconfig.py
@@ -0,0 +1,287 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: MIT
+"""Map the compatibles of a board device tree to the Kconfig symbols that
+build their drivers, tagging each with the .dts or .dtsi that introduced it.
+
+The output is a draft to review, not a build step. Drivers bound other than
+through a compatible string (AMBA devices, SCMI protocols, OPP-driven
+cpufreq and devfreq, the PHY behind a generic ethernet-phy node, most MFD
+cells) have to be added by hand. Needs cpp and dtc on the host.
+"""
+
+import argparse
+import json
+import os
+import re
+import subprocess
+import sys
+
+
+def compile_annotated(src, dts, arch):
+    """Preprocess and compile a DTS, keeping per-property source annotations."""
+    inc = ["-I", f"{src}/include", "-I", f"{src}/arch/{arch}/boot/dts",
+           "-I", f"{src}/scripts/dtc/include-prefixes",
+           "-I", os.path.dirname(dts)]
+    cpp = subprocess.run(["cpp", "-nostdinc", *inc, "-undef", "-D__DTS__",
+                          "-x", "assembler-with-cpp", dts],
+                         check=True, capture_output=True, text=True)
+    out = subprocess.run(["dtc", "-q", "-I", "dts", "-O", "dts", "-T", "-T",
+                          "-i", os.path.dirname(dts), "-"],
+                         input=cpp.stdout, check=True, capture_output=True,
+                         text=True)
+    return out.stdout
+
+
+NODE_OPEN = re.compile(r'^\s*(?:[\w,.+-]+:\s*)*([\w,.+@/-]+)\s*\{')
+PROP = re.compile(r'^\s*([\w,.+#?-]+)\s*=\s*(.*?);\s*(?:/\*\s*(.*?)\s*\*/)?\s*$')
+STR = re.compile(r'"((?:[^"\\]|\\.)*)"')
+
+
+def parse_nodes(text, src):
+    """Return a list of nodes: path, compatibles, status, compatible origin."""
+    nodes, stack = [], []
+    for line in text.splitlines():
+        m = NODE_OPEN.match(line)
+        if m and not line.strip().startswith("/*"):
+            name = m.group(1)
+            path = "/" if name == "/" else (
+                (stack[-1]["path"].rstrip("/") + "/" + name) if stack else name)
+            node = {"path": path, "compatible": [], "status": "okay",
+                    "origin": None, "parent": stack[-1] if stack else None,
+                    "props": {}}
+            stack.append(node)
+            nodes.append(node)
+            continue
+        if line.strip().startswith("};"):
+            if stack:
+                stack.pop()
+            continue
+        m = PROP.match(line)
+        if m and stack:
+            key, val, ann = m.group(1), m.group(2), m.group(3) or ""
+            node = stack[-1]
+            node["props"][key] = val
+            if key == "compatible":
+                node["compatible"] = STR.findall(val)
+                origin = ann.split(",")[0].split(":")[0]
+                node["origin"] = os.path.relpath(origin, src) \
+                    if origin.startswith("/") else origin
+            elif key == "status":
+                s = STR.findall(val)
+                node["status"] = s[0] if s else val
+    for n in nodes:
+        enabled, p = True, n
+        while p:
+            if p["status"] not in ("okay", "ok"):
+                enabled = False
+            p = p["parent"]
+        n["enabled"] = enabled
+    return nodes
+
+
+# A driver's own match table or OF_DECLARE is what binds it to a node; a
+# helper call naming a compatible is only a hint, often from another
+# vendor's code checking for a generic binding.
+COMPAT_TABLE = re.compile(r'(?:\.compatible\s*=\s*|_DECLARE\(\s*\w+\s*,\s*)"([^"]+)"')
+COMPAT_CALL = re.compile(
+    r'(?:of_device_is_compatible\([^,]+,\s*|of_machine_is_compatible\(\s*|'
+    r'of_find_compatible_node\([^,]+,[^,]+,\s*)"([^"]+)"')
+ANY_STR = re.compile(r'"([^"\n]{2,80})"')
+
+
+def index_sources(src, roots):
+    table, call, secondary = {}, {}, {}
+    for root in roots:
+        for dp, _dn, fns in os.walk(os.path.join(src, root)):
+            for fn in fns:
+                if not fn.endswith(".c"):
+                    continue
+                p = os.path.join(dp, fn)
+                rel = os.path.relpath(p, src)
+                try:
+                    t = open(p, encoding="utf-8", errors="replace").read()
+                except OSError:
+                    continue
+                for c in COMPAT_TABLE.findall(t):
+                    table.setdefault(c, set()).add(rel)
+                for c in COMPAT_CALL.findall(t):
+                    call.setdefault(c, set()).add(rel)
+                for s in ANY_STR.findall(t):
+                    secondary.setdefault(s, set()).add(rel)
+    return table, call, secondary
+
+
+_mk_cache = {}
+
+
+def makefile_assigns(d):
+    """Parse a Makefile/Kbuild in directory d into (lhs, [objs]) pairs."""
+    if d in _mk_cache:
+        return _mk_cache[d]
+    res = []
+    for name in ("Kbuild", "Makefile"):
+        p = os.path.join(d, name)
+        if not os.path.exists(p):
+            continue
+        text = open(p, encoding="utf-8", errors="replace").read()
+        text = re.sub(r'\\\n', ' ', text)
+        for line in text.splitlines():
+            line = line.split("#")[0]
+            m = re.match(r'\s*([\w$().-]+)\s*[:+]?=\s*(.*)', line)
+            if m:
+                res.append((m.group(1), m.group(2).split()))
+    _mk_cache[d] = res
+    return res
+
+
+CFG = re.compile(r'\$\(CONFIG_(\w+)\)')
+
+
+def obj_conditions(src, d, obj, depth=0):
+    """Conditions (CONFIG symbols) under which obj in directory d is built."""
+    if depth > 6:
+        return []
+    conds = []
+    for lhs, objs in makefile_assigns(os.path.join(src, d)):
+        if obj not in objs:
+            continue
+        m = CFG.search(lhs)
+        if lhs.startswith("obj-") or lhs.startswith("lib-"):
+            if m:
+                conds.append(m.group(1))
+            continue
+        comp = re.match(r'([\w-]+?)-(?:y|objs|\$\(CONFIG_\w+\))$', lhs)
+        if comp:
+            if m:
+                conds.append(m.group(1))
+            conds += obj_conditions(src, d, comp.group(1) + ".o", depth + 1)
+    return conds
+
+
+def dir_conditions(src, d):
+    conds = []
+    while "/" in d:
+        parent, base = d.rsplit("/", 1)
+        for lhs, objs in makefile_assigns(os.path.join(src, parent)):
+            if base + "/" in objs:
+                m = CFG.search(lhs)
+                if m:
+                    conds.append(m.group(1))
+        d = parent
+    return conds
+
+
+def file_symbols(src, rel):
+    d, fn = rel.rsplit("/", 1)
+    obj = fn[:-2] + ".o"
+    return obj_conditions(src, d, obj), dir_conditions(src, d)
+
+
+def load_config(p):
+    vals = {}
+    if not p:
+        return vals
+    for line in open(p):
+        m = re.match(r'CONFIG_(\w+)=(.*)', line)
+        if m:
+            vals[m.group(1)] = m.group(2)
+    return vals
+
+
+MFD_NAME = re.compile(r'(?:MFD_CELL_\w+\(\s*|\.name\s*=\s*)"([\w.-]+)"')
+
+
+def mfd_cells(src, rel):
+    t = open(os.path.join(src, rel), encoding="utf-8", errors="replace").read()
+    if "mfd_cell" not in t:
+        return []
+    cells = set()
+    for block in re.findall(r'struct mfd_cell[^;{]*\{(.*?)\n\};', t, re.S):
+        cells.update(MFD_NAME.findall(block))
+    return sorted(cells)
+
+
+def main():
+    ap = argparse.ArgumentParser(description=__doc__)
+    ap.add_argument("--src", required=True, help="kernel source tree")
+    ap.add_argument("--dts", required=True,
+                    help="board .dts, relative to --src (arch/<arch>/boot/dts/...)")
+    ap.add_argument("--config", action="append", default=[],
+                    help="NAME=path of a .config to report values from")
+    ap.add_argument("--all-nodes", action="store_true",
+                    help="include disabled nodes")
+    ap.add_argument("--json", help="write full results as JSON")
+    a = ap.parse_args()
+
+    src = os.path.abspath(a.src)
+    parts = os.path.normpath(a.dts).split(os.sep)
+    if len(parts) < 3 or parts[0] != "arch":
+        ap.error("--dts must be under arch/<arch>/boot/dts")
+    arch = parts[1]
+    text = compile_annotated(src, os.path.join(src, a.dts), arch)
+    nodes = parse_nodes(text, src)
+    table, call, secondary = index_sources(
+        src, ["drivers", "sound", f"arch/{arch}", "kernel", "net", "mm", "fs",
+              "security", "crypto", "lib"])
+    configs = {}
+    for c in a.config:
+        name, path = c.split("=", 1)
+        configs[name] = load_config(path)
+
+    rows = []
+    for n in nodes:
+        if not n["compatible"] or (not n["enabled"] and not a.all_nodes):
+            continue
+        for compat in n["compatible"]:
+            files = sorted(table.get(compat, ()))
+            how = "table"
+            if not files:
+                files = sorted(call.get(compat, ()))
+                how = "call" if files else how
+            if not files:
+                files = sorted(f for f in secondary.get(compat, ())
+                               if not f.startswith(f"arch/{arch}/boot"))
+                how = "string" if files else "none"
+            drivers = []
+            for f in files:
+                own, dirs = file_symbols(src, f)
+                cells = mfd_cells(src, f)
+                cell_drivers = []
+                for cell in cells:
+                    for g in sorted(secondary.get(cell, ())):
+                        if g == f:
+                            continue
+                        cown, _ = file_symbols(src, g)
+                        cell_drivers.append({"cell": cell, "file": g,
+                                             "symbols": cown})
+                drivers.append({"file": f, "symbols": own, "dir_symbols": dirs,
+                                "mfd_cells": cell_drivers})
+            rows.append({"node": n["path"], "compatible": compat,
+                         "origin": n["origin"], "enabled": n["enabled"],
+                         "match": how, "drivers": drivers})
+            if files and how == "table":
+                break  # the most specific compatible with a driver wins
+
+    if a.json:
+        with open(a.json, "w") as f:
+            json.dump({"dts": a.dts, "rows": rows}, f, indent=1)
+
+    def vals(sym):
+        return " ".join(f"{k}={v.get(sym, '-')}" for k, v in configs.items())
+
+    for r in rows:
+        print(f"{r['compatible']}  [{r['origin']}] {r['node']}"
+              f"{'' if r['enabled'] else ' (disabled)'}  match={r['match']}")
+        for dv in r["drivers"]:
+            syms = dv["symbols"] or ["(unconditional in dir)"]
+            print(f"    {dv['file']}: " + ", ".join(
+                f"{s} ({vals(s)})" for s in syms) +
+                (f"  dir: {','.join(dv['dir_symbols'])}" if dv["dir_symbols"] else ""))
+            for cd in dv["mfd_cells"]:
+                print(f"      cell {cd['cell']}: {cd['file']}: " + ", ".join(
+                    f"{s} ({vals(s)})" for s in cd["symbols"]))
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main())
-- 
2.50.0.173.g8b6f19ccfc3a

