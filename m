Received: from CH4PR04CU002.outbound.protection.outlook.com (CH4PR04CU002.outbound.protection.outlook.com [40.107.201.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22475.1798420799974958553
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:20:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=3OoEFFur;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.201.49, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yq/CBBrf5fKo0CnAVrzby+TnPD+Glbq4q4Wahzozx4nNFEzInysJcrermL1nRwL1TGN5NbEtNgU5oK5wPFsUH4KsL1LQOBWJy56M8TjNT15Umycp1TTYFrouKHiV0/UBrdXLEFrQzFb4t1oYI88zpWtXzXMtEa2082etU7x8cwrt5t9r/TBJKFA6aSha0bdXTBK7SG7dC2N8UtWjJpniqLNTrrQ8ku6L19DQowy7ekbVhuzvcWpxZbNeBhCrvCcCuav6tk2nxhw1XKyYuv18O3e8FYzNwBx6bfLNg9e+3ZzN5ZPg0zMhpBILPWsT/Dfv4GXjHcxtkA/dT+x7EFWdVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yti8x8ob4Sca7pEMSHoqtXkavCpq6VBaltQBURQKLkI=;
 b=XkYKwX4zD4I8RhPn41e5o1q+CBT5UlOLhU4WWO4jzmjyNSR5+Vy8SByhVq3zioJdl63R2sOnDRA14nhaNVt4c18GfaMP2ArsEM+HjakypDuwqipO0UCGzo3QviBf1vRki7dS8pCjRD/laEPtGOPIvnw/6adYR/VaK/TlCeRUDblsOqtzkA5XYgtbIWLo13cde7r2EJr01GO9Bgsim3GDqr0Q0hU5OaxQpRJP15RguF0tq2NgveMuizH7Kh/rVORDHh5mPvqCdLlOH9ywQybb9UJ8BTX2hyulcoOlugQBvIXHllhtsfSNsIBGD6RaSQJWYCJkX5/M2POfOI2O2Z3ZSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yti8x8ob4Sca7pEMSHoqtXkavCpq6VBaltQBURQKLkI=;
 b=3OoEFFurItfOXakycfktolR1CxC71L3OjjQ4SW6b3ddl/uMJgBOY667kwz5sySiopFt0OG8fWOZxaOJWfJNJ5yURF4EBMO4n4RDs35Cw8zB4pu8DW1kXF1UZ0dsDbX63fEs5uWdUFmbA+Fej5OQqpvRi0y05gRgzh/2llTk8Y84=
Received: from MW4PR04CA0272.namprd04.prod.outlook.com (2603:10b6:303:89::7)
 by DS6PR12MB738673.namprd12.prod.outlook.com (2603:10b6:8:417::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:19:55 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::82) by MW4PR04CA0272.outlook.office365.com
 (2603:10b6:303:89::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:54 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:50 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:50 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 7/7] meta-zephyr: Add AGENTS.md file
Date: Sun, 27 Dec 2026 18:19:43 -0700
Message-ID: <20261228011943.3231793-8-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|DS6PR12MB738673:EE_
X-MS-Office365-Filtering-Correlation-Id: 4503e480-b9d4-4483-b1be-08df6480ae1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|261223233116899003|376014|23010399003|1800799024|36860700016|5023799004|11063799006|56012099006|6133799003|3023799007|13003099007|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261022115727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: df2637U7lBI2Wt3DSExsrOn8phN7K4EQKv9oVbF87F6ThSyXH0FSASNr0AtZa4U8AlzoooajQeJ/dDCrMA9euxhIYVFrbx7CKf6otVSgKpp1mOSwi1fqjorEOeS8s2fDD1NaUp78kqFi7nTG7DuYsQbWTzrqOuXnYq+n53+XtSRX9hVNa3/0+oYjJdJBgX5mo79AbVJwhfq1i60EAk6WW8+XBVwVaGLD9d49JcxWrEsiLAMCG4dte5N2oQWAJggXYzSp0OuE3cpEO5aUlfMCOegZJpIVKZPBekWE2QbF2OolLhCFhbfTSmHsDGXDbK0vNN8C1q8R8NN74eZgOL/0CjFq5PjRm3xSN2l/Z5yCfplDZUop3xU7bbALDaLF4mNGez+X6EHOnPf8rwWKueykDSW0AKxtzwKE4ftZijldPdFMmy+MXQtlT5KXlz2/B4RXuQVazmhR/pi+y9G6etykXjxghW4BRe73ajDLmB+8tXFbssFBEdJGiFtjm01BWCngS/AY8JOe1K9NV+3DsaeLciVF5LQ0DeQjZra72Sx6ZfzIa8qEcV8rhuYNejCg1zpGG0eQyZ+t2XXMgzLiExZKz/5qCkt61jtZlYqb6HMlh9BgbrjSEreyqTHEbT8V6EHfqiwZ5oDRf/6QVfca1OgtGA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(23010399003)(1800799024)(36860700016)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: m/rxDOWvDot58S2c8s0zoUfyh3nyy9FGJViilBL2c/gsmnTErgHwpPDNV/0gcVuTRxfGMv7wCLNh4RTLwDrmHmDDMxYa9rIc9PU4xcRtbHMp1riWboxNv8gEfZgjLkK0yKjuFOM25Qv/UdqWsY7A1Pmu94DK4idf+YfeIj0TnbnW68x5rhYwWv3VgyY5J8Vj0Hs6oXID4ynzVo55VaChx1bT1Kx66Rc7jxfDkR18cciI6K7vKoXP817fEalrViNdjwe8rfVFVjkQU3tLr2ITBeMlb54vGmYpfheiOGFYB0dG+R3zbZlD7Jac4IRMeAJJVPeWOKl6d+JFxqvQbIDWzLERLtqF1Y5UJ/9aYTzeyjdD0P1pR2IvmCmkm/Lfb+m5KEA8MuxuxlXJN44JcNcUh68TEhjQaCHSESLHo1CtecyuvRMWHn8nRsPWoLF/VVIQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:54.8228
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4503e480-b9d4-4483-b1be-08df6480ae1c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB738673
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5821
Content-Type: text/plain; charset="utf-8"

Add guidance for AI agents working in this layer, following the
AGENTS.md files in openembedded-core, bitbake and meta-ros. It covers
the layer layout and layer configuration, Zephyr version and patch
handling, recipe and machine conventions, the branch model, building
and testing, and the mailing list patch workflow including the
AI-generated contribution rules.

AI-Generated: GitHub Copilot (Claude Opus 5.5)

Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 AGENTS.md | 201 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 201 insertions(+)
 create mode 100644 AGENTS.md

diff --git a/AGENTS.md b/AGENTS.md
new file mode 100644
index 0000000..c83287e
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
+  naming the tool used, e.g.:
+
+  ```
+  component: Add the ability to ...
+
+  AI-Generated: Uses GitHub Copilot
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

