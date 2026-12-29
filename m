Received: from DM1PR04CU001.outbound.protection.outlook.com (DM1PR04CU001.outbound.protection.outlook.com [52.101.61.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.552.1798517113186979598
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:05:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=nu8pIPdH;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.61.30, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c2/88halrWVHurzwdB4hmu3E1bDxXhWlLyB/DPV8Dd4dFPDoRTmhaFLwK+/VEUewJlGVuxDKuwBdCEKNliuSUTUtEyDSmIjSZVN5h+3lsb4u5HI5bNE1x+po+gjVm3lUzGJPtA5oayamvCRrHMrgTUIeZwPjF8Fn8FQdV3z5yxcmV9JTyczat2HcrZ/HbKTKSjvyBzBePXKSPw4SGk414raNm0C7PBMwZDK8DdPFRxDX95BmMMXhkTCTN/fUKfW5OSm8FpAXg4jhAvd8OaU5ZDUiquaPXLlYaHL+ApundMNQNCbyeRYIuf1PdyKOCb4zH3ha2pMQZF2qcBxxEIGjnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gqTBVUKTJRshCMk8oJOpCW1LWrmUljMYIjrFO7YQrSY=;
 b=t/L68UYYK7wVfZUKR6OmadLvqe3RD45rMauxcuiDxdpZAo/2/ANce05GNp9zhUYRoV5NB+HrbQdJOkllGOo17gnRPz9rDHkT6KXAMz/dWCoJV9fIxjgZBo6+kwAHIPZv9EajV5vNIr8ZWzq8M4SJdhZR3tiT+0PenabRXVh8rSGSi4wxBR7lCstBfuyULtxcF487RK0lhrsAtOYlKwvdkounvdKIQkXW6wAu9MVGozSnaYZ4VZ0FI1vX4ip3ugyo6pV1uJEi81kc9J6kttzh+uky/06YWAb2UK8nPvWUhuFDdbu5uG2tOf7bF2y5j0jjU27pB4cPtG8jCYQtSsMz2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gqTBVUKTJRshCMk8oJOpCW1LWrmUljMYIjrFO7YQrSY=;
 b=nu8pIPdHQPYMEMCdIqDCkBsbS0yB9tsW6ltWTCPz1+EJrVDB/bkRdznLXyFhGa2y7bpPYZbyYS0Ij2AUgFslAPehS3yxkHIjsJrfdtvPkCkNAGoWl5ah1vKEzPh49IFU601Zp7G3x0ns4h3ACW+mb4mrsXSfXSUvqw6tbBKB3iY=
Received: from BL1PR13CA0326.namprd13.prod.outlook.com (2603:10b6:208:2c1::31)
 by MW6PR12MB8834.namprd12.prod.outlook.com (2603:10b6:303:23c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:05:09 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:208:2c1:cafe::c) by BL1PR13CA0326.outlook.office365.com
 (2603:10b6:208:2c1::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Tue,
 29 Dec 2026 04:05:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:08 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:05:08 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH v2 0/7] Add Zephyr v4.5.0 and adapt to recent OE-Core changes
Date: Mon, 28 Dec 2026 21:05:01 -0700
Message-ID: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|MW6PR12MB8834:EE_
X-MS-Office365-Filtering-Correlation-Id: a1ec2d46-5208-43bd-fe7b-08df6560ed83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|261223233116899003|1800799024|36860700016|11063799006|56012099006|6133799003|3023799007|18002099003|20052099010|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261028144727099003|261102130727099003|261009223027099003|261022075727099003|261022115727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Z2v//xp7mG5nL9pbWbaFNLP5d34jfsSoc3L5zBxwVL/RnG0avrt2vmIRsrpXFtQ36dlsFuzF3DuFfzM259OrmxzrNvkQgz9dO0e/tzPgARTwSM5cJhhpigbAHEgncSkNrvQ7BWVuu5MC66uhzo44i/7b2b5XV0fcxkZL7nJeiYt5ijs4W0EY+BBHZfN7kCqbovYdhud26VaLZExM4GM3rc5XxQgyAPW5b7JlThRdy/Pil07z2s5jj8dWNvf0JXTY1ZxDVHW9KkZiADgm9RSNoG4SHivok7p+a5JzNgjQ1uGhhMaj7Odl8XCItZjLncsMD4GY1Be7IoSpNlcUu1ufApCfAwpddupG648vebsJqWHbgX93SdNHMUoRODfusXhY41DmyTtE49kbtBQ0PATKMTHoxf0aNm5X5/bUy4nTa+D3eDb2TgRYR2vmmOgaSed+RM76ETu4ZdMtpO8PskG4U9gLA97p2qzYqF0HV+dEAKDTom//TV+xj9Dz3qxLE11ZA8aqBO6bzoUudy/7m4RLraTuVN4yzaJCN3VMmFocZSKAxS9QjKjbxXf+oiM+Vy30yGL3cDgM+NfP6qT9aG/13YPysmZdy3z44gRBi2+QpynnAjyjsVbb/cU9shWKefcDTZosTewNHCM6ZOpMmKgFCc5OodZyy/rokISg0JSlplPfEhp4kcJxOI1vBmAHAnBeyGva/E/NkKigpyxYhAV1qw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(261223233116899003)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(20052099010)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261102130727099003)(261009223027099003)(261022075727099003)(261022115727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TsJw2b/hw4EeABkF2ktDtgtnPLMhLlnf5uEDmcbKpduu11N1QXoKwnwbhnYsfH/JloASU0XzaLqqeyVxHKQk6OXBTo8h0wGoWQ9WOtN+rZrxsrwnivatGX7tamcDdhkIbKCTIt4oB5BzJYjuWnY2HpSyICkYSxYS/7z6RIu6AxfWXQpA7s+R2VP8uOBCs4OCvkxmGyx0QqfS7dXPDyt24HFL7q04vsGbKCedQoPu+fBNV1z1nlx4GNwFSxkS0f7I89vk2aoeIFjw3dzRo3xBwqA5aJWSoizwzD/f8QT/CNP+c44+V98OJWcNLcC/0OIm4ci6Wt/ufXoL75ihX5pbxov47v6CBzYDWfIXIZ/6Bqq7Ma0TAnv3er25uTFnngKGdY751GOVZTs3UTXvfQqYyPzI4NBRvO7viWwW1MMlmwEdDRJ83/3fAfO1DEYK9y5d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:08.5650
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1ec2d46-5208-43bd-fe7b-08df6560ed83
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8834
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:05:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5833
Content-Type: text/plain; charset="utf-8"

Changes in v2:
- Use "<tool>, <model>" format for the AI-Generated tag in all commits
  as per the Yocto Project AI contribution policy.
- 7/7: Update the AI-Generated tag guidance and example in AGENTS.md to
  name the AI tool or framework and the specific AI model, matching the
  Yocto Project documentation (Peter Kjellerstedt).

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
