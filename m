Received: from PH8PR06CU001.outbound.protection.outlook.com (PH8PR06CU001.outbound.protection.outlook.com [40.107.209.10])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.493.1798517113954491842
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:05:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=F5g4ypMt;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.209.10, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sv+DqnFlGlAkps94Uhc6lN3ivb6EZGZ3IBLJ6kc3iwqbhU7zHem3bYKGXfRt1WgnmnEMiEzaRV/kJJqswuhcpP5t7ifvL3TcTrxsuP4GpRe/ZirnfOjx/FmwMGWmWQZjbuWsHR0/hKL4Gg0fRugxnq7u774cKUBVI7pIogScJ8qWV4BmGHY2EPmnhGl0fkQQcYGKrU32hrFtk4Qjh/cc4+nUgrSD5KfLdrE9LvfELgNCskxkMMYMQA8v3op2VWFriRhh35RrX6J1I8abkNue9ViFNgGZRZw0feIvfgCP800aTjzIJmr52OGXqOqTN9Vs4F3+4q/FI7QSJVTeB8NN1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wX+RqcZhoXwypAmuuFNjNfiz3V6gsp1eZ5BMCwTz4+c=;
 b=fTWuCgwBeo9MG2iYDMiSXTXM6zlq1yl8hFZNw8sHfKlHHX/i4jNjLoMM4gt8BV0bGdeJKrQvQ+xZ0ac+aaXOGr0ogQ9YdQyrqm9GLek3JzrZ7O9OPhYyQcYJVApxm/7I7Pf3eKX49T+fp40cFaUU4VtPa3WcatZxVW7ssjq4zhYHPHc+NUdN9I3VL0w/OmAT75SbE06gM+d+GxZbpgCRyRYmcN9Or64kx4mBJwHAuWaJ4st9YM42Aq8iFLhJ7NTo/2hzy5CWaANyqqUcBwVf104EkK7nxv56VABNJwnN4EMP9gN74aFfwyz26Viws+QrVBwReVDbzBemNjqCbfzvIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wX+RqcZhoXwypAmuuFNjNfiz3V6gsp1eZ5BMCwTz4+c=;
 b=F5g4ypMtTcHfM0WFyGg4gkO0CPTsPvxK+jeq0DTt/kp8tmFpKZpqT+w7zpeTRc0vgVvINhUQhYMqqbHfgXq0dLG7us7t7oyr6WHac10quguK5RrYU1qe7LPpbLlPA/VbeD+GEKU1hzMQb5/0Efze5PEuVsJFVFi7Z6VcbGVitco=
Received: from BL1PR13CA0316.namprd13.prod.outlook.com (2603:10b6:208:2c1::21)
 by SJ2PR12MB8927.namprd12.prod.outlook.com (2603:10b6:a03:547::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:05:09 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:208:2c1:cafe::20) by BL1PR13CA0316.outlook.office365.com
 (2603:10b6:208:2c1::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Tue,
 29 Dec 2026 04:05:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:09 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:08 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 20:05:08 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:05:08 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH v2 1/7] zephyr-kernel: Move default Zephyr version out of layer.conf
