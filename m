Received: from SA9PR02CU001.outbound.protection.outlook.com (SA9PR02CU001.outbound.protection.outlook.com [40.93.196.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.495.1798517117321421331
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:05:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=KO0qrZ8C;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.93.196.24, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uJQzEk40c+kCCHl+IfSGAuuleRyAwu9CGlFsNzeT8m4hXa4YcnVYtUOT4ocbQgjCW9uHv8qI14Ktv/OzXKLluk8DV5kzXn4aUYhnHyO0zU4auEwof2M8NFOn/QeU2MAC25Sf0hH7Yjwn4LzbtvRtDCaefWSIYdNaadrcWC8YGmfJmk9P2O4MBaoUfK+3wIFUx1TfjP+us7jVL1kIdeVTyl38aYves11IYDzx3PRNrtbyeS+QDzW1Uau7eCMAS2ZoR2qAXOTVrUbqNbpisiBSIuq5+/7GkVMcSz1TJFr3iGUs4Zq4Itw8IPLtHx3FIPzLL5zqZV0qEuQG4RWqI1/Q3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Un92maVu1bfxbLT7447Yb4JGHDFnWGm2B07mW1ozEg=;
 b=SzIGJfZ8GWo0Sf9ReDAKfjZ/8+95u4cUTj8DPfuV9oxdPrw6BGwTbrDB3eQDD4e8nJx3VDNtfYZCK0ytG9o/Po8rt6CwHIzsNgiJCa4X5l2i1JGzZ28o0aqqQGedyeqofixDf5ToYsZBPA/NMLVaSrorgOvlwklOdaVKkgDPh25rTSAk1Cj980taESMxA9HBqWAdAUVC36qEMcM1XBY5d9IxL7xmPlyBnytQjNYrk4adcccCGINH73r5vJ0F/V1cLW95bekF62T6pdC1DWlOiSS8Y0CUp0A9Bkywl0D/6c3VLpBetuxDuC0e2AMBC/PsQbYR2nJY/99xT6oJY3lW+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Un92maVu1bfxbLT7447Yb4JGHDFnWGm2B07mW1ozEg=;
 b=KO0qrZ8CAlTk5GIgXHGN9B15p2LAdI6EYYtJzcYFCyAKp3YOozOUjxfTyZztcbOHu8M7btJ/9ET47kEdHmCCp77BNj/XYPaNvaRC/M41op/8LPBCj56yBgPmw51kI9vR3lGakXauh40NVlYohv8LEawqq/kKH3hZR/PdLJtycZ0=
Received: from LV3P220CA0071.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c5::19)
 by SJ1PR12MB6218.namprd12.prod.outlook.com (2603:10b6:a03:457::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 29 Dec
 2026 04:05:11 +0000
Received: from BN7PEPF000000A6.namprd05.prod.outlook.com
 (2603:10b6:408:2c5:cafe::3f) by LV3P220CA0071.outlook.office365.com
 (2603:10b6:408:2c5::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 04:05:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000A6.mail.protection.outlook.com (10.167.245.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:10 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:10 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:05:10 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH v2 6/7] generate-zephyr-machines: Remove recipe
Date: Mon, 28 Dec 2026 21:05:07 -0700
Message-ID: <20261229040508.1216745-7-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
References: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A6:EE_|SJ1PR12MB6218:EE_
X-MS-Office365-Filtering-Correlation-Id: c5768a68-6bf5-4631-9c0b-08df6560eea1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|23010399003|261223233116899003|376014|82310400026|18002099003|20052099010|22082099003|261028144727099003|260925021311599003|261102123227099003|261026121527099003|10067099003|261022115727099003|261022105027099003|260925021911599003|261026140227099003|261022075727099003|56012099006|261102130727099003|260925022911599003|261021123027099003|6133799003|261009223027099003|5023799004|11063799006|261021121427099003|3023799007;
X-Microsoft-Antispam-Message-Info: A9tX4XRjKdYvuUpOm9IXjkf9ACkw7fS0LiK3jTTEj9b3CNm8A0JK/8dS9KDYSINLoUDq+Ov8+ohXItVOa0cMu31zQBrMbDXY3doPhXfzpf0mLy0oxIOzJxbcf4Dh1AQVQY9vbjmxwh+G8aQtKFnLaXdp/2K3NSyvUBHyjWUUs4HjzVUQ94/s/3a0ij7AP7yVjv/0BOIErCxj+6UKCLu/TLNqk+qJ4H4ndhE+Rp67F75ZCvAAlceHywB3MafecW8u3Qd77iiUXYldhh5BUJ29cvDWsL1bXI9lX/kDPUaCyWQAPMDwQh6lCpEwhHESzDcqNTh6lF7Ml386IkpzKIyxc2Re5wa3CWInrgK6Z0EGSIiZ1wySWVgEEKTsHZ+GcEwYDgYedrSWFu94QPzJ12ASnN8CC4BZAx/gzrgN7T4za9RijJ2T206L/wr88hR77by19ZML0+Nq16OMljz6IruRBQ88rArzQaVEYmuFDNjUU7pdVKOP+4TseFsCvsUHropJcXjddto7+FsTV1M90w5xh4Wh4VxkBseuxnTeGp+TDlbtxgZM10meV85cuIWcogP8z+AUbgt4ais9Itsp1Vd+8aHz1k/YYJ2yF2tc4jXr8782JWJzvBiAIegdt1vSWP4GGhfZEhSDic198f8qsqtBZN6JNAJ0tDGMXnQYGIRoQwMRHTM0DbkWS6M4TIquj44J8R3HJPg9NJOL67lzS2ETLQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(261223233116899003)(376014)(82310400026)(18002099003)(20052099010)(22082099003)(261028144727099003)(260925021311599003)(261102123227099003)(261026121527099003)(10067099003)(261022115727099003)(261022105027099003)(260925021911599003)(261026140227099003)(261022075727099003)(56012099006)(261102130727099003)(260925022911599003)(261021123027099003)(6133799003)(261009223027099003)(5023799004)(11063799006)(261021121427099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AI5X2MOpThkmMtEWWEn27IgdXE+d8f246H1tfx3PamiJCEA8JFfDbnVWpU88SHLKklcVLrEzlyT5PjQqnUxGNMWizf0z+z8c6/L3e+3f9XbL5Y+OUEQJK7+pLBDwhXZb5ApoNhmb1c1by865RR7Zl0V14vdCLbxEt6W5kB46QtgSgq000InYIjHna9RLD6MWzBo551fv5aQKZp3P54v+/1M3qqNAyTdM4Xeh0JLjsNXMZSASnJLzq8ZcmY5iO/MiAObPbO/ZmWxJxkROEljLDBRhTv97l9iZ3DmcypbsRJ57K7E7b7GU+55j/jsBUjOeRiG9OiVjAQ6X/9QYR+ZpBO2W8wXAoeuWjhhu7X8qRmfR9gwPCS+x9gWnInqRAaRXx3L9bOKPJcmVIqLU8ZSJQ8rnBs2xip4vmvo/XtcA4obvd1iUONed2PqRNkuRbe3E
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:10.4341
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5768a68-6bf5-4631-9c0b-08df6560eea1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6218
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:05:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5837
Content-Type: text/plain; charset="utf-8"

The generate-zephyr-machines recipe is no longer supported. It depends
on west-native, which no layer provides, so it cannot be built and it
makes yocto-check-layer fail for meta-zephyr-bsp:

  ERROR: Nothing PROVIDES 'west-native' (but .../generate-zephyr-machines.bb
  DEPENDS on or otherwise requires it).

This breaks the test_world, test_world_inherit_class,
test_machine_signatures and test_machine_world checks. Its Zephyr patch
adding CONFIG_OEMACHINE_EXPORTS is also not part of upstream Zephyr.

Remove the recipe, its patch and the README section that describes it.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
Changes in v2:
- Use "<tool>, <model>" format for the AI-Generated tag as per the
  Yocto Project AI contribution policy.

 README.md                                     |  17 --
 ...xport-an-OpenEmbedded-machine-config.patch | 184 ------------------
 .../meta/generate-zephyr-machines.bb          |  43 ----
 3 files changed, 244 deletions(-)
 delete mode 100644 meta-zephyr-bsp/recipes-meta/meta/files/0001-zephyr-Export-an-OpenEmbedded-machine-config.patch
 delete mode 100644 meta-zephyr-bsp/recipes-meta/meta/generate-zephyr-machines.bb

diff --git a/README.md b/README.md
index e66f158..d28c4ff 100644
--- a/README.md
+++ b/README.md
@@ -189,23 +189,6 @@ or
     $ MACHINE=qemu-cortex-m3 bitbake zephyr-kernel-test-all -c testimage
 ```
 
-## Generating OE Machines based on Zephyr board definitions
-
-We currently have a recipe called generate-zephry-machines which will go through
-and attempt to create an OE machine conf file for every board in Zephyr.
-
-This is run via:
-```
-MACHINE=qemu-x86 bitbake generate-zephyr-machines
-```
-
-The output is then put in the normal deploy dir. This recipe is really only
-useful for maintainers. There is currently no way to use the Zephyr board 
-definition in a single step build. So if you wish to regenerate those machines,
-you will need to run the above, copy the conf files from the deploy dir to the
-machine conf directory and then run your build. This shouldn't need to happen 
-often.
-
 ## Generating new Zephyr recipe versions
 
 The script meta-zephyr-core/scripts/generate-version.py is used to generate
diff --git a/meta-zephyr-bsp/recipes-meta/meta/files/0001-zephyr-Export-an-OpenEmbedded-machine-config.patch b/meta-zephyr-bsp/recipes-meta/meta/files/0001-zephyr-Export-an-OpenEmbedded-machine-config.patch
deleted file mode 100644
index 961fd8e..0000000
--- a/meta-zephyr-bsp/recipes-meta/meta/files/0001-zephyr-Export-an-OpenEmbedded-machine-config.patch
+++ /dev/null
@@ -1,184 +0,0 @@
-From 8f16c15ad4e791638928beaeace86feb44623569 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Eil=C3=ADs=20N=C3=AD=20Fhlannag=C3=A1in?=
- <elizabeth.flanagan@huawei.com>
-Date: Mon, 18 Oct 2021 13:17:38 +0100
-Subject: [PATCH] zephyr: Export an OpenEmbedded machine config
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-This commit abuses cmake to attempt to figure out the OE tune file
-required and automatically generates an OpenEmbedded machine definition.
-
-We're basically abusing the same mechanism zephyr uses to export
-Makefile build information. When using this, you will need to point
-to a layer with a conf/machine in it (most likely oe-core).
-
-For testing purposes, I generate the machine confs like so:
-
-rm -rf build/*;
-for x in `west boards`;
-do
-west build -d build/$x --cmake-only -b $x samples/hello_world -- \
-    -DCONFIG_OEMACHINE_EXPORTS=y \
-    -DMETA_OE_BASE:STRING="/home/pidge/poky/meta/";
-done
-
-Not upstreaming this as it's only really appropriate for our needs.
-
-Upstream-Status: Inappropriate [other]
-
-Signed-off-by: Eilís Ní Fhlannagáin <elizabeth.flanagan@huawei.com>
----
- CMakeLists.txt                         |   6 ++
- Kconfig.zephyr                         |   5 ++
- cmake/oemachine_exports/CMakeLists.txt | 107 +++++++++++++++++++++++++
- 3 files changed, 118 insertions(+)
- create mode 100644 cmake/oemachine_exports/CMakeLists.txt
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 242e30cd2e..b19a908f03 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1647,3 +1647,9 @@ add_subdirectory_ifdef(
-   CONFIG_MAKEFILE_EXPORTS
-   cmake/makefile_exports
-   )
-+
-+# Finally export all build flags from Zephyr
-+add_subdirectory_ifdef(
-+  CONFIG_OEMACHINE_EXPORTS
-+  cmake/oemachine_exports
-+  )
-diff --git a/Kconfig.zephyr b/Kconfig.zephyr
-index 42d2d163cf..16eacb4382 100644
---- a/Kconfig.zephyr
-+++ b/Kconfig.zephyr
-@@ -455,6 +455,11 @@ config MAKEFILE_EXPORTS
- 	  Generates a file with build information that can be read by
- 	  third party Makefile-based build systems.
- 
-+config OEMACHINE_EXPORTS
-+	bool "Generate machine configs to be used by OpenEmbedded and the Yocto Project"
-+	help
-+	  Generates a machine configureation for OpenEmbedded and the Yocto Project.
-+
- endmenu
- endmenu
- 
-diff --git a/cmake/oemachine_exports/CMakeLists.txt b/cmake/oemachine_exports/CMakeLists.txt
-new file mode 100644
-index 0000000000..8326f2271f
---- /dev/null
-+++ b/cmake/oemachine_exports/CMakeLists.txt
-@@ -0,0 +1,107 @@
-+# Copyright (c) 2021 Huawei Inc.
-+# SPDX-License-Identifier: Apache-2.0
-+
-+string(REPLACE _ - OE_BOARD ${BOARD})
-+
-+if("${ARCH}" STREQUAL "arm")
-+  if(CONFIG_CPU_CORTEX_M0)
-+    set(OE_TUNE tune-cortexm0)
-+  elseif(CONFIG_CPU_CORTEX_M0PLUS)
-+    set(OE_TUNE tune-cortexm0plus)
-+  elseif(CONFIG_CPU_CORTEX_M1)
-+    set(OE_TUNE tune-cortexm1)
-+  elseif(CONFIG_CPU_CORTEX_M3)
-+    set(OE_TUNE tune-cortexm3)
-+  elseif(CONFIG_CPU_CORTEX_M4)
-+    set(OE_TUNE tune-cortexm4)
-+  elseif(CONFIG_CPU_CORTEX_M7)
-+    set(OE_TUNE tune-cortexm7)
-+  elseif(CONFIG_CPU_CORTEX_M23)
-+    set(OE_TUNE tune-cortexm23)
-+  elseif(CONFIG_CPU_CORTEX_M33)
-+    if    (CONFIG_ARMV8_M_DSP)
-+      set(OE_TUNE tune-cortexm33)
-+    else()
-+      set(OE_TUNE tune-cortexm33plusnodsp)
-+    endif()
-+  elseif(CONFIG_CPU_CORTEX_M55)
-+    if    (CONFIG_ARMV8_M_DSP)
-+      set(OE_TUNE tune-cortexm55)
-+    else()
-+      set(OE_TUNE tune-cortexm55plusnodsp)
-+    endif()
-+  elseif(CONFIG_CPU_CORTEX_R4)
-+    set(OE_TUNE tune-cortexr4)
-+  elseif(CONFIG_CPU_CORTEX_R5)
-+    set(OE_TUNE tune-cortexr5)
-+  elseif(CONFIG_CPU_CORTEX_R7)
-+    set(OE_TUNE tune-cortexr7)
-+  else()
-+    message(FATAL_ERRORO "We currently do not support outputting build configuration for machines without GCC_M_CPU" )
-+  endif()
-+elseif("${ARCH}" STREQUAL "arm64")
-+  if(CONFIG_CPU_CORTEX_A53)
-+    set(OE_TUNE tune-cortexa53)
-+  elseif(CONFIG_CPU_CORTEX_A72)
-+    set(OE_TUNE tune-cortexa72)
-+  elseif(CONFIG_CPU_CORTEX_R82)
-+    set(OE_TUNE arch-armv8a)
-+  endif()
-+elseif("${ARCH}" STREQUAL "arc")
-+    set(OE_TUNE tune-arc)
-+elseif("${ARCH}" STREQUAL "x86")
-+  if(CONFIG_X86_64)
-+    set(OE_TUNE tune-core2)
-+    set(DEFAULT_TUNE core2-64)
-+  else()
-+    set(OE_TUNE tune-corei7)
-+    set(DEFAULT_TUNE core2-32)
-+  endif()
-+elseif("${ARCH}" STREQUAL "nios2")
-+    set(OE_TUNE tune-nios2)
-+else()
-+  message(FATAL_ERRORO "We currently do not support outputting build configuration for ${ARCH}" )
-+endif()
-+
-+if("${ARCH}" STREQUAL "arm")
-+    if (NOT DEFAULT_TUNE)
-+        string(REPLACE "tune-" "" DEFAULT_TUNE ${OE_TUNE})
-+    endif()
-+endif()
-+
-+string (REPLACE ";" "\n" MACHINE_OVERRIDES "${MACHINE_OVERRIDES}")
-+
-+execute_process(
-+    COMMAND bash "-c" "cd ${META_OE_BASE}; find . -name ${OE_TUNE}.inc"
-+    OUTPUT_VARIABLE OE_REQUIRES
-+    OUTPUT_STRIP_TRAILING_WHITESPACE)
-+
-+if(OE_REQUIRES)
-+    string(REPLACE "./" "require conf/machine/" OE_REQUIRES ${OE_REQUIRES})
-+else()
-+    message(FATAL_ERRORO "We were unable to find a tuning for this board. # GCC_M_CPU: ${GCC_M_CPU}\n# ARCH: ${ARCH}\n# BOARD: ${BOARD}\n" )
-+endif()
-+
-+if(DEFAULT_TUNE)
-+    set(DEFAULT_TUNE_STR "DEFAULTUNE ?= \"${DEFAULT_TUNE}\"")
-+endif()
-+
-+set(exports
-+"#@TYPE: Machine
-+#@NAME: ${OE_BOARD}
-+#@DESCRIPTION: Machine configuration for ${OE_BOARD} ${BUILD_VERSION_STR}
-+#
-+# This file is autogenerated.
-+
-+${OE_REQUIRES}
-+
-+ARCH:${OE_BOARD} = \"${ARCH}\"
-+
-+${DEFAULT_TUNE_STR}
-+"
-+  )
-+
-+file(GENERATE
-+  OUTPUT  ${CMAKE_BINARY_DIR}/${OE_BOARD}.conf
-+  CONTENT "${exports}"
-+)
--- 
-2.25.1
-
diff --git a/meta-zephyr-bsp/recipes-meta/meta/generate-zephyr-machines.bb b/meta-zephyr-bsp/recipes-meta/meta/generate-zephyr-machines.bb
deleted file mode 100644
index 57718f0..0000000
--- a/meta-zephyr-bsp/recipes-meta/meta/generate-zephyr-machines.bb
+++ /dev/null
@@ -1,43 +0,0 @@
-# SPDX-FileCopyrightText: Huawei Inc.
-# SPDX-License-Identifier: Apache-2.0
-FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
-
-ZEPHYR_INHERIT_CLASSES += "zephyr cmake zephyr-sample"
-
-inherit ${ZEPHYR_INHERIT_CLASSES}
-
-SRC_URI:append = " file://0001-zephyr-Export-an-OpenEmbedded-machine-config.patch"
-
-ZEPHYR_SRC_DIR = "${S}/samples/hello_world"
-
-OECMAKE_SOURCEPATH = "${ZEPHYR_SRC_DIR}"
-
-OECMAKE_GENERATOR_ARGS += "-c"
-
-# This is a bad assumption, but for now, it's what we have to find the meta-oe directory
-MACHINE_TUNINGS ?= "${COREBASE}/meta/conf/machine"
-
-EXTRA_WEST += "-DCONFIG_OEMACHINE_EXPORTS=y -DMETA_OE_BASE:STRING='${MACHINE_TUNINGS}'"
-
-DEPENDS += "west-native"
-
-do_compile() {
-    cd ${S}
-    for machine in $(west boards);
-    do
-        bbnote "Generating $machine"
-        rm -rf {B}/$machine
-        west build -d ${B}/$machine --cmake-only -b $machine samples/hello_world -- \
-        ${EXTRA_WEST}|| bbwarn "$machine machine def failed";
-    done
-}
-
-do_deploy () {
-    cd ${S}
-    for machine in $(west boards);
-    do
-        oe_board_name=$(echo $machine|sed 's/_/-/g')
-        bbnote "Copying ${machine} to ${DEPLOY_DIR}"
-        install -D ${B}/$machine/$oe_board_name.conf ${DEPLOYDIR}/$oe_board_name.conf || bbwarn "No $oe_board_name.conf found. Skipping.";
-    done
-}
-- 
2.34.1

