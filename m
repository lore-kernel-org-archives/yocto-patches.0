Received: from PH8PR06CU001.outbound.protection.outlook.com (PH8PR06CU001.outbound.protection.outlook.com [40.107.209.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.496.1798517117494843699
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:05:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=11Q3XUUR;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.209.17, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ovKfhT2QkS1h1VMLfbdWBXpV14+HDTKMztuTnHIr118EzsaEWJ+9ucAm11f4l6q3v7od6w7KjJMKG6rvT4kBKwzhKUcCdY9M4vNQtZbjz8v+7srWfvtNcVmEYN0nTQcKGmdy2sfrHZsZ8F0VKCSvC7GFV0kSe4X7U1jWdk7WwUj3z/assRTIlFQIXF0cy2AbkFZaj3T+5yrAZGx+gIChvarJ2vNS6vIzqXXKa74tmJz1ObV3eYVeatUnA9AbdavWWYoRXXIrrYAdJR+FQiwReu7TFP9zW1a2WSiQfeYRDsFcUmZ99GpCVMqZMqJaszL5yp1AdkjlX7r1OrWq0xNKTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jo2iDZhoHDFwBfDdF1U+xe8m1PRvlLbRMb8XxT1SLgQ=;
 b=exZKpynv9LLenFkqTcX7cv9W4ZJjcALMUyjNNGmcVVVq0Nt9ybH7sv+/WEztHCnlJ2GFkcyCEXR5eVEfD0s1yGWTP7elct/8B6MZgmaUvd+0cvteDLMiRo2P9U9QX2ogt0zAwcVZr2oO1IRqdQzpi33lvyqPZwTDu2TRqTbhQdP55tYlglevbag83QG0NKz771QVIygDRxBfEdAjzzgN9DkrZVyfrsiPW+ov8i/+djft2++jLoWQApU1MGYOJqP7m2eWczHGUGEfvCSEEg7xUBDcdNS/vuoSjC/AL1iIHEjAGGmDFuxznW/SnSM9jYpPAKKoTb2+KQpGMUdgK4H+Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jo2iDZhoHDFwBfDdF1U+xe8m1PRvlLbRMb8XxT1SLgQ=;
 b=11Q3XUUR8oriprZq/Y9WPy+uHwNp4VCkWmnFJHNFCdjmeMLzr9fwYjTxT4Z64vVpXOUyy2d7SViqBa3QfzuJBnsL3zFhyKsPSpIxZrCEnoVaoIzSWW++7NjrmsDdoLWiafcsJURBVWNhm9jZnsircgp3RnVP082XAhn5pb/0ijg=
Received: from CH0PR04CA0120.namprd04.prod.outlook.com (2603:10b6:610:75::35)
 by SA0PR12MB4430.namprd12.prod.outlook.com (2603:10b6:806:70::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 04:05:12 +0000
Received: from BL6PEPF0006C3E1.namprd02.prod.outlook.com
 (2603:10b6:610:75:cafe::7a) by CH0PR04CA0120.outlook.office365.com
 (2603:10b6:610:75::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Tue,
 29 Dec 2026 04:05:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E1.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:05:11 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:05:09 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:05:09 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH v2 5/7] zephyr-kernel-test: Exclude sleep_convert test for v4.5.0
Date: Mon, 28 Dec 2026 21:05:06 -0700
Message-ID: <20261229040508.1216745-6-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
References: <20261229040508.1216745-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E1:EE_|SA0PR12MB4430:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f67298f-72cf-4b54-d5dc-08df6560ef6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|18002099003|22082099003|20052099010|10067099003|261022075727099003|261022105027099003|261022115727099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: s3KquiNNzlRUYxWfGuO+uP500zLKWSohBaV2F1lF34FyjkcT+uw+4WOvo8J0fTzeadzr/mKrSTEkZoOX8T/Vy7ZzjCGerwnyAVwvHbcva9ja4vG7SnQjOGXpq1MTqXs2hBYa2V2/pUvhnXYPXbGKughJnjCnILDWkrnuV2c6br39xRAHzAMCMQmvBqf2DN5HA3bBe4v5Di9UqzcyeaULVATIvLaCULIf2+WggR1vAzrqMB96ZZnULow2agweqSxvnBgYxC+t8u9KIrIdOFuRO7W0YrByuzM11fJlmKRTCBXARx3Pik5i572gaWxPpCLjyHkdW+QTzLFU3ozwuhAe1NN0VcCkhSn6tv/O+OE8CJ1VhCZDKZOlgdTQAurP41cjxfVRfBl5xSUheJH0YjSPBvn2ZTjOZpnh0XkdYn/luNfh3GLVyZmUDHRY7lZP1hExsuYAAefu3dtM9VhqOUMHw5i1TJo1B1Bb/T17EyTOo+i40hBYly1WFc5/0GZRGP1SkW/uE2eBi01S9E1oVQpAmiG5QY01WYvBO8lYDkucKC0BRFbBEy0y8uhAd5nYQn9znLu4/KnQDEk4iQFBR5HQS5l8u5Wd9P6sGv1acHNQqiLd1WZyTBeyibMnFjlegosoNrOpWk4zzVNbyOE9fzIubj0pJG0imCICXazI6zECgpIrNYq34W37qaf+atYIEp1m1S6efUnZqFalLu34hDQilw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(20052099010)(10067099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fqcrH6rNlc4nmMWDvwqxP8UxqCTQcaeFIvCh7kLzRX/V5nE2pUV/4ONDQcOgCwr7l7245HxzpfVvnufoVzA8V9kMFiGlath/vn81ob/78J2MjHSTDrwRKvtHFz+r+aumJN3U35Yc4V0dZdqGpPMJWCXcKibD09S3gy6uubJ7HtSKH6LEfgKLpFxmZabRpp+Mk9YUXrXYjDMhxV7+PCUvmZL9oLw5PvwYwtpIND7l+Vb7Yx9HT9zMEnPOCZr/v4ziBseS1jTBY1gI7YvuqxD5Wzd95x4c3EzeiJQeHcV2j8BfKKmFjSzV0O6QeTFg0kKBNibL3i+8FJFZEBhcdHVRY/8z5NQMY6fWgmJqqgEOES4FVHGDonzHcauSYjEoKAe70n44ao9bjYQnOriPl55ZttfPbMh6EYPeneZjFiceuBTAoHQ9DDw7Sy4peIvtoiYn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:05:11.7898
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f67298f-72cf-4b54-d5dc-08df6560ef6f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4430
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:05:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5838
Content-Type: text/plain; charset="utf-8"

The sleep_convert kernel test, new in v4.5.0, fails do_compile on all
qemu machines (qemu-x86, qemu-cortex-m3, qemu-cortex-a9 and
qemu-cortex-a53). Its prj.conf enables CONFIG_COMPILER_WARNINGS_AS_ERRORS,
which makes the link use --fatal-warnings, so the "LOAD segment with RWX
permissions" warning from the Yocto toolchain linker becomes an error.
On qemu-cortex-a9 the build also fails earlier with GCC 16
-Werror=array-bounds.

Add it to the list of tests that are not currently compiling so that
zephyr-kernel-test-all builds and testimage can run.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
Changes in v2:
- Use "<tool>, <model>" format for the AI-Generated tag as per the
  Yocto Project AI contribution policy.

 .../recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc
index a2b2d14..d44c1ec 100644
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-test-4.5.0.inc
@@ -24,7 +24,7 @@ ZEPHYRTESTS:remove = " condvar \
     workq"
 
 # Exclude tests that are not currently compiling
-ZEPHYRTESTS:remove = "spinlock"
+ZEPHYRTESTS:remove = "spinlock sleep_convert"
 
 ZEPHYRTESTS:remove:96b-avenger96 = "common device poll queue sleep"
 ZEPHYRTESTS:remove:stm32mp157c-dk2 = "common device poll queue sleep"
-- 
2.34.1

