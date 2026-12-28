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
Subject: [meta-zephyr][master][PATCH 0/4] Support Yocto 6.2 (garburn)
Date: Mon, 28 Dec 2026 13:34:24 +0800
Message-ID: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: vince_chang@aspeedtech.com
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 05:34:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5823
Content-Type: text/plain; charset="utf-8"

meta-zephyr master no longer parses with the BitBake and oe-core used
for Yocto 6.2 (garburn). This series updates both layers:

- Patch 1 moves layer.conf to the new format. It also renames the layers
  to meta-zephyr-core and meta-zephyr-bsp, to match their directories.
- Patch 2 uses True instead of "1" for boolean variables and flags.
- Patch 3 moves the default zephyr-kernel version out of layer.conf,
  where it is now ignored.
- Patch 4 drops a variable that oe-core no longer uses.

Tested on qemu-x86 and qemu-cortex-m3 with the default and the Zephyr
toolchain. All images build and testimage passes, except for the "cache"
test on qemu-x86: the CPU model in qemu-x86.conf lacks clflush. This
series does not change that file.

The changes, commit messages and this cover letter were generated with
Claude Code (Claude Opus 5.6).

Vince Chang (4):
  layer.conf: Update to garburn
  meta-zephyr: Use booleans for boolean variables and flags
  layer.conf: Stop setting variables ignored by BitBake
  zephyr-kernel: Drop unused IMAGE_NO_MANIFEST

 ci/testimage.yml                              |  2 +-
 meta-zephyr-bsp/conf/layer.conf               | 17 ++++----------
 .../classes-recipe/zephyr.bbclass             |  2 +-
 .../classes/zephyr-flash-bossac.bbclass       |  2 +-
 .../classes/zephyr-flash-dfu.bbclass          |  2 +-
 .../classes/zephyr-flash-pyocd.bbclass        |  2 +-
 meta-zephyr-core/conf/layer.conf              | 22 ++++---------------
 .../zephyr-sdk/zephyr-sdk.inc                 |  8 +++----
 .../zephyr-kernel/zephyr-kernel-common.inc    |  4 ----
 .../zephyr-kernel/zephyr-kernel-src.bb        |  7 +++---
 .../zephyr-kernel/zephyr-kernel-src.inc       |  1 +
 .../zephyr-kernel/zephyr-kernel-test-all.bb   |  3 ++-
 .../zephyr-kernel/zephyr-kernel-version.inc   |  3 +++
 .../zephyr-kernel/zephyr-toolchain-zephyr.inc |  8 +++----
 14 files changed, 30 insertions(+), 53 deletions(-)
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc


base-commit: 5f515c905cf3bb2c8b0d8d44c4eb92ef98a812ad
-- 
2.43.0

