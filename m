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
Subject: [meta-zephyr][master][PATCH 4/4] zephyr-kernel: Drop unused IMAGE_NO_MANIFEST
Date: Mon, 28 Dec 2026 13:34:28 +0800
Message-ID: <20261228053429.2320163-5-vince_chang@aspeedtech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
References: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: vince_chang@aspeedtech.com
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 05:34:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5827
Content-Type: text/plain; charset="utf-8"

oe-core no longer uses this variable since commit dfbaae97f7
("oeqa/oetest.py: Remove").

AI-Generated: Claude Code, Claude Opus 5.6
Signed-off-by: Vince Chang <vince_chang@aspeedtech.com>
---
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc     | 4 ----
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb         | 1 -
 2 files changed, 5 deletions(-)

diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc
index eb8f224..b0c9939 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc
@@ -3,10 +3,6 @@
 ZEPHYR_INHERIT_CLASSES += "zephyr cmake"
 inherit ${ZEPHYR_INHERIT_CLASSES}
 
-# There shouldn't be a manifest for zephyr kernels since there is no root
-# filesystem.
-IMAGE_NO_MANIFEST = "1"
-
 ZEPHYR_TOOLCHAIN_VARIANT ?= "cross-compile"
 require recipes-kernel/zephyr-kernel/zephyr-toolchain-${ZEPHYR_TOOLCHAIN_VARIANT}.inc
 
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
index bafa6e3..e02dbe5 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb
@@ -2,7 +2,6 @@ include zephyr-kernel-src.inc
 
 ZEPHYR_TEST_SRCDIR = "tests/legacy/kernel/"
 
-IMAGE_NO_MANIFEST = "1"
 INHIBIT_DEFAULT_DEPS = True
 
 do_configure[noexec] = True
-- 
2.43.0

