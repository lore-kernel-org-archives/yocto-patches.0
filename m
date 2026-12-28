Received: from PH7PR06CU001.outbound.protection.outlook.com (PH7PR06CU001.outbound.protection.outlook.com [52.101.201.14])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22468.1798420794859204420
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:19:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=TVMn8hb+;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.201.14, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=InExeQty+TnfD5UrAqOXPqukbdvVbm9QS4clwOA0qUu/aTGO2zwhLYzoBXpLQ57jlfP/uKScLldnhJR2xIjj/FaGT3uUFv2bel8QLRB1KQ0rBsgeieoXnc0fbAU5lp+CFTecJyWXuIF7Ut4/jXnCNNGfyDdqAK23WkI7zFr4KFriRVttUWrpWs425j8MwQ2nOykUxE46usap0LPsULtf59eNBqIhyz/I6N60LAXYE8HubK7gURgA1aIljtiwLpvjg/Tmhr70o3sabLhz8BKUHtbi8PLOZchI8LTb70oGWkQYV+G+fXtn83NyC+uAgTvl2QcfGUTrtbAw4xhdmQqlYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+MDaPil1sCWvWJpASRcv+kEU8KOn1k410roOdiyqAQs=;
 b=Ayta/Z1CoAG3L/ELdC7XY9k/ggPPYUM4Sisb5A3+npeLnpXdQYjayszfyMn1Fa2cLUY76G/Byv2hKryl0Qjzx+9y1SFNWVb4w9XbF+30fewv3u6/6GFAmKAUC8uvMGQspU/oW/x5WLMHLaEObrCLLXbkPaSQ9Mwz85gphdGV+4tW1AILtXgpuy23b9RjY9/PbXRE7yPIp8kjjmUagur+OIo9Ze2j9mPUTCbdouE/0zP3HzUw4qCvS7v4CiLPQlgEuJChzzwGcDBqw+M3roeSEh54QjHRl2s5nMp4+FL6udHvdfnqblLcF78z9u3PdpXTFkfaP2Ws3qCTJKKErJJajA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+MDaPil1sCWvWJpASRcv+kEU8KOn1k410roOdiyqAQs=;
 b=TVMn8hb+2ncZReM2AmD7lOe03O9IN8fcBVgtalnT3z78Q2ogPy9NIGKaljUFy3fXDnG8xsHtBCeIbORqQbVKjLKCp3CT9lp82GzL8LgedaztR1DfOCPvprQ9Dv70alB6+xD8FH0HqtyaFFVQwvgHlYr5cB9u8ct/A9bGfCdyuTk=
