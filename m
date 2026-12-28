Received: from PH8PR06CU001.outbound.protection.outlook.com (PH8PR06CU001.outbound.protection.outlook.com [40.107.209.14])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22552.1798420797012121775
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:19:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=G+7+8qGf;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.209.14, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QCGkiz3NhMGSzWrWYI0WkifH6HKgiimdk9q+9Ydh9UXAuqq4iXEI+XmMxQ7Ra3gGKjHxfO725ph27XH0ok8oH19wkz+WxGVv4mpIxdljybUYw+gZ3VJqk9t2y/J+ScmlXMzlw8n+kDxUJxu+99KWs2tZs/2GQDUS5eVyJfNVoRDmhjzmlrW0ra35j/FHO5a/5Z7yOHQEW1OLuFAAuSfe4mHpus1KZoKoRfhw0n600Y2CNgntUOfepSOcYU+A809V09PlLeevIF15XdjyYMMKKJv7aeO33cxMTdAV5cpifliEaonQp0LM8a2tbsKxMTFw69/nGhOnAWtAJsOQTClhaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h7/oPw5LGDp00lcQ8WoPmx6WElC9YwpNbz3gPoTJQYQ=;
 b=gNCKvXmo/xbP9wXj3QQwSHTPMkvXabvLPGm1t/187kPMV/b/wHym71uaI0NTLXcfTcdpUuQBzdrUvPjPt4Q5W50wZjKIWiX+p34ySXQ9ObG6D10DCDq1jYaURGXd2KYeikePc1U1uGql0MY0E+XASnAq/mHAsqxY9/CL0n3hTAkeSIKtdrQ4kbUHXfM1P99WiQTINHtv3kkbkVqxetjDqTgMdHMMOYkH569MeEHjPEcIRj7YmvnCyHZqFLm+Ya0Xe65ihp5GohaYDL/LreRiFzrRTVJH+5ovRdXhIo2WovgntiiMva9Kgvie38QXql/55BcgKttS3q0Ci7AM2r0Jbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h7/oPw5LGDp00lcQ8WoPmx6WElC9YwpNbz3gPoTJQYQ=;
 b=G+7+8qGfgP1uAfq6KRQ5ZxGgGCTpfur0cTB9GrdKRN6qh2AxtaxaAMP3W1dhQFk2LhEFrpr0yO7wnMnsn0vJcsRXKRlPb3FVBryKc/84icTXDObfaobf4GlpQJJ9Weynn1j0nFcMZW2Q98zv0vz2EoBXfcQbbHqG+uGYCtCnzU0=
Received: from MW4PR04CA0286.namprd04.prod.outlook.com (2603:10b6:303:89::21)
 by MN0PR12MB6342.namprd12.prod.outlook.com (2603:10b6:208:3c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:19:52 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::4b) by MW4PR04CA0286.outlook.office365.com
 (2603:10b6:303:89::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 01:19:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 01:19:52 +0000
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
 Transport; Sun, 27 Dec 2026 19:19:49 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 4/7] zephyr-kernel: Fix x86 EFI image generation with binutils 2.47
