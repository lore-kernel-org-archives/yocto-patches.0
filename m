Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7984.1796390988947081181
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 05:29:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@ericsson.com header.s=selector2 header.b=Ll8ezGHH;
 spf=pass (domain: ericsson.com, ip: 52.101.66.42, mailfrom: edaturu@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zLDFhj/Pi1Y1tSD3QmTE1ElkF627YXmBG4N4QiwvB7Z2uzy5lW7ck3hz5ubXnGsbxBTReNCh1UcuzLEx+K/m8WkzPuaMfkfQL365oNlSCJr9ct+extCn49x+5VE8DSclTalgwOMbejtBz/qXeZLGsw7WfP3ENNcO2cL9kd7TAwtzQSrrqoP6ZkTNLlvKcH4uKiieibWn9TjMtYKPb31sGY5pf0NT2NKY+6RGv5kvOvgK/jGMzu5zjj7kVSpHj2iJhznpk5GECEpquoPKt4CFcU/i4m5FEoSsMJIljZmAwGoaa2gL8Vk2xOzLrzAUMt/JKVXQ9poE9rzqQrRCk3D38w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1D7vmr5GoTC2lKaEg+eYbVzoLMVuMUIg8UVrcbMSSQc=;
 b=zL98w4GSKU8sH0diAulzvka94+e2ptn3sepX90d9kbKTLQJml8IJfvoVp1Vw5Ntx7Gmto9Ze6XNfGcqZ90B29L2HYdO0lF6U1OXGspxTZPN7hn/mnmPA+7f3cDl+UO7PfosaGPAucBnvAS7YpVnGbblqnoDE0DX2JA0Ee+apS+uzjpqI/MU0bhtt8Gbe2cGa71jvtYmhf0P4VqGRqm76lw5BhfrxS+Gr7B+uHjoKuempGX3X0vdXx520Menyu9tKDR7vmUE+0SerbsAWPCbaIld1G86X5Do9LwSOmDLZYdXGjLQ10fMWvVoiPIC2FhK3Rj90BMonUjpBQcgaQpbslA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 192.176.1.74) smtp.rcpttodomain=gmail.com smtp.mailfrom=ericsson.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=ericsson.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1D7vmr5GoTC2lKaEg+eYbVzoLMVuMUIg8UVrcbMSSQc=;
 b=Ll8ezGHHGuy/352riscflMroLviseBI5l6bIm9dKSrmHTrwu+k7uz5nB07P9aJpBUPbsguzJ0oPD2siOXvjHFEL61A7RtoELJI4hU+h/21Arc/0DaET9rVMdlzzHvpKmZGwNdrBeXqlrTVtOxs+GzmXtvCQumLHg8Up0dyjE/oiWL4OJ0maiTNWF350kZF6nHCaNaLSyHjFytX9EFYQSK3GTxpZblAqG2gc1wTyFlYrW6xtbPspJUJJ3FY30KSrOc/eR4l6uGgL8sZfRNfwuQLenDAgfhPIgYQW8bas5hzD2tbOllRbZ8uospVYdoZa74L+QETpfJq1tGJuaKy6KSg==
