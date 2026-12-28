Received: from twmbx01.aspeedtech.com (twmbx01.aspeedtech.com [211.20.114.72])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25035.1798436074675346123
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 21:34:37 -0800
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
Subject: [meta-zephyr][master][PATCH 3/4] layer.conf: Stop setting variables ignored by BitBake
Date: Mon, 28 Dec 2026 13:34:27 +0800
Message-ID: <20261228053429.2320163-4-vince_chang@aspeedtech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
References: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: vince_chang@aspeedtech.com
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 05:34:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5826
Content-Type: text/plain; charset="utf-8"

BitBake now ignores layer.conf variables that do not match
LAYER_PASSTHROUGH_VARS_PREFIXES. As a result,
PREFERRED_VERSION_zephyr-kernel is unset and the zephyr-kernel recipes
fail to find their versioned include files.

Set the default in zephyr-kernel-version.inc instead, and require that
file where the variable is used. This also works for recipes in other
layers that include zephyr-kernel-src.inc.

Drop PREFERRED_VERSION_zephyr-sdk-native, as 1.0.1 is the highest
version and is selected by default. Drop
PYTHON3_NATIVE_SITEPACKAGES_DIR, as nothing uses it.

AI-Generated: Claude Code, Claude Opus 5.6
Signed-off-by: Vince Chang <vince_chang@aspeedtech.com>
---
 meta-zephyr-core/conf/layer.conf                             | 5 -----
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc       | 1 +
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb   | 1 +
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc   | 3 +++
 4 files changed, 5 insertions(+), 5 deletions(-)
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc

diff --git a/meta-zephyr-core/conf/layer.conf b/meta-zephyr-core/conf/layer.conf
index 67ad155..54998d8 100644
--- a/meta-zephyr-core/conf/layer.conf
+++ b/meta-zephyr-core/conf/layer.conf
@@ -8,9 +8,4 @@ LAYERDEPENDS = "oe-core meta-oe-python"
 
 LAYERSERIES_COMPAT = "garburn"
 
-PYTHON3_NATIVE_SITEPACKAGES_DIR = "${libdir_native}/${PYTHON3_DIR}/site-packages"
-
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
index 21f5dbd..c4f039e 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb
@@ -1,6 +1,7 @@
 LICENSE = "Apache-2.0"
 INHIBIT_DEFAULT_DEPS = True
 
+require recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
 require recipes-kernel/zephyr-kernel/zephyr-kernel-test-${PREFERRED_VERSION_zephyr-kernel}.inc
 
 addtask testimage
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
new file mode 100644
index 0000000..b3bf43e
--- /dev/null
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
@@ -0,0 +1,3 @@
+# Default Zephyr version. This cannot be set in layer.conf, and recipes in
+# other layers also need it, so include this file before using the variable.
+PREFERRED_VERSION_zephyr-kernel ??= "4.4.0"
-- 
2.43.0

