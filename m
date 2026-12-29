Received: from PH0PR06CU001.outbound.protection.outlook.com (PH0PR06CU001.outbound.protection.outlook.com [40.107.208.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1023.1798520345687890236
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:59:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=0dKROkFO;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.208.46, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=enAokszg/VU+hX8n002qzHlBeUeKg1/ZGb4MHHmArKpvNyyWdVGNXSFkln61gNvydKHTekQtXI5fnyIKXTuJE9DIP/+fkRShFcCHnvfrmloSICRvJ3uUpjNTVBuI2a54Yvun0P1RBQgcRuaF0Oqjw327pYQJbistKa3Tl1/q57c0HZGAqn5M4HQ9jyeZWxlU5soIC3gbOL8j3lvesIZ96IiGPRW7WQV4FKd+cWEgjhIi6ZUo62+LFBRTVqnhUtEpUDZFnw4GLfT0wxm8KVkwyiQvLgwqKSXaA5lzW1ptyJkFQA2ltGJZ3h3EhujEjBe/+Td90Cv8EVwhcdGOiNUDUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mpx1Oa4z5lLUbBDF9B76or1HPB7ALa1Pa8SnlYSiSUI=;
 b=dzisxhpDygK0kA/s/lNWbymR/ySBgdIYwNmqaOJXPmnVKS/M64kxlcptXdXgUh3jyb16vHMDtfCymifuluXEEncM25NcLBG6tTkYDUoAPIhuYNMZIdbNfPh+LQ7e6ri6WlRgKZWvmrdO7n7H2OmZ2OzR89YSY62Q3Rl1rhtotImy1JtFrqH69sg6UYGvdJ4PyQAbKzkqaZRJsdF4IA1KFif1KiROXeiLhXaBwLGeBsc1Itn198gDS9jAgvx2Da3A/Etb1U/p8FbkAEeWCQNfSczlS40VOhqDd48DZizwiBDSHy+k+D6CepJkpSKtxlCvd2Gq+3LROOinQNkFIMN18A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mpx1Oa4z5lLUbBDF9B76or1HPB7ALa1Pa8SnlYSiSUI=;
 b=0dKROkFO9GALHc4JzA0yrzC71W43HR229qnklh/CKYGLFco8CZX+JYOhCyKBq61NSZOccqgkOB8FTdroVSDnl2v7S1EZhWubfAKCll9/0D1XPNmAcnz26Y8U0JNXVABUns3JKi+V9fmIY4TBbj38+3yD82jUrLEMqTFtnWt+n5w=
Received: from SJ0PR03CA0260.namprd03.prod.outlook.com (2603:10b6:a03:3a0::25)
 by CH3PR12MB8878.namprd12.prod.outlook.com (2603:10b6:610:17e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:59:01 +0000
Received: from BY1PEPF000264B6.namprd02.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::6a) by SJ0PR03CA0260.outlook.office365.com
 (2603:10b6:a03:3a0::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Tue,
 29 Dec 2026 04:59:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF000264B6.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:59:00 +0000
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
Subject: [meta-zephyr][wrynose][PATCH 0/4] Add bitbake-setup configuration and AGENTS.md for wrynose
Date: Mon, 28 Dec 2026 21:58:55 -0700
Message-ID: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B6:EE_|CH3PR12MB8878:EE_
X-MS-Office365-Filtering-Correlation-Id: 745ebc89-2129-4f76-6bb0-08df65687427
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|18002099003|10067099003|261021121427099003|261022105027099003|261021123027099003|261022075727099003|261022115727099003|261026121527099003|261009223027099003|261026140227099003|261102123227099003|261102130727099003|261028144727099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: jXojShFwtaJl21nfvOXyzgtSet0weFt51rkeeuw8DHdv2iY5YH3ONlB+LnsZvIp5qnvgKgtCb6Q/vW1pPT5iDzpMO7gBRgPwARTLVvZ8/kmW8a7kapOZQuoRmfo8B1wYD6zK0Edzs2Khxs+WB5BPXKKQi/XOV83D67x5RK9MjfxC+D2K/H7tfh7VivUiuEI20AkQobyXvArPx3s2v8sxVr9OWGW3H9YLonCYccLson3VQ6FiFbpnKk41hGKSmaq9P5Tzmmj+eKfWDHPXtNqZELw6S6MWX4K24FYNoKtBpRoKnssRWxi9AOCAROQVYJUcMSWtXMqeN5mPd89iE6rTwFgrE01R0OPcLVUBgFvvZCvS159kUTX9P6d9f90aZ7LZMS8rYvSJwmyxdjtpsSOLMWszZ18/GbgS4D19ypC0TVC2W47qOQipId1zFeYkMxXuvKAKxYiE+gIvMJLqCZmRRZw4qEC/FdmHdtAiU3rPUn+hExRMAv6qDGVh9oFhdP6fmR64Y4kaPYBBxsOo8Gr1k0gkX+Dq/1rOY3/N1GuawMEz9Qs+XmwMdDNS5XsGZKl8H6zAxGS4AOdvqpRxKPQToHFgQzXKWjt+3qIDvzTE21a/ZtogebNN+mjSF/jjAAes/KMaUPsX+WRB+UtnzvnhtLf4PRVnCWrPSbqGa8ZSogRraTjKr3S1aZQy84b/CUwbwFB3CGtIx1fFUmopcOM71Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261009223027099003)(261026140227099003)(261102123227099003)(261102130727099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pzI2Ggi1VEaEaxdZTO9AscVpcVinT20N9dBBHb+N8VfFPO5ndynDxf1nPnrss4wlF2jB4j7+SiQRqChOPP2m+Z08OZ7Xy2rATjKJXAyvSaB2GEIm/X6FnnNEP5p5U2zPVIwxCqVCNICjh3RKvczNgjbdbryMcZVJKIuQETinZ7eWG1wUPpQ5Ab1jWGFY5YvMdeSykLkMqSITZTfY5CIWoiBFVqrdOwBmsfvVqPdCV/VMKOxfxxqp4wemPXql30vKVK48+hJhohFOtsnzNX/KfBDdp9ROzFK4mHJX/kj3O6t691xBuBGWJR1+38GRXA4pRWeicj7qZfGA1Se24GD57EDw+Oe38x33B94IUiio1HT2jRiJqtGeWBISgE9u1kVM1R4cRT6PzuB19uWIjnyV8UflmbGpBs+SaQ0bj4ESANr5vHEZT2l04w70hoUE/fxT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:59:00.8353
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 745ebc89-2129-4f76-6bb0-08df65687427
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8878
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:59:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5846
Content-Type: text/plain; charset="utf-8"

Description of change:
This series adds a bitbake-setup configuration for the 6.0 'wrynose'
release and brings the wrynose branch in line with recent master changes.

1. Add zephyr-wrynose.conf.json, a bitbake-setup configuration pinning
   bitbake 2.18 and the wrynose branches of openembedded-core,
   meta-openembedded and meta-zephyr.
2. Update README.md dependencies, clone commands and bitbake-setup
   examples for the wrynose release.
3. Remove the unsupported generate-zephyr-machines recipe. It depends
   on west-native, which no layer provides, and makes
   yocto-check-layer fail for meta-zephyr-bsp. Backported from master.
4. Add an AGENTS.md file to describe the layer for AI coding agents.
   Backported from master, without the master-only new layer format
   and Zephyr version guidance.

Testing:
Tested the bitbake-setup configuration with:

  ./bitbake/bin/bitbake-setup init --non-interactive \
      ./meta-zephyr/zephyr-wrynose.conf.json \
      zephyr-default distro/zephyr machine/qemu-x86

Tested with DISTRO = "zephyr" and Zephyr v4.4 on qemu-x86,
qemu-cortex-m3, qemu-cortex-a9 and qemu-cortex-a53:

  MACHINE=<machine> bitbake zephyr-helloworld zephyr-philosophers zephyr-synchronization
  MACHINE=<machine> runqemu zephyr-helloworld-image-<machine>.qemuboot.conf nographic
  MACHINE=<machine> bitbake -R testimage.conf zephyr-kernel-test-all
  MACHINE=<machine> bitbake -R testimage.conf zephyr-kernel-test-all -c testimage

Summary of changes:

meta-zephyr (wrynose):
Sandeep Gundlupet Raju
    meta-zephyr: Add AGENTS.md file
Sandeep Gundlupet Raju
    generate-zephyr-machines: Remove recipe
Sandeep Gundlupet Raju
    README.md: Update for wrynose release
Sandeep Gundlupet Raju
    meta-zephyr: Add bitbake-setup configuration for wrynose

 AGENTS.md                                          | 175 ++++++++++++++++++++
 README.md                                          |  33 +---
 ...hyr-Export-an-OpenEmbedded-machine-config.patch | 184 ---------------------
 .../recipes-meta/meta/generate-zephyr-machines.bb  |  43 -----
 zephyr-wrynose.conf.json                           |  66 ++++++++
 5 files changed, 249 insertions(+), 252 deletions(-)
---
