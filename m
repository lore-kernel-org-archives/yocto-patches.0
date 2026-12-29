Received: from BL0PR03CU003.outbound.protection.outlook.com (BL0PR03CU003.outbound.protection.outlook.com [52.101.53.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.554.1798517116770219587
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:05:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=d0OVHYYV;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.53.64, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QFBOC9iXhjDVuw9eBvtlE7HaRvCmqG2tj49WcofquUuopDXW1KkUboYsHsZDmp87CsEoPf15JPfzCrsDtaHVT20cnFxKqcdjTJMbwjxpjCEJ+QYS4P1K/fUtYxILJ7wnLkFeOV6zhnr2/L9DYO3c+l8curtidkrFVv2mrNSAqdjrv8nCpSv/K/0zTZ87UQP/PMLw0B/1C7rs1/RkIlOFJWooGrFSQ3A56GgJUAOkiPYUwuxuN3V6KKsc5chgeuzHi1MgMlsNnJ4liqVaTDxCFmShwCSumGZotPL4VyXf+dVa0f587l+g6LuVLtrD3P7jR0cNtraZYiP/6YkvN9JS9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FT5SdiQJYIUX/Dd0p71+tZkoxVEBp1WNRMkuQ/67M0I=;
 b=XdcyatunHO7tu61byU7LX0zQoOLKfa6RlmaVMX18qg/r+FV88DnbGQfUIBOjSwrf5SC9eVaXNqeyL9r4J7pLCIv/dQrmSDXmYoLZ0Q7C95RtYpqmcYVbSCeeWfqO1aNrFcaaxAFBrRJpsSWoq+ve71kV/npHWA5nLh7h3xikfGDmPMGtPSd1ml7DwUt89x/C1VqPfkl4KhMj3PKOrroPd1ko24FCrY2TzxuCdzJ7wf3NkteVYyrJJjUQTYtEXOtV0DYKk5P+CK9K3tml0Q41Is5gGknlDWfLeBna0b6OcFCfOkjtI6vP3yg/pcgAxNbl4qgB8f/DCFYiYtYH4rGXnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FT5SdiQJYIUX/Dd0p71+tZkoxVEBp1WNRMkuQ/67M0I=;
 b=d0OVHYYVNnxNA5NfkiXYU3bxUryQX+Gag+ql5mN8zQodfVhWd2SjR13n+/7ddKfauRY+FPaIOI3gKt9LJbUWqVG86w3gO2Pb3chEG+wIEIuY5peqD5VZOob3rkjYopRtKIPekjqOmZfacKxydu3171Hxs4VZge98/DGSdbFaNGE=
Received: from BL1PR13CA0303.namprd13.prod.outlook.com (2603:10b6:208:2c1::8)
 by CH3PR12MB8331.namprd12.prod.outlook.com (2603:10b6:610:12f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 04:05:11 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:208:2c1:cafe::1d) by BL1PR13CA0303.outlook.office365.com
 (2603:10b6:208:2c1::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 29
 Dec 2026 04:05:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:11 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:09 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 20:05:09 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:05:09 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH v2 4/7] zephyr-kernel: Fix x86 EFI image generation with binutils 2.47
Date: Mon, 28 Dec 2026 21:05:05 -0700
Message-ID: <20261229040508.1216745-5-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
References: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|CH3PR12MB8331:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a1c2729-f92f-4328-ef37-08df6560ef69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|18002099003|22082099003|20052099010|10067099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: MmJDRLA7VVgEhSA4FrKCRVwmFV4GfeQGbIho2b8ZFDbambJyNsYthORa+ZlN1l75GWjjrqGbVIouHcV7yp2I7KuqB7DuVIvkN1GTMjbYINyvQtDPGZKaVYx9kGowJTH/HCMCCTKqac2clX4rUeOitSAuJ3uX/QZWWRZrTkKHOL/a3ZsYwCe80HyPfDcnTCXurqqrlDOk9lpgFnBLFmwuS7ORKJo60fQ/ixovqp7x0yHHyq1W3EN7h7Zlf8bw/QZBO9/9NepyQgu9uyXTYRQ8+V0JE5uLCjTrKbgSrXvtfH9zK0SlaLsD03Ak2kVJFgwCqZXQUCgVlElIJ7mdpvwH219xoY+qFLPUsIPX6Y1ewpkKaKSVPCcwGFAWNf5lbG01OzNH9fhRqCZG66XYBq385ZMlnIhX5M8gQ32gUMX5lClVW5WpuxHF+uyStoxEvwT+Qc5fRPvDZyDNffHtoWHbdE5ovDPEsrGCG14/7vnWl9VpFbSybtemT/rRBw09lIH8VIDVE+Dm4p25kh5y2URinhByYEzL7P8FiWDDMYk4HURhzMk5C8vJvIudK+tOLvXdsa8jeNo1fST73gAvdga84o6GVVCnExhVrn5Bu15VsR9UHTQi67LaTGoU6l5S4JDBzu660Awr8J5hCN8N0jy1clX7TeWcS2ENkmOveArytq2sfR4pyVbv63OqDVa/qsGTlrq7DTDNnrJO6D9gBrpvsA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(20052099010)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CtaY/r5eaPnVIlbUBWFCXJZrQudthkE4PuFnfQX9yBxciGPJzObs6acintJSD0V/zKAQ/WZyy8fxPHaurl9lz0Gk8rQ1++qpWT7dZ9DA4mwb5IyBXMCmMoki9xFCttHR6W3Z+N+vYU4dqkgr0uoCYgt5T9do7yETZq7GcH19+6kT4xNZ2B/EBonufAXvmcsbQmbLESRQ/Z8NS0tvbI1/w5+E0BIDu/gvVIJFND6vkqKyaXRFzy27jPmaUA2IxVKBm5uuCiuFlXJjIHWhq6rSGIffGdTn8sfYuTCSpKZM9nR558vWnaf8mGaJI1PD2WqgNPIee11Z8kJ8to5V80L54u+9sZ8oQ+yh+UugeUWz3zY2fyw3lTS212bSeCHy9C/4pkNYeUsPm1/BhdBKUuFFdRfvzWgLHoM2z/6g9GSci5ZdFB5uoSwCiD8VpO7HQGqW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:11.7494
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a1c2729-f92f-4328-ef37-08df6560ef69
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8331
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:05:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5836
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

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
Changes in v2:
- Use "<tool>, <model>" format for the AI-Generated tag as per the
  Yocto Project AI contribution policy.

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

