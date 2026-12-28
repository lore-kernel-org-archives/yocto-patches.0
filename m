Received: from CY3PR05CU001.outbound.protection.outlook.com (CY3PR05CU001.outbound.protection.outlook.com [40.93.201.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22472.1798420796705213790
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:19:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=hkUMZ8bF;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.93.201.52, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y/l7R3DA+JN4DBc4S0QoXrQ5NvtXPjvTeqhKLq5VNRUJcGnDguYBGnZpUL5z09z2SGB0grxODNfCxkzXpEtmRaruYwrZ38pn+gvXjyl+U4mgcD8fhchmlayjy4SrvcMt/rto83DoxqLRD+NHSmC3qlpZYakXhrSkwWbgD3xaoyf2snMEbG2X1aOhhcYjB2hi4Ffo6RcppgLbju2TS6jDrQgyf+1ESeTczFNapVx08uR/xX0Ippkpo4dHzlaUwSmouOy/FVdmcXCRVwK92k0+xUHmH0b90LPgKa003K0ri7AYupXtq6popYk3xug+z+and3oHQYqzWSSG8F/kAxTC3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tLNsbDpjKrtoxyOmfN6uBDYKBUgFrIgMFER7X+lweds=;
 b=TyqUnY5JYSpw1yWcm/K9aNiThow1AqvM1lbdfyDGO73eEIEFhoc/FKnw5YYhcZ9fN+6pVbuDm/CGqqRMa6OCXj0VlY8GMY5fq4Plgq9XXqE4KURj3zequxAGM93FqoPXMZX0Q+X8QQv/ofsLxPPCtjyL5H5j+mafEgnQqjfEWP6bCjjfAWY45sWpipbNg1qEE+sRpVTAO2z7w8ebTkITx0Pdknm1VEUYZZli4AJyt7thixaySZBje4Rot6XWo822BQfFSuO56bwbgLTclEkEm3BH0nusJPotACqbBHl5HBoNFYQQtFlz3x/RusyJboMNsJPm/vOSqiSWylVZTbH9dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tLNsbDpjKrtoxyOmfN6uBDYKBUgFrIgMFER7X+lweds=;
 b=hkUMZ8bFcR8oIptsvObH8EqlT/cPz1GJ7QB+iju6gfADAB3Vefp7CZlCijCwRy0xbiUOFDCLDV3NWm+a29wLvaD5LDUKmw/1lZfLjFaeEbjdl2hoP1utfE6uxYkyGrrUQ8dB2rY8e4wOVrI609W/WMw8S3AuON7A97zEKnUYt84=
Received: from CH5P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::28)
 by PH8PR12MB7183.namprd12.prod.outlook.com (2603:10b6:510:228::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:19:50 +0000
Received: from CH2PEPF000166C3.namprd04.prod.outlook.com
 (2603:10b6:610:1f2:cafe::32) by CH5P221CA0010.outlook.office365.com
 (2603:10b6:610:1f2::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166C3.mail.protection.outlook.com (10.167.244.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:49 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:48 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 1/7] zephyr-kernel: Move default Zephyr version out of layer.conf
Date: Sun, 27 Dec 2026 18:19:37 -0700
Message-ID: <20261228011943.3231793-2-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C3:EE_|PH8PR12MB7183:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ed4bf56-b88b-4b7e-301a-08df6480aaef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261022075727099003|261022115727099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: gMJUd6tbfYI8Mi7JbmOGmiUm6dBDrPH21HylafOuzXGOyb5vGA42dR7jwRcR7Fv0YRFeYgpIg0U09+fkuhEngf7RW5jQ52P1zbwgJsgp8kiq/lLnP46dGA91Sade7DdgEmKccj14ndRagjcr2b+i8s53P3qHrjF7SrL9eMyb68R3/akxWxNUNimNs/o7qwkNPYyG2LdOYdu8LVGj04blNUsirhxPsNFQtiiNeS1N+PC78Kzj9mpJTyaSOR0tdLZ2lX0SZ0EBhWStCbY+1TMGZM8/ZfsJ7ib/mgraSto4+n3B7j57lw55/L5zOSqjHQkPAofUZ+Eg0XSJijiVJZ/YcXnIYRcLs9uvjiun2Jw7HnM35tKucuepOmmfkQ2mSHANImOR9iXUxSi1CoQOaqzYIjLeRLpyRxGkq4QO/q+dzQ+Cnu2vspECb5QpeQtV6UCZRIYM9SANwMgK/FDqQXViHXy2O6jtcE0Ev8mwhmESZcnKe5duZemtHAiqyGWK2FZpyPw019m8A24HlPe9oNtUE3HXZBYeDowqpqS1fyqJr2txW8PhZax7ywdKXvjzxKcMuo/mQb6u3OqIAU+iKa0kxOOTdVeDb3241VCUZ5xQatKkvSlqmRKIlpIkP3eJdb6DPttdNbgdRA9K52nv5rmYTU85WFf4TXCK7rSHwXHg++sicg0mYxOEhZy/cbruTBphpwF/7ZSe0xZk4DZHAIzfHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022115727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T4zlsWm78bo1LZxSqHD9Pe0beNhef84zgAVZWQAme3bEKG81P6xjH/fYqH4J3KLN7wAgjpEONHPlc2HO7KR8QTOM9MXfLvVPBBXktpaxTAohITxoAZ9CD2F9u90Itb4bKAb3vgIEL02xRRWF1b/xJbSDbAzonVT3ndb7ji97dt2ARpeKP05aMOIrnCDlyYXNBwBy+Q+RphX6GQUtY7POMPb6DpesqyIaJjeQxupXpqPQ58oRCdbNsaoBu6gzXhPM7M5PdSCbUPg47Myz2dFvoqDvxJhczdslURawuc1rrrYNpQgoVg8H7mLzOKLjC1LgemCTZeN7Wdi1ej4RkXjVxuzDgvl3dp2/dsUMQmqeEs/ZJ5Xih3jsdJkOQWagQsHc1wyTz+wuyIZJ3xnviBSAyC56mkKMC34xTRWYBESZxOQJVqI27VI1GYU03ZPcCQMf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:49.5906
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ed4bf56-b88b-4b7e-301a-08df6480aaef
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7183
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5818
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

AI-Generated: GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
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

