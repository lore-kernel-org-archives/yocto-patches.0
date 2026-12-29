Received: from DM5PR21CU001.outbound.protection.outlook.com (DM5PR21CU001.outbound.protection.outlook.com [52.101.62.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.957.1798520347372200180
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:59:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=Ir2WKEn9;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.62.45, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sV68w62MQVs3nliVrUB9PWwjqhqWfl0qVICbcNmWaO6WkM7oyswZp2NrrqiFmQnYqKF2AWU6yNE6OmF8Q/kEbuiBIHfFNEIUXddQgnlr9XkfsCy54T31mUU0WH33tzud4hCS17ThIDbNZRDWmL5wqZQ39V6duMdpLNQ8gYBEoeNpMso4KwZvBdG1S49BE5qc3zE67jakAgDW0GcajeXrCGTggMQtODdPkORd/4b2UGJxNlJpf4zC8bR25h3zYfLsZBS850PFWklcieoCNSuGrHjZbhrMfIgIJz6ksvCLQ48IYp1gbUr5S5E0BdLXVF9jsHWks77ayxDMcTB2MRSPDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YUeLekuAuu5MDZTHZE3R5bYIImLMwkZqqakmO9fNeow=;
 b=DGLHaWQmZo71oMgYBvRb/02RODYsky7Spj3YhVnh0mmr8pcyfpf0Ug+r0bKOynZCz+aY/lGpeeED5dCtb21s1hrRIkmYRhPrTBJG7mnduan8ouKwy5p/Zj+u9aDubFqLyfcSLBr6CHlY3vuHSngLTd+PjxpYtEKlDQgiylFFpkN9Wlveir6AETuJmJhGoFZloEJplUSV1/YZAjYtjNf/BwsF+kDdisOocNdakEPMv4Ayq5OXtSv2rPnk3T1hl+nLP/mj4B3iGy3JxjcTbJW2GsOTFDI+vUnxHxDSqCuIelbbLsFUsC4ZlGy5vDVPm6wvNWcYbBHIa2sEkKmgGSy7Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YUeLekuAuu5MDZTHZE3R5bYIImLMwkZqqakmO9fNeow=;
 b=Ir2WKEn9tr0ldDuIFAyUfQve9hiXxeEs1BOhbNJljjDGoHVZGlcX7liTnqWUCOyZZaM3I1IpeazXUlWp7iYZuiajEP3WsTeceTiHM5GGphg8y7wBSzQzY3H2hASfp3mRY4eKc9wiZCJhZvyJ8+PaAFjFBwEdb0P0dDhpmtcFEXM=
Received: from SJ0PR03CA0262.namprd03.prod.outlook.com (2603:10b6:a03:3a0::27)
 by IA0PR12MB7601.namprd12.prod.outlook.com (2603:10b6:208:43b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:59:03 +0000
Received: from BY1PEPF000264B6.namprd02.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::47) by SJ0PR03CA0262.outlook.office365.com
 (2603:10b6:a03:3a0::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Tue,
 29 Dec 2026 04:59:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF000264B6.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:59:03 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:59:01 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:59:01 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][wrynose][PATCH 4/4] meta-zephyr: Add AGENTS.md file
Date: Mon, 28 Dec 2026 21:58:59 -0700
Message-ID: <20261229045859.2152617-5-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
References: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B6:EE_|IA0PR12MB7601:EE_
X-MS-Office365-Filtering-Correlation-Id: 24623993-f50c-455d-df82-08df656875ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|261102123227099003|261022115727099003|261009223027099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: bJW/4c/hDaDbl4D1NcfbDjoXDN2LwGq+X6Czz17Aswn4GkfI4tombtRjYGwP2HIy+CmTjt4Wp6DPaBzJ/WdZzpNgIcTcwwEsppPrS5KXfR1sz4E8CcWCLlZ2koaaCwfDgvVYwv52rqI4K6gLdnRJMIy8nwZHkluX2UFQxwTA9Y4kPuqtO5qQoGwyFVt6CIAsdnSsZl5fGI7ZrLHwBOgvmhRwvLQwtCko5EOnRClCiWWbz1lKK0xr6nm5PGZaUFb0ftibnRMXcEpLHt2OUocb3onbxkZhqkYLHCTXi+bYPr+wEFXtJKZrvuHxTx2tMEmEap28HQ6GwPse+kKC4aN07aMMnOrzgPjR5bB8CCB0N4q9zllFC9Sl7/k/S1nj/yOK3ixI1x+vIrks+AJEKfzGiVrxSlgECKK8E55sK3vguyqT7eopXBv499FSmv3pwnccH+zQDehZZvRp2H28LPguTbyHcwWPZEPV2TvXnO+LHblHP5b1G6Efq6FtnnzgxAwiQnWuTPJIxsMe/Q1N62Yv/ubLSMkA6ntAJ3tUbWjCT4tDwzxsjGZinZpfmzwfB9B/A9VJJiYJoaFRqABSS/yCHkfidDZgf7KaJ8zUwgZNR/+5qylN1SN571ogwvGGFzdZsxI0BL+qsl20verDsMVBGA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261102123227099003)(261022115727099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QXnK+a+vUrz8FeKNsm5SK4rhhtduANz7wOFoQZqKThIwSK7Kiv5yvsCla88PtMy0xYHahrUPyYZKYLHGwDQDopbiOOKGM0bU+tSF8jymyIGU1CYz6n1MDefL9uCvfgz9IJ1elBJwNMuxBXRtY3UospuCmM0BicfjLby/ipk9fnm/uag0ZLueFMAdn720nI0VbCTAFJex6P+LLkYtBdiIU47FktjMx0rxr8Jc4bfW9zmiDBTXU6wCfHPv4ox/sJk/TA/oohVr/G70+EDG+jfUs5asxP9ayeaoLE+pzrIjr9wyihbifJRB5C3LFSI47DhaWgaYrgB0UAPtBkmWc2nBW9nAnTIdqzALNNZ/+pAeYv8J6QayK2CC9zmisc8AHDroMVOWC/itZaYE3PRO1eknL+Qy8AH8jQFEVYyE5pyGkMGn4kiJMk4QorGxDC+wAKpK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:59:03.3864
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24623993-f50c-455d-df82-08df656875ac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7601
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:59:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5849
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