Date: Sun, 27 Dec 2026 18:19:40 -0700
Message-ID: <20261228011943.3231793-5-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|MN0PR12MB6342:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e0af389-cb99-4ecc-7299-08df6480ac72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|23010399003|376014|1800799024|82310400026|36860700016|11063799006|56012099006|261009223027099003|3023799007|13003099007|18002099003|22082099003|261022075727099003|261022115727099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: bDctrN2jUeUeljCLEtATDz4pkeX9ZOhdptRI3lzIwLJPSsH8UfNKxr5XL9IfR2T65UOLSjqegy0aJNvByx7OhZKzVQB4yoyiSRODaDuF6UkXBodCSFBkkIE+Qu6S6mtQlt9BzoYN6zU5cvDCmzThWq3xLAwN3LmlWPD4erxyZr334A4CRE8vW9HfTXjv/FceQw5fUQEbCzwoLkFfpqelZJT/A80hufPUQBWVicW+QZZ9pBnreeEUaKFnZld4IqScdcvKDAvsQQMImrvY4zLl/MUP3TWDQShOHeZh5XWr2c3poitalj40kMwvMTc7dKyJI3g6EhyfgXbkT4fBWgQDe+6HzfikYxy00fM6tHMpKgH3CIJkCyruV0R6c9B2ESuGJ1IfirFt16NVcvgwk05QF06ZoQxQKMjacJe0hwPRjuKwYUbooz8B13U5GFwLvNBPmY3XSYNS6hO5Q/F1l2Ec52xeGrEiAjUtBgJgJ70eh5dmfBnWCHTIr84fczJY0KqMnZhBR7mjy6clqQHAcn6VcYRflcC/qv8PXGOgzRutlV9q5aFzIA2v38aIwBrdLDHQFLjVsyoTmTE2K12k5YS0SJG94w7VNhbnGEG80PHBmNjyOauNDLI9VJGEtU2Ki3/5r/+/5s7S5vRFjks1MLtsy4Uci9i4EO48xuGHP5F2RgR22UHusf8xE8fceREVqd8900qQplto2yAMiFj9lOew3A==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(11063799006)(56012099006)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(261022075727099003)(261022115727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: neNkz1e62oah99Fy/XgSQO1jZTih3WB57tA88Xy23REiJVGN9IEFZDHNNlOUaC63D+6hOh0TliN5zGf+ujSvqN64fb5psR5vh25xByQ7iEtciyLwLzV54xxxVm2jHTApYzLngbly4ey1eQ1e4GS2gD42Ehbaf5fHlu5cj7xpPakeuSOBmvxod9DadN5SJ8JP/0QONs5e4OpaSjOT5n+N242goG9xqecucJ3H4oK8fN4vdV612kdfMql8q1fK9Psm3bFKlhx2gAPQtV2AimP269jlFRNrisQoof/atdjx+5SmhPH3EDcvCpPyMOaxlvLVs0ZlSzCNQ6+69I2xCmi6wpQqWLF05CgPkC5m862GRvg95EllECI67rzKbdewm2EqGkXd0tvn1QYe8ZR7A/GCy0cNWS21hODUuIt7+WMaxiBsys+4dnTv8YVvvOOiXpHt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:52.0938
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e0af389-cb99-4ecc-7299-08df6480ac72
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6342
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5819
Content-Type: text/plain; charset="utf-8"

Building for intel-x86-64 fails when zefi.py converts zefi.elf to the
EFI image:

  x86_64-yocto-elf-objcopy: zefi.elf: file format not recognized

zefi.py uses "objcopy --target=efi-app-x86_64", which sets both the
input and output format, so objcopy tries to read zefi.elf as an EFI
application. Add a patch to use -O, which only sets the output format.

The code is the same in all supported Zephyr versions (3.7.0, 4.4.0
and 4.5.0), so apply the patch for every version.

The fix has been submitted upstream:
https://github.com/zephyrproject-rtos/zephyr/pull/130968

AI-Generated: GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 ...i-use-O-to-set-the-EFI-output-format.patch | 40 +++++++++++++++++++
 .../zephyr-kernel/zephyr-kernel-src.inc       |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-x86-zefi-use-O-to-set-the-EFI-output-format.patch

diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-x86-zefi-use-O-to-set-the-EFI-output-format.patch b/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-x86-zefi-use-O-to-set-the-EFI-output-format.patch
new file mode 100644
index 0000000..cc826fa
--- /dev/null
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/files/0001-x86-zefi-use-O-to-set-the-EFI-output-format.patch
@@ -0,0 +1,40 @@
+From ee4b60e71cfa4511614d6edd97fb1ca703f5d67b Mon Sep 17 00:00:00 2001
+From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
+Date: Fri, 25 Dec 2026 10:22:57 -0700
+Subject: [PATCH] arch: x86: zefi: use -O to set the EFI output format
+
+zefi.py converts zefi.elf to an EFI application with
+"objcopy --target=efi-app-x86_64". --target sets both the input and
+the output format, so objcopy also tries to read zefi.elf as an EFI
+application. The objcopy from binutils 2.47 rejects that and the build
+fails with:
+
+  objcopy: zefi.elf: file format not recognized
+
+Only the output has to be an EFI application, so use -O instead. With
+older binutils (2.38), both options produce identical output.
+
+Upstream-Status: Submitted [https://github.com/zephyrproject-rtos/zephyr/pull/130968]
+
+Assisted-by: GitHub Copilot:claude-opus-5.5
+Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
+---
+ arch/x86/zefi/zefi.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/arch/x86/zefi/zefi.py b/arch/x86/zefi/zefi.py
+index b98419f8a49..0dd69e5afb5 100755
+--- a/arch/x86/zefi/zefi.py
++++ b/arch/x86/zefi/zefi.py
+@@ -136,7 +136,7 @@ def build_elf(elf_file, include_dirs):
+                     "zefi.elf"], check = True)
+ 
+     # Convert it to a PE-COFF DLL.
+-    cmd = [args.objcopy, "--target=efi-app-x86_64",
++    cmd = [args.objcopy, "-O", "efi-app-x86_64",
+         "-j", ".text", "-j", ".reloc", "-j", ".data",
+         "zefi.elf", "zephyr.efi"]
+     verbose(" ".join(cmd))
+-- 
+2.34.1
+
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc
index 65a0498..55cabe8 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.inc
@@ -21,6 +21,10 @@ SRC_URI:append = "\
     ${@'file://0001-fix-unable-find-gen_kobject_list.py.patch;patchdir=zephyr' if bb.utils.vercmp_string(d.getVar('PREFERRED_VERSION_zephyr-kernel'), '4.2.0') >= 0 else ''} \
 "
 
+# objcopy from binutils 2.47 can not generate the x86 EFI image with
+# --target, needed by all supported Zephyr versions.
+SRC_URI:append = " file://0001-x86-zefi-use-O-to-set-the-EFI-output-format.patch;patchdir=zephyr"
+
 # python3-jsonschema-native is required starting from Zephyr 4.3.0
 DEPENDS += "\
     ${@'python3-jsonschema-native' if bb.utils.vercmp_string(d.getVar('PREFERRED_VERSION_zephyr-kernel'), '4.3.0') >= 0 else ''} \
-- 
2.34.1

