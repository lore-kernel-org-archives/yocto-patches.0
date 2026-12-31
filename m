Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1583.1798760515160442435
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kqntOFKs;
 spf=pass (domain: gmail.com, ip: 209.85.160.175, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56076c6532dso93610061cf.0
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760514; x=1799365314; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C1ohS/mGrkDQlgYbdAvOyA9FA1aKq4qpm4GrN+2dPkI=;
        b=kqntOFKsfhpw0eR54U8Ip7N/NIkUJsm90PVRlwuy7eblaRjrrcNAcUtyp2W4FwgqI6
         rDiJ2ZqggV7qQ9C3f8gX2o24z7rLFDelinOI8+aNFhR5KQnXV6zczlVnzWMK587SHOtl
         mVpcJtvzE5VhhW1w2K67mixDuuQ6Xo9xlU4VEBXQN3MEg8gvo1uOOWlHFvnNJOQ0GgKU
         j/qcq9Lxc3Wmx1qk92jaGkVgwuDcwhPe0cWR91v+Q6PjIHq5EBsqslkYpR5M0pgwgLfW
         TbKaDbT4FRRKHekLczKM3OhNrYkVpcwVXP75SCRv+h6SX44NZyUe5CIOfEIuQepCAjwF
         ClAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760514; x=1799365314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C1ohS/mGrkDQlgYbdAvOyA9FA1aKq4qpm4GrN+2dPkI=;
        b=Xjr3RvfAkLEWWYlj2cW7mUEUZo9z7yJ/oSahsfJL0zbFg4F/NFLY24XlgBtDfCa57I
         C1TVaOY+cV+A7Kj7uyixxzfLrHxsxROudOS4tYV9VC8uEZZCe2lK9HQI0vwGUO3t13Js
         SwzYtmMNCyjTYW0fpAZSiCJrPcSjSDpg/IVu5jgZniAVnvbcoAgv6msK03EvEyScvJ3Z
         pmv/8hhUfovl5BdS/uq09wsKwNBFbftS7HjUNpgIhI1kqkC1M9K9HaMVdBiVwPNlaWn0
         5xyWv7rI4IfWvdWWs90OJHXbofyRtyX7/oZf6lE3pX4qtyVo5NPUXEzJ1G+NnB6P+79L
         htew==
X-Gm-Message-State: AB4q+uHFdnkmk2tJaTtqvBF2ZuhXH+RFW5Y7qvhggxV8xQVB6iiysANa
	mFrZW8WpiR9w5e+rzlPCMVRNEI3JO3Wi3OXbqfRR2zrc10lZD192jzCIP4SqaJjo
X-Gm-Gg: AZFdTZf/TR7O64GyRLCFwUdAd0qBJCW7QkeZ0pDa1vVbE55TOJP7oxTDB2X7HTSZKEA
	4hORZF/exN8cokZdQ6BBt7ngruiHKhauV4AKGgyEH+CQtjifpY9R5LlvVrtRRJrF4IyXFfOOy3z
	bXogZhqwVFv7Xu93vvFI4/3afYSYUbnLzElo4f7gP1lv2k5XzqPXwXxQDAJn7lj8fZekHUeWWiR
	4e+1CQd8OQLrrgmzEkWLbuxcV0CuYz8CfI3P/rxZiYgQbg8QQnqlSOcoDfd6NfH5umfPLCmQmHW
	0kg3LqfmVpAhMS3RQJrtVFgGoclsBTe3XHMUT+aoTluzksOHD4rbR11jRbhuc0ZjSUdmylN2caz
	Epp6Nxoajcw08Rc+acfJpY+u614TFXyXR5rjkZKFouIyR+l84oRMMDt7RLOjIgTEB2Xs2VtiaW6
	VgwZWsey8/a/BJ8JiBsrgpd8jVidvV7MOft6sTNjcAd+ayLZr2cgOjjzUEy+Tnq2QZ0mGqH0fUu
	ebmSLUOxTS9Mxw2Y/FFWp0fIeTFOzhCT+b7NNamcdDYyHF7FENjs3QoTeqkC0Q+a40JrEA0rVhZ
	Te/Lw4AS6RZKO3qY5pZl+dXZt5Fv3aeDfvYgZO22S+BsKwLfpIg4Hb2uS7oY9PZPj/oMrtNJU2+
	f12uJp9UX0dZNmV1v40wj+IobMskOCtiG1iRAx5lFLPZGkuoCGI+Jqg==
X-Received: by 2002:ac8:5e47:0:b0:560:4aa9:ad41 with SMTP id d75a77b69052e-5608f526058mr520748731cf.65.1798760514197;
        Thu, 31 Dec 2026 15:41:54 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.51
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:52 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 7/8] scripts: add cfgattrib.py to compare kernel configurations
Date: Thu, 31 Dec 2026 18:41:28 -0500
Message-ID: <20261231234129.1310423-8-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5873
Content-Type: text/plain; charset="utf-8"

