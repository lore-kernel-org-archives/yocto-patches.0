Received: from CY7PR03CU001.outbound.protection.outlook.com (CY7PR03CU001.outbound.protection.outlook.com [40.93.198.2])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1025.1798520347167142147
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:59:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=ru2NUsAe;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.93.198.2, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUhdNA6anQ3dOaT5+vjjkijMW5hBRoVe8gFJ7RYVwivhHLCgkcrmrZEZEZTQIbxFwrBmkKoyQ5qNDxd7Ch/6kisO8cvhkVIr/fYPJZuPSULLHJ2o5CMDtMNr4Sfs4oneesoyqWPqNoarKUgpmNYOmJye+6zI8+G7px4Tt8pWAieaNMIpeDU0Wt6Y/88lIxro5F1b+QP0b8L1NKr3boJ++1ZGdLUQ3GzoVbvB0MB7zXgEcqAQn1oyGsExDE3nVx7zsWl6CM5020vd5gdBFnLpoIknlPg+K/zsctdgwBlyJikggisRqKfpcaWctW/3w/JRYc/d+Gx9LsyjV4/tn86r9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6uQfn1TwfQgL2J72TyATA/tAUzdINr73ms/b3tri2bU=;
 b=SCw7vZuua1Q89hA8DyGN0JSDOry6+brzIgw8GlN3svM7SqU37JuyK7LKveut7ZZ38VPJEnq2XJGL/73+qC8Fe45TzF++/lqlfSN47CsNI2OEINoXm7zvVeoMEpRexa+AYCXpLj8ya7MCAGU/PlN+2mAb/2p86CRG8b0xvTYl/9jT0O9mugoo6ZCzSoXxtX/RHpTAy0ozHDioyVDaRdwTW/o1Oh4VaVvfYqwS8ITdcjOc7HUBovKYi1bDhXFXwGK8u6cHvnEJnjOXTwxQMW+bI9PdMqxtAVMmAr7jQa0pMzjuSKanN+ya9l8mUaiKfmoaC+lYgK7aBrPp6dKYrzJoQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6uQfn1TwfQgL2J72TyATA/tAUzdINr73ms/b3tri2bU=;
 b=ru2NUsAe7Z7TI9/BQJGMC++0IRncPolFOscbLW2dWTL8DFpW5MV6EkP+C3PMtaCOEuCkmn4xQ1itpHs2of+QmLCs/RCny+vikXbztNStDmPxGc+zc0oNatjyFbiGqyIJEL7OxSIQBA+2g+ZUVaNOx8TBZPvWHUKGzxk8ql+icTI=
Received: from SJ0PR03CA0261.namprd03.prod.outlook.com (2603:10b6:a03:3a0::26)
 by DS7PR12MB8252.namprd12.prod.outlook.com (2603:10b6:8:ee::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Tue, 29 Dec 2026 04:59:02 +0000
Received: from BY1PEPF000264B6.namprd02.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::37) by SJ0PR03CA0261.outlook.office365.com
 (2603:10b6:a03:3a0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Tue,
 29 Dec 2026 04:59:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF000264B6.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:59:01 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:59:00 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:59:00 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][wrynose][PATCH 2/4] README.md: Update for wrynose release
