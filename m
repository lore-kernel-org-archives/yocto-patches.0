Received: from CY7PR03CU001.outbound.protection.outlook.com (CY7PR03CU001.outbound.protection.outlook.com [40.93.198.60])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.952.1798520310659490348
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:58:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=hXBlDWVG;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.93.198.60, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MOkHUaCIZ7iWKni4vKlgJrjoWd3+A5eOmCCtqeH29ScnTegf+VZULVkfCiu3c6YCjxVJIKXkAzHWLr66ZlTZ/3eI6Nn6b3soYNKCLNVnGJKNzGGjPc6km9fC6Ek40l0QwrOq/2wBLDmBvxe8JAKB/3D9a6FjsjAT3zrQlZgsw1oiMT8nO8oF1+ODP3M1/fl5uC8AyUvhB5XEQX6mfKiGzBuMyfN8aIQd1R06I3TxVqUrr/7Tm1Ml1OV7I6740cZboEsR2iOUM01WQVe6B9d32+mO/sPwApjHst2MW1LSdHBSpjsBItM99jV+/FH13go83GbX4K+DCuLqeZRK7Za8Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YUeLekuAuu5MDZTHZE3R5bYIImLMwkZqqakmO9fNeow=;
 b=YmxiU8RMVblvmqPYEJcXZNv7ujPLyLj/HhFhYdIGenTmY/Lw9+vbTA2N4+3FglcVB4uBdmbfmTjJ/R6+xurkrbRMdNtRbG/AdrvGiaBYHrwQb36QusIKYt/6q/WjLuW/lp8AVaOxLBBP8/CJeINKy5Z7/U/PXcFXWZ47vrzA6mCP9IvtJ4/YXsWKMuQjR0ljxeS6rY061W9LVCEvkW6VqWCwHprp8dZo6h7QlCIwG5i6PB4iJ967sQUQV/Jn1c/yT00GQHGEO2r9kKXmsX/zQDXBplURhvZITl096s8Hc28IPpV8+k5fkju23MBlECyMFyJJoMAIqU5Rj7Xz4WgLaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YUeLekuAuu5MDZTHZE3R5bYIImLMwkZqqakmO9fNeow=;
 b=hXBlDWVG7YrDyIlv3yOurwZuIheQbqK5XzAFM8097THfuU+WboQbL7/83DpsB2UGPbDC/vuV7BmUCz592pXXs885MKV++pf9MPtGLxq2vcSdcophOcKInhwv3sFKc5OJBLQKcutOjHisHGEK0BB4DhdlZBHLgHjjXDnGZbXfGC4=
