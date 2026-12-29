Received: from CH4PR04CU002.outbound.protection.outlook.com (CH4PR04CU002.outbound.protection.outlook.com [40.107.201.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1024.1798520346934738126
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 20:59:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=ViMjcmRy;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 40.107.201.9, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NmyMA9Cq3+h1b40gX/VFLFaEuBJShEnf9PhXKjtgKBdmCWDPjngLtWS0M4mtGLkKKAGL02L0qa549O8FPLMuSj+IJR2176xpQyMQXFZKRlxudedzaIsf9BcbMK2CFTRV0CupXqY2gcdoJ6Iv/DTpdYXyJ4XVPuaYv//Nfx3erdWJ9hqv5DJnIIEG6YEC4H/cLSWS6WhN+lAVI1/0pZLwJ8lN7tAhediYbd+d980lwZ7K26BdxCEHORm8hj6GotQX4bMs7Yez87TtCZCMvTVTFPSjEsddwVKlJ3wd6xmmYUQTEQ6QVl5b7Vc6SlbFR9NuXonR6JbtT9dgaCZ0dJL2Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SKsKm4VN4EA/YDvGyKy/KtOTo355WHlePjLx+zLrnuI=;
 b=WbBpEwdJkOQxpkGXBi7izI3zOBe+lzRcjWL2BKS7AYC0cgYJGu8HqNzmKgsDj5atXzmtKMLYWN9Jgpt+aPQ6pF+dmk6GpY6l8U65fQQbx/Bt/XnLtRSwFTbqXzs2OFNOWaWRi3vIbvxVW2F/XuSH2wOFh/xyNsHahR4IuXl3THK0ZRbxAfbYAfIS0EzlcNKuquxGyQRcTshYBripNeLo/v74Ynl3Yo1q0LDCZ6zD1zKQJHf7aFV0ztOX2C9uLsztgSPFYQqn4MZODL+cW5l5CGOjrxakmPL+Ia2RzhS9em+9giclen9qqOHtOMVhyueilqchZ1Sf6q7us/9kULpSZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=amd.com; dmarc=pass (p=quarantine sp=quarantine pct=100)
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SKsKm4VN4EA/YDvGyKy/KtOTo355WHlePjLx+zLrnuI=;
 b=ViMjcmRyrSyM9RB4M5iBvpyW7r/va0JcbNbcWnNZyr7K25cnrHZex+vWYt1bdxQXv8qZbVV8UNfmxG7sxIoHQMxFismK6INVJH4Zo241bPvTzr6V6tw7iyRlBozSHWQqOth4TDhjwLphFnDdoepzy/7GsvgvnonyRuSBNneVtNc=
Received: from BN9PR03CA0987.namprd03.prod.outlook.com (2603:10b6:408:109::32)
 by SAVPR12MB999167.namprd12.prod.outlook.com (2603:10b6:806:4e5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:59:03 +0000
Received: from BN2PEPF0000A892.namprd04.prod.outlook.com
 (2603:10b6:408:109:cafe::44) by BN9PR03CA0987.outlook.office365.com
 (2603:10b6:408:109::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 04:59:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A892.mail.protection.outlook.com (10.167.248.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 04:59:02 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 22:59:00 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 20:59:00 -0800
Received: from xcosswyocto01.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 22:59:00 -0600
From: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <chee.yang.lee@intel.com>
Subject: [meta-zephyr][wrynose][PATCH 1/4] meta-zephyr: Add bitbake-setup configuration for wrynose
Date: Mon, 28 Dec 2026 21:58:56 -0700
Message-ID: <20261229045859.2152617-2-sandeep.gundlupet-raju@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
References: <20261229045859.2152617-1-sandeep.gundlupet-raju@amd.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: sandeep.gundlupet-raju@amd.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A892:EE_|SAVPR12MB999167:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ff1a898-fb09-4d2f-5e94-08df65687502
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|261223233116899003|23010399003|36860700016|1800799024|11063799006|56012099006|261009223027099003|6133799003|13003099007|18002099003|22082099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: plY+jJNxIyBmvKhK13TBxjpMzpj08xb/oUlCO9h4LnGmFi1V00xuH4gsYP/Dw2i3rD+L7yvrUS8kY4mG9s4HxqG60YW3SoWITOJZ7puExVVv9Elc/Tejbzylr5/3iyWl6/ca0pFbz1ftQxX8eOKvB6HhNj8MBIujhm79RWm1bz1IR5rYtbl1AzrqOS/7jnPcvkVNPNm+stw871pIwL4ixkGWPqqc4XCPoKTh+Ew4MepqjrMxvafcpkUz5O4oZ0iaS2xFChbxe1QVI1T2L5jB/80FYLgKijIUGyViKIfTIv8gmkyfam8z3XXTyMgPGpN/BzQ5i2CAtt0WwK/XB9JT0fjUdkySLejEZvroBR2D62CkeSIylkOEcxAki04U6LEJE5Pyw3TWZUzOaOuYx6sac9al8NLVTvds6zt+yco+w41AGjS5kTg0i/bopqt+gRftdVMo7DFoemvJOtPg93EgE/BGIB9f+edx0ZckPvQqFokECZuvndeif5Y/Som+pxDusqLGXWnJvY0UsAFsItcLSRZKMUnYoq3zhu/mDcPFFPNby/sJtCqjS53Cg/DJ2aS6gMyeTnOWPIMgV1YMLSf0++FZDa/F3jEL2iunYKTlLHbvxyfkW+2R0XKjWlFhpnrW5qHFP9XjVHTZCBl6M9LK6qKjbq8t68LmQgRfSeNtSNw=
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(261223233116899003)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(13003099007)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yUaIk8dGZeknOLhF8szxYbVZjKkYNjwLoNlMDYR+GW/JcWDDYNNHeAEnecUfwkJIXMOJ/XvKFswVFcwbBZECE0JB9ZmJL4BQrrI9d7RX9lbihKD1msSEk5bhorrGq3kZ2y8GdIQ5bv7ri9QFjCV/n29RXm8to9lXXLYRm6+k481UDN4aOnWmVCTT++hyz50vG3xRmpK8uYl9l7fszMJzgWxNlabhBznrKxKjBl9yaCwoYN/AejwIKMWYzQ4RDSYG0b60WQjo8A5jXwectByPbMve424IfL6t7Jp0bQTG9r65jJFowOcB5iQcPIGpCQfCNzXMP2cocyPyF8nDSqy/UixAliUtLT8CFcv1vccNZrl02CECpuF32sxi/sSDQHJrSheNzw5yqsvBg2AT2W6spmd/0sRqG0itvi4XN6NerZ2bdifLjqkARIkeahHLdmnK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 04:59:02.3594
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff1a898-fb09-4d2f-5e94-08df65687502
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A892.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999167
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:59:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5847
Content-Type: text/plain; charset="utf-8"

Add zephyr-wrynose.conf.json, a bitbake-setup configuration for the
6.0 'wrynose' release based on zephyr-master.conf.json and following
the format of bitbake's default-registry oe-nodistro-wrynose.conf.json.

Sources are pinned to bitbake 2.18 and the wrynose branches of
openembedded-core, meta-openembedded and meta-zephyr. The setup
directory is named zephyr-wrynose. Layers, machine and distro fragment
options are unchanged from the master configuration.

AI-Generated: GitHub Copilot, Claude Opus 5.5
Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
---
 zephyr-wrynose.conf.json | 66 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 zephyr-wrynose.conf.json

diff --git a/zephyr-wrynose.conf.json b/zephyr-wrynose.conf.json
new file mode 100644
index 0000000..59370db
--- /dev/null
+++ b/zephyr-wrynose.conf.json
@@ -0,0 +1,66 @@
+{
+    "description": "Meta-zephyr configuration, release 6.0 'wrynose'",
+    "expires": "2030-05-31",
+    "sources": {
+        "bitbake": {
+            "git-remote": {
+                "uri": "https://git.openembedded.org/bitbake",
+                "branch": "2.18",
+                "rev": "2.18"
+            }
+        },
+        "openembedded-core": {
+            "git-remote": {
+                "uri": "https://git.openembedded.org/openembedded-core",
+                "branch": "wrynose",
+                "rev": "wrynose"
+            }
+        },
+        "meta-openembedded": {
+            "git-remote": {
+                "uri": "https://git.openembedded.org/meta-openembedded",
+                "branch": "wrynose",
+                "rev": "wrynose"
+            }
+        },
+        "meta-zephyr": {
+            "git-remote": {
+                "uri": "https://git.yoctoproject.org/meta-zephyr",
+                "branch": "wrynose",
+                "rev": "wrynose"
+            }
+        }
+    },
+    "bitbake-setup": {
+        "configurations": [
+        {
+            "name": "zephyr-default",
+            "description": "Base zephyr configuration",
+            "setup-dir-name": "zephyr-wrynose",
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