Received: from DU2PR04CA0325.eurprd04.prod.outlook.com (2603:10a6:10:2b5::30)
 by VI0PR07MB12126.eurprd07.prod.outlook.com (2603:10a6:800:30f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:29:43 +0000
Received: from DU2PEPF00028D0E.eurprd03.prod.outlook.com
 (2603:10a6:10:2b5:cafe::48) by DU2PR04CA0325.outlook.office365.com
 (2603:10a6:10:2b5::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:29:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 192.176.1.74) smtp.mailfrom=ericsson.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ericsson.com;
Received-SPF: Pass (protection.outlook.com: domain of ericsson.com designates
 192.176.1.74 as permitted sender) receiver=protection.outlook.com;
 client-ip=192.176.1.74; helo=oa.msg.ericsson.com; pr=C
Received: from oa.msg.ericsson.com (192.176.1.74) by
 DU2PEPF00028D0E.mail.protection.outlook.com (10.167.242.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:29:43 +0000
Received: from seroius18814.sero.gic.ericsson.se (153.88.142.248) by
 smtp-central.internal.ericsson.com (100.87.178.61) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:29:43 +0100
Received: from seroius08462.sero.gic.ericsson.se (seroius08462.sero.gic.ericsson.se [10.63.237.245])
	by seroius18814.sero.gic.ericsson.se (Postfix) with ESMTP id 9D9514020B44;
	Fri,  4 Dec 2026 14:29:42 +0100 (CET)
Received: by seroius08462.sero.gic.ericsson.se (Postfix, from userid 160155)
	id 6D435700CF2E; Fri,  4 Dec 2026 14:29:42 +0100 (CET)
From: <daniel.turull@ericsson.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: <alex.kanavin@gmail.com>, Daniel Turull <daniel.turull@ericsson.com>
Subject: [AUH][PATCH] README: add testing section
Date: Fri, 4 Dec 2026 14:29:36 +0100
Message-ID: <20261204132936.2912116-1-daniel.turull@ericsson.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: edaturu@ericsson.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0E:EE_|VI0PR07MB12126:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cf20e57-008e-4869-1e2c-08df520aa840
X-SMTP-Server: smtp-central.internal.ericsson.com
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info: MZuNGy9nr50kn02tLUSzxkGZiHQyI7lX1FjXxsCk+fwnFk3LKNvF5dBsktDBmAaQKc6/KJMww+/tLi8TIsjuL80N2Ld2eMd5VgDiyiaVc/kzPsy7uTUFTBNS2aVdEYY9h07a+yxXzb1qB3m3a3SAVp7GwIz2nhrnlDjRLyjDUDyQ7GHq0VIUGilJI1uKl0PJhV6BhnK2VfHSJZTKjJC8Vb0e4h9ePR5ET/CJHc5Dxx9mlskRk2yXO6qLlXf5dlP7SGgWWUrhLYFu8VEQNHY2JX/3ok9BKR2SMQpC5J9mW41rqQvGcQRaF41h51tz5OGhJRygliifV40jf61NGKe+3GRgkXK97IN3oDNNlcBBX4ChR3YMG398rCRLX3I6Ekh780pZqvpDN8G95oux6ttOhM5VObOA/9kRZ0E17JpozxY65lo9RLxB0ldMeXIiMfHHNrLCkdoTGOetdQtFTekwrONKyQxGq9cdXOLJMj/hOkVooBZvBlDW/MMtdZ97QHqVpyWmUwldiLxwA1LoggpdFS9ejpvrfVYBSzDq5c8+PjGo85S+Vv2D707CXCllKF/X9IwEhIP8hf+/z/VflZfvK4dJxa2e0v/YjWR4wTZnYnFa7FjErbWWI/SoF7Z47JnWXDhuUdx6YNYO39N3s41YtxhtRa5wz4lis7VYxmvyyGZu+R7pcuPKDTQjJn5sXyDAQ+C2AFTvIDFoy7JQl4A1dw==
X-Forefront-Antispam-Report: CIP:192.176.1.74;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:oa.msg.ericsson.com;PTR:office365.se.ericsson.net;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KqSP1PqVNOK/W15fF55DL4swFwulN0FuXNzZl9QgtZZ8fNLFa0USENH1NxatclLmv0d8bQ8A11CP/diZv+s0WFE/bIn0bm2cleYQvM6PN4ubhe5So7KdTEsf6cAcg2WFYOvtsR17+4npqT3FNvpXu/Mfd1F4p91xoSr+eu/8j7MN7Mqqq3Jv4K4wNeIlJ5H3LLtUhGaSB0ZlFil2eRlmGhlwaJ6P+f1I3AFstXyhZ5b18jPHImCqp4kRHr02y32S0QRRyrLDH7uTLC4zcE6+Q6jZ6ULJySPKDQkCo7mZB8dcR+IR83Q9vxnZ+Lgcy8Uq11yqIU5y12OgkQRWz1oKGIIFWdCEZJUuGRrVt+e4WIqpCK07J1qRWE8sn6JDNPf9W9WE3N1EJaeSEiM1FkGwDuioJSl89YGFX7PBHPegGDRv8XunFkBu/t+6KG+LMKC9
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:29:43.4996
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cf20e57-008e-4869-1e2c-08df520aa840
X-MS-Exchange-CrossTenant-Id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=92e84ceb-fbfd-47ab-be52-080c6b87953f;Ip=[192.176.1.74];Helo=[oa.msg.ericsson.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D0E.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR07MB12126
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 13:29:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5674
Content-Type: text/plain; charset="utf-8"

From: Daniel Turull <daniel.turull@ericsson.com>

Add section with the command to show how to run test

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 README | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/README b/README
index f94c733..c2a2554 100644
--- a/README
+++ b/README
@@ -100,6 +100,14 @@ job; the "weeklyjob.sh" file distributed with this pro=
ject is the basis
 of a script you can call from a cron job and also provides an example
 crontab line.
=20
+Testing
+-------
+
+Unit tests live in the tests/ directory. To run them from the top of the
+tree:
+
+  $ python3 -m unittest discover -s tests -v
+
 Maintenance
 -----------
=20
