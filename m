Received: from BN1PR04CU002.outbound.protection.outlook.com (BN1PR04CU002.outbound.protection.outlook.com [52.101.56.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22474.1798420798062453638
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 17:19:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=lVlwu1eg;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.56.9, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CDi/cElxWdRXRcNX1VjNEag4dGeJWw/iISbxuA455LdqBpXHUzUyW6crKKwgNdw0rJ8qmp2mbyQ2uJ15pnmkxJG8O0c+EsAtRpiW9ivBymHidaXWKpTSFR1G8LHT+iQTgJit5Scje6gH64FxQy7x++N6jTYXXfwrLC9I3VLWQ8FfdLG2xL/rWdSXDB5ujeUYlo0UwWG5CTUwVaCiQj6cC2pAJiV6rXmItIB0gIJrb+i6Io9XlgCL68x1Uob4l1f782kC4OpnB62q1t3638EN7+xxTSeUv0uo0/mDJe5/vuYzTDLA/qSZvyFYrZZAf/qH69OjgvGP7s95+DFK8C0ipw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oGqKSBaiS3Xiy4o5I+0JNriE0thzl/Cc/ihWkwXql0c=;
 b=Rz1LI4YRL6WNu8aaz0AaLmFrMMJ48pHamKzr+RwvRGquD3z+SvoOrQ8QfPOKdS9RX8f6+yXqW2duVR8A6cNqrl+8QoNK+Wt2NO05L6bLh0zdLHn7hUz50Eyd8cec4gHBKNPHcYFwarBTN9qt0C0ru41/EETS5oEeOVKIS9cZkt+UwXtGv+ErbMn9UN5oXPg1LmEPEDjphxNYkiP5wx5u3GodESMihPIqoRpAlXX+qk9CpECK1JAWY6b1zoTNQfQHhfDM91fW1u46PTgUvCOCLQ48p6R5jfk7ajEijvPUaZm+rtBExdku7ShsJ9qqlvOGZOA0GM2Ce6B6yYGxg7NI+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oGqKSBaiS3Xiy4o5I+0JNriE0thzl/Cc/ihWkwXql0c=;
 b=lVlwu1egJrwE508vyw6tBIhQFeEHQHh4JSHfZWhrlJJUPAzYCmvVB51XYA4wUKNAcisbSBw68Gp9d2bupcG9YIHywRAzMfex/rtXkTfDObtiz1gE35LeMwjt6PqJitjf/GbmfiHMVXXrS30CMyP7aIf5KVEpkzbZKA/1+K4G+O4=
Received: from MW4PR04CA0281.namprd04.prod.outlook.com (2603:10b6:303:89::16)
 by CH3PR12MB8659.namprd12.prod.outlook.com (2603:10b6:610:17c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:19:53 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::70) by MW4PR04CA0281.outlook.office365.com
 (2603:10b6:303:89::16) with Microsoft SMTP Server (version=TLS1_3,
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
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 19:19:50 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 17:19:50 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 27 Dec 2026 19:19:50 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][master][PATCH 5/7] zephyr-kernel-test: Exclude sleep_convert test for v4.5.0
Date: Sun, 27 Dec 2026 18:19:41 -0700
Message-ID: <20261228011943.3231793-6-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|CH3PR12MB8659:EE_
X-MS-Office365-Filtering-Correlation-Id: e1223af4-f60b-45dd-fbe9-08df6480ace1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022115727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7lAzhCzXmLW8kM1a3fvpCAtX69MleTv4sUlII3bvniT9BxIAHfrBhE2pPvyAOwW2HPLLsjmFNIZvq/Dy4kxPeBoWQw3iyTXp53qGIsAFzivRLbOQ3qcqp2iyl/TdIQzPGChPEv5us/4lpQNoX0UVqyr0+kdvpREjqPZckSARGGBA9e3iyPPskFxmuyceRiESJkO82QN+3vIrOhgWb17w3RQb5qaaBp7mxjl53wKPONKuFWO8oLpn2Rc97CwNhf3E6uNO66bDsyV0P7Fnvft9Yxt2k8oCEtaNwKDPN0eyqQ7lEXiqPtd+UxMAMMPO8nN4mgzWiL3R+iCdAxm5qLQr/7gd708SNsITw+2diSYcXXFSVibTvW+W2YyZk92L2jGwSXCMQ+lFb/7HiNER0HJzWbjuB1BUmvyT4mDW25v8MkbjW1O8JUJLjWmTmw+rAnsXHxJfFczER8qg6ShaTyRzKJwb5/vU+nn2tHUThR0y9GztyQgG9z1c79aVWwPItIasz7Hyn53Nq8Smk0C6CWfv3kLal6YuBmV704pos5OrMLdIFt9XpursKl/u3han3TJmYChns/6+Pt4oyTRj5Xb3QfvSvhRgUhas8fqarVbNh/ElOHW0FRjZEjkqz/3qLtCe7q0v1fKXV5j2bsJUVhzDtoNaUUkEjqdFzpBJiU5ckGbN2ZbJsR7JEwPVxH2PPbbFW1/wvMtldd3qeStXGjp1XA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ro0DtvPayJXzYK7SP4eYzEiLUjkZkoRMXf+VvqMLLrVSc5eqhtiOn1qZi8aB+mJ3F193EQWmFJml12WGce3AnEbPSXI50gbgrpvRdN09RUH1KLi/35VLWfKa5xRAxnCJgMuuU5afpQMPr4xSuCpPoK+88hsDGLEpAgR54fuj9IgCqh54MqnkXIDnCNnHYyhWAhNan9gXGYSjBg+XGEp0bIOHOgflKosohkzXH1Q1YMpXMVCPXcCtfOhoHhzASix2egq156h12sjX5LJGlzLYMj4JxuN/ZlU6QJgaNLndleJ+jgi3N8QtARdFHrvygHf6vOooOvRSv/hHHcnCK1rJ6EKTAusSXr7E98vYyxdaoCqG25NqyO1H1TQBLHSSCRqDaLDBnhU93WctlTl9ZSpcqulDeJqGYQlFexTP9zwn9/I3rdzNRuZt1lSCFRGJtkgK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 01:19:52.7604
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e1223af4-f60b-45dd-fbe9-08df6480ace1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8659
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 01:20:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5820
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

AI-Generated: GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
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

