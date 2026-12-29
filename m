Received: from PH7PR06CU001.outbound.protection.outlook.com (PH7PR06CU001.outbound.protection.outlook.com [52.101.201.32])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.574.1798517207451413360
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:06:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=z7sgs4+V;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.201.32, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Na3VCWbHfdsApn1uziOU6V1HfIHzskQPvCCylhJLbiwtejdLYYaRHo4JBpDoJiFCByStGX/Vve+OAnQYhpT5GytSyxDOmhYjNo2NTn/sD0W40pUt+zQWVf+u+RtRqdZkHHu2Zx+rjQgsnVLIwJDX+8+BEd5pv70l8vGVkMjL7SpOcVREGjLzlV/FqYcy7AgG8e69xFs84bUznl96KU+dbUk3i+DzrIv2R/wZrdQsO6T+RBAZkFViY63mWI0eb6iHWV4ugcpPMqRwc17sJzflD5D2TvzVgPrfO6X53dIsqqSzR28JJf4K3ThmvufEOwCqf1SF0bGyYUmEAcBACzV39w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BMVa0vO6o0QvdzDCXfgivo3Va1dTRiv4qpb5bhHVdio=;
 b=iRL+tRRLQsHXQ+l9eAZctWRzENwkKucDTQAUcXVHyU1vo5HXFjINGBpURiLr8qwW0dPTTBL7lX7e/fqaFvHUEMyLi4W7ctOeqRg0mVh36aMg9EUdI/f4sMh76NE30hvQ031nWQeR+tufp5CVjW5xaHIxKqG9b07Gl29k8fvlJyb4c8z1UYZIR6+I4nFHIy4TPq2TnHiY+eri+aVkItBImFmn+35sCnY+XAUkS+ffHsdHvasyWKed/+xGc9LG66PyTJKeg18jC35AsBwkoND06IbqOHy4WrsCwEPFfRXyMKXKYf2DUrTn2zZApvuNUMxe2oeK4IevAuWQ9fQFtQGC6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BMVa0vO6o0QvdzDCXfgivo3Va1dTRiv4qpb5bhHVdio=;
 b=z7sgs4+VT+AGfMvV7t+eG+Gm4UtAUVOERfxuCTZQ3xtZms0MSQVxC2I+va1+oOrdtsCx8ozf8M8vqXnrZyx/WdEbZH7wY9rZvOM8wbxAvd/z7sD07GYpFVr9RqzjY4+rOH8WyFxbjf26a0umvixtxXHpUhzN1FvLEXARKDvImQo=
