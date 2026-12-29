Received: from BYAPR05CU005.outbound.protection.outlook.com (BYAPR05CU005.outbound.protection.outlook.com [52.101.85.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.950.1798520308546965701
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:58:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=Hec7iip4;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.85.17, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xvgfh27JLOTHOT2eUOFu9WAP0xfAlmnu6w3bkeu4lUdqmV2yw7B/LBvjTs/pY+xLSMOzRAOW+Jgx/ZTZ4Yqv0HpGs5c+KARbkGo8KVAVeUfUmxSbpAjeglQt3RbxInh+/34EIVwyQawudw+x0zF7l/2H5vcqfyfvuvOk4SSu6+pPdUo4SXHW6kOW5SOPgeoluoyh+RY3HPV6oTYhq3CAsnXX2wE2thceTq1/7+XpDSAVifPsAL3CvKwqgh7M/ZwB7MGg01DNSQcW6o03KDk3x21sK0vqetGNCup7/HA6yU5RfrAdd6921yxH8VIrtk2JJNOuCLKTVZH+a3aUs6mT8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XEmMOi8ArDzY75r/Fy+RckMMZbjaO7sEEKlRTQSeb0o=;
 b=ocirE3rpKOBPWYSRz9h+Dvuzc5xmNbgn+rVJbesuomm1RkmiHQeGtJTFiv4hW5HvbKTEYlIG3qprWPSRqkthwoHkUPHgGFtHf5H3V2UgsHm0bw/+WsBasyaXOaBhO0CFWQQVbb1N+ckdmgpKhoTYWE5ezxZYGIWnL1EqxkLi8IGBNjpS3qM8Q8IzIjjnLSra15Z2spToivoY4+uGX2eonKWWpNMrsBB+vvYsEDGMbMtJ4U7b3XUe7P/5RWwKleRF3dQWFVnyaRar/hoMv/jcVUDIw3VCiSPsUcEaErmMPhut7VzAaOZ6OhJ9wVLmvj6nnfB7XLttlk0aV4rD35ymFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XEmMOi8ArDzY75r/Fy+RckMMZbjaO7sEEKlRTQSeb0o=;
 b=Hec7iip49L/mgq3d20Fl47HAhWLFmDy7zEUVt7/qGeI5bPVcq7YxR+OCEe1o5i2CguRQnZ+EvWM71QPuTdVxKgTGMaX38psc4KMXHXgmIp7SNC3/dmN5Vq/VZ21hluAtZkHIEiXT1ZgesQCCybkTQunmyMRXMQCmUyO9DHVNbQY=
Received: from BYAPR06CA0043.namprd06.prod.outlook.com (2603:10b6:a03:d4::20)
 by DM6PR12MB4355.namprd12.prod.outlook.com (2603:10b6:5:2a3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 04:58:24 +0000
Received: from BY1PEPF000264B4.namprd02.prod.outlook.com
 (2603:10b6:a03:d4:cafe::80) by BYAPR06CA0043.outlook.office365.com
 (2603:10b6:a03:d4::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 04:58:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF000264B4.mail.protection.outlook.com (10.167.242.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:58:23 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:58:22 -0600
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:58:22 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][blacksail][PATCH 1/4] meta-zephyr: Add bitbake-setup configuration for blacksail
Date: Mon, 28 Dec 2026 21:58:19 -0700
Message-ID: <20261229045822.2152196-2-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
References: <20261229045822.2152196-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B4:EE_|DM6PR12MB4355:EE_
X-MS-Office365-Filtering-Correlation-Id: ad1c9141-6d3d-4c3f-f198-08df65685df0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: wpaLXhJ3NoWDcK0MaBALz5IIQ+nLkiiusTTUDP9CyYyEuL9bFfEvF7KhmkpKx73AkIGnhz4qDyWRi3xJwRdpozno/5bUXfJmLyeUEKZik52YxYwQ2SNXoUw4NXjoON6gO1FpVYEIOLcAVUmIZYQn1D5+mkRGj2QPeJcfJTJBke0ps6XHVAhJKXKD5K93jqPOWfFr0iHOo/SDoIzTgrjDyB5yiDTVATv6JaB+qxcDf2UhRNSX70A6FpDTS7XgiqJTeAMDxLhT2vy3jMHCE48z3S5wNVAojpJz07gZv+PRzcwTXmUa4cxtLP6Or7aI/sHFWXXQhgD6EgAMd4ZXWySWfSm51lAUJBRrTTIkWxF0BxYbadej1E8ZR5PBOTCBHAsaCUrZFVsGlIYaVMCemCm7GftwWvjSGcXp7yDK2S5nTVUOfw1MD6o/aPyafgJXnZu1dtRpddJbCoJNnKx4sDhBDG8wrO5VvLs8VF2OV2tuptNdp563zr3GSyFuuGnVWU+izUQ14LoqVE5TtOX2WExNilFKu6XEHC/AaPGJ/bNIvOmZ5WFvfthUC1q8myR+IpWM3fNgBUZvYAfIbHRYJGtzd5QOqjfoYa0C7dXbwd2Nh1gkoqDNOahyLEit7VyWZBS39T2l5I91q9EJMZWgnKuN0YiMxqkRAayR4dAEUgYOImE=
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NhgPjvVvm2GG/MJWgCcTnRbRNLpF54CHeZaT2n3PpzvUk0RGv1o4fTt0RSyzSVvkCdkvEJbOaM5L8x0H1IliDu18+5amfgEXxiKXSVHCzDk4YHtvshf9iya/Luyoa4rlgCGaipsg+2A6NT3oGqpV1SWQ9NbbsGRQfOzqT+eurMjH0HEkVhMpVnuubmuvpyxdFGDX/dzEyBwaiSmWVw+sBuHNfLOv4ZWJe7IAXDEUAsuZwL/FNDw6a9m4TIC00l9GszX1L3B1Fzg0QgEHBEDs3polPKdWUZ0N9mrdXK+pJIZUen56R5llS3D+/EsZNqJcBn2fg75lbrZLFQKlY4Ipyd5rcPNaExhHv32TvOqAlA737ZGSz2Rs8FJ4LJVdpy0+DT4yvs9mTws1yOuF7XiyVrOe8w04sSlPzDeYnpe/2amZAAs1B1K5Z6yxnmRM6IPi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:58:23.5698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad1c9141-6d3d-4c3f-f198-08df65685df0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B4.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4355
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:58:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5842
Content-Type: text/plain; charset="utf-8"

Add zephyr-blacksail.conf.json, a bitbake-setup configuration for the
6.1 'blacksail' release based on zephyr-master.conf.json and following
the format of bitbake's default-registry oe-nodistro-blacksail.conf.json.

Sources are pinned to bitbake 2.20 and the blacksail branches of
openembedded-core, meta-openembedded and meta-zephyr. The setup
directory is named zephyr-blacksail. Layers, machine and distro fragment
options are unchanged from the master configuration.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 zephyr-blacksail.conf.json | 66 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 zephyr-blacksail.conf.json

diff --git a/zephyr-blacksail.conf.json b/zephyr-blacksail.conf.json
new file mode 100644
index 0000000..f3f1eb0
--- /dev/null
+++ b/zephyr-blacksail.conf.json
@@ -0,0 +1,66 @@
+{
+    "description": "Meta-zephyr configuration, release 6.1 'blacksail'",
+    "expires": "2027-05-31",
+    "sources": {
+        "bitbake": {
+            "git-remote": {
+                "uri": "https://git.openembedded.org/bitbake",
+                "branch": "2.20",
+                "rev": "2.20"
+            }
+        },
+        "openembedded-core": {
+            "git-remote": {
+                "uri": "https://git.openembedded.org/openembedded-core",
+                "branch": "blacksail",
+                "rev": "blacksail"
+            }
+        },
+        "meta-openembedded": {
+            "git-remote": {
+                "uri": "https://git.openembedded.org/meta-openembedded",
+                "branch": "blacksail",
+                "rev": "blacksail"
+            }
+        },
+        "meta-zephyr": {
+            "git-remote": {
+                "uri": "https://git.yoctoproject.org/meta-zephyr",
+                "branch": "blacksail",
+                "rev": "blacksail"
+            }
+        }
+    },
+    "bitbake-setup": {
+        "configurations": [
+        {
+            "name": "zephyr-default",
+            "description": "Base zephyr configuration",
+            "setup-dir-name": "zephyr-blacksail",
+            "bb-layers": [
+                "openembedded-core/meta",
+                "meta-openembedded/meta-oe",
+                "meta-openembedded/meta-python",
+                "meta-zephyr/meta-zephyr-core",
+                "meta-zephyr/meta-zephyr-bsp"
+            ],
+            "oe-fragments-one-of": {
+                "machine": {
+                    "description": "Target machines",
+                    "options" : [
+                        "machine/96b-nitrogen",
+                        "machine/intel-x86-64",
+                        "machine/qemu-cortex-m3",
+                        "machine/qemu-x86"
+                    ]
+                },
+                "distro": {
+                    "description": "Distribution configuration variants",
+                    "options" : ["distro/zephyr"]
+                }
+            }
+        }
+        ]
+    },
+    "version": "1.0"
+}
-- 
2.34.1

