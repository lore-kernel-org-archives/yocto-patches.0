Received: from twmbx01.aspeedtech.com (twmbx01.aspeedtech.com [211.20.114.72])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25035.1798436074675346123
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 21:34:35 -0800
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
Subject: [meta-zephyr][master][PATCH 1/4] layer.conf: Update to garburn
Date: Mon, 28 Dec 2026 13:34:25 +0800
Message-ID: <20261228053429.2320163-2-vince_chang@aspeedtech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
References: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: vince_chang@aspeedtech.com
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 05:34:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5824
Content-Type: text/plain; charset="utf-8"

Yocto 6.2 (garburn) uses a new layer.conf format, and BitBake stops
parsing when a layer does not set LAYERNAME:

  ERROR: Layer .../meta-zephyr-core does not set LAYERNAME

Follow the 6.2 migration guide for both layers:

- Set LAYERNAME, and use LAYERVERSION, LAYERDEPENDS and
  LAYERSERIES_COMPAT without the layer name suffix.
- Drop BBPATH, BBFILES and BBFILE_*, which are now set automatically.
- Depend on oe-core and meta-oe-python, the new names of core and
  meta-python.
- Only list garburn in LAYERSERIES_COMPAT, as older releases do not
  support this format.

Name the layers meta-zephyr-core and meta-zephyr-bsp to match their
directories. Layers using the old names, zephyrcore and zephyrbsp, need
to update LAYERDEPENDS and any dynamic-recipes directories.

AI-Generated: Claude Code, Claude Opus 5.6
Signed-off-by: Vince Chang <vince_chang@aspeedtech.com>
---
 meta-zephyr-bsp/conf/layer.conf  | 17 ++++-------------
 meta-zephyr-core/conf/layer.conf | 17 ++++-------------
 2 files changed, 8 insertions(+), 26 deletions(-)

diff --git a/meta-zephyr-bsp/conf/layer.conf b/meta-zephyr-bsp/conf/layer.conf
index 7a23a35..b304526 100644
--- a/meta-zephyr-bsp/conf/layer.conf
+++ b/meta-zephyr-bsp/conf/layer.conf
@@ -1,18 +1,9 @@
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
+LAYERVERSION = "1"
 
-LAYERDEPENDS_zephyrbsp = "zephyrcore core meta-python"
+LAYERDEPENDS = "meta-zephyr-core oe-core meta-oe-python"
 
-LAYERSERIES_COMPAT_zephyrbsp = "blacksail"
+LAYERSERIES_COMPAT = "garburn"
diff --git a/meta-zephyr-core/conf/layer.conf b/meta-zephyr-core/conf/layer.conf
index 12de1b4..67ad155 100644
--- a/meta-zephyr-core/conf/layer.conf
+++ b/meta-zephyr-core/conf/layer.conf
@@ -1,21 +1,12 @@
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
+LAYERVERSION = "1"
 
-LAYERDEPENDS_zephyrcore = "core meta-python"
+LAYERDEPENDS = "oe-core meta-oe-python"
 
-LAYERSERIES_COMPAT_zephyrcore = "blacksail"
+LAYERSERIES_COMPAT = "garburn"
 
 PYTHON3_NATIVE_SITEPACKAGES_DIR = "${libdir_native}/${PYTHON3_DIR}/site-packages"
 
-- 
2.43.0

