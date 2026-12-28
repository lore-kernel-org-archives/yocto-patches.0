Received: from BN1PR04CU002.outbound.protection.outlook.com (BN1PR04CU002.outbound.protection.outlook.com [52.101.56.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22551.1798420796545675217
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:19:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=sp011drc;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.56.47, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EXXQDUpeBvUeCU9UUatpqrcH4UBVbxQ9ai9Qd3TOvZxJ7Q0iahU3GI7iNYnu4kVar0kLmqa8B1e4WPcPChupRyIneYhr7zsrLJ4nDKdnNlRBcF6Yg2S7cWhDm8zclBG58ZwmP6BlnES5NmWGegJ6N8O4IJt6tsWZ0QriZ7EMjwyRkK6YpIS2cxvU3I7tZA+7tBNg8d87ChM6JIFJH+N5VnCxH5jzgWh2J/haLuJS3uSnQYFc2Olp1pfcgzl6CINALYc4vvLRE0XOuXbvMLeuEAG/Ev+fkGPDxGVEvZxo+wUcYKj0Se9o40rSzxyqt/S+BHPufh/kzoIacgXdVtWeiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9249YrU651lLX7cPypkcMSWSr++xJDJt/GgwslFYabY=;
 b=xu0ud6Br6+Jit7yIbxFz8AIwfEaaUSjTHquxojiKWYs05Kg5bP1tggq8ilvIi03CU4GotLb4sY68cfAFjPrCUcBYW79AYgKuXdBg5812+KAES9a5lQQiKQdp6YpxAI7yA0pkEumLzkw4VVeklNOkPFqDOeCm+vglwS/OwrMgQiFNJyB5PdBlc9lVsTU6MLqC9gWuaJzmUG7PRiHW7E7Dq4u3sXAG7ZWEaaZ/+eRikv4zxzV8yhaaeixmG2bSWrVK84vd7hAaUskCfzRs/CsHJO+8zd9sOumRU9DrYJ60JqNwzZCYTyETxJjXPqYwQfxzVDL3lq2dzTcmF9t43cdO4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9249YrU651lLX7cPypkcMSWSr++xJDJt/GgwslFYabY=;
 b=sp011drcFMKX3qlZtl+sPGx5qJlbw4n54T6dKlBrpHvk/hRBwewhWKwpcJ8symfqLz/yRrZSWUEGPvuQXF3sXwtlZMcef4YKjGFYEdX10xEuN+fNVQ/r4HC+xeYH3uQq9D45ou35POIdaSxLFoZ4JdcSvH7mZlXLeNd6TbXKgdk=
Received: from MW4PR04CA0274.namprd04.prod.outlook.com (2603:10b6:303:89::9)
 by CH9PR12MB917979.namprd12.prod.outlook.com (2603:10b6:610:333::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:19:51 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::49) by MW4PR04CA0274.outlook.office365.com
 (2603:10b6:303:89::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:51 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:49 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 17:19:49 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:49 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 2/7] meta-zephyr: Migrate to new layer format
Date: Sun, 27 Dec 2026 18:19:38 -0700
Message-ID: <20261228011943.3231793-3-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|CH9PR12MB917979:EE_
X-MS-Office365-Filtering-Correlation-Id: 346a1641-79b7-45f8-add1-08df6480abf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|261102130727099003|6133799003|12006099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: 6qG+FNdrdlOunocC4jvQ32p8yyvRgUXzSaj/bnNmvFtg3Qukr8dOAdVbbec3D9i6m4xVpS6TDN3JnPZNlc/DOQg3G4aQEMALL8KlyDG0RPqHZI27u9jIL/UqGBUhmSSlC42wwtedDVxKcsOJfWeB9hqe611pztKdRWVg7reYE49rmUamS0i/Q5sI8d884YL82xw/DDtPrhE47Xk9ymq6U2qLUT+AaV6JNK4kGavXEFaMO1/8myGEvjOJdHLbr5Hb14lkX6ynpxvngdesJAYjtk6i8NQ1IcIMcRxaE3QMyf6slq8EtEcQtizLnkFkn9qxxGU5zP8aT4LGL4ASvblxQHhRW6Slay5TIsp3Up2+tQfMUOK2BGh5HfMwCqOxpLJIHejPuf3bEuK3a/JKjyYxmizjfRL9+qD7LsPK2oefmxXqzm6NCOzIA3s0YkzDx+yJB/9Y+SzMiTBkW/Gb8MFtT6LWKsJeQbu1Xe+P0PzTJEGqopblakulk2c1TGpV3f1kuO8fNo0FbTeeT2mqz2Rv0//4+4BD62ikOldSmPqT38UdsryBEWCqKMeo080WMD6AEuCjCdrRXZbZtO3GKLvFZKzTepLVJhfpaNrcPXg1+41pIVboMvyaMihfnIZRyN1Tc5ce0UKaz9wG2UX7tzAK/1ZLd/K74JV4Fp9eY3l5ldvSpexBGQ3Bcxlo3T+3cQeb4UILhXGjEvgL/5PeEBZk/g==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261102130727099003)(6133799003)(12006099003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8flnztQxOHgAjHWRQHBMw9qWycuMtHTaJ249Rk0KW31kpgFE72PGZzLWcv41Tdl8/X2e58hRCclM95Lb9ahzKUC4Pi2mj5LvUzbCfhlxkBjlcvgYju+G9NmNdkQIi3u4E2GDeEnEhbKiLYR1h8sNikhbQYVWCBRsXGTfaOG8vpinAb4wpgyN3A0MJtoGptcKS2c6rku6VbVaVp2NeJxuzMy4b4YYSN7K47/WUEc6jphh7FC2PYcL5jaRlD2aZwVMigy0uON35+lI+bp4zUaEnpIG6JugFpUPcIjldkJnFSDPm3Lg4s0hiTYnrJMb1aofe4lpK3n9UVNXmtaLXCX9VGPeFR6/aJNlMGKkIglvYDvSmjuivvGgiQDSxLnIm+Sgbe5zsp9B+XOFkyWr+63B+owRI0fdk+DepRVM7BIXbxu+O74Bn9XWg8ovIotC+VbA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:51.1908
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 346a1641-79b7-45f8-add1-08df6480abf2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB917979
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5817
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

AI-Generated: GitHub Copilot (Claude Opus 5.5)

Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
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