Date: Mon, 28 Dec 2026 21:05:02 -0700
Message-ID: <20261229040508.1216745-2-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
References: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|SJ2PR12MB8927:EE_
X-MS-Office365-Filtering-Correlation-Id: 57948239-0c45-4f07-c391-08df6560ee38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|376014|82310400026|23010399003|36860700016|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|20052099010|22082099003|18002099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022115727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: xtwI1SIrcHaVYWWIWX0E0icocmYS9PFHMFbGceYc0+CWrdN0HofQiwJnXHBC5CFyVlfuuG1bu7rpyn+mvDzE5fqv0sZMpg/mzj3NX7a6Nx5D0NWIXfWu0/aleb2YnWyf3xgYtIFmPZSPaucdXpikWHl7cQz5ImrqRTe/2FxytzxNQqI+FrN/uWULJSKQ5GUIRsZz7vQOnNGIm/awjWPtCfjYeR8yADMpobabGb5QmnX3GqVDbDdOoAOtdwC0bwdN8H7LSr5yQnMXXc0LUAQyBOlZR5h8OeDoSrpvb4699i+InV9+izqGs2nm8ecketCitHJu0LF87GciQ8EMiDn+ZUfjQK/3OkYwPmOh8gHq6E+cr6dc7nH3AGBM9GaFQ4uY9HGEWJ1ecdTZqpNrwuB1HcnPhUMfDtqo2L/ImVcZ+/pzUSlnOpbQ4lZmW1FC+zAs78V3NgO3onvhJD7399vsysdxmBAn056fwmn9LOUbkgGMeL3j7sCLkcB88iKbiTQVtPYJztjQd8VMauTcDYm11qO2s66PPWlus3w4ZAbFO+IkkdvS9UsFJpltYTrMRj/IRVjDUCv0qvkTreCWvz5MtKB3JZeQxRw/NIjk1HiFhmVi8po8se9CCyDuC0kgMLBRRUV5pjLjqllhInT1EmKVxAkJVBSMBty3V+p0UC4PRL5A5dUhqt636zU1n+KuPSQlIJI0a6xMUrqdUvcDTdBD5A==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(20052099010)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ubNWT+I6ZaUYS7fLWWUCqGPMThhbDhxWUsrbAnTXC3Xp49gzmk4DqNhQ21TfsFlq2nCVnCoClmq4sKqRzEXEhQrcoXClFNIhu+WByTdVR9uGZeGHCpI01xnFM/kbYyq9x5F8jRF50TircWQGCior4V/v2xsCHBgS1eVHhgnoMsmASJPWQhzO/OtLgUnzJeu+8i9WVBdd3DZbO5kjt9HSDnwJqpeF3WGeymv2qCka2wiF2pXsoW7AH8XyM+5CVHO+U1MgbJc45z6x7wNBQwh8C4sErnTFiiC2d2oXRWdN8aDfJAONx1BaDqrZzoWWVtikmgkl/3HW70YHSPzojwkJrvGdJIIUZ50gCc7ML7nAHFyQKkRO7Mtwy9FFgPAeUpUr1g2Li5Xy0YfpoJigjcilFOE63o7EhpjWQac1nE7rDOv6B33WYXzTxYhKzODcVkLh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:09.7448
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57948239-0c45-4f07-c391-08df6560ee38
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8927
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:05:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5834
Content-Type: text/plain; charset="utf-8"

With the new layer format, bitbake only passes variables whose prefix
is listed in LAYER_PASSTHROUGH_VARS_PREFIXES from layer.conf to the
global configuration, and PREFERRED_VERSION is not one of them. Setting
the default Zephyr and Zephyr SDK versions there now triggers:

WARNING: Variable PREFERRED_VERSION_zephyr-kernel is set by
.../meta-zephyr/meta-zephyr-core but will be ignored. Only variables in
LAYER_PASSTHROUGH_VARS_PREFIXES can be set from a layer.conf file.

Move PREFERRED_VERSION_zephyr-kernel to a new zephyr-kernel-version.inc,
required by zephyr-kernel-src.inc and zephyr-kernel-test-all.bb, ahead
of the version specific include files it selects. This keeps the
default for out-of-tree Zephyr applications in other layers that
inherit zephyr-sample, which conf/layervars.conf would not.

Move PREFERRED_VERSION_zephyr-sdk-native to the zephyr distro
configuration, as it has to be global to pick between the zephyr-sdk
recipes. Without the zephyr distro the newest SDK is used, which is the
same version.

