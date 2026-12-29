Received: from SJ2PR03CU001.outbound.protection.outlook.com (SJ2PR03CU001.outbound.protection.outlook.com [52.101.43.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.951.1798520309058910188
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:58:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=Cil1KTy1;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.43.62, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nVdokPFsb/ELqJIo8SLKA3hZa8Rg9v72uL87IByvwhYql2pSh/o5SNM/jItMaqPzFZUARQFxrMvx5NFWkpLIIiIqXMLnElSMCK8G3NMcuN9l/J/+5cloBZkmdwY75zQHOBxs6D6lQQPdvMOjwgBB4NhmtC8n8/M8bzOZKJkpfrf57uvwiIwogq4n8drJO8CFzHoIzrhxlKWlhdOS0C3QV76/de9Sg5bHh0AF0I9hOCfqmYW0cQ7CNjPZjHgqq535Qc+/ShFq2NEBCFGv2uKQmb1bO+wziSYnT3F247it7wjt8+J2rD7+FNYvMa3kIFgiu2cD8vd+nSjhU/USKgGQ/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lYYGlmbvKtG2R6QW58tQYourcSLkxXHOAum+LGV1Yxc=;
 b=hrN25CnBjYLk7DeZm+/jCvLkUBtjOMNOTIL9LYwDRJtFviB5DAhg81B/bjMv5hP5SzaEN1ZzlCNh+D7nZ+SexGFh0gn+gBMF5b8EojRw9TMBlAe15w5Kjy10596oI4/cJcULTLJvLhti9DjrnuWYoeoav3HcNN4UkZYGaoLGsrc5xop5B2N/mdJNCZFQNrZ3Gt/tn3x4m6DN+touKwk0xjjaz+8+3lhIn5cbz0kQ7vuRWToLL1h1YemXEtzzrHw85thAff0cSBSBJw5Hpr7upoicJMCZ5iQEgRa2VW5LQ/EcuA9YqoYk8C+n1WVs3FAUBiRer73eF8NIx9N0gEAIlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lYYGlmbvKtG2R6QW58tQYourcSLkxXHOAum+LGV1Yxc=;
 b=Cil1KTy1kjiAt7gXYBNzVFw9zSaKhjcxpN3oJezoVTDwFN4dMNjfZWICI3rjwNZxASuMN0qAv0R+f8IZ9qu0VTuvGmLSq4DTrImJSXYPx/9Ju2LzMtsF+EYf0esiBVPbDsycZkDCOURWLoFLjZ45C72fbk0GNXFzpe6Iee6Huh8=
Received: from PH7PR17CA0007.namprd17.prod.outlook.com (2603:10b6:510:324::18)
 by PH0PR12MB8775.namprd12.prod.outlook.com (2603:10b6:510:28e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:58:24 +0000
Received: from PH7PEPF0000000D.namprd21.prod.outlook.com
 (2603:10b6:510:324:cafe::23) by PH7PR17CA0007.outlook.office365.com
 (2603:10b6:510:324::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Tue, 29 Dec 2026 04:58:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF0000000D.mail.protection.outlook.com (10.167.243.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 04:58:24 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:58:23 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 20:58:23 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:58:23 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][blacksail][PATCH 2/4] README.md: Update for blacksail release
Date: Mon, 28 Dec 2026 21:58:20 -0700
Message-ID: <20261229045822.2152196-3-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
References: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000D:EE_|PH0PR12MB8775:EE_
X-MS-Office365-Filtering-Correlation-Id: d1779485-8695-46b4-131b-08df65685e8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|261223233116899003|18002099003|22082099003|261026140227099003|10067099003|261022115727099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261022075727099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: jo0iorp0v8x7X04oObx1Q5GaTQZYjmaQj6RqkVfGJBathJ4MXL1GtqHP73TlC62GRd24n6+uEPA2AjSuVgLArofoKwymwLCjuSojZTEzMnvsoU8v0eJ71O1OSkQxFBSZGcDe/PY7QJLapYecWrOEh9qsfANAUQolv28i0dPrP8uIL532DDlT64CUk4VkRL0J/i26NlmfohK+0u1oOnKrw8odY3R6nuNoNrzfxXE87+zbhPVCEr1txtW7qp1uc5ERmp7MNgH5XJwG+d2reYdvDqjnxrJq0Oh+RpsVlsTL3sjqTk3gkrphMqEyUTDhg1vhlxkEY6pagK/PTUOMEEpuZCs/yuvvJxAiCbBLnrMmGlpQYjotwHf2j8uBjV9qRDS4hREGY5JpHqo0BY6ShfZlLaTpLfsY8sfkE+tW0c1tA7ydRNcbianIdw0W0Tu+aD8mJzl2cV5tSoelneE2F/0q5m1I/RWh6omCOeZ/0I86zYHTT3Np9kozRF2rLs9o6LnKPwfVtVKi1Y16WrUl1RpMpVlxRAh/3K/GI9eQUJ6pgGpgAUK82qSF6z20GSe74644RB8omCUjOIcPO4GC/YKOolMH7o/r00yn4v/2Xz3fa7xrj5ln+r+CnAeHuA/kMHdtvg9LqEcbkGQUvGUNVwoNbQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(261223233116899003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022115727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ukKcU8rfCDeRTto8rNetntV9mQ1kCWRkZ4gRWnr0UfVBXVZQYADi4qGhx0ZNxNL2TF1fneUxuJ0Y9LvZS47CFXCfbqJc6S2SL3Q0rPwZ0ShPW+XpjagDRMsXoOOLb5kiXVfHOTVZbAx4d8s6rEAbYBY/5Ys6LkLtwNHJsKxATRuNfVP2Dc/qUMYeOJkpXd1ta2VJE2pMo5hUzvT0KAydek7L0L1dxl9Jd1FAteaDZf8ItyUpuy1aswEfVoDRuJEQrLpCudnSB/YrwN5ZVeYKRWzHh69QE7D8kxVtlIRu9DcxtpAizq7ag5CU3nZ7s86wehf3U/MXf5zsj9wv9WU1QkjrAnDp0LsCaZY3RxajflpG/lY2O5QtY5AC62eAORK11VotwqNmFcaFWkYoqdDLSgsJGNsAiqCP98ZGK/G2+l0IFR2DKC+O7CEmMXTY8LuL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:58:24.6079
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1779485-8695-46b4-131b-08df65685e8d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8775
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:58:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5843
Content-Type: text/plain; charset="utf-8"

Update the layer dependencies to bitbake 2.20 and the blacksail branches
of openembedded-core and meta-openembedded, clone the matching
branches in the Quick Build steps, and use zephyr-blacksail.conf.json
and the zephyr-blacksail setup directory with bitbake-setup.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 README.md | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/README.md b/README.md
index e66f158..6677646 100644
--- a/README.md
+++ b/README.md
@@ -7,15 +7,15 @@ This layer enables building Zephyr using Yocto Project.
 This layer depends on:
 
     URI: https://git.openembedded.org/bitbake
-    branch: master
+    branch: 2.20
 
     URI: https://git.openembedded.org/openembedded-core
     layers: meta
-    branch: master
+    branch: blacksail
 
     URI: https://git.openembedded.org/meta-openembedded
     layers: meta-oe, meta-python
-    branch: master
+    branch: blacksail
 
 ## Building Zephyr Images via bitbake recipes
 
@@ -33,15 +33,15 @@ Clone the following repos:
 - meta-zephyr
 
 ```console
-git clone https://git.openembedded.org/bitbake
-git clone https://git.yoctoproject.org/meta-zephyr
+git clone https://git.openembedded.org/bitbake -b 2.20
+git clone https://git.yoctoproject.org/meta-zephyr -b blacksail
 ```
 
 Initialize default build configuration with bitbake-setup:
 
 ```console
 ./bitbake/bin/bitbake-setup init --non-interactive \
-  ./meta-zephyr/zephyr-master.conf.json \
+  ./meta-zephyr/zephyr-blacksail.conf.json \
   zephyr-default distro/zephyr machine/qemu-x86
 ```
 
@@ -49,13 +49,13 @@ Alternatively, run bitbake-setup with interactive mode to choose for
 different configuration:
 
 ```console
-./bitbake/bin/bitbake-setup init ./meta-zephyr/zephyr-master.conf.json
+./bitbake/bin/bitbake-setup init ./meta-zephyr/zephyr-blacksail.conf.json
 ```
 
 Initialize build environment
 
 ```console
-source ./bitbake-builds/zephyr-master/build/init-build-env
+source ./bitbake-builds/zephyr-blacksail/build/init-build-env
 ```
 
 build the Zephyr "helloworld" sample:
-- 
2.34.1

