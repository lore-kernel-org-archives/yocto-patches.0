Received: from BN8PR05CU002.outbound.protection.outlook.com (BN8PR05CU002.outbound.protection.outlook.com [52.101.57.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22470.1798420795792466681
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:19:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=SMwKRTBF;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.57.49, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oG4FxQ7wRYRNIWUHym4Fj4vpQHuO3ZhG6PmavXWP3c1nfEG6TrFV1cnIJIJN7vh8+THvps0DUO2LuX049LO9K6xU+JGMfcT0EmxtGWwG0nARG0WMBEsaJ6PqaXp2J4x0MO99g6eX5u52uXidEKa2WwOlOHycmjqVHaegRq6hPpw+nEwqqpl8Nv9l0jY/OB5BJZD5gKeqiYtkDPSCkgDjFk/QFXnhCBfB04EvyXrWLNEjwUsrK5CjMHoksKPWy4qh+tvEegRzJcb29yZ4zj9pSv1Sxx9uwKX6WMVzZbwO/Y8XbOWI/A03ElsWy3oAzmt8WDAI76CV4/m7t+Sebo9YKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kgg0zMXQsagfCrzVVOpH4HHWZBgKm4++4QE2N+1PcuE=;
 b=bRkcfprSRGJTeTSEUwf3k3pcciY3KTWWe1Oz4jddtdR9IIHoOitqgBIxmBWlIM7clVWnUkmewShYu89JAo++zHRCm9OE5g7Sdad8UbhmobwIJug1faOZxHJ8msm0/ol9yYV88rd/FITzChYOkmEojeFaTIWc6A+FJHfjV8kdQV8OQKKV+qH/Hdapybg7xWrYgjwBuE85ZsCrz3TUCa2JW1zOBg0NQm91pvVlChqHbnSoDjgsgK+8QuPoXM+0q/wuSUV+VeKqfTeGAASOIaR0NdGrNnp6M9cvLHYbUdoIGycec0rQ0PbaISGWSynklmIU4m11rorgPSm3X9Vtebt9xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kgg0zMXQsagfCrzVVOpH4HHWZBgKm4++4QE2N+1PcuE=;
 b=SMwKRTBF7cgUCYTNQw//Zcdqb6MZMrNISKh0KZJqsoLGt3bK1xyrvhZ+FD2ANOoOAbJX43igI7Ux9BIKtU83UtuI/gzWvsaYswBkcxX7+xmgasJyvH55z31in6HW4KyxWkBKSd0JpTEUO1JCfp9tXAH6DVEDrteS7YsQI8RDJfE=
Received: from CH5P221CA0021.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::8)
 by IA0PPF6483BC7EA.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bcf) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 28 Dec
 2026 01:19:50 +0000
