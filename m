Received: from SN4PR0501CU005.outbound.protection.outlook.com (SN4PR0501CU005.outbound.protection.outlook.com [40.93.194.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.494.1798517116664848193
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:05:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=K89hgM3k;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.93.194.48, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FGgBOhD0Wennda6aQaPfLA41DKu4WvXKQTDDB/8BO+aLiCRRmDCh3W38DTPKmZUNkx7MKNq1rMKqc3NU+PeC14BxfPNvRSgoOVp9KrRZYv3gClRIgG8J5xfnKp/+Gj/HDMlbZWUVjpUBCkRARH1dWxW205YDCQYI8MlkQCeaMW0SpjRwKn/DfQRUeDE5cv1rdavAVczBe6FyzoY7fF48rfKDykKcXR6TYDtbAYCnMxK9fJ/qJSsx9Adr2ZXaemB6pMf1ipl2zzUdCsZrbz11lB4aSNDoq4rUmnM8aZUSDOHizR9wd386TyE0dJokYL3klzjjN19rYxcqF80sFm7/Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4mxK0S/bix9GmafPzzSN4PWjtTMmyCdumLswpQE6B50=;
 b=Qk5clSLA0M76FbK0LsFKzgBQxyLVzFjxRdRzLk5X7WqIuCS9hLQHW9ZP5Kvt6h3pipHtGPh9KnzmaAzc65OFJ6fgMHe6RRHaBKHyeGmvT8Jd+1mYtX8hzW7jG+kiK2zsjJO0AYia14n7jIWY6G4vo9dY+EYPagId36gpAJA9YZnPWL13rCh8+LLarZKYvSx1slYQLP76nlP4oiO/qMxnqOauWMkmXRjZU8xH7X6Ev9kkkqCGyGi+MsKQfJCHmi7kdWnyExUbdlViSkBrEHR8mh06DHPKntbRSUPgRETZNjWO14nwOD1R2dYn64JSOCVZ89HKwppa8WnNOSPGW77fdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4mxK0S/bix9GmafPzzSN4PWjtTMmyCdumLswpQE6B50=;
 b=K89hgM3kVLCdBqKDn3T006Y83mixyfakeq4vM28ET7+7Ae7H2UagY9rHs2J0rGe+1j+bUFyqk6osV0vjc54JpUCBStIIYJQ/md2PwKIf4b3aktYCIuNIleBYT5Ub6WDLTMyj0RIrlAUjB4waLxAKSxq6IYfKtQ8DZMxunKmjo3I=
Received: from BL1PR13CA0315.namprd13.prod.outlook.com (2603:10b6:208:2c1::20)
 by LV3PR12MB9331.namprd12.prod.outlook.com (2603:10b6:408:219::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:05:10 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:208:2c1:cafe::23) by BL1PR13CA0315.outlook.office365.com
 (2603:10b6:208:2c1::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.4 via Frontend Transport; Tue, 29
 Dec 2026 04:05:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:10 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:09 -0600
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
Subject: [meta-zephyr][master][PATCH v2 2/7] meta-zephyr: Migrate to new layer format
Date: Mon, 28 Dec 2026 21:05:03 -0700
Message-ID: <20261229040508.1216745-3-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
References: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|LV3PR12MB9331:EE_
X-MS-Office365-Filtering-Correlation-Id: fc639608-e093-4462-76c3-08df6560ee93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|261223233116899003|376014|82310400026|20052099010|18002099003|22082099003|261102123227099003|10067099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022115727099003|261021123027099003|261021121427099003|261102130727099003|261022105027099003|261009223027099003|6133799003|12006099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: taIzE1Q1i6KtszHoi4F5SvfU4Fkr3+IYfcAlhX1nPfPpNoYF4T7WZRw2HA66bmALycI6cmaoLZU1+oeBDZq3AEB3z/bUcV7nHT6n95KpjNw5petboU0cM5p+tXq28NXBMVC/Not3novu9i3KoqMgyBrckfzk0g5fuxA13RMevywu2SsphVKtXOFhS2CDR8ewHAcaiGtpUZdDxkTS9HmdZ8S67BmXzJUFDRHN2VpAANI9xCWJKK93pTzXbYN7DqHtJjL7dTmftdOx1EvTttDHqlpyDjdnI8dRYtRTD+EEaxkgazpD55h37hdTsMGMWsJy+FDS+oMdWhgrNo1l6+jm1RB9Bp8jELUhoOhv9Uw//TEFMbtEUDyn4tg6m/hMTGcbRT9O2w403nb93f+rtFXG4X4r2M8cgtR4akeALvYurHlpEmvuzzNPcKjswnZLHyB5zpBi+O2lCQz6Kb8eddwETt2Xbu0yR8wTEAsLzsNDNm//LZLAIkfNsD4lMfZSi2FX5IVeY0pSqlwyhMo8SzcACJLeyzJ/gg7Ay3J2ZE0ZSX5970Ckqzf6OV6j0SWmiFqvFsqAMKnw8U+ZwtZPlhvuMD5UEJ6Vp2w7iUBMu8DWHH1NWGaYM+MMt3soINsYue0bMc7BAPbXkpAfAYK4YO+PfJ+w3TNTEYzm5w5nUWZTPe+WoVS1XXVD4BTia75AI+pUhZLYJM3gVtLvvH6vCHmlvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(261223233116899003)(376014)(82310400026)(20052099010)(18002099003)(22082099003)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102130727099003)(261022105027099003)(261009223027099003)(6133799003)(12006099003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zFS/2xGDRok3UZl6eVmypIBmIXegsQcvLK8/6TeEy9KNWFRGDDidauqKGSavZoh56UhsG7j7yTXaLpcs+BaGmo+KXKdn6jPLJnrSq75ht9UJcsbxC1SbvwJFzM0yY2uzxAa+fV+gZvOOV7A7ufbIpUPQSfUe4L9gGW/IilVbjnRu6epYWByE5gzqLt4hD6MHR8N89m5ypbhm9aGF7TJ/EcGZ2NQuCp8lGDU4eJN2PEoQA34JTfQ+MtwWSWx/rrm+hwI5WCxXZfjwC7/uWckajyS4hcmkLl8WB6RPhmzWhGLGP1uQQwclGP7MMRk0m+aacCOxCIeJ5gueJLV3yijNBgExlZ3Agd1S908pjqlCpmeCFj/+tM3zN44iRyystfsxhh1DNj4zf39qqWLr2zVC+3sAPAAzzaiQLCELHqVDkcC7nJI2xSkDuLLVbHesgEVI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:10.3346
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc639608-e093-4462-76c3-08df6560ee93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9331
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:05:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5835
Content-Type: text/plain; charset="utf-8"

Bitbake no longer uses collections, priorities, BBPATH, BBFILES or
BBFILES_DYNAMIC from layer.conf. Layers now set LAYERNAME, and
BBPATH/BBFILES are derived from LAYERDEPENDS, with recipes picked up
from the recipes* directories of each layer. Follow the oe-core,
meta-openembedded and meta-virtualization migration.

Rename the layers after their directories, "zephyrcore" ->
"meta-zephyr-core" and "zephyrbsp" -> "meta-zephyr-bsp", and depend on
the new oe-core and meta-openembedded layer names, "core" -> "oe-core"
and "meta-python" -> "meta-oe-python".

Update LAYERSERIES_COMPAT to garburn.

Only a few variable prefixes now pass from layer.conf to the global
configuration, others trigger a warning. Drop
PYTHON3_NATIVE_SITEPACKAGES_DIR, which is not used anywhere in
meta-zephyr or oe-core.

Bitbake also reads variables and flags which hold a boolean with
getBool()/getBoolFlag(), which only accept a bare True or False and
raise an error for any other value, including "1". OE-core has
converted its own assignments accordingly, e.g.
do_clean[nostamp] = True. Convert the task flags (nostamp, noexec,
unexport) and the boolean variables (INHIBIT_DEFAULT_DEPS,
INHIBIT_PACKAGE_DEBUG_SPLIT, INHIBIT_PACKAGE_STRIP,
INHIBIT_SYSROOT_STRIP, IMAGE_NO_MANIFEST and TESTIMAGE_AUTO in the CI
configuration) set by meta-zephyr from "1" to True.

Both changes are done in one commit to keep the layer bisectable: any
bitbake with the new layer format also requires the boolean values,
and the bare True/False values are not accepted by a bitbake which
still uses the old layer format.

Fixes:

ERROR: Layer is not compatible with the core layer which only
supports these series: garburn (layer is compatible with blacksail)

ERROR: Exception during parse: Traceback (most recent call last):
  File ".../bitbake/lib/bb/cooker.py", line 2161, in parse_next
    raise result
bb.data_smart.BoolValueError: Variable do_menuconfig[nostamp] should
hold a boolean value and must be set to True or False, it is set to '1'

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
Changes in v2:
- Use "<tool>, <model>" format for the AI-Generated tag as per the
  Yocto Project AI contribution policy.

 ci/testimage.yml                              |  2 +-
 meta-zephyr-bsp/conf/layer.conf               | 19 ++++-------------
 .../classes-recipe/zephyr.bbclass             |  2 +-
 .../classes/zephyr-flash-bossac.bbclass       |  2 +-
 .../classes/zephyr-flash-dfu.bbclass          |  2 +-
 .../classes/zephyr-flash-pyocd.bbclass        |  2 +-
 meta-zephyr-core/conf/layer.conf              | 21 ++++---------------
 .../zephyr-sdk/zephyr-sdk.inc                 |  8 +++----
 .../zephyr-kernel/zephyr-kernel-common.inc    |  2 +-
 .../zephyr-kernel/zephyr-kernel-src.bb        |  8 +++----
 .../zephyr-kernel/zephyr-kernel-test-all.bb   |  2 +-
 .../zephyr-kernel/zephyr-toolchain-zephyr.inc |  8 +++----
 12 files changed, 27 insertions(+), 51 deletions(-)

diff --git a/ci/testimage.yml b/ci/testimage.yml
index 83e17a7..3f219ab 100644
--- a/ci/testimage.yml
+++ b/ci/testimage.yml
@@ -6,4 +6,4 @@ local_conf_header:
     IMAGE_CLASSES += "testimage"
     TEST_TARGET = "QemuTargetZephyr"
     TEST_SUITES = "zephyr"
-    TESTIMAGE_AUTO = "1"
+    TESTIMAGE_AUTO = True
diff --git a/meta-zephyr-bsp/conf/layer.conf b/meta-zephyr-bsp/conf/layer.conf
index 7a23a35..e169dd2 100644
--- a/meta-zephyr-bsp/conf/layer.conf
+++ b/meta-zephyr-bsp/conf/layer.conf
@@ -1,18 +1,7 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
-
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-	${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "zephyrbsp"
-BBFILE_PATTERN_zephyrbsp = "^${LAYERDIR}/"
-BBFILE_PRIORITY_zephyrbsp = "6"
+LAYERNAME = "meta-zephyr-bsp"
 
 # This should only be incremented on significant changes that will
 # cause compatibility issues with other layers
-LAYERVERSION_zephyrbsp = "1"
-
-LAYERDEPENDS_zephyrbsp = "zephyrcore core meta-python"
-
-LAYERSERIES_COMPAT_zephyrbsp = "blacksail"
+LAYERVERSION = "1"
+LAYERSERIES_COMPAT = "garburn"
+LAYERDEPENDS = "oe-core meta-oe-python meta-zephyr-core"
diff --git a/meta-zephyr-core/classes-recipe/zephyr.bbclass b/meta-zephyr-core/classes-recipe/zephyr.bbclass
index f0e8d72..6df8808 100644
--- a/meta-zephyr-core/classes-recipe/zephyr.bbclass
+++ b/meta-zephyr-core/classes-recipe/zephyr.bbclass
@@ -61,7 +61,7 @@ python do_menuconfig() {
         bb.build.write_taint('do_compile', d)
 }
 do_menuconfig[depends] += "ncurses-native:do_populate_sysroot"
-do_menuconfig[nostamp] = "1"
+do_menuconfig[nostamp] = True
 do_menuconfig[dirs] = "${KCONFIG_CONFIG_ROOTDIR}"
 addtask menuconfig after do_configure
 
diff --git a/meta-zephyr-core/classes/zephyr-flash-bossac.bbclass b/meta-zephyr-core/classes/zephyr-flash-bossac.bbclass
index 51f2dd3..6695737 100644
--- a/meta-zephyr-core/classes/zephyr-flash-bossac.bbclass
+++ b/meta-zephyr-core/classes/zephyr-flash-bossac.bbclass
@@ -46,4 +46,4 @@ python do_flash_usb() {
 
 addtask do_flash_usb after do_deploy
 
-do_flash_usb[nostamp] = "1"
+do_flash_usb[nostamp] = True
diff --git a/meta-zephyr-core/classes/zephyr-flash-dfu.bbclass b/meta-zephyr-core/classes/zephyr-flash-dfu.bbclass
index b4f3d49..0ecf4c8 100644
--- a/meta-zephyr-core/classes/zephyr-flash-dfu.bbclass
+++ b/meta-zephyr-core/classes/zephyr-flash-dfu.bbclass
@@ -61,5 +61,5 @@ python do_flash_usb() {
 
 addtask do_flash_usb after do_deploy
 
-do_flash_usb[nostamp] = "1"
+do_flash_usb[nostamp] = True
 do_flash_usb[vardepsexclude] = "BB_ORIGENV"
diff --git a/meta-zephyr-core/classes/zephyr-flash-pyocd.bbclass b/meta-zephyr-core/classes/zephyr-flash-pyocd.bbclass
index 6517945..9186fd7 100644
--- a/meta-zephyr-core/classes/zephyr-flash-pyocd.bbclass
+++ b/meta-zephyr-core/classes/zephyr-flash-pyocd.bbclass
@@ -60,5 +60,5 @@ python do_flash_usb() {
 
 addtask do_flash_usb after do_deploy
 
-do_flash_usb[nostamp] = "1"
+do_flash_usb[nostamp] = True
 do_flash_usb[vardepsexclude] = "BB_ORIGENV"
diff --git a/meta-zephyr-core/conf/layer.conf b/meta-zephyr-core/conf/layer.conf
index 6a8022d..f31bfab 100644
--- a/meta-zephyr-core/conf/layer.conf
+++ b/meta-zephyr-core/conf/layer.conf
@@ -1,22 +1,9 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
-
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-	${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "zephyrcore"
-BBFILE_PATTERN_zephyrcore = "^${LAYERDIR}/"
-BBFILE_PRIORITY_zephyrcore = "6"
+LAYERNAME = "meta-zephyr-core"
 
 # This should only be incremented on significant changes that will
 # cause compatibility issues with other layers
-LAYERVERSION_zephyrcore = "1"
-
-LAYERDEPENDS_zephyrcore = "core meta-python"
-
-LAYERSERIES_COMPAT_zephyrcore = "blacksail"
-
-PYTHON3_NATIVE_SITEPACKAGES_DIR = "${libdir_native}/${PYTHON3_DIR}/site-packages"
+LAYERVERSION = "1"
+LAYERSERIES_COMPAT = "garburn"
+LAYERDEPENDS = "oe-core meta-oe-python"
 
 addpylib ${LAYERDIR}/lib oeqa
diff --git a/meta-zephyr-core/recipes-devtools/zephyr-sdk/zephyr-sdk.inc b/meta-zephyr-core/recipes-devtools/zephyr-sdk/zephyr-sdk.inc
index 4ef45ee..d90e0c2 100644
--- a/meta-zephyr-core/recipes-devtools/zephyr-sdk/zephyr-sdk.inc
+++ b/meta-zephyr-core/recipes-devtools/zephyr-sdk/zephyr-sdk.inc
@@ -6,7 +6,7 @@ COMPATIBLE_HOST = "(x86_64|aarch64).*-linux"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 # CMake is required by the setup script
 DEPENDS += "cmake"
 
@@ -17,8 +17,8 @@ SRC_URI = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${PV}
 SRC_URI[x86_64.sha256sum] = "9b4b96f8df594801a84fce1aa112a84cdfcd430efc2a74229907b6421fb859a8"
 SRC_URI[aarch64.sha256sum] = "a8c1731ad602553304e539a7ade9cdb34caabc1850d581585cbba0372a7493b2"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 ZEPHYR_SDK_DIR = "${prefix}/zephyr-sdk"
 
@@ -31,5 +31,5 @@ do_install() {
 }
 
 SYSROOT_DIRS += "${ZEPHYR_SDK_DIR}"
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 BBCLASSEXTEND = "native"
\ No newline at end of file
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc
index eb8f224..54583e9 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc
@@ -5,7 +5,7 @@ inherit ${ZEPHYR_INHERIT_CLASSES}
 
 # There shouldn't be a manifest for zephyr kernels since there is no root
 # filesystem.
-IMAGE_NO_MANIFEST = "1"
+IMAGE_NO_MANIFEST = True
 
 ZEPHYR_TOOLCHAIN_VARIANT ?= "cross-compile"
 require recipes-kernel/zephyr-kernel/zephyr-toolchain-${ZEPHYR_TOOLCHAIN_VARIANT}.inc
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
index 92d277d..acd3482 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
@@ -2,11 +2,11 @@ include zephyr-kernel-src.inc
 
 ZEPHYR_TEST_SRCDIR = "tests/legacy/kernel/"
 
-IMAGE_NO_MANIFEST = "1"
-INHIBIT_DEFAULT_DEPS = "1"
+IMAGE_NO_MANIFEST = True
+INHIBIT_DEFAULT_DEPS = True
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install () {
     kerneldir=${D}/usr/src/zephyr
     install -d $kerneldir
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
index 8dadbdc..c4f039e 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
@@ -1,5 +1,5 @@
 LICENSE = "Apache-2.0"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 require recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
 require recipes-kernel/zephyr-kernel/zephyr-kernel-test-${PREFERRED_VERSION_zephyr-kernel}.inc
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-toolchain-zephyr.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-toolchain-zephyr.inc
index 8fa3e09..f597c64 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-toolchain-zephyr.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-toolchain-zephyr.inc
@@ -1,7 +1,7 @@
 # Additional definitions to use the Zephyr SDK
 
 # Configure usage of the Zephyr SDK
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS += "zephyr-sdk-native"
 export ZEPHYR_SDK_INSTALL_DIR = "${STAGING_DIR_NATIVE}${prefix}/zephyr-sdk"
 OE_TERMINAL_EXPORTS += "ZEPHYR_SDK_INSTALL_DIR"
@@ -15,8 +15,8 @@ ZEPHYR_USER_CACHE_DIR = "${B}/.cache"
 EXTRA_OECMAKE:append = " -DUSER_CACHE_DIR=${ZEPHYR_USER_CACHE_DIR}"
 
 # Inhibit packaging steps that require the Yocto toolchain
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
+INHIBIT_PACKAGE_STRIP = True
 
 # INHIBIT_DEFAULT_DEPS means no Yocto cross toolchain is built for this recipe,
 # so the exported CC/LD/AR/... point at binaries which do not exist. Zephyr
@@ -28,7 +28,7 @@ ZEPHYR_UNEXPORT_TOOLS = "AR AS CC CPP CXX LD NM OBJCOPY OBJDUMP RANLIB STRIP"
 
 python () {
     for tool in d.getVar("ZEPHYR_UNEXPORT_TOOLS").split():
-        d.setVarFlag(tool, "unexport", "1")
+        d.setVarFlag(tool, "unexport", True)
 }
 
 # Set Zephyr work directory to describe toolchain accurately
-- 
2.34.1

