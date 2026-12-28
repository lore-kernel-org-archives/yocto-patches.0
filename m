Received: from CO1PR03CU002.outbound.protection.outlook.com (CO1PR03CU002.outbound.protection.outlook.com [52.101.46.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22553.1798420800256341489
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:20:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=LrGuIpQl;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.46.49, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ITUvniNc9bJHIIVP7Fy7DoPKqdOhdVwNIikZbNuHRvbjieMR1qaXqhWd1I16VWZ2zd1nn6nwv/dUmsULnZoT2dzX2lGpsk6cd5YUGaiH/kYIQMg/5ZFX3FBxQYUCGTj0e8HPX/I1EA1h+gPXwSTChvHbXXMFo6J7x9+VZtaIfNd/P/OGGT7+yxbpdwnc2EhrpqlKIfsP0DXTyRMP/2B5qVe4fAiKj3hP3kF27fqJHsLx5bBja8A1CLjaysoHNsoR94KnKE5UpwJwwR7n0UK6X7qiTeMrZQhMxj9yTIgFHuLTTeoc0dhQ7Kacz8jrLXwgWpwTJ6F2McsW54qg+onuYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=995dhqfixIZ7ERxZYt5Ko/W2A/saSQ5m0hsVILI5/Zg=;
 b=F4nKaGp/bLsvGskJLf3HoIo4j/QX2APwYU+gkUtbO8aWy0KyZfBOaRfC1c4M9dA4uk4wtOvX6/+G/EZRcQMQMCMh2QWq4FTcprR+QqPuK/aleAdlTIjkeoS/Ljxg+fCjGZdq2eOuqVq4fgreiPOlqMc5isdYYl+3Eukv9IzUJ/DQcvTJ9vHybuiqqQbOujV9SWA3/7SQBRd+grik47UbIqMkT8K/YUPmrMI7WReetFT7ZdwiU0xv7rKS4M4hBgTrUAFIFJqn3/PlGEHP1mPlJoKoZ6JsNa36L0xV73zAht0x21GLNrCNnGH8lOvSJs/zN4jT/Q37ujzR+nbqw2h6EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=995dhqfixIZ7ERxZYt5Ko/W2A/saSQ5m0hsVILI5/Zg=;
 b=LrGuIpQl5ubNw/Mmc037+NvbQ6skSgJTjmk+vOnv/i4dfbI8lV4xfiaz/W7ZmPaakvQVwHmGwJ7tHywd02EKRQP/ZIi+LgT3bfxqnF3cnRxk2Lg56B/6n1tAzfEKQBF9JmUlECQtJA4aRuhJqJuia2V9Uypzc+oyznKcZzum5Eg=
Received: from MW4PR04CA0293.namprd04.prod.outlook.com (2603:10b6:303:89::28)
 by CY8PR12MB7636.namprd12.prod.outlook.com (2603:10b6:930:9f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:19:54 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::70) by MW4PR04CA0293.outlook.office365.com
 (2603:10b6:303:89::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:53 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:50 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 17:19:50 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:50 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 6/7] generate-zephyr-machines: Remove recipe
Date: Sun, 27 Dec 2026 18:19:42 -0700
Message-ID: <20261228011943.3231793-7-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|CY8PR12MB7636:EE_
X-MS-Office365-Filtering-Correlation-Id: 907b967c-2910-47a1-07cc-08df6480ad76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022115727099003|260925021911599003|260925021311599003|260925022911599003|261102130727099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: gH3bDKmoifbFhcaxMWUCQV4WjmgGd+sCw7PvAza8X9aNDHhrLgse3RLyzQkU2/jA1W0u8giAlmQA4+l0e8FBVIIG/boV10hTdPChE88eK5b9En7kEzOSm41pmlm7/f1a64J0YVnmfyM5sqsmBMyBLHnxccxSubqypOmJnugq21fb++caPSDabxaX6hcq9SvY2pcAHmG8defYWDMXGPvshmPnAJj2bqDskreU88jF6LmBsaRuL7ARLQSgNASPnX+50CfEhZwU1KpA1t16JH5EDSt2wMDQtLrHskgC1umFzQmBHMfAw5gBviGU2XO8QxbsXTOyacy31t7RC8KIdHFgMXvOCrt40VEwmkxEI16Z77r3TYa6GWgEkFqtbsIL68YwljyJMNrhhd+EZQILptjSh4TjN6fJeIFPShOAdkWD5v2a44eq9CInhP3yMamKyBGMiak66CoNpmjVgEzpr1dtnFM18QR+QiDB43btisPG9xSfwzwxo5DjgpWnNchI47o7bCyAoqNFqDr3KEuqleOehAsEC08sMeJjIyFZDHh7xnsc2IYMuUU9CbmHi2b+ijZZ9tdTcsYwO6nRbX5sA68eNncU+AyjfBzvvoY0Hjp+HboegGZ4QYihU6Ts6f13pbB1LP+0tgvg17TAldrQ7g659qKftQVD3729PyTYZT1cqRhs5PSlAbZ1qmv6a+CwPCgVu2M0CRkQpWvHwnjX0KuwWg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022115727099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102130727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ns+3Mp1gwflOGQKNBYzzmsFE0+2jEcreMcwPCEn56uc4dHJb6+XAEZbRxzKNICG7ILG43Sf2o7IOraNuEv02Pb6C2nZRqygqw3IzEc+OIQ40G/s8SJeUyLkxVqZe+9+gL5tcq4C0ILAdlg72/I8WzaW3/uILtKuK9J4s6UbSkSWVoU582HNeaKEYhaBzBCgG+1SlM0wKCs7J68ZTeyMuw4Vlm4ebAQVtDRYiHeMpbAJWD/ybHH+ftWwzRZzbnElsQEan9UeFSqh9bbfMVKaNCHPOE79DYA5TU058xo9zMbrwU1L4AhyIV3GOXQEj9Xz7W+YEEhDaoP/MIAu+Z3yltrRuy+9TpX8YpPNX0oj0lTLdA7+aSWpbAFK6crds82NA0zT2ocQNe4kRQO+gE4h+4whnW2uwxfIkzjmMKdRyxmNSwUusyoJ9XwsnqyOK55+8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:53.7278
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 907b967c-2910-47a1-07cc-08df6480ad76
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7636
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5822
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

AI-Generated: GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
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