Both use ??= so local.conf, distro, machine or config fragment settings
still take precedence. A .bbappend can not override the Zephyr version,
as it is needed to select the include files while the recipe is parsed.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
Changes in v2:
- Use "<tool>, <model>" format for the AI-Generated tag as per the
  Yocto Project AI contribution policy.

 meta-zephyr-core/conf/distro/zephyr.conf           |  4 ++++
 meta-zephyr-core/conf/layer.conf                   |  3 ---
 .../zephyr-kernel/zephyr-kernel-src.inc            |  1 +
 .../zephyr-kernel/zephyr-kernel-test-all.bb        |  1 +
 .../zephyr-kernel/zephyr-kernel-version.inc        | 14 ++++++++++++++
 5 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc

diff --git a/meta-zephyr-core/conf/distro/zephyr.conf b/meta-zephyr-core/conf/distro/zephyr.conf
index 8921ec5..26c2e89 100644
--- a/meta-zephyr-core/conf/distro/zephyr.conf
+++ b/meta-zephyr-core/conf/distro/zephyr.conf
@@ -6,6 +6,10 @@ TARGET_VENDOR = "-yocto"
 
 TCLIBC ?= "newlib"
 
+# Zephyr SDK version used when ZEPHYR_TOOLCHAIN_VARIANT = "zephyr". It needs
+# to match PREFERRED_VERSION_zephyr-kernel (see zephyr-kernel-version.inc).
+PREFERRED_VERSION_zephyr-sdk-native ??= "1.0.1"
+
 TEST_TARGET = "QemuTargetZephyr"
 TEST_SUITES = "zephyr"
 
diff --git a/meta-zephyr-core/conf/layer.conf b/meta-zephyr-core/conf/layer.conf
index 12de1b4..6a8022d 100644
--- a/meta-zephyr-core/conf/layer.conf
+++ b/meta-zephyr-core/conf/layer.conf
@@ -20,6 +20,3 @@ LAYERSERIES_COMPAT_zephyrcore = "blacksail"
 PYTHON3_NATIVE_SITEPACKAGES_DIR = "${libdir_native}/${PYTHON3_DIR}/site-packages"
 
 addpylib ${LAYERDIR}/lib oeqa
-
-PREFERRED_VERSION_zephyr-kernel ??= "4.4.0"
-PREFERRED_VERSION_zephyr-sdk-native ??= "1.0.1"
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc
index d89610f..65a0498 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc
@@ -10,6 +10,7 @@ inherit cmake
 # find the patch(es) in SRC_URI.
 FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
 
+require recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
 require recipes-kernel/zephyr-kernel/zephyr-kernel-src-${PREFERRED_VERSION_zephyr-kernel}.inc
 
 # The patch to fix the issue of gen_kobject_list.py not being found is required
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
index faaf403..8dadbdc 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
@@ -1,6 +1,7 @@
 LICENSE = "Apache-2.0"
 INHIBIT_DEFAULT_DEPS = "1"
 
+require recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
 require recipes-kernel/zephyr-kernel/zephyr-kernel-test-${PREFERRED_VERSION_zephyr-kernel}.inc
 
 addtask testimage
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
new file mode 100644
index 0000000..0e12dad
--- /dev/null
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
@@ -0,0 +1,14 @@
+# Default Zephyr version built by the zephyr-kernel recipes.
+#
+# This used to be set in conf/layer.conf, but layer.conf can only set
+# variables listed in LAYER_PASSTHROUGH_VARS_PREFIXES, which does not include
+# PREFERRED_VERSION. It is kept here, rather than in conf/layervars.conf, so
+# that out-of-tree Zephyr applications in other layers (which inherit
+# zephyr-sample) get the same default.
+#
+# Override it from local.conf, a distro/machine configuration or a config
+# fragment, e.g.:
+#   PREFERRED_VERSION_zephyr-kernel = "3.7.0"
+# A .bbappend can not override it, as it selects which version specific
+# include files are required while the recipe is parsed.
+PREFERRED_VERSION_zephyr-kernel ??= "4.4.0"
-- 
2.34.1