Date: Mon, 28 Dec 2026 21:58:57 -0700
Message-ID: <20261229045859.2152617-3-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
References: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B6:EE_|DS7PR12MB8252:EE_
X-MS-Office365-Filtering-Correlation-Id: c2d11b2b-60f5-480c-8e98-08df656874c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261026140227099003|261022115727099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: Q4hA8sy4KMMN5qPpvJdZJHSvnyE8G4jeLvGaleSlyO0YLHWOqeNR+OE4Es5jWLMcma7tLO0G20h1BIcex+KNkbLu9sMn80eiEIwqYfZQOJEk7zW81pQxgRA+wGLyRe/54qwxGt6zDMGgYcjXwPMb7pWBcvr7QkdhrOztyuN0uwGsLhKUiW+mRvjFxeF7wmBWKjUoz9pXMlybY78DYsFyZyxjM4Ph2W5IFBkWc0Ukkt25xy0OvkVbhjtrj0IL8kFjzhUgmu2DFEa6O6I4korbHWjPG5P6ZW7azGLT7qHZrodNIyMyVrCF+ZPdwSkxDViJfdOTPzBh3/fxlLcv6f8JKLDL1IEXe+lsrdwQKyVDiE2WrSkrlLy1FaJzvzkCtiQW901oaLEvOmqsYXiWXVU8ek3u3VkY4q0uTPVC0O9W9VSEm/Bwm0o0DfoKDZPV5Ms59L1DmIw8dOtgRMWc5peQkLLL3N9OWYEl8uy/gXbGdKbLed2mancD9n3s8V05jmEkh6VdhPDnbvqHcini3LU2ABodegrdkBT00PrctOZoQKhAF7R21mkRxDJBaHvHUhZRxF9JXyrw34JWz8iG6tpNau8eNpUgn3n0nMunagp++IC5s5ZT1DQZJ764EqhWb21XNYRtj3jy7+3RE+OX/AsPNg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022115727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LaoyNFqXRFHkwm/R+c/CMtAnZ30fsxduvRn/kGWW5BwxWKESEC3taPEc5s5CrYK2uT8836q9oIFt8qTYWjY/AI1Xy3rwj7pfVo87zQPDBtkcC7C4azy1fAXAfR2PmVHQt4EZeSpWUIrWVwicKpGG8pjmNXK9OOKXK506myNtjNnxK+p84SWVjGO7OcJwdZeTGnWxXwrvjTMSs/yIDfR2QDWp7mcux2zbdHsTa/T3E+aBvK8qNz4cZ/ehFky63GzV0pOKxbj9S/3uiq24asfe9aEc/R3K5RaEh/MEfAjloHGr9s8Hz5LU1I53iExgM4As1ctW40TJvTSs3VFiOwddBQHOn5+AvhYvjiR0VKpghbl2mVrXJqsRUfqer6grwdiLG3xp96hGry2/usN58Bp0w8ZPQdfWsWj1zzxIAUgyBEfleJr3y4nW7Oc8bTr0w4rx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:59:01.8869
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2d11b2b-60f5-480c-8e98-08df656874c7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8252
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:59:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5848
Content-Type: text/plain; charset="utf-8"

Update the layer dependencies to bitbake 2.18 and the wrynose branches
of openembedded-core and meta-openembedded, clone the matching
branches in the Quick Build steps, and use zephyr-wrynose.conf.json
and the zephyr-wrynose setup directory with bitbake-setup.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 README.md | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/README.md b/README.md
index e66f158..487aa84 100644
--- a/README.md
+++ b/README.md
@@ -7,15 +7,15 @@ This layer enables building Zephyr using Yocto Project.
 This layer depends on:
 
     URI: https://git.openembedded.org/bitbake
-    branch: master
+    branch: 2.18
 
     URI: https://git.openembedded.org/openembedded-core
     layers: meta
-    branch: master
+    branch: wrynose
 
     URI: https://git.openembedded.org/meta-openembedded
     layers: meta-oe, meta-python
-    branch: master
+    branch: wrynose
 
 ## Building Zephyr Images via bitbake recipes
 
@@ -33,15 +33,15 @@ Clone the following repos:
 - meta-zephyr
 
 ```console
-git clone https://git.openembedded.org/bitbake
-git clone https://git.yoctoproject.org/meta-zephyr
+git clone https://git.openembedded.org/bitbake -b 2.18
+git clone https://git.yoctoproject.org/meta-zephyr -b wrynose
 ```
 
 Initialize default build configuration with bitbake-setup:
 
 ```console
 ./bitbake/bin/bitbake-setup init --non-interactive \
-  ./meta-zephyr/zephyr-master.conf.json \
+  ./meta-zephyr/zephyr-wrynose.conf.json \
   zephyr-default distro/zephyr machine/qemu-x86
 ```
 
@@ -49,13 +49,13 @@ Alternatively, run bitbake-setup with interactive mode to choose for
 different configuration:
 
 ```console
-./bitbake/bin/bitbake-setup init ./meta-zephyr/zephyr-master.conf.json
+./bitbake/bin/bitbake-setup init ./meta-zephyr/zephyr-wrynose.conf.json
 ```
 
 Initialize build environment
 
 ```console
-source ./bitbake-builds/zephyr-master/build/init-build-env
+source ./bitbake-builds/zephyr-wrynose/build/init-build-env
 ```
 
 build the Zephyr "helloworld" sample:
-- 
2.34.1

