Received: from SJ2PR03CU001.outbound.protection.outlook.com (SJ2PR03CU001.outbound.protection.outlook.com [52.101.43.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1014.1798520307940837139
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:58:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=xfuV1Q35;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.43.50, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jbfpr38wACTXCLRkVp3/IaCYXgvrzm8Czl1bfT/6NjSRoJpbLwCNF8NgQRUBFhNTHmVimbN0UsVCSG1gAN4dzyL+s7i5AVvUjaoXx0xqBW49odUAswTtjI/OZdF4wlaMIh19LCpy8uxQtlrTmyK9kt6WYSRaAZENkKA0nL4XnRDI+K8O7//kqaOjba976qiMfwEUFuUqenQtAM+SumBuSac8YEBdwdW3OBqlPOrKyzrARcWJ4h3Xx6TnxubvO6TLDO2GRI/6kh4SyPS5UGv2yIM14+nNKbfzylpsFNzjSWRgs0rSTr7TbabaPYyGPlzZCfEqKmQTPLhI2R3xltIDnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWNhqmY1OAl+fpcN76WKTy0Dj3rERrE9/Xhex3ZDUxA=;
 b=GO+wveI5G0WEhitkS5sUl5+P3bvJIUJ60NlCQZkoqrsL7lKfqGyXTrRWd0VZex2aneododYwSPfxpotdxV52KpXcKQPWb+7SrB+kP7/kBkCQAQT19C8mcJHv1MjYIM3WVr/pp1XEF3HXxK13WCkge4yWCkG5c082UE1vXLU06+wZ0u/+DpUJocFOsmA3LCn1aF+1OhDGk9yffL8M/VlTrhRuy8c2A0hsrwnjP0DoT4LDWQD6I2SLhvDZgB8Mq0dU/aZCbDP+brNOHd+f/dG2n5VPcU79ktt4GpzV5jdn0vpvwgK+tyGqKA0BCb4PRNafLIq57WCRU+yIHeqV3J3L7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWNhqmY1OAl+fpcN76WKTy0Dj3rERrE9/Xhex3ZDUxA=;
 b=xfuV1Q35aTp7/FICnvzlQHTbihJSE6/2LycCXSBsMUtLUGIqTvvWBJNR5fscS+vzo+ClHldLTTWvxUMjMQ+12NStg6tM+g6Ee6ODTjzbRIoK9hG17PlVyRMhonbnoTRnKihlSQVMALG4rcERXvd/erKVEbDeG4rjMOt1P8OraJE=
Received: from PH7PR17CA0021.namprd17.prod.outlook.com (2603:10b6:510:324::27)
 by SA1PR12MB9246.namprd12.prod.outlook.com (2603:10b6:806:3ac::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 04:58:24 +0000
Received: from PH7PEPF0000000D.namprd21.prod.outlook.com
 (2603:10b6:510:324:cafe::af) by PH7PR17CA0021.outlook.office365.com
 (2603:10b6:510:324::27) with Microsoft SMTP Server (version=TLS1_2,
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
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 04:58:23 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:58:22 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 20:58:22 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:58:22 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][blacksail][PATCH 0/4] Add bitbake-setup configuration and AGENTS.md for blacksail
Date: Mon, 28 Dec 2026 21:58:18 -0700
Message-ID: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000D:EE_|SA1PR12MB9246:EE_
X-MS-Office365-Filtering-Correlation-Id: 17086c93-6495-432b-cc3b-08df65685db0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|261223233116899003|18002099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261102130727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: XPfPxefImgRHLd3mvznMtYHq5CaTrSZpDrxloS83rYrREQLJGiqTKjKJdb//8VF8PkvuPjpZm8y3WgAb1hUh+e4dqib2DBM4sBTRmLlspmXSnAR2fBIjz6IwxBFWnSDsZab/0RreNyHuSXRsw7KpBilb/0f92Bf6pZxNFoBr9RGOrJq/yaCz2KGCN1MvBYv7s7d46GmtmwoetJcWdtQlMJWImBkntzF/XiqojTFP4fw/utxg+pObEMq0HyCEs+N+wROUaQ2KbFqw7mThkkZ71vrSpy0Yj39BdptlyHc1Aw3HVHtDu/lCI8dmjcYi4rFzPKS3uPrEpr50ZvLVbz7M9LCvOiHsXdFmILtItXuHvxe9d6FgxLG51tVScs8tAIXf2UoXgLSqG6lrjZ1c29XihMo0bRQVApZlBV0AzPvE37hFNhjcrQR/qt9ZDb9fMVSAVb9x+zg0EeQRKZ1htKx+W1ZvPExJf81Mkxr2Qxjm3AZdu+r5kyx6eIYZBg8eQyMgzfNQXzUkRCVC9GKIlmSZ2tHVHW2koiL5t/x26L9knivoGRxSd91WKYreStP0G9UYjj2ItyvBIm0GgDuEFdnTJXtQRyXa20/DL/TKOsncJ79XLkfJqnn6mi9+qsoNa/KG3QJsZX2SCGMWLy1TXQ1xM3Kpyk6S2z10ZANsQFLPYg9A5WVtT2F3pHcNUOHzuejUv9gWGnZn+Itzt/iD4euX6A==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(261223233116899003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261102130727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4wSUDN13toWQ78Rc4f0p+7/0YkB+Rz16renNR7IYwcrXOk8ES+Al8GqZUbC/7iz+f/Uy7zU27dMvWNW/aSr/Wj6tWiG7M/e6xB/A31HXZs48KYYH2CYQcwN7Y4tFlxxE837dWWWh3zYl3gB9QYvdvOm8Ok5beGTKGbAzMZZKOPpomeo2dQ6EAjoSgPuJikXDXFNdFzFOoiWHG+dP/7CsfGle/rAV9T13wt5jx2QUMqdSO0sqQwLddX0FMLZiaEQAtUrxfcHtN48BpyosudeojVztG+Ss4pz53QQqnTyf84u/OB7A/o1LR36l2HHRwhy1E9+xByXb18LPL7yw4ZJH5LKv74qiozuvJvisnj4bBsJ/suqBy7HoXjo2wqK7NNnHq5i/QgDIDd+azVf1vjeh8cIaiTLDatca0ZyFI760+9VKpZXXSqd395FpksZYJzIj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:58:23.1972
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17086c93-6495-432b-cc3b-08df65685db0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9246
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:58:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5841
Content-Type: text/plain; charset="utf-8"

Description of change:
This series adds a bitbake-setup configuration for the 6.1 'blacksail'
release and brings the blacksail branch in line with recent master changes.

1. Add zephyr-blacksail.conf.json, a bitbake-setup configuration pinning
   bitbake 2.20 and the blacksail branches of openembedded-core,
   meta-openembedded and meta-zephyr.
2. Update README.md dependencies, clone commands and bitbake-setup
   examples for the blacksail release.
3. Remove the unsupported generate-zephyr-machines recipe. It depends
   on west-native, which no layer provides, and makes
   yocto-check-layer fail for meta-zephyr-bsp. Backported from master.
4. Add an AGENTS.md file to describe the layer for AI coding agents.
   Backported from master, without the master-only new layer format
   and Zephyr version guidance.

Testing:
Tested the bitbake-setup configuration with:

  ./bitbake/bin/bitbake-setup init --non-interactive \
      ./meta-zephyr/zephyr-blacksail.conf.json \
      zephyr-default distro/zephyr machine/qemu-x86

Tested with DISTRO = "zephyr" and Zephyr v4.4 on qemu-x86,
qemu-cortex-m3, qemu-cortex-a9 and qemu-cortex-a53:

  MACHINE=<machine> bitbake zephyr-helloworld zephyr-philosophers zephyr-synchronization
  MACHINE=<machine> runqemu zephyr-helloworld-image-<machine>.qemuboot.conf nographic
  MACHINE=<machine> bitbake -R testimage.conf zephyr-kernel-test-all
  MACHINE=<machine> bitbake -R testimage.conf zephyr-kernel-test-all -c testimage

Summary of changes:

meta-zephyr (blacksail):
Sandeep Gundlupet Raju
    meta-zephyr: Add AGENTS.md file
Sandeep Gundlupet Raju
    generate-zephyr-machines: Remove recipe
Sandeep Gundlupet Raju
    README.md: Update for blacksail release
Sandeep Gundlupet Raju
    meta-zephyr: Add bitbake-setup configuration for blacksail

 AGENTS.md                                          | 175 ++++++++++++++++++++
 README.md                                          |  33 +---
 ...hyr-Export-an-OpenEmbedded-machine-config.patch | 184 ---------------------
 .../recipes-meta/meta/generate-zephyr-machines.bb  |  43 -----
 zephyr-blacksail.conf.json                         |  66 ++++++++
 5 files changed, 249 insertions(+), 252 deletions(-)
---