Received: from LV3P220CA0065.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c5::9)
 by PH7PR12MB5805.namprd12.prod.outlook.com (2603:10b6:510:1d1::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 29 Dec
 2026 04:05:13 +0000
Received: from BN7PEPF000000A6.namprd05.prod.outlook.com
 (2603:10b6:408:2c5:cafe::ad) by LV3P220CA0065.outlook.office365.com
 (2603:10b6:408:2c5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 04:05:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000A6.mail.protection.outlook.com (10.167.245.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:13 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:10 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 20:05:10 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:05:10 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH v2 7/7] meta-zephyr: Add AGENTS.md file
Date: Mon, 28 Dec 2026 21:05:08 -0700
Message-ID: <20261229040508.1216745-8-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
References: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A6:EE_|PH7PR12MB5805:EE_
X-MS-Office365-Filtering-Correlation-Id: 893488e5-b1e6-40ca-50b9-08df6560f046
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|261223233116899003|1800799024|56012099006|5023799004|11063799006|6133799003|3023799007|261009223027099003|20052099010|18002099003|22082099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261022115727099003|261021121427099003|261102123227099003|261026140227099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1O31WAnGWyx4iFdZxbvwjprcduOi8boH60H84LIYjOYbHh2ywmkRtBvRr41yQvo+wNsY4sni0VLXZSOIAIWVgcBCJ2u3w0R8a7AxVjGFbdAeTkkyEdLP3kQ7O+sNukxxitABxkGvrvYZkprxI440F8fQLTjVK5qD2HIqmBWQyqmBLqvTSWxWjxURxTKfFFp3CYch8EVYHCC8U7N1QT5NAE8H2JryD1/ZxTYzqooYk7cS/Exd+di/szlyFahYAJ3/zcU3g7UMJB3MJ62Lz0cNA6eNzqgFhbmmcLFFFn7DFQvbblbmjz+/KI8V8CsYzojedpMBQhu20yO8zLVWP2ZGWot4AfDhNbNuSKKjTtvIWaQ99xAH8SfwF4uj19L5M2oQxgkrIs6jK/DvbCCem9MLvTN06EUXMYeussBmVzDif3F9O/8+NBlxCXCuRByasRk/Kz0cbzy2mdsYp95KJo3xQZjUeE1AHZwfDq4Lnt+XpkwTY5vjc770dn3cSzVRdHHjHXwNbIxdh3B/Phbu9LaKGYk4jaWd21/5lW0QqwgyfqbV6mLSOcz5OTqLMw2PJ1E9TQXC6JLhNfohGhjFOje83OjZEEweUuCAebfLI+6dbDOcr6xJ/1U0SQLKXBhX8ztMccQ3HedXJ0C3vXrG3fWfXA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(261223233116899003)(1800799024)(56012099006)(5023799004)(11063799006)(6133799003)(3023799007)(261009223027099003)(20052099010)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261022115727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zglAIjIMPLah7NHkdQujqG1QxP7Iw2cqROEsFignUrNa9pnzWwDlcJQfpy3TccbHtdwqM4uaPDCnA0D/b23C7uCmrBfphoAt/6NzgBPg/xy3b/DbwpT7rZ3Xxl0wjHby+q5Xmgb6gLLg10Z72ZUhOFcVJC+7SW/3k1DyhwMO+eJAqBYi1GUVSWccmJkPyUMw30SjhQ8IQlJ3ULM/8ceocYSg1YMllKLIp15ijr0aVld7CgIpI0RHd1vDszTNvxxZ4uqc/svRmUgMAPtEZwF/GqzwesJq9U5dmju59jplgCjtp1N4Ls/T7MkEnbkHniLlTgAN9A4TweVuHJT3Taz6W0DCf1Q1c97TuKCcZolPB08WgF/ayx028ZCEEvbHaR2sYJKMQWcqfLfHKKRO16kuPb8frmbF1Dvbe4cyrJ0k4mwJ2YFo4s21Dvt8Tb8U8H1x
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:13.1842
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 893488e5-b1e6-40ca-50b9-08df6560f046
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5805
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:06:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5840
Content-Type: text/plain; charset="utf-8"

Add guidance for AI agents working in this layer, following the
AGENTS.md files in openembedded-core, bitbake and meta-ros. It covers
the layer layout and layer configuration, Zephyr version and patch
handling, recipe and machine conventions, the branch model, building
and testing, and the mailing list patch workflow including the
AI-generated contribution rules.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
Changes in v2:
- Update the AI-Generated tag guidance and example to name the AI tool
  or framework and the specific AI model, matching the Yocto Project
  documentation (Peter Kjellerstedt).
- Use "<tool>, <model>" format for the AI-Generated tag as per the
  Yocto Project AI contribution policy.

 AGENTS.md | 201 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 201 insertions(+)
 create mode 100644 AGENTS.md

diff --git a/AGENTS.md b/AGENTS.md
new file mode 100644
index 0000000..b8bc8a7
--- /dev/null
+++ b/AGENTS.md
@@ -0,0 +1,201 @@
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
+- `meta-zephyr-core` (`LAYERNAME` `meta-zephyr-core`) — architecture-independent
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
+- `meta-zephyr-bsp` (`LAYERNAME` `meta-zephyr-bsp`) — machine configurations in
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
+- The default version is set with `PREFERRED_VERSION_zephyr-kernel` in
+  `meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc`
+  and `PREFERRED_VERSION_zephyr-sdk-native` in
+  `meta-zephyr-core/conf/distro/zephyr.conf` (`conf/layer.conf` can no
+  longer set these). Other layers and users select a different version by
+  setting `PREFERRED_VERSION_zephyr-kernel` in `local.conf`, a distro or
+  machine file, or a config fragment; a `.bbappend` is too late because
+  the version selects the `-src`/`-test` include while the recipe is
+  parsed. When adding or dropping a version,
+  update these defaults, the matching `-src`/`-test` include files and any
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
+- Boolean variables and task flags (`INHIBIT_DEFAULT_DEPS`,
+  `INHIBIT_PACKAGE_STRIP`, `do_<task>[noexec]`, `do_<task>[nostamp]`,
+  `[unexport]`, ...) must be set to bare `True` or `False`, not `"1"`;
+  BitBake fails to parse the recipe otherwise.
+
+## Layer configuration
+
+- `conf/layer.conf` only sets `LAYERNAME`, `LAYERVERSION`,
+  `LAYERSERIES_COMPAT`, `LAYERDEPENDS`/`LAYERRECOMMENDS` (using the new
+  layer names, e.g. `oe-core`, `meta-oe-python`) and `addpylib`. BitBake
+  derives `BBPATH`/`BBFILES` from the layers and ignores
+  `BBFILE_COLLECTIONS`/`BBFILE_PATTERN`/`BBFILE_PRIORITY`.
+- Other variables set in `conf/layer.conf` are ignored with a warning
+  unless their prefix is in OE-core's `LAYER_PASSTHROUGH_VARS_PREFIXES`
+  (`PREFERRED_PROVIDER` is, `PREFERRED_VERSION` is not). Put global
+  settings in a distro/machine file or a `conf/fragments/` config
+  fragment, and settings for this layer's recipes only in
+  `conf/layervars.conf`.
+- Recipes are picked up from `recipes*/` automatically; don't add new
+  top-level recipe directories with other names.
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
+  `LAYERSERIES_COMPAT` to that release only; don't union values across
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

