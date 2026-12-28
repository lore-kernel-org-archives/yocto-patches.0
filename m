Received: from twmbx01.aspeedtech.com (twmbx01.aspeedtech.com [211.20.114.72])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25035.1798436074675346123
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 21:34:36 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: aspeedtech.com, ip: 211.20.114.72, mailfrom: vince_chang@aspeedtech.com)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 13:34:30 +0800
Received: from aspeed-fw02.aspeed.com (192.168.10.10) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 13:34:30 +0800
From: Vince Chang <vince_chang@aspeedtech.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>, <sandeep.gundlupet-raju@amd.com>,
	<jamin_lin@aspeedtech.com>, <troy_lee@aspeedtech.com>
Subject: [meta-zephyr][master][PATCH 2/4] meta-zephyr: Use booleans for boolean variables and flags
Date: Mon, 28 Dec 2026 13:34:26 +0800
Message-ID: <20261228053429.2320163-3-vince_chang@aspeedtech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
References: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: vince_chang@aspeedtech.com
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 05:34:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5825
Content-Type: text/plain; charset="utf-8"

BitBake now requires True or False for boolean variables and flags, and
fails to parse recipes that use "1":

  Variable OBJCOPY[unexport] should hold a boolean value and must be
  set to True or False, it is set to '1'

Convert the noexec, nostamp and unexport flags, the INHIBIT_* variables,
and TESTIMAGE_AUTO in the CI configuration.

With this change, scripts/contrib/convert-boolean-variables in oe-core
no longer reports anything for this repository.

AI-Generated: Claude Code, Claude Opus 5.6
Signed-off-by: Vince Chang <vince_chang@aspeedtech.com>
---
 ci/testimage.yml                                          | 2 +-
 meta-zephyr-core/classes-recipe/zephyr.bbclass            | 2 +-
 meta-zephyr-core/classes/zephyr-flash-bossac.bbclass      | 2 +-
 meta-zephyr-core/classes/zephyr-flash-dfu.bbclass         | 2 +-
 meta-zephyr-core/classes/zephyr-flash-pyocd.bbclass       | 2 +-
 .../recipes-devtools/zephyr-sdk/zephyr-sdk.inc            | 8 ++++----
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb     | 6 +++---
 .../zephyr-kernel/zephyr-kernel-test-all.bb               | 2 +-
 .../zephyr-kernel/zephyr-toolchain-zephyr.inc             | 8 ++++----
 9 files changed, 17 insertions(+), 17 deletions(-)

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
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
index 92d277d..bafa6e3 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
@@ -3,10 +3,10 @@ include zephyr-kernel-src.inc
 ZEPHYR_TEST_SRCDIR = "tests/legacy/kernel/"
 
 IMAGE_NO_MANIFEST = "1"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install () {
     kerneldir=${D}/usr/src/zephyr
     install -d $kerneldir
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
index faaf403..21f5dbd 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
@@ -1,5 +1,5 @@
 LICENSE = "Apache-2.0"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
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
2.43.0