Received: from MW4PR04CA0284.namprd04.prod.outlook.com (2603:10b6:303:89::19)
 by SN7PR12MB8057.namprd12.prod.outlook.com (2603:10b6:806:34a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 28 Dec
 2026 01:19:50 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::6f) by MW4PR04CA0284.outlook.office365.com
 (2603:10b6:303:89::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:49 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:48 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 17:19:48 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:48 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [master][PATCH 0/7] Add Zephyr v4.5.0 and adapt to recent OE-Core changes
Date: Sun, 27 Dec 2026 18:19:36 -0700
Message-ID: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|SN7PR12MB8057:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bfa61a5-3d3b-416b-ece8-08df6480ab00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|23010399003|82310400026|1800799024|376014|36860700016|261021121427099003|261022115727099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|56012099006|261102130727099003|261102123227099003|11063799006|10067099003|261009223027099003|6133799003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: 7ykK6vrbjp1ME85G9OQM69LrLLpybiDCaX3ey17tThcAjizlXzfVQc56URDNvuAbzQtn4G5sGRNwtBH6/loduzNTv0B5+ttBukDCDCpidU9JeffXwKEebREfXgcy8JPfCE5dWm52U0Sa38MrVnUD6rJkmOGUo7wsD/ys2oCUEcXySyYAyLpAyPsyKHLaeP2+t9+ghm9X4Snn1ViLvrdViAo7VRGs0pJ4V9uR2LJiazx+Wj0NAPwYRBHMfCItLX3+ywecxritMZKHn2+XF/9U6p7ZK76r9gHbtA6xm3a8rGiM11Wx3QMHQ2b2cIOVZSFz4yRSQi/lGcPHiJcdFU+OMmTVLlIfrU455pIPvKpIIeNcYgMEqMU3h0HL2h57CraXhdbgLPs/8SPvaTL5OQbctm2xvtNEb1LULLqnu8B+wVFmz6Nf9Lc8lEM0zDWCQSfe8TTBZM80pRY/1aeFo+h9MykFhAX9s8dxYzh7qNSZhqJTxRBL8INLwfcPTaU4rcXi9NQJbFnocQKpl99HLF3qh+xPDtqkJ4dfnQhWUOz0yn2VHrXiZ9bYtLFVammS62Yg1e/jPqqvDLOtTc/pzJAXwGKjzLrP4JDry+HMaC8RVUCNMn6ExRA9uBsCfcdAKmscA+fGCjEMrgUOgYYxM7gRy30Mu0qarIQZb7uaQCyMQdPwphHJERHAlyiq+UEWbAjC+qX7olKto04Px3x4whqtLQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(261021121427099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(56012099006)(261102130727099003)(261102123227099003)(11063799006)(10067099003)(261009223027099003)(6133799003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: U49jl27IsCc0rFnDx6G7cReiNYgkhVFzPHi3KYNbt2A+xi8zn1k4YGysKnT2Zq6FqC+CMLRuoM/AIryNes3T5DqM0VHHfhX/ebIEPli6VCbU9D/o4aOispL/YXYDvH8DVgyj3mfjj241OjhZj00Q8J1rozRHSrr7GZ/GAgUdMxgvI6p4vLWcgP2meIbTSDbKQFg1DZmu7RLZjoW1GSmfDdXViWCAc/K6nxPWdFAkOx3Aj/bsQqR+vRVXWA2FxCKHLAHcjR/peF2PfjDtJlG+QIkeNFuYaZVaUP2XuBrx0YS5rA4i2oXbpiK5vh6/M7rLvL9OHZZI/fY4gaBhEDKLNDkRBuu+oZ3t5B6C3jgDPiVGp+Jngr/FBIvF53MZly7mgmeNJTkFllaYfj1DSZkRp0ZecwdyUV2saLhq6CP5kX7ENnLwTEuSCJEEo4FQktwT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:49.6062
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bfa61a5-3d3b-416b-ece8-08df6480ab00
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8057
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5815
Content-Type: text/plain; charset="utf-8"

Description of change:
This series updates meta-zephyr to Zephyr v4.5.0 and adapts the layer
to recent OE-Core changes.

1. Move the default PREFERRED_VERSION of zephyr-kernel out of
   layer.conf and into zephyr-kernel-version.inc.
2. Migrate meta-zephyr-core and meta-zephyr-bsp to the new OE layer
   format.
3. Add Zephyr v4.5.0 and make it the default version. The x86 EFI
   cross compilation patch is rebased on v4.5.0 and also applied to
   the new intel/nvl board. The kernel test list is updated for tests
   that moved or were added in v4.5.0. The Zephyr SDK stays at 1.0.1.
4. Fix x86 EFI image generation with binutils 2.47, whose objcopy
   rejects --target=efi-app-x86_64. Zephyr's zefi.py now uses
   -O efi-app-x86_64, which gives byte-identical output with older
   binutils. Applied to all Zephyr versions. Submitted upstream:
   https://github.com/zephyrproject-rtos/zephyr/pull/130968
5. Exclude the new sleep_convert kernel test for v4.5.0. It enables
   CONFIG_COMPILER_WARNINGS_AS_ERRORS, so the linker's "LOAD segment
   with RWX permissions" warning fails the link on all qemu machines.
6. Remove the unsupported generate-zephyr-machines recipe. It depends
   on west-native, which no layer provides, and makes
   yocto-check-layer fail for meta-zephyr-bsp.
7. Add an AGENTS.md file to describe the layer for AI coding agents.

Testing:
Tested with DISTRO = "zephyr" and Zephyr v4.5.0 on qemu-x86,
qemu-cortex-m3, qemu-cortex-a9 and qemu-cortex-a53:

  MACHINE=<machine> bitbake zephyr-helloworld zephyr-philosophers zephyr-synchronization
  MACHINE=<machine> runqemu zephyr-helloworld-image-<machine>.qemuboot.conf nographic
  MACHINE=<machine> bitbake -R testimage.conf zephyr-kernel-test-all
  MACHINE=<machine> bitbake -R testimage.conf zephyr-kernel-test-all -c testimage
  MACHINE=intel-x86-64 bitbake zephyr-helloworld

All builds, boots and kernel tests pass. testimage.conf uses the same
settings as ci/testimage.yml. qemu-cortex-m0 and qemu-cortex-r5 fail
to build, as they already do with v4.4.0.

yocto-check-layer passes for meta-zephyr-core and meta-zephyr-bsp:

  yocto-check-layer meta-zephyr/meta-zephyr-core meta-zephyr/meta-zephyr-bsp \
      --dependency meta-openembedded/meta-oe meta-openembedded/meta-python \
      --machines qemu-x86 qemu-cortex-m0 qemu-cortex-m3 qemu-cortex-r5 \
                 qemu-cortex-a9 qemu-cortex-a53

Summary of changes:

meta-zephyr (master):
Sandeep Gundlupet Raju
    meta-zephyr: Add AGENTS.md file
Sandeep Gundlupet Raju
    generate-zephyr-machines: Remove recipe
Sandeep Gundlupet Raju
    zephyr-kernel-test: Exclude sleep_convert test for v4.5.0
Sandeep Gundlupet Raju
    zephyr-kernel: Fix x86 EFI image generation with binutils 2.47
Sandeep Gundlupet Raju
    zephyr-kernel: Add support for v4.5.0
Sandeep Gundlupet Raju
    meta-zephyr: Migrate to new layer format
Sandeep Gundlupet Raju
    zephyr-kernel: Move default Zephyr version out of layer.conf

 b/AGENTS.md                                                                                                                  |  201 +++++
 b/README.md                                                                                                                  |   17 
 b/ci/testimage.yml                                                                                                           |    2 
 b/meta-zephyr-bsp/conf/layer.conf                                                                                            |   19 
 b/meta-zephyr-core/classes-recipe/zephyr.bbclass                                                                             |    2 
 b/meta-zephyr-core/classes/zephyr-flash-bossac.bbclass                                                                       |    2 
 b/meta-zephyr-core/classes/zephyr-flash-dfu.bbclass                                                                          |    2 
 b/meta-zephyr-core/classes/zephyr-flash-pyocd.bbclass                                                                        |    2 
 b/meta-zephyr-core/conf/distro/zephyr.conf                                                                                   |    4 
 b/meta-zephyr-core/conf/layer.conf                                                                                           |    3 
 b/meta-zephyr-core/recipes-devtools/zephyr-sdk/zephyr-sdk.inc                                                                |    8 
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-v4.5.0-x86-fix-efi-binary-generation-issue-in-cross-compila.patch |  137 +++
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-x86-zefi-use-O-to-set-the-EFI-output-format.patch                 |   40 +
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc                                                     |    2 
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src-4.5.0.inc                                                  |  346 ++++++++++
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb                                                         |    8 
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc                                                        |    1 
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc                                                 |   70 ++
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb                                                    |    1 
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc                                                    |   14 
 b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-toolchain-zephyr.inc                                                  |    8 
 meta-zephyr-bsp/recipes-meta/meta/files/0001-zephyr-Export-an-OpenEmbedded-machine-config.patch                              |  184 -----
 meta-zephyr-bsp/recipes-meta/meta/generate-zephyr-machines.bb                                                                |   43 -
 meta-zephyr-core/conf/layer.conf                                                                                             |   21 
 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc                                                          |    4 
 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc                                                   |    2 
 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-all.bb                                                      |    2 
 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc                                                      |    2 
 28 files changed, 847 insertions(+), 300 deletions(-)
---