Received: from BYAPR06CA0063.namprd06.prod.outlook.com (2603:10b6:a03:d4::46)
 by DS6PR12MB803008.namprd12.prod.outlook.com (2603:10b6:8:417::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:58:25 +0000
Received: from BY1PEPF000264B4.namprd02.prod.outlook.com
 (2603:10b6:a03:d4:cafe::1b) by BYAPR06CA0063.outlook.office365.com
 (2603:10b6:a03:d4::46) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 04:58:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF000264B4.mail.protection.outlook.com (10.167.242.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:58:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:58:23 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:58:23 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][blacksail][PATCH 4/4] meta-zephyr: Add AGENTS.md file
Date: Mon, 28 Dec 2026 21:58:22 -0700
Message-ID: <20261229045822.2152196-5-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
References: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B4:EE_|DS6PR12MB803008:EE_
X-MS-Office365-Filtering-Correlation-Id: 3001a603-8b9f-4e36-92f0-08df65685f24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|5023799004|11063799006|56012099006|6133799003|3023799007|13003099007|18002099003|22082099003|261022115727099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9JG+8MZuXZPAEfc6JUWb8ZhDP9aY/xDjifUyLiWh3DQWOqbDz0YcfM4Zp+CzIDBmOXIswLfGlDwMB4s0pRjg6O+NwIOTMxp6VFb2J91xKbf6ilspgV0PbvWhJSeKqx5DU1FQ/rwogOQNvKO69eSPCw0IOICQhWw2ltzx85X0IERZ+hH1SJUlvkdbTbT2wV1PLrmHjwAcQ/zD4e4g9ghiS7dauf29YaEkm4j1pjpMhUQ/nDq0iaz6Dt+b9OxbE9ZRKM/WL+lP7AlXGiofUkvzJELTmN9Pa8zFh58j+2zlPXYnz+Affcl4XBo+IqSmre4E0uqvqlMuFDe0NU/TSlWKJsroeJHfER/me5tkA6UD2VDiVHP4GcLw59OnNQYG2cCOifi8bXxx5norg6JuDQLpKs/9Rvj+Gfvzx5dc/edls5Xu3Pmw7Vt0vHi5HX9hG4l+xT/msinhsiXo7Tu4P0z7R1tncmAd+rK4WZ9gXoDofdQVMSKnA+WgqEUOArqs39aBOb7KKtRWq0zw+Wit46UKQO0HdhZY+NS+eQYia+nD+JCFj5GKJJRlg6OKbdCfp/M/4OOXEogYgJZ7/cAxkFmDKZfck8/78qao4bTnBSKFC1Gy/tV0e+ooaErQK1l8xUv/qQr8PoX9boTPlc5KwhX9FQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261022115727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uTCa7YY6V85Eujj0nTuA/HkY5Bcd/aO4kUwGiagmCPIcwNBHd+rsxWF1nXgbRsR3xbD4zEZwQGe3Hyzj+cBS6/nlu0S54jEtwarrCCKkyBoq9OA3bVUMrF4GNt/a+Cy4VavCvwnge2xGlNJisGc3hBiO1OIsiG+lJ5YZtRdLg1UuSbwrMs96jTKkosROd1JhvG003duoQjhYgxkpOlq4IZVxS2bgEUChcHzMIBBSL84X+e7M8+f14BsFAfzqEc0NtUTFgfW07AAoX3A7oxCDrocssDZXqreaq47FZsrdmYujDQ0IdD4wIy3eB70hIcjlU13+TLKJw1ei/Ga9rmzc65kHu1vecPoLmaBoR8sm5BUlJgSwqaqFo1Zk8BDwkppqn+2QoHGjxj6sP2QwKNwQiGYwSSouDfAJ8wOpBP3t+x5Ukzt4WuGZENdijzl3QQEu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:58:25.5854
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3001a603-8b9f-4e36-92f0-08df65685f24
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B4.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB803008
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:58:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5844
Content-Type: text/plain; charset="utf-8"

Add guidance for AI agents working in this layer, following the
AGENTS.md files in openembedded-core, bitbake and meta-ros. It covers
the layer layout, Zephyr version and patch handling, recipe and machine
conventions, the branch model, building and testing, and the mailing
list patch workflow including the AI-generated contribution rules.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 AGENTS.md | 175 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 175 insertions(+)
 create mode 100644 AGENTS.md

diff --git a/AGENTS.md b/AGENTS.md
new file mode 100644
index 0000000..bc185e2
--- /dev/null
+++ b/AGENTS.md
@@ -0,0 +1,175 @@
+# AGENTS.md — meta-zephyr
+
+Guidance for AI agents working in the `meta-zephyr` repository.
+
+meta-zephyr is a Yocto Project layer for building
+[Zephyr RTOS](https://zephyrproject.org/) applications and tests with
+BitBake. It depends on `openembedded-core` (`meta`) and `meta-openembedded`
+(`meta-oe`, `meta-python`), and ships the `zephyr` DISTRO.
+
+## Layer layout
+
+- `meta-zephyr-core` (collection `zephyrcore`) — architecture-independent
+  content:
+  - `classes-recipe/zephyr.bbclass`, `zephyr-sample.bbclass`,
+    `zephyrtest.bbclass`, `zephyr-qemuboot.bbclass` — build logic shared
+    by all Zephyr recipes.
+  - `classes/zephyr-flash-*.bbclass` — `do_flash_usb` support (DFU, pyOCD,
+    bossac).
+  - `conf/distro/zephyr.conf` — the `zephyr` DISTRO (newlib, Zephyr test
+    target/suites).
+  - `recipes-kernel/zephyr-kernel/` — Zephyr source, sample and test
+    recipes.
+  - `recipes-devtools/zephyr-sdk/` — the prebuilt Zephyr SDK toolchain.
+  - `lib/oeqa/` — `testimage` controllers, runners and test cases.
+  - `scripts/` — maintainer tooling (see below).
+- `meta-zephyr-bsp` (collection `zephyrbsp`) — machine configurations in
+  `conf/machine/`.
+  BSP-only changes (new boards, tunes, QEMU settings) belong here, not in
+  `meta-zephyr-core`.
+
+## Zephyr versions
+
+- Each supported Zephyr release has a `zephyr-kernel-src-<ver>.inc`
+  (pinned `SRCREV_*` for Zephyr and every West module) and a
+  `zephyr-kernel-test-<ver>.inc` (per-version test list adjustments).
+- `zephyr-kernel-src-<ver>.inc` is **generated** by
+  `meta-zephyr-core/scripts/generate-version.py -v <ver>` from the
+  upstream `west.yml` using `zephyr-kernel-src.inc.jinja`. Never hand-edit
+  the generated `SRCREV`/`SRC_URI` lines; fix the template or script and
+  regenerate. Requires `west` and `jinja2` on the host.
+- The default version is set with `PREFERRED_VERSION_zephyr-kernel` and
+  `PREFERRED_VERSION_zephyr-sdk-native` in
+  `meta-zephyr-core/conf/layer.conf`. When adding or dropping a version,
+  update this default, the matching `-src`/`-test` include files and any
+  `bb.utils.vercmp_string()` guards in `zephyr-kernel-src.inc`.
+- Patches applied to Zephyr live in `recipes-kernel/zephyr-kernel/files/`.
+  Version-specific patches either carry the version in the filename
+  (`0001-v4.4.0-...patch`) or are added conditionally with
+  `bb.utils.vercmp_string()`. Every patch must have a valid
+  `Upstream-Status:` header and be referenced from a recipe.
+
+## Recipes
+
+- Sample applications are small recipes in
+  `recipes-kernel/zephyr-kernel/zephyr-<name>.bb` that
+  `inherit zephyr-sample` and set `ZEPHYR_SRC_DIR` to the sample path
+  under `${ZEPHYR_BASE}`. Follow `zephyr-helloworld.bb` for new samples.
+- Out-of-tree applications in other layers should also
+  `inherit zephyr-sample`; avoid changes that only work for in-tree
+  samples.
+- Toolchain selection is controlled by `ZEPHYR_TOOLCHAIN_VARIANT`
+  (`cross-compile` uses the Yocto toolchain, `zephyr` uses the Zephyr SDK).
+  Changes to toolchain handling must work with both variants.
+
+## Machines
+
+- A machine `<name>.conf` in `meta-zephyr-bsp/conf/machine/` maps to the
+  Zephyr board through `ZEPHYR_BOARD` (defaults to `${MACHINE}`; override
+  it when the Zephyr board name differs).
+- QEMU machines `require conf/machine/include/qemu.inc`, add
+  `zephyr-qemuboot` to `ZEPHYR_INHERIT_CLASSES` and set the `QB_*`
+  variables needed by `runqemu`.
+- New machines should get a `ci/<machine>.yml` kas file and a matching job
+  in `.gitlab-ci.yml`; `ci/check-machine-coverage` reports machines without
+  CI coverage.
+
+## Branch model
+
+- `master` tracks the Yocto Project release series under development.
+- Release branches are named after Yocto releases (e.g. `wrynose`,
+  `blacksail`). Each branch's `conf/layer.conf` sets
+  `LAYERSERIES_COMPAT_*` to that release only; don't union values across
+  branches.
+- Each branch ships a `zephyr-<branch>.conf.json` bitbake-setup
+  configuration pinning bitbake, openembedded-core, meta-openembedded and
+  meta-zephyr to matching branches. The README dependency list, clone
+  commands and bitbake-setup examples must match it.
+- `master-next` stages commits pending merge into `master`; its history may
+  be rewritten.
+- Repo-wide changes (README, SECURITY.md, this file, CI, scripts) usually
+  need to be sent for every active branch, with branch-specific values
+  (branch names, bitbake version, release codename) adjusted.
+
+## Building and testing
+
+Use the bitbake-setup configuration for the branch (see `README.md`):
+
+```
+./bitbake/bin/bitbake-setup init --non-interactive \
+  ./meta-zephyr/zephyr-<branch>.conf.json \
+  zephyr-default distro/zephyr machine/qemu-x86
+. ./bitbake-builds/zephyr-<branch>/build/init-build-env
+bitbake zephyr-helloworld
+runqemu nographic
+```
+
+- Build at least one affected sample for one affected machine; for core
+  class or toolchain changes, build for more than one architecture (e.g.
+  `qemu-x86` and `qemu-cortex-m3`) and with both toolchain variants.
+- Runtime tests: add `IMAGE_CLASSES += "testimage"` and run
+  `bitbake zephyr-kernel-test-<test> -c testimage` (or
+  `zephyr-kernel-test-all`).
+- CI is kas-based (`.gitlab-ci.yml`, `ci/*.yml`); `ci/check-warnings`
+  fails a job on any BitBake warning, so new warnings are not acceptable.
+- Run `yocto-check-layer` against `meta-zephyr-core` and
+  `meta-zephyr-bsp` for changes to layer configuration.
+
+## Making changes
+
+- No web PR workflow. The project uses **patches on mailing lists**
+  (yocto-patches@lists.yoctoproject.org). Don't assume GitHub PR
+  conventions apply.
+- Subject prefix must be `[meta-zephyr][<BRANCH_NAME>][PATCH]`, e.g.
+  `git format-patch --subject-prefix="meta-zephyr][<branch>][PATCH"`. Cc the
+  maintainers listed in `README.md`. Use `--cover-letter` for series with
+  more than one patch.
+- One Git commit per logical change (e.g., one commit per recipe
+  added/upgraded, separate commits for a new file and its README update).
+- Commit message format:
+  - Summary line prefixed with the recipe name, class or short file path,
+    e.g. `zephyr-kernel: fix cross compliation` or
+    `zephyr.bbclass: Add support for Zephyr snippets`.
+    Check `git log --oneline <path>` for the prefix convention already in use.
+  - Body explains what/why/how, and how it was tested.
+  - Prefer explaining *why* a change was made over restating what's
+    already visible in the diff, unless the diff is long/hard to follow
+    or the reason for the change isn't known — in those cases, summarize
+    what changed instead.
+  - Be succinct: use as few sentences and lines as possible while still
+    covering what/why/how. Cut restatements, filler, and any detail a
+    reviewer wouldn't need (e.g. exact test-run counts, step-by-step
+    narration). One short paragraph is usually enough; only add a second
+    if a distinct point (e.g. testing) needs it.
+  - The most relevant information about the change should be presented first.
+  - Use `Reported-by`, `Suggested-by`, `Tested-by`, `Reviewed-by`, `Cc` tags
+    where relevant.
+- Contributions are under the MIT license (`COPYING.MIT`) unless stated
+  otherwise.
+
+### AI-generated code
+
+- **Mandatory**: any AI-generated code/commit must add an `AI-Generated:`
+  tag line in the commit message, placed *before* `Signed-off-by` (if present),
+  naming the AI tool or framework and the specific AI model used, e.g.:
+
+  ```
+  component: Add the ability to ...
+
+  AI-Generated: Copilot, GPT-5.5
+  ```
+
+- Also add a code comment or other in-patch indication that the code is
+  AI-generated (recommended, not just the commit tag).
+- **Mandatory** Do not automatically add a `Signed-off-by`. This tag must
+  always be written by the human contributor, never by the AI tool — the
+  DCO/Developer's Statement of Origin still applies in full.
+- Contributor is responsible for confirming the AI tool's terms don't
+  conflict with the project's open source license/IP policy, and that
+  any third-party copyrighted material in the AI output is properly
+  licensed before contributing it. See the Linux Foundation generative AI
+  guidance: https://www.linuxfoundation.org/legal/generative-ai.
+- `Co-authored-by` should be omitted in favor of the `AI-Generated` tag.
+
+When in doubt about a convention, grep `git log --oneline <path>` in the
+target repo for precedent before inventing a new style.
-- 
2.34.1