It lists the options that differ between two linux-yocto configurations
and names the fragment that set each one on each side (read from the
builds' kernel metadata queues). Its per-machine reports go in
doc/kernel-kmeta/, whose README says how to regenerate them.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README                  |   3 +
 doc/kernel-kmeta/README |  24 ++++++
 scripts/cfgattrib.py    | 180 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 207 insertions(+)
 create mode 100644 doc/kernel-kmeta/README
 create mode 100755 scripts/cfgattrib.py

diff --git a/README b/README
index e861a2acf38c..6b33507ceec5 100644
--- a/README
+++ b/README
@@ -303,6 +303,9 @@ Notes:
 
 		KMACHINE:<machine> = "<your BSP .scc description's KMACHINE>"
 
+	doc/kernel-kmeta/ shows, for each machine, how its configuration
+	differs from the default one.
+
   Neural Processing Unit (NPU)
 
 	The Aarch64 RK35xx SoCs have a Neural Processing Unit (NPU) available.
diff --git a/doc/kernel-kmeta/README b/doc/kernel-kmeta/README
new file mode 100644
index 000000000000..8374b4570e0f
--- /dev/null
+++ b/doc/kernel-kmeta/README
@@ -0,0 +1,24 @@
+Kernel configuration reports
+============================
+
+One file per machine that has a BSP .scc description, comparing its
+linux-yocto configuration with RK_KERNEL_KMETA unset (the default) and
+set, with the standard kernel type. Every option that differs is listed
+under the fragment that set it, so a report shows what switching gains and
+loses, and which fragment causes each difference.
+
+The reports are generated: regenerate them, rather than editing them, when
+the kernel, yocto-kernel-cache or a BSP .scc description changes. Take two
+builds of the machine that differ only in RK_KERNEL_KMETA, run
+"bitbake -c kernel_configcheck virtual/kernel" in each, then:
+
+	scripts/cfgattrib.py --src <STAGING_KERNEL_DIR> \
+		--a <default B>/.config <default STAGING_KERNEL_DIR>/.kernel-meta \
+		--b <kmeta B>/.config <kmeta STAGING_KERNEL_DIR>/.kernel-meta \
+		--title ... --label-a ... --label-b ... --note ... \
+		> doc/kernel-kmeta/<machine>.txt
+
+where B and STAGING_KERNEL_DIR are linux-yocto's variables in each build.
+The reports here come from a reference configuration: nodistro with its
+default features, and no layers beyond openembedded-core, meta-arm and
+meta-rockchip.
diff --git a/scripts/cfgattrib.py b/scripts/cfgattrib.py
new file mode 100755
index 000000000000..e1f43d4090c6
--- /dev/null
+++ b/scripts/cfgattrib.py
@@ -0,0 +1,180 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: MIT
+"""Compare two linux-yocto configurations, naming for every differing
+option the fragment that set it on each side.
+
+Each side is a build's .config plus the .kernel-meta directory beside its
+kernel source; --src is that kernel source. An option no fragment set took
+its Kconfig default or was selected by another.
+"""
+
+import argparse
+import collections
+import os
+import re
+import textwrap
+
+KMETA_TOP = r'(?:bsp|cfg|cgl|features|ktypes|arch|backports|patches|small|staging)/'
+
+
+def load_config(path):
+    vals = {}
+    for line in open(path):
+        m = re.match(r'CONFIG_(\w+)=(.*)', line)
+        if m:
+            vals[m.group(1)] = m.group(2)
+            continue
+        m = re.match(r'# CONFIG_(\w+) is not set', line)
+        if m:
+            vals[m.group(1)] = 'n'
+    return vals
+
+
+def fragment_name(rel):
+    m = re.search(r'(?:^|/)(' + KMETA_TOP + r'.*)$', os.path.normpath(rel))
+    return m.group(1) if m else os.path.basename(rel)
+
+
+def load_queue(kmeta):
+    """symbol -> (value, fragment) for the last fragment that sets it."""
+    setter = {}
+    for line in open(os.path.join(kmeta, 'config.queue')):
+        rel = line.split('#')[0].strip()
+        if not rel:
+            continue
+        name = fragment_name(rel)
+        for l in open(os.path.join(kmeta, rel), errors='replace'):
+            m = re.match(r'CONFIG_(\w+)=(\S*)', l)
+            if m:
+                setter[m.group(1)] = (m.group(2), name)
+                continue
+            m = re.match(r'# CONFIG_(\w+) is not set', l)
+            if m:
+                setter[m.group(1)] = ('n', name)
+    return setter
+
+
+def kconfig_index(src, arch):
+    """symbol -> directory of its Kconfig, and the set of prompted ones."""
+    where, visible = {}, set()
+    for dp, dn, fns in os.walk(src):
+        dn[:] = [d for d in dn if not d.startswith('.')]
+        rel = os.path.relpath(dp, src)
+        if rel == '.':
+            dn[:] = [d for d in dn if d not in ('Documentation', 'scripts')]
+        elif rel == 'arch':
+            dn[:] = [d for d in dn if d == arch]
+        for fn in fns:
+            if not fn.startswith('Kconfig'):
+                continue
+            cur = None
+            for line in open(os.path.join(dp, fn), errors='replace'):
+                m = re.match(r'\s*(?:menu)?config\s+(\w+)', line)
+                if m:
+                    cur = m.group(1)
+                    where.setdefault(cur, os.path.relpath(dp, src))
+                    continue
+                if re.match(r'\s*(choice|endchoice|menu|endmenu|if|endif|source|comment)\b', line):
+                    cur = None
+                    continue
+                if cur and re.match(r'\s*((bool|tristate|string|int|hex)\s+"|prompt\s+")', line):
+                    visible.add(cur)
+    return where, visible
+
+
+def kernel_version(src):
+    v = {}
+    for line in open(os.path.join(src, 'Makefile')):
+        m = re.match(r'(VERSION|PATCHLEVEL|SUBLEVEL|EXTRAVERSION)\s*=\s*(\S*)', line)
+        if m:
+            v[m.group(1)] = m.group(2)
+        if len(v) == 4:
+            break
+    return '{VERSION}.{PATCHLEVEL}.{SUBLEVEL}{EXTRAVERSION}'.format(**v)
+
+
+def norm(v):
+    return 'n' if v in (None, 'n') else v
+
+
+def counts(cfg):
+    return sum(v == 'y' for v in cfg.values()), sum(v == 'm' for v in cfg.values())
+
+
+def listing(rows, key, out):
+    """rows grouped by setter, then directory; modules marked =m."""
+    by_setter = collections.defaultdict(lambda: collections.defaultdict(list))
+    for r in rows:
+        by_setter[key(r)][r['dir']].append(r)
+    order = sorted(by_setter, key=lambda s: (-sum(map(len, by_setter[s].values())), s))
+    for s in order:
+        n = sum(map(len, by_setter[s].values()))
+        out.append(f'  {s} ({n})')
+        for d in sorted(by_setter[s]):
+            words = [r['sym'] + ('=' + r['val'] if r['val'] not in ('y', 'n') else '')
+                     for r in sorted(by_setter[s][d], key=lambda r: r['sym'])]
+            out.extend(textwrap.wrap(' '.join(words), 79, initial_indent=f'    {d}: ',
+                                     subsequent_indent='      ', break_on_hyphens=False))
+        out.append('')
+
+
+def main():
+    ap = argparse.ArgumentParser(description=__doc__)
+    ap.add_argument('--src', required=True)
+    ap.add_argument('--a', nargs=2, required=True, metavar=('CONFIG', 'KMETA'))
+    ap.add_argument('--b', nargs=2, required=True, metavar=('CONFIG', 'KMETA'))
+    ap.add_argument('--label-a', default='A')
+    ap.add_argument('--label-b', default='B')
+    ap.add_argument('--title', default='Kernel configuration comparison')
+    ap.add_argument('--note', action='append', default=[], help='a line for the header')
+    ap.add_argument('--tsv', help='write every differing option, one per line')
+    x = ap.parse_args()
+
+    a, b = load_config(x.a[0]), load_config(x.b[0])
+    sa, sb = load_queue(x.a[1]), load_queue(x.b[1])
+    arch = 'arm64' if a.get('ARM64') == 'y' else 'arm' if a.get('ARM') == 'y' else None
+    where, visible = kconfig_index(x.src, arch)
+    rows = []
+    for s in sorted(set(a) | set(b)):
+        va, vb = norm(a.get(s)), norm(b.get(s))
+        if va != vb:
+            rows.append({'sym': s, 'a': va, 'b': vb, 'dir': where.get(s, '?'),
+                         'fa': sa.get(s, (None, None))[1], 'fb': sb.get(s, (None, None))[1],
+                         'visible': s in visible})
+
+    if x.tsv:
+        with open(x.tsv, 'w') as f:
+            f.write('symbol\tA\tB\tA_setter\tB_setter\tdir\tprompt\n')
+            for r in rows:
+                f.write('\t'.join([r['sym'], r['a'], r['b'], r['fa'] or '-', r['fb'] or '-',
+                                   r['dir'], 'visible' if r['visible'] else 'hidden']) + '\n')
+        return
+
+    unset = 'no fragment: Kconfig default or select'
+    shown = [r for r in rows if r['visible']]
+    only_a = [dict(r, val=r['a']) for r in shown if r['b'] == 'n']
+    only_b = [dict(r, val=r['b']) for r in shown if r['a'] == 'n']
+    both = [r for r in shown if 'n' not in (r['a'], r['b'])]
+    (ya, ma), (yb, mb) = counts(a), counts(b)
+    out = [x.title, '=' * len(x.title), '',
+           f'Linux {kernel_version(x.src)}',
+           *x.note,
+           '', f'A: {x.label_a}', f'B: {x.label_b}', '',
+           f'    built-in  modules',
+           f'A  {ya:9d} {ma:8d}',
+           f'B  {yb:9d} {mb:8d}', '']
+    out += textwrap.wrap(f'{len(rows)} options differ. The {len(rows) - len(shown)} '
+                         'without a prompt are selected by others and not listed.', 79)
+    out += ['', f'In A, not in B ({len(only_a)}), by the fragment that set it in A:', '']
+    listing(only_a, lambda r: r['fa'] or unset, out)
+    out += [f'In B, not in A ({len(only_b)}), by the fragment that set it in B:', '']
+    listing(only_b, lambda r: r['fb'] or unset, out)
+    out += [f'In both, with different values ({len(both)}), as A -> B:', '']
+    for r in both:
+        out.append(f"  {r['sym']}: {r['a']} -> {r['b']}  "
+                   f"({r['fa'] or 'default'} -> {r['fb'] or 'default'})")
+    print('\n'.join(out).rstrip())
+
+
+if __name__ == '__main__':
+    main()
-- 
2.50.0.173.g8b6f19ccfc3a