Received: from CH2PEPF000166C3.namprd04.prod.outlook.com
 (2603:10b6:610:1f2:cafe::9) by CH5P221CA0021.outlook.office365.com
 (2603:10b6:610:1f2::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166C3.mail.protection.outlook.com (10.167.244.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:49 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:49 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 3/7] zephyr-kernel: Add support for v4.5.0
Date: Sun, 27 Dec 2026 18:19:39 -0700
Message-ID: <20261228011943.3231793-4-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C3:EE_|IA0PPF6483BC7EA:EE_
X-MS-Office365-Filtering-Correlation-Id: afd8317a-e2c1-4135-cdc1-08df6480ab87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|261223233116899003|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|260925021311599003|261026121527099003|261022075727099003|261028144727099003|260925021911599003|261022115727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|260925022911599003|261009221227099003|261009223327099003|6133799003|56012099006|11063799006|261009223027099003|261009220027099003|261009221727099003|3023799007;
X-Microsoft-Antispam-Message-Info: CJlEohxfsqbOqRpeXe/x4uRzn/Ob43Wm8M86+doX/oaPkNKc8wbyLa8st9NIULKzA5LM7Awmg05hIBIf/7wn0zg2+ZQ3PefZfdP+EDo5zbiRS4W5I87X5rg3U2tukwE1WrHcoDmXgjAI+JVZSMz+1rzgKkHxhAP2m/4spD+9C8wPQIC76u+1joven0ocyKbIybhOWMYaNGNXTilB/nl13psfbDnHM0cfrnEEAMNzjP2orAN9skpoFugnQ5PGUYlPoViEOiq4Al8f4NtDVfxX/CQKP8hSbmdfHSXxgKtAJ7Vj743uyIFaDw8+yl+aagB4THX7ECvZPuLDv3Gnf++ZquvZoB/9Tp2VdyY3bPUffJxNTjYDSAaB7SG/ZaredhBiFdmYv9ImyZAL4R6ig88wS7fYG1dIoILlOq6cp1ba2Gjmo7GoJxb/RY91ZjzsLdALXuotUtiTN92Y6fcPgSKrgYxSR/OpdFHDYnvF3y1m+Rr/i5TdLi2951PFoLNWqf8TRDhvYEnOhFQu//yCD9BiZyzvJ+IV2Dcmtmj3luHHYPkTIS0k6zvXrVLTE0PLEIibWY+2GXN9ogPs5K74N0xYOVx+45mkXEV9+rEtGNwzCKU/3xtevVJ1W1pGAvzIUfU4iDB/i3g05da3c+w93EpFkRh8uTq8uUbvzLxX0tHTIudd2gmaQllXIZ+v2iJfFFoPtz0d5Sb3jqiFREWokKu/Kw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(260925021311599003)(261026121527099003)(261022075727099003)(261028144727099003)(260925021911599003)(261022115727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(260925022911599003)(261009221227099003)(261009223327099003)(6133799003)(56012099006)(11063799006)(261009223027099003)(261009220027099003)(261009221727099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: emIWJF1g1vQNL9IUWbIGHwRt58yHLvQlL6gPFnp+jr7bFXbstgOk+KPg6/6jtr8wgh/NOlhJlNFy+Fg+PL318F39J39B05gnePa4agUnQ/BqbcgVio/o7tfhmN8CG+PIuZsF8UzFO7PXaKqWabk5T/hnrH1hRb0Y2oH8QIBW/oBYUc+XQey+mrX7oanxJFbU41eML63mIBlkfCF5Ff4gSq6NrcftW5Zh6xYCKuOwcjuARrpV/zN2m1COuJpKvI+ddOkqbXXyIsXiDpyV4hzoy3aVdMFelqIJS2mkp73m+NYra6GANhV/ULTDoXbUQkS8OacWjojCA0PXDIEWSXrIB8maYQkRT7+6VLpJjtAV/FKZ6mFAYWhaKKmraeS9qIiSzutalC2Kh+CVboIRiNzW2IXR3dUzExogafi27TQZcPLRmOEyccGISy2DCy4wd/7y
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:50.5933
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: afd8317a-e2c1-4135-cdc1-08df6480ab87
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF6483BC7EA
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5816
Content-Type: text/plain; charset="utf-8"

Add support for Zephyr v4.5.0
https://github.com/zephyrproject-rtos/zephyr/releases/tag/v4.5.0

Rebase the x86 EFI cross compilation patch on v4.5.0 and also apply it
to the intel/nvl board, which is new in v4.5.0 and generates an EFI
image with zefi.py.

Update the kernel test list for v4.5.0:
 - cache moved to tests/arch/common/cache.
 - ipi_*, mp and smp* moved to tests/kernel/multiprocessing/.
 - Add the new sleep_convert, timeout and timeout_pending tests.

Also bump the PREFERRED_VERSION to 4.5.0 as default zephyr-kernel
version. The Zephyr SDK version stays at 1.0.1.

AI-Generated: GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 ...ry-generation-issue-in-cross-compila.patch | 137 +++++++
 .../zephyr-kernel/zephyr-kernel-src-4.5.0.inc | 346 ++++++++++++++++++
 .../zephyr-kernel-test-4.5.0.inc              |  70 ++++
 .../zephyr-kernel/zephyr-kernel-version.inc   |   2 +-
 4 files changed, 554 insertions(+), 1 deletion(-)
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-v4.5.0-x86-fix-efi-binary-generation-issue-in-cross-compila.patch
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src-4.5.0.inc
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc

diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-v4.5.0-x86-fix-efi-binary-generation-issue-in-cross-compila.patch b/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-v4.5.0-x86-fix-efi-binary-generation-issue-in-cross-compila.patch
new file mode 100644
index 0000000..946cb63
--- /dev/null
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-v4.5.0-x86-fix-efi-binary-generation-issue-in-cross-compila.patch
@@ -0,0 +1,137 @@
+From 9500c9bcbd115c74d172119cb8eb61a30977f2d1 Mon Sep 17 00:00:00 2001
+From: Naveen Saini <naveen.kumar.saini@intel.com>
+Date: Wed, 16 Apr 2025 14:51:49 +0800
+Subject: [PATCH] x86: fix efi binary generation issue in cross compilation env
+
+Set root directory for headers.
+
+Upstream-Status: Inappropriate [Cross-compilation specific]
+
+Signed-off-by: Lee Chee Yang <chee.yang.lee@intel.com>
+
+Rebase patch with v4.5.0 and add the intel/nvl board, which is new in
+v4.5.0 and also generates an EFI image with zefi.py.
+
+Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
+---
+ arch/x86/zefi/zefi.py           | 5 ++++-
+ boards/intel/adl/CMakeLists.txt | 1 +
+ boards/intel/btl/CMakeLists.txt | 1 +
+ boards/intel/ehl/CMakeLists.txt | 1 +
+ boards/intel/nvl/CMakeLists.txt | 1 +
+ boards/intel/ptl/CMakeLists.txt | 1 +
+ boards/intel/rpl/CMakeLists.txt | 1 +
+ boards/intel/wcl/CMakeLists.txt | 1 +
+ 8 files changed, 11 insertions(+), 1 deletion(-)
+
+diff --git a/arch/x86/zefi/zefi.py b/arch/x86/zefi/zefi.py
+index b98419f8a49..f11496e2bfb 100755
+--- a/arch/x86/zefi/zefi.py
++++ b/arch/x86/zefi/zefi.py
+@@ -115,8 +115,10 @@ def build_elf(elf_file, include_dirs):
+     includes = []
+     for include_dir in include_dirs:
+         includes.extend(["-I", include_dir])
++    #  Pass --sysroot path for cross compilation
++    sysrootarg = "--sysroot=" + args.sysroot
+     cmd = ([args.compiler, "-shared", "-Wall", "-Werror", "-I."] + includes +
+-           ["-fno-stack-protector", "-fpic", "-mno-red-zone", "-fshort-wchar",
++           ["-fno-stack-protector", "-fpic", "-mno-red-zone", "-fshort-wchar", sysrootarg,
+             "-Wl,-nostdlib", "-nostartfiles", "-T", ldscript, "-o", "zefi.elf", cfile])
+     verbose(" ".join(cmd))
+     subprocess.run(cmd, check = True)
+@@ -156,6 +158,7 @@ def parse_args():
+     parser.add_argument("-v", "--verbose", action="store_true", help="Verbose output")
+     parser.add_argument("-i", "--includes", required=True, nargs="+",
+                         help="Zephyr base include directories")
++    parser.add_argument("-s", "--sysroot", required=True, help="Cross compilation --sysroot=path")
+ 
+     return parser.parse_args()
+ 
+diff --git a/boards/intel/adl/CMakeLists.txt b/boards/intel/adl/CMakeLists.txt
+index 6a250ca315c..867393baac6 100644
+--- a/boards/intel/adl/CMakeLists.txt
++++ b/boards/intel/adl/CMakeLists.txt
+@@ -8,6 +8,7 @@ set_property(GLOBAL APPEND PROPERTY extra_post_build_commands
+   -o ${CMAKE_OBJCOPY}
+   -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+   -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++  -s ${SYSROOT_DIR}
+   $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+   WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+ )
+diff --git a/boards/intel/btl/CMakeLists.txt b/boards/intel/btl/CMakeLists.txt
+index ee5e7343e83..2e5a0d75442 100644
+--- a/boards/intel/btl/CMakeLists.txt
++++ b/boards/intel/btl/CMakeLists.txt
+@@ -8,6 +8,7 @@ if(CONFIG_BUILD_OUTPUT_EFI)
+     -o ${CMAKE_OBJCOPY}
+     -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+     -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++    -s ${SYSROOT_DIR}
+     $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+     WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+   )
+diff --git a/boards/intel/ehl/CMakeLists.txt b/boards/intel/ehl/CMakeLists.txt
+index 6a250ca315c..867393baac6 100644
+--- a/boards/intel/ehl/CMakeLists.txt
++++ b/boards/intel/ehl/CMakeLists.txt
+@@ -8,6 +8,7 @@ set_property(GLOBAL APPEND PROPERTY extra_post_build_commands
+   -o ${CMAKE_OBJCOPY}
+   -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+   -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++  -s ${SYSROOT_DIR}
+   $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+   WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+ )
+diff --git a/boards/intel/nvl/CMakeLists.txt b/boards/intel/nvl/CMakeLists.txt
+index 6a250ca315c..867393baac6 100644
+--- a/boards/intel/nvl/CMakeLists.txt
++++ b/boards/intel/nvl/CMakeLists.txt
+@@ -8,6 +8,7 @@ set_property(GLOBAL APPEND PROPERTY extra_post_build_commands
+   -o ${CMAKE_OBJCOPY}
+   -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+   -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++  -s ${SYSROOT_DIR}
+   $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+   WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+ )
+diff --git a/boards/intel/ptl/CMakeLists.txt b/boards/intel/ptl/CMakeLists.txt
+index 6a250ca315c..867393baac6 100644
+--- a/boards/intel/ptl/CMakeLists.txt
++++ b/boards/intel/ptl/CMakeLists.txt
+@@ -8,6 +8,7 @@ set_property(GLOBAL APPEND PROPERTY extra_post_build_commands
+   -o ${CMAKE_OBJCOPY}
+   -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+   -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++  -s ${SYSROOT_DIR}
+   $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+   WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+ )
+diff --git a/boards/intel/rpl/CMakeLists.txt b/boards/intel/rpl/CMakeLists.txt
+index 6a250ca315c..867393baac6 100644
+--- a/boards/intel/rpl/CMakeLists.txt
++++ b/boards/intel/rpl/CMakeLists.txt
+@@ -8,6 +8,7 @@ set_property(GLOBAL APPEND PROPERTY extra_post_build_commands
+   -o ${CMAKE_OBJCOPY}
+   -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+   -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++  -s ${SYSROOT_DIR}
+   $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+   WORKING_DIRECTORY ${PROJECT_BINARY_DIR}
+ )
+diff --git a/boards/intel/wcl/CMakeLists.txt b/boards/intel/wcl/CMakeLists.txt
+index 8ea6bcd46e1..59541ba6e0f 100644
+--- a/boards/intel/wcl/CMakeLists.txt
++++ b/boards/intel/wcl/CMakeLists.txt
+@@ -12,6 +12,7 @@ if(CONFIG_BUILD_OUTPUT_EFI)
+       -o ${CMAKE_OBJCOPY}
+       -i ${ZEPHYR_BASE}/include ${PROJECT_BINARY_DIR}/include/generated
+       -f ${PROJECT_BINARY_DIR}/${CONFIG_KERNEL_BIN_NAME}.elf
++      -s ${SYSROOT_DIR}
+       $<$<BOOL:${CMAKE_VERBOSE_MAKEFILE}>:--verbose>
+     WORKING_DIRECTORY
+       ${PROJECT_BINARY_DIR}
+-- 
+2.34.1
+
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src-4.5.0.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src-4.5.0.inc
new file mode 100644
index 0000000..d5acd8d
--- /dev/null
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src-4.5.0.inc
@@ -0,0 +1,346 @@
+# Auto-generated from zephyr-kernel-src.inc.jinja
+
+SRCREV_FORMAT = "default"
+
+SRCREV_default = "41d10b59730406bbab4ca9f1fbbe9e96aafb4966"
+SRCREV_acpica = "8d24867bc9c9d81c81eeac59391cda59333affd4"
+SRCREV_babblesim_base = "68baf150660213d67c29acb14bf9fccecf4612eb"
+SRCREV_babblesim_ext_2G4_channel_NtNcable = "20a38c997f507b0aa53817aab3d73a462fff7af1"
+SRCREV_babblesim_ext_2G4_channel_multiatt = "bde72a57384dde7a4310bcf3843469401be93074"
+SRCREV_babblesim_ext_2G4_device_WLAN_actmod = "9cb6d8e72695f6b785e57443f0629a18069d6ce4"
+SRCREV_babblesim_ext_2G4_device_burst_interferer = "5b5339351d6e6a2368c686c734dc8b2fc65698fc"
+SRCREV_babblesim_ext_2G4_device_playback = "abb48cd71ddd4e2a9022f4bf49b2712524c483e8"
+SRCREV_babblesim_ext_2G4_libPhyComv1 = "27eb408f952182a646eac1abb7dc12b7b565655b"
+SRCREV_babblesim_ext_2G4_modem_BLE_simple = "6fdae81d5b5e348bd130c038d049b233ce983a74"
+SRCREV_babblesim_ext_2G4_modem_magic = "d8281acb634895c8a769489c27146bdfe1a54938"
+SRCREV_babblesim_ext_2G4_phy_v1 = "b0e49ae3dd4d6d0f2286fd1392cee1b5206f5bbc"
+SRCREV_babblesim_ext_libCryptov1 = "da246018ebe031e4fe4a8228187fb459e9f3b2fa"
+SRCREV_bsim = "0673623452f0a3cb50b7563c32ac7683304cb6fc"
+SRCREV_cmsis = "512cc7e895e8491696b61f7ba8066b4a182569b8"
+SRCREV_cmsis-dsp = "45d23287f5b41be49612281a5e7c802c6a415388"
+SRCREV_cmsis-nn = "73591f72850bfebe95c6f30f6e75a773abb711cd"
+SRCREV_cmsis_6 = "1c1840af7a7e757d6e2fec3ddb0e5ce0dfcc93c8"
+SRCREV_dhara = "6f163ca05e174b168b4d148160b50eeaeeb561fc"
+SRCREV_edtt = "c282625e694f0b53ea53e13231ea6d2f49411768"
+SRCREV_fatfs = "4f60a12c58c3de4246857ad87c40239ecd93349b"
+SRCREV_hal_adi = "489885cdfa668870f95b00ded1cc56ac52cdf5c4"
+SRCREV_hal_afbr = "effa58cab4a5e5f38d03357c73a65600d7414a67"
+SRCREV_hal_ambiq = "3d7044ea240fc8dcb7b4c843b76f70cae5db736b"
+SRCREV_hal_atmel = "8f95c79f2a80427ef446563cc9addefa959e92a9"
+SRCREV_hal_bouffalolab = "577b219696191f7715ac772e265b14108ecc49a5"
+SRCREV_hal_espressif = "cc81db00233af6020f2fea9fbb0d0098fb3d0d86"
+SRCREV_hal_ethos_u = "5f0b9d1e17b245aefc308ee0d5a4543833b96b11"
+SRCREV_hal_gigadevice = "804f92bf5794e403fab89178dcc6d775b9269c0d"
+SRCREV_hal_infineon = "eae914ed1ad0b54af28191d13da9b8e98fb5cb2b"
+SRCREV_hal_intel = "884c7a79a48efef50bc0d12c86f5d0951748f24d"
+SRCREV_hal_microchip = "e33b6fce18d8a75dad23a2af6dd2d027564fee89"
+SRCREV_hal_nordic = "c708b9fe1b7a36090c468374811a6e934b97e54a"
+SRCREV_hal_nuvoton = "0f411a85da7d17a612d54450f608f4d30cdb971f"
+SRCREV_hal_nxp = "a8b437ef366ff9a6f9bee3377dc189c4d2623f5b"
+SRCREV_hal_openisa = "eabd530a64d71de91d907bad257cd61aacf607bc"
+SRCREV_hal_quicklogic = "bad894440fe72c814864798c8e3a76d13edffb6c"
+SRCREV_hal_realtek = "29d365ccfbceb9f42ce666d75463fbe2c83b8e29"
+SRCREV_hal_renesas = "0c0beea010e78899c8ffbfd995cbfe50d3e6595e"
+SRCREV_hal_rpi_pico = "2e9dbf14fa56e5907aefb07e8e75010ec5210946"
+SRCREV_hal_sifli = "86fa0e9433fda1a760e0077c19b8407ecceea2f9"
+SRCREV_hal_silabs = "3402d10d7bbe0f323e018a4142b7ab7d45f9308b"
+SRCREV_hal_st = "ce795a9b0de623022c17d2ff394587c024aec850"
+SRCREV_hal_stm32 = "c9550199186236d610092f4005f8c9bae2a6bfcf"
+SRCREV_hal_tdk = "4e53fe1a1ea634dd8a13ecda1151a73bc598622f"
+SRCREV_hal_telink = "4226c7fc17d5a34e557d026d428fc766191a0800"
+SRCREV_hal_ti = "53c80140dd69905cc5e034f637eff9c66b2f9654"
+SRCREV_hal_wch = "fbfabfc590e86b74af873bd26d3b4433a0ffb9e9"
+SRCREV_hal_wurthelektronik = "7c1297ea071d03289112eb24e789c89c7095c0a2"
+SRCREV_hal_xtensa = "60224c27bed1466287f0246ac04c902b92331c29"
+SRCREV_hostap = "33921a8a77c56bddfe196a11935009cededc3bb3"
+SRCREV_liblc3 = "48bbd3eacd36e99a57317a0a4867002e0b09e183"
+SRCREV_libmctp = "b6be45dfc5c67c43c3a5e12589ae3845ea00ab5e"
+SRCREV_libmetal = "77237e9748212796a8f93a33689ce935fb9c81c2"
+SRCREV_libsbc = "8e1beda02acb8972e29e6edbb423f7cafe16e445"
+SRCREV_littlefs = "e9a8638fc228e43a3156ed3ac602229af3e3c1d5"
+SRCREV_lora-basics-modem = "a8ddc544043e72807cf7db532478e1dda734ae7c"
+SRCREV_loramac-node = "874544f2a8a0212a0cc12e5eea51a024fd3d93d1"
+SRCREV_lvgl = "c9ffd4692de246eb911c7ba49b78a331b2c63c74"
+SRCREV_mbedtls = "c43f34b93797e81fd0257c30004dcd0ae332ae51"
+SRCREV_mcuboot = "725d63c9d5bc1bb572d802e7a768daf504186daf"
+SRCREV_mipi-sys-t = "5a9d6055b62edc54566d6d0034d9daec91749b98"
+SRCREV_mldsa-native = "3fc19982839305d305071f0de0c540bc9c9bea8a"
+SRCREV_nanopb = "0f6d088e777a33dd7b54297f137ef10d745c5da8"
+SRCREV_net-tools = "96ecb88c982812d48564d319cf7d9a0709c85c70"
+SRCREV_nrf_hw_models = "50187f3879ffaafc171d364490bead27557f5192"
+SRCREV_nrf_wifi = "fc0872109ec4c006d32843a202b129db33cf16b9"
+SRCREV_open-amp = "01032a8a7bdfdd541686f5dfa3671e602b9fcbff"
+SRCREV_openthread = "4a8d33459567cc611bf9d4d810c2201a24a64d84"
+SRCREV_percepio = "022c06f76d3e141aad98252fa9211665bf8ca027"
+SRCREV_picolibc = "01254932e8e81085817ed61fd858648584ffe37c"
+SRCREV_psa-arch-tests = "3ce2420dd321c86928b40d33a8f799f5138469d3"
+SRCREV_reqmgmt = "c6803e9b4e9bf9ae7fad3c7cd85dbf35d0d09ede"
+SRCREV_segger = "50892fdbcf2f570e67baa72b8894a66b16946f72"
+SRCREV_tf-m-tests = "420c95daa7a25143bb88f807a1e2c432dd4372e8"
+SRCREV_tf-psa-crypto = "765af96a20a2b408474dcd950372ba9af4d26b62"
+SRCREV_tf-psa-crypto-drivers = "edb74a92e602cd21a218836aff41a0600229978c"
+SRCREV_trusted-firmware-a = "4d431cbbb451d13359534c63bf67e2d315ca37de"
+SRCREV_trusted-firmware-m = "3d46d29fb296af1ff278ea3216e6fe0289a8fa7a"
+SRCREV_uoscore-uedhoc = "dc0ab6345450668de3f9597320a48c5a2d409bb6"
+SRCREV_zcbor = "9164bd18dcd88ff9d9ef98279501fc1093571017"
+SRCREV_zephyr-xenlib = "8b13d0b709314b7de6cb5877c286d52e71095cc8"
+
+SRC_URI_ZEPHYR ?= "git://github.com/zephyrproject-rtos/zephyr.git;protocol=https"
+SRC_URI_ZEPHYR_ACPICA ?= "git://github.com/zephyrproject-rtos/acpica;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_BASE ?= "git://github.com/BabbleSim/base;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_CHANNEL_NTNCABLE ?= "git://github.com/BabbleSim/ext_2G4_channel_NtNcable;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_CHANNEL_MULTIATT ?= "git://github.com/BabbleSim/ext_2G4_channel_multiatt;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_DEVICE_WLAN_ACTMOD ?= "git://github.com/BabbleSim/ext_2G4_device_WLAN_actmod;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_DEVICE_BURST_INTERFERER ?= "git://github.com/BabbleSim/ext_2G4_device_burst_interferer;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_DEVICE_PLAYBACK ?= "git://github.com/BabbleSim/ext_2G4_device_playback;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_LIBPHYCOMV1 ?= "git://github.com/BabbleSim/ext_2G4_libPhyComv1;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_MODEM_BLE_SIMPLE ?= "git://github.com/BabbleSim/ext_2G4_modem_BLE_simple;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_MODEM_MAGIC ?= "git://github.com/BabbleSim/ext_2G4_modem_magic;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_PHY_V1 ?= "git://github.com/BabbleSim/ext_2G4_phy_v1;protocol=https"
+SRC_URI_ZEPHYR_BABBLESIM_EXT_LIBCRYPTOV1 ?= "git://github.com/BabbleSim/ext_libCryptov1;protocol=https"
+SRC_URI_ZEPHYR_BSIM ?= "git://github.com/zephyrproject-rtos/babblesim-manifest;protocol=https"
+SRC_URI_ZEPHYR_CMSIS ?= "git://github.com/zephyrproject-rtos/cmsis;protocol=https"
+SRC_URI_ZEPHYR_CMSIS_DSP ?= "git://github.com/zephyrproject-rtos/cmsis-dsp;protocol=https"
+SRC_URI_ZEPHYR_CMSIS_NN ?= "git://github.com/zephyrproject-rtos/cmsis-nn;protocol=https"
+SRC_URI_ZEPHYR_CMSIS_6 ?= "git://github.com/zephyrproject-rtos/CMSIS_6;protocol=https"
+SRC_URI_ZEPHYR_DHARA ?= "git://github.com/zephyrproject-rtos/dhara;protocol=https"
+SRC_URI_ZEPHYR_EDTT ?= "git://github.com/zephyrproject-rtos/edtt;protocol=https"
+SRC_URI_ZEPHYR_FATFS ?= "git://github.com/zephyrproject-rtos/fatfs;protocol=https"
+SRC_URI_ZEPHYR_HAL_ADI ?= "git://github.com/zephyrproject-rtos/hal_adi;protocol=https"
+SRC_URI_ZEPHYR_HAL_AFBR ?= "git://github.com/zephyrproject-rtos/hal_afbr;protocol=https"
+SRC_URI_ZEPHYR_HAL_AMBIQ ?= "git://github.com/zephyrproject-rtos/hal_ambiq;protocol=https"
+SRC_URI_ZEPHYR_HAL_ATMEL ?= "git://github.com/zephyrproject-rtos/hal_atmel;protocol=https"
+SRC_URI_ZEPHYR_HAL_BOUFFALOLAB ?= "git://github.com/zephyrproject-rtos/hal_bouffalolab;protocol=https"
+SRC_URI_ZEPHYR_HAL_ESPRESSIF ?= "git://github.com/zephyrproject-rtos/hal_espressif;protocol=https"
+SRC_URI_ZEPHYR_HAL_ETHOS_U ?= "git://github.com/zephyrproject-rtos/hal_ethos_u;protocol=https"
+SRC_URI_ZEPHYR_HAL_GIGADEVICE ?= "git://github.com/zephyrproject-rtos/hal_gigadevice;protocol=https"
+SRC_URI_ZEPHYR_HAL_INFINEON ?= "git://github.com/zephyrproject-rtos/hal_infineon;protocol=https"
+SRC_URI_ZEPHYR_HAL_INTEL ?= "git://github.com/zephyrproject-rtos/hal_intel;protocol=https"
+SRC_URI_ZEPHYR_HAL_MICROCHIP ?= "git://github.com/zephyrproject-rtos/hal_microchip;protocol=https"
+SRC_URI_ZEPHYR_HAL_NORDIC ?= "git://github.com/zephyrproject-rtos/hal_nordic;protocol=https"
+SRC_URI_ZEPHYR_HAL_NUVOTON ?= "git://github.com/zephyrproject-rtos/hal_nuvoton;protocol=https"
+SRC_URI_ZEPHYR_HAL_NXP ?= "git://github.com/zephyrproject-rtos/hal_nxp;protocol=https"
+SRC_URI_ZEPHYR_HAL_OPENISA ?= "git://github.com/zephyrproject-rtos/hal_openisa;protocol=https"
+SRC_URI_ZEPHYR_HAL_QUICKLOGIC ?= "git://github.com/zephyrproject-rtos/hal_quicklogic;protocol=https"
+SRC_URI_ZEPHYR_HAL_REALTEK ?= "git://github.com/zephyrproject-rtos/hal_realtek;protocol=https"
+SRC_URI_ZEPHYR_HAL_RENESAS ?= "git://github.com/zephyrproject-rtos/hal_renesas;protocol=https"
+SRC_URI_ZEPHYR_HAL_RPI_PICO ?= "git://github.com/zephyrproject-rtos/hal_rpi_pico;protocol=https"
+SRC_URI_ZEPHYR_HAL_SIFLI ?= "git://github.com/zephyrproject-rtos/hal_sifli;protocol=https"
+SRC_URI_ZEPHYR_HAL_SILABS ?= "git://github.com/zephyrproject-rtos/hal_silabs;protocol=https"
+SRC_URI_ZEPHYR_HAL_ST ?= "git://github.com/zephyrproject-rtos/hal_st;protocol=https"
+SRC_URI_ZEPHYR_HAL_STM32 ?= "git://github.com/zephyrproject-rtos/hal_stm32;protocol=https"
+SRC_URI_ZEPHYR_HAL_TDK ?= "git://github.com/zephyrproject-rtos/hal_tdk;protocol=https"
+SRC_URI_ZEPHYR_HAL_TELINK ?= "git://github.com/zephyrproject-rtos/hal_telink;protocol=https"
+SRC_URI_ZEPHYR_HAL_TI ?= "git://github.com/zephyrproject-rtos/hal_ti;protocol=https"
+SRC_URI_ZEPHYR_HAL_WCH ?= "git://github.com/zephyrproject-rtos/hal_wch;protocol=https"
+SRC_URI_ZEPHYR_HAL_WURTHELEKTRONIK ?= "git://github.com/zephyrproject-rtos/hal_wurthelektronik;protocol=https"
+SRC_URI_ZEPHYR_HAL_XTENSA ?= "git://github.com/zephyrproject-rtos/hal_xtensa;protocol=https"
+SRC_URI_ZEPHYR_HOSTAP ?= "git://github.com/zephyrproject-rtos/hostap;protocol=https"
+SRC_URI_ZEPHYR_LIBLC3 ?= "git://github.com/zephyrproject-rtos/liblc3;protocol=https"
+SRC_URI_ZEPHYR_LIBMCTP ?= "git://github.com/zephyrproject-rtos/libmctp;protocol=https"
+SRC_URI_ZEPHYR_LIBMETAL ?= "git://github.com/zephyrproject-rtos/libmetal;protocol=https"
+SRC_URI_ZEPHYR_LIBSBC ?= "git://github.com/zephyrproject-rtos/libsbc;protocol=https"
+SRC_URI_ZEPHYR_LITTLEFS ?= "git://github.com/zephyrproject-rtos/littlefs;protocol=https"
+SRC_URI_ZEPHYR_LORA_BASICS_MODEM ?= "git://github.com/zephyrproject-rtos/lora-basics-modem;protocol=https"
+SRC_URI_ZEPHYR_LORAMAC_NODE ?= "git://github.com/zephyrproject-rtos/loramac-node;protocol=https"
+SRC_URI_ZEPHYR_LVGL ?= "git://github.com/zephyrproject-rtos/lvgl;protocol=https"
+SRC_URI_ZEPHYR_MBEDTLS ?= "git://github.com/zephyrproject-rtos/mbedtls;protocol=https"
+SRC_URI_ZEPHYR_MCUBOOT ?= "git://github.com/zephyrproject-rtos/mcuboot;protocol=https"
+SRC_URI_ZEPHYR_MIPI_SYS_T ?= "git://github.com/zephyrproject-rtos/mipi-sys-t;protocol=https"
+SRC_URI_ZEPHYR_MLDSA_NATIVE ?= "git://github.com/zephyrproject-rtos/mldsa-native;protocol=https"
+SRC_URI_ZEPHYR_NANOPB ?= "git://github.com/zephyrproject-rtos/nanopb;protocol=https"
+SRC_URI_ZEPHYR_NET_TOOLS ?= "git://github.com/zephyrproject-rtos/net-tools;protocol=https"
+SRC_URI_ZEPHYR_NRF_HW_MODELS ?= "git://github.com/zephyrproject-rtos/nrf_hw_models;protocol=https"
+SRC_URI_ZEPHYR_NRF_WIFI ?= "git://github.com/zephyrproject-rtos/nrf_wifi;protocol=https"
+SRC_URI_ZEPHYR_OPEN_AMP ?= "git://github.com/zephyrproject-rtos/open-amp;protocol=https"
+SRC_URI_ZEPHYR_OPENTHREAD ?= "git://github.com/zephyrproject-rtos/openthread;protocol=https"
+SRC_URI_ZEPHYR_PERCEPIO ?= "git://github.com/zephyrproject-rtos/percepio;protocol=https"
+SRC_URI_ZEPHYR_PICOLIBC ?= "git://github.com/zephyrproject-rtos/picolibc;protocol=https"
+SRC_URI_ZEPHYR_PSA_ARCH_TESTS ?= "git://github.com/zephyrproject-rtos/psa-arch-tests;protocol=https"
+SRC_URI_ZEPHYR_REQMGMT ?= "git://github.com/zephyrproject-rtos/reqmgmt;protocol=https"
+SRC_URI_ZEPHYR_SEGGER ?= "git://github.com/zephyrproject-rtos/segger;protocol=https"
+SRC_URI_ZEPHYR_TF_M_TESTS ?= "git://github.com/zephyrproject-rtos/tf-m-tests;protocol=https"
+SRC_URI_ZEPHYR_TF_PSA_CRYPTO ?= "git://github.com/zephyrproject-rtos/tf-psa-crypto;protocol=https"
+SRC_URI_ZEPHYR_TF_PSA_CRYPTO_DRIVERS ?= "git://github.com/zephyrproject-rtos/tf-psa-crypto-drivers;protocol=https"
+SRC_URI_ZEPHYR_TRUSTED_FIRMWARE_A ?= "git://github.com/zephyrproject-rtos/trusted-firmware-a;protocol=https"
+SRC_URI_ZEPHYR_TRUSTED_FIRMWARE_M ?= "git://github.com/zephyrproject-rtos/trusted-firmware-m;protocol=https"
+SRC_URI_ZEPHYR_UOSCORE_UEDHOC ?= "git://github.com/zephyrproject-rtos/uoscore-uedhoc;protocol=https"
+SRC_URI_ZEPHYR_ZCBOR ?= "git://github.com/zephyrproject-rtos/zcbor;protocol=https"
+SRC_URI_ZEPHYR_ZEPHYR_XENLIB ?= "git://github.com/zephyrproject-rtos/zephyr-xenlib;protocol=https"
+
+SRC_URI_PATCHES ?= "\
+    file://0001-v4.5.0-x86-fix-efi-binary-generation-issue-in-cross-compila.patch;patchdir=zephyr \
+"
+
+SRC_URI = "\
+    ${SRC_URI_ZEPHYR};branch=${ZEPHYR_BRANCH};name=default;destsuffix=${P}/zephyr \
+    ${SRC_URI_ZEPHYR_ACPICA};name=acpica;nobranch=1;destsuffix=${P}/modules/lib/acpica \
+    ${SRC_URI_ZEPHYR_BABBLESIM_BASE};name=babblesim_base;nobranch=1;destsuffix=${P}/tools/bsim/components \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_CHANNEL_NTNCABLE};name=babblesim_ext_2G4_channel_NtNcable;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_channel_NtNcable \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_CHANNEL_MULTIATT};name=babblesim_ext_2G4_channel_multiatt;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_channel_multiatt \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_DEVICE_WLAN_ACTMOD};name=babblesim_ext_2G4_device_WLAN_actmod;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_device_WLAN_actmod \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_DEVICE_BURST_INTERFERER};name=babblesim_ext_2G4_device_burst_interferer;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_device_burst_interferer \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_DEVICE_PLAYBACK};name=babblesim_ext_2G4_device_playback;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_device_playback \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_LIBPHYCOMV1};name=babblesim_ext_2G4_libPhyComv1;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_libPhyComv1 \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_MODEM_BLE_SIMPLE};name=babblesim_ext_2G4_modem_BLE_simple;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_modem_BLE_simple \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_MODEM_MAGIC};name=babblesim_ext_2G4_modem_magic;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_modem_magic \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_2G4_PHY_V1};name=babblesim_ext_2G4_phy_v1;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_2G4_phy_v1 \
+    ${SRC_URI_ZEPHYR_BABBLESIM_EXT_LIBCRYPTOV1};name=babblesim_ext_libCryptov1;nobranch=1;destsuffix=${P}/tools/bsim/components/ext_libCryptov1 \
+    ${SRC_URI_ZEPHYR_BSIM};name=bsim;nobranch=1;destsuffix=${P}/tools/bsim \
+    ${SRC_URI_ZEPHYR_CMSIS};name=cmsis;nobranch=1;destsuffix=${P}/modules/hal/cmsis \
+    ${SRC_URI_ZEPHYR_CMSIS_DSP};name=cmsis-dsp;nobranch=1;destsuffix=${P}/modules/lib/cmsis-dsp \
+    ${SRC_URI_ZEPHYR_CMSIS_NN};name=cmsis-nn;nobranch=1;destsuffix=${P}/modules/lib/cmsis-nn \
+    ${SRC_URI_ZEPHYR_CMSIS_6};name=cmsis_6;nobranch=1;destsuffix=${P}/modules/hal/cmsis_6 \
+    ${SRC_URI_ZEPHYR_DHARA};name=dhara;nobranch=1;destsuffix=${P}/modules/lib/dhara \
+    ${SRC_URI_ZEPHYR_EDTT};name=edtt;nobranch=1;destsuffix=${P}/tools/edtt \
+    ${SRC_URI_ZEPHYR_FATFS};name=fatfs;nobranch=1;destsuffix=${P}/modules/fs/fatfs \
+    ${SRC_URI_ZEPHYR_HAL_ADI};name=hal_adi;nobranch=1;destsuffix=${P}/modules/hal/adi \
+    ${SRC_URI_ZEPHYR_HAL_AFBR};name=hal_afbr;nobranch=1;destsuffix=${P}/modules/hal/afbr \
+    ${SRC_URI_ZEPHYR_HAL_AMBIQ};name=hal_ambiq;nobranch=1;destsuffix=${P}/modules/hal/ambiq \
+    ${SRC_URI_ZEPHYR_HAL_ATMEL};name=hal_atmel;nobranch=1;destsuffix=${P}/modules/hal/atmel \
+    ${SRC_URI_ZEPHYR_HAL_BOUFFALOLAB};name=hal_bouffalolab;nobranch=1;destsuffix=${P}/modules/hal/bouffalolab \
+    ${SRC_URI_ZEPHYR_HAL_ESPRESSIF};name=hal_espressif;nobranch=1;destsuffix=${P}/modules/hal/espressif \
+    ${SRC_URI_ZEPHYR_HAL_ETHOS_U};name=hal_ethos_u;nobranch=1;destsuffix=${P}/modules/hal/ethos_u \
+    ${SRC_URI_ZEPHYR_HAL_GIGADEVICE};name=hal_gigadevice;nobranch=1;destsuffix=${P}/modules/hal/gigadevice \
+    ${SRC_URI_ZEPHYR_HAL_INFINEON};name=hal_infineon;nobranch=1;destsuffix=${P}/modules/hal/infineon \
+    ${SRC_URI_ZEPHYR_HAL_INTEL};name=hal_intel;nobranch=1;destsuffix=${P}/modules/hal/intel \
+    ${SRC_URI_ZEPHYR_HAL_MICROCHIP};name=hal_microchip;nobranch=1;destsuffix=${P}/modules/hal/microchip \
+    ${SRC_URI_ZEPHYR_HAL_NORDIC};name=hal_nordic;nobranch=1;destsuffix=${P}/modules/hal/nordic \
+    ${SRC_URI_ZEPHYR_HAL_NUVOTON};name=hal_nuvoton;nobranch=1;destsuffix=${P}/modules/hal/nuvoton \
+    ${SRC_URI_ZEPHYR_HAL_NXP};name=hal_nxp;nobranch=1;destsuffix=${P}/modules/hal/nxp \
+    ${SRC_URI_ZEPHYR_HAL_OPENISA};name=hal_openisa;nobranch=1;destsuffix=${P}/modules/hal/openisa \
+    ${SRC_URI_ZEPHYR_HAL_QUICKLOGIC};name=hal_quicklogic;nobranch=1;destsuffix=${P}/modules/hal/quicklogic \
+    ${SRC_URI_ZEPHYR_HAL_REALTEK};name=hal_realtek;nobranch=1;destsuffix=${P}/modules/hal/realtek \
+    ${SRC_URI_ZEPHYR_HAL_RENESAS};name=hal_renesas;nobranch=1;destsuffix=${P}/modules/hal/renesas \
+    ${SRC_URI_ZEPHYR_HAL_RPI_PICO};name=hal_rpi_pico;nobranch=1;destsuffix=${P}/modules/hal/rpi_pico \
+    ${SRC_URI_ZEPHYR_HAL_SIFLI};name=hal_sifli;nobranch=1;destsuffix=${P}/modules/hal/sifli \
+    ${SRC_URI_ZEPHYR_HAL_SILABS};name=hal_silabs;nobranch=1;destsuffix=${P}/modules/hal/silabs \
+    ${SRC_URI_ZEPHYR_HAL_ST};name=hal_st;nobranch=1;destsuffix=${P}/modules/hal/st \
+    ${SRC_URI_ZEPHYR_HAL_STM32};name=hal_stm32;nobranch=1;destsuffix=${P}/modules/hal/stm32 \
+    ${SRC_URI_ZEPHYR_HAL_TDK};name=hal_tdk;nobranch=1;destsuffix=${P}/modules/hal/tdk \
+    ${SRC_URI_ZEPHYR_HAL_TELINK};name=hal_telink;nobranch=1;destsuffix=${P}/modules/hal/telink \
+    ${SRC_URI_ZEPHYR_HAL_TI};name=hal_ti;nobranch=1;destsuffix=${P}/modules/hal/ti \
+    ${SRC_URI_ZEPHYR_HAL_WCH};name=hal_wch;nobranch=1;destsuffix=${P}/modules/hal/wch \
+    ${SRC_URI_ZEPHYR_HAL_WURTHELEKTRONIK};name=hal_wurthelektronik;nobranch=1;destsuffix=${P}/modules/hal/wurthelektronik \
+    ${SRC_URI_ZEPHYR_HAL_XTENSA};name=hal_xtensa;nobranch=1;destsuffix=${P}/modules/hal/xtensa \
+    ${SRC_URI_ZEPHYR_HOSTAP};name=hostap;nobranch=1;destsuffix=${P}/modules/lib/hostap \
+    ${SRC_URI_ZEPHYR_LIBLC3};name=liblc3;nobranch=1;destsuffix=${P}/modules/lib/liblc3 \
+    ${SRC_URI_ZEPHYR_LIBMCTP};name=libmctp;nobranch=1;destsuffix=${P}/modules/lib/libmctp \
+    ${SRC_URI_ZEPHYR_LIBMETAL};name=libmetal;nobranch=1;destsuffix=${P}/modules/hal/libmetal \
+    ${SRC_URI_ZEPHYR_LIBSBC};name=libsbc;nobranch=1;destsuffix=${P}/modules/lib/libsbc \
+    ${SRC_URI_ZEPHYR_LITTLEFS};name=littlefs;nobranch=1;destsuffix=${P}/modules/fs/littlefs \
+    ${SRC_URI_ZEPHYR_LORA_BASICS_MODEM};name=lora-basics-modem;nobranch=1;destsuffix=${P}/modules/lib/lora-basics-modem \
+    ${SRC_URI_ZEPHYR_LORAMAC_NODE};name=loramac-node;nobranch=1;destsuffix=${P}/modules/lib/loramac-node \
+    ${SRC_URI_ZEPHYR_LVGL};name=lvgl;nobranch=1;destsuffix=${P}/modules/lib/gui/lvgl \
+    ${SRC_URI_ZEPHYR_MBEDTLS};name=mbedtls;nobranch=1;destsuffix=${P}/modules/crypto/mbedtls \
+    ${SRC_URI_ZEPHYR_MCUBOOT};name=mcuboot;nobranch=1;destsuffix=${P}/bootloader/mcuboot \
+    ${SRC_URI_ZEPHYR_MIPI_SYS_T};name=mipi-sys-t;nobranch=1;destsuffix=${P}/modules/debug/mipi-sys-t \
+    ${SRC_URI_ZEPHYR_MLDSA_NATIVE};name=mldsa-native;nobranch=1;destsuffix=${P}/modules/crypto/mldsa-native \
+    ${SRC_URI_ZEPHYR_NANOPB};name=nanopb;nobranch=1;destsuffix=${P}/modules/lib/nanopb \
+    ${SRC_URI_ZEPHYR_NET_TOOLS};name=net-tools;nobranch=1;destsuffix=${P}/tools/net-tools \
+    ${SRC_URI_ZEPHYR_NRF_HW_MODELS};name=nrf_hw_models;nobranch=1;destsuffix=${P}/modules/bsim_hw_models/nrf_hw_models \
+    ${SRC_URI_ZEPHYR_NRF_WIFI};name=nrf_wifi;nobranch=1;destsuffix=${P}/modules/lib/nrf_wifi \
+    ${SRC_URI_ZEPHYR_OPEN_AMP};name=open-amp;nobranch=1;destsuffix=${P}/modules/lib/open-amp \
+    ${SRC_URI_ZEPHYR_OPENTHREAD};name=openthread;nobranch=1;destsuffix=${P}/modules/lib/openthread \
+    ${SRC_URI_ZEPHYR_PERCEPIO};name=percepio;nobranch=1;destsuffix=${P}/modules/debug/percepio \
+    ${SRC_URI_ZEPHYR_PICOLIBC};name=picolibc;nobranch=1;destsuffix=${P}/modules/lib/picolibc \
+    ${SRC_URI_ZEPHYR_PSA_ARCH_TESTS};name=psa-arch-tests;nobranch=1;destsuffix=${P}/modules/tee/tf-m/psa-arch-tests \
+    ${SRC_URI_ZEPHYR_REQMGMT};name=reqmgmt;nobranch=1;destsuffix=${P}/doc/reqmgmt \
+    ${SRC_URI_ZEPHYR_SEGGER};name=segger;nobranch=1;destsuffix=${P}/modules/debug/segger \
+    ${SRC_URI_ZEPHYR_TF_M_TESTS};name=tf-m-tests;nobranch=1;destsuffix=${P}/modules/tee/tf-m/tf-m-tests \
+    ${SRC_URI_ZEPHYR_TF_PSA_CRYPTO};name=tf-psa-crypto;nobranch=1;destsuffix=${P}/modules/crypto/tf-psa-crypto \
+    ${SRC_URI_ZEPHYR_TF_PSA_CRYPTO_DRIVERS};name=tf-psa-crypto-drivers;nobranch=1;destsuffix=${P}/modules/crypto/tf-psa-crypto-drivers \
+    ${SRC_URI_ZEPHYR_TRUSTED_FIRMWARE_A};name=trusted-firmware-a;nobranch=1;destsuffix=${P}/modules/tee/tf-a/trusted-firmware-a \
+    ${SRC_URI_ZEPHYR_TRUSTED_FIRMWARE_M};name=trusted-firmware-m;nobranch=1;destsuffix=${P}/modules/tee/tf-m/trusted-firmware-m \
+    ${SRC_URI_ZEPHYR_UOSCORE_UEDHOC};name=uoscore-uedhoc;nobranch=1;destsuffix=${P}/modules/lib/uoscore-uedhoc \
+    ${SRC_URI_ZEPHYR_ZCBOR};name=zcbor;nobranch=1;destsuffix=${P}/modules/lib/zcbor \
+    ${SRC_URI_ZEPHYR_ZEPHYR_XENLIB};name=zephyr-xenlib;nobranch=1;destsuffix=${P}/modules/lib/zephyr-xenlib \
+    ${SRC_URI_PATCHES} \
+"
+
+ZEPHYR_MODULES = "\
+${S}/modules/lib/acpica\;\
+${S}/tools/bsim/components\;\
+${S}/tools/bsim/components/ext_2G4_channel_NtNcable\;\
+${S}/tools/bsim/components/ext_2G4_channel_multiatt\;\
+${S}/tools/bsim/components/ext_2G4_device_WLAN_actmod\;\
+${S}/tools/bsim/components/ext_2G4_device_burst_interferer\;\
+${S}/tools/bsim/components/ext_2G4_device_playback\;\
+${S}/tools/bsim/components/ext_2G4_libPhyComv1\;\
+${S}/tools/bsim/components/ext_2G4_modem_BLE_simple\;\
+${S}/tools/bsim/components/ext_2G4_modem_magic\;\
+${S}/tools/bsim/components/ext_2G4_phy_v1\;\
+${S}/tools/bsim/components/ext_libCryptov1\;\
+${S}/tools/bsim\;\
+${S}/modules/hal/cmsis\;\
+${S}/modules/lib/cmsis-dsp\;\
+${S}/modules/lib/cmsis-nn\;\
+${S}/modules/hal/cmsis_6\;\
+${S}/modules/lib/dhara\;\
+${S}/tools/edtt\;\
+${S}/modules/fs/fatfs\;\
+${S}/modules/hal/adi\;\
+${S}/modules/hal/afbr\;\
+${S}/modules/hal/ambiq\;\
+${S}/modules/hal/atmel\;\
+${S}/modules/hal/bouffalolab\;\
+${S}/modules/hal/espressif\;\
+${S}/modules/hal/ethos_u\;\
+${S}/modules/hal/gigadevice\;\
+${S}/modules/hal/infineon\;\
+${S}/modules/hal/intel\;\
+${S}/modules/hal/microchip\;\
+${S}/modules/hal/nordic\;\
+${S}/modules/hal/nuvoton\;\
+${S}/modules/hal/nxp\;\
+${S}/modules/hal/openisa\;\
+${S}/modules/hal/quicklogic\;\
+${S}/modules/hal/realtek\;\
+${S}/modules/hal/renesas\;\
+${S}/modules/hal/rpi_pico\;\
+${S}/modules/hal/sifli\;\
+${S}/modules/hal/silabs\;\
+${S}/modules/hal/st\;\
+${S}/modules/hal/stm32\;\
+${S}/modules/hal/tdk\;\
+${S}/modules/hal/telink\;\
+${S}/modules/hal/ti\;\
+${S}/modules/hal/wch\;\
+${S}/modules/hal/wurthelektronik\;\
+${S}/modules/hal/xtensa\;\
+${S}/modules/lib/hostap\;\
+${S}/modules/lib/liblc3\;\
+${S}/modules/lib/libmctp\;\
+${S}/modules/hal/libmetal\;\
+${S}/modules/lib/libsbc\;\
+${S}/modules/fs/littlefs\;\
+${S}/modules/lib/lora-basics-modem\;\
+${S}/modules/lib/loramac-node\;\
+${S}/modules/lib/gui/lvgl\;\
+${S}/modules/crypto/mbedtls\;\
+${S}/bootloader/mcuboot\;\
+${S}/modules/debug/mipi-sys-t\;\
+${S}/modules/crypto/mldsa-native\;\
+${S}/modules/lib/nanopb\;\
+${S}/tools/net-tools\;\
+${S}/modules/bsim_hw_models/nrf_hw_models\;\
+${S}/modules/lib/nrf_wifi\;\
+${S}/modules/lib/open-amp\;\
+${S}/modules/lib/openthread\;\
+${S}/modules/debug/percepio\;\
+${S}/modules/lib/picolibc\;\
+${S}/modules/tee/tf-m/psa-arch-tests\;\
+${S}/doc/reqmgmt\;\
+${S}/modules/debug/segger\;\
+${S}/modules/tee/tf-m/tf-m-tests\;\
+${S}/modules/crypto/tf-psa-crypto\;\
+${S}/modules/crypto/tf-psa-crypto-drivers\;\
+${S}/modules/tee/tf-a/trusted-firmware-a\;\
+${S}/modules/tee/tf-m/trusted-firmware-m\;\
+${S}/modules/lib/uoscore-uedhoc\;\
+${S}/modules/lib/zcbor\;\
+${S}/modules/lib/zephyr-xenlib\;\
+"
+
+ZEPHYR_BRANCH = "v4.5-branch"
+PV = "4.5.0+git${SRCPV}"
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc
new file mode 100644
index 0000000..a2b2d14
--- /dev/null
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc
@@ -0,0 +1,70 @@
+# Exclude tests that fail to configure
+ZEPHYRTESTS:remove = " condvar \
+    events \
+    fatal \
+    fifo \
+    fpu_sharing \
+    lifo \
+    mbox \
+    mem_heap \
+    mem_pool \
+    mem_protect \
+    mem_slab \
+    msgq \
+    mutex \
+    pipe \
+    profiling \
+    sched \
+    semaphore \
+    stack \
+    threads \
+    tickless \
+    timer \
+    usage \
+    workq"
+
+# Exclude tests that are not currently compiling
+ZEPHYRTESTS:remove = "spinlock"
+
+ZEPHYRTESTS:remove:96b-avenger96 = "common device poll queue sleep"
+ZEPHYRTESTS:remove:stm32mp157c-dk2 = "common device poll queue sleep"
+
+# List of all available kernel tests
+ZEPHYRTESTS = " \
+    cleanup \
+    common \
+    condvar \
+    context \
+    device \
+    early_sleep \
+    events \
+    fatal \
+    fifo \
+    fpu_sharing \
+    lifo \
+    mbox \
+    mem_heap \
+    mem_protect \
+    mem_slab \
+    msgq \
+    mutex \
+    obj_tracking \
+    pending \
+    pipe \
+    poll \
+    profiling \
+    queue \
+    sched \
+    semaphore \
+    sleep \
+    sleep_convert \
+    spinlock \
+    stack \
+    threads \
+    tickless \
+    timeout \
+    timeout_pending \
+    timer \
+    usage \
+    workq \
+    "
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
index 0e12dad..56074d5 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-version.inc
@@ -11,4 +11,4 @@
 #   PREFERRED_VERSION_zephyr-kernel = "3.7.0"
 # A .bbappend can not override it, as it selects which version specific
 # include files are required while the recipe is parsed.
-PREFERRED_VERSION_zephyr-kernel ??= "4.4.0"
+PREFERRED_VERSION_zephyr-kernel ??= "4.5.0"
-- 
2.34.1

