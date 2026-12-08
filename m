Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.38])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12332.1796737714933466765
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=yErg1ocr;
 spf=pass (domain: est.tech, ip: 40.107.162.38, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a2ajzWxUwwxqt+gtbpmJ7oUh8Dwn0TBuarjry5ObNaXxd2Nmlq7Z/76M6AeLF0n6AFBdk62Vx76QmMv3/2mFG8GgAGvbxIamoXY3TbDpWsuPHXRR0uq+fECVijK6ZmEuOALSSakZDx2poNj3fEAQTxyWAo7ug3KkHJ2ZlAnApW2hfAAvrMrLL0PAh1d5ODH6bnMCxhp3vEzQ3vvjrAS8H4NSA01UUHEvLpp+kMC1iGL0hc0tkAGao1tgorVsUQeM+G8fLGWzkn6GoN8prxhEB+XLgnRnhlQB4ZXmknu6v3PIkYg4BeZXHlGHfmAHSHV5ZFlfraIhwiHcnSiOO3xN5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G420OZirtIQqpoZtM5APd9lCR7tLJj5FX0onrM8v6aw=;
 b=gY5MDK6wXNV3fhFg8vMyawkA0CTUCv0L3Jd7FGW4Om8eFwijg1tO2okqhYkjqYxdnVYr2DbzOV6GN7kXCZ470UPctVWXb6vZEmSNJFpGJQqLa1twUcB7oJEC8g2tpGxEaVG3lgDen86AlPYvM8DnO0Cw6pbp6JzlkNy/mLzrSdi67+42oyccqameBoABbCXkBujs7s+KgOSOS4TdYJFsiwlUen1m5B58L/2t3HMlj2oxHPSbvPpS3uo3HfGfCZ4R00GUP2sdjssHjVsY5F6cFn6kv0sZNgEGSh0r+VW8kp2we8Q1GQI8IaWBXthcJAjN+f25v1XRu6TXiQl6uzYwqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G420OZirtIQqpoZtM5APd9lCR7tLJj5FX0onrM8v6aw=;
 b=yErg1ocr9+kAgA/o/8F3WtcUvvU9ZOWNBScP80pWoSUHVsBbvVK4GawkBGj8kOhXl0b3pJFetwme6V1EBlkYrBASYOm2Tvi8rvO1Hs4hEQ3HK2PZBRiUtnxPmRPdc6RZkLgeD8SlGwYS5UcVEzQuHeKoc3Tv6PCXihOWtsSSAG8nvyW9Dh5OQhJhazbEN8hXOXTF9uKHFKUIyeAVE1/1/Lv/ypiV44GdoppkAasNec31aw2SIOON9pKJFejDO6VjOrTNFqQaoW0FzZRKxPilMsRdyW3hfBZ2GFCQFm/dtxtF1yLBbnyPcFxzE3gbTZy2PYoNvXdPpZFACQ9RI6XPgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM8P189MB1300.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:32 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:31 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:45 +0100
Subject: [pseudo PATCH 2/7] AGENTS.md: Add instructions on runtime
 environments for test scope
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-2-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=807;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=qeG3uEI0WjRqMv17Dvsqbi632HrXZCidDgY8j+P8PeE=;
 b=bhAhOT0FK8dkS6rLXo0D+EcnFSRUtJ5pQ2I8kJMecnG89bf/EwiUrh/qMb//KRVe7/NGxYh0v
 4xczkjMIflKDJLhHQSrahi3sJ9O4rlOzz/BKsER4h6BXq1aDa8d82SM
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P302CA0036.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:317::7) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM8P189MB1300:EE_
X-MS-PublicTrafficType: Email
client-request-id: ecd8187c-ce81-46f1-b0e9-56581ff23f9f
request-id: 91110427-89d6-4881-9e94-08df5531f246
X-MS-Office365-Filtering-Correlation-Id: 91110427-89d6-4881-9e94-08df5531f246
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: n1kxD1oNYIugssX+8QhOZKA2aTIzt8x2vnDibeWp7e0uC7wk0qDuVVZNsSIJnT7gtw61RWISqFFP0K61xgQLG/T/K7xGbSGbSRHoQPb24lo/dUYufoh6XrM/7D9OuL7lbz7jhR0sDnBdwV+de5eQkCfe+D7RWmnexzTdn5YXfGf6phGid3EUuwUZFBHKio6XQuz2faVpjTtehnwb0wVhBav9HZ76htgtBVQfkHRmXg0p9cdciEseQ2MSzcMn2qQ6UGB0FUQ840Q4pkruv2hnk0QI8B8uf9sCMQBLkExpi2sWjV0316fAsaUBHGI0jdYVT43IiczkIl9lAofW4MD+aDgJ3x4M6/7GSCWfxcv3haJWSNTP1F23m/ybYY+LEIuNzRVIIaq7FS66sqXjgeJQlLQ+8lO80rs5bTpDb4uAOueVCE5YpXO/n/nDs6QSlRLxSm/fWH7UgaJ/Czmht5Lv9DvIoh33uQp1qTWzezCZHshhEY5TA0Ev+4IhEZ8ua1llg6l0iFcW631DGZcVYsBDEQqeQ17kfperIfObbAon2K0OnHaLDjdmXL43oR/ZJMzYwv9VWyc/+PrdoknJ9HkyMIOsvX2Tik4z64YXNZqLHJ4tUrMtRpCzXZQRI+ezoqBDNsa6sTRxt8D08cS/eq64ga4m+UngfZB65sxShQN20UM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mUDN46xZ8gaABvceGDr8WWCRMynQG7eafEAENgd+TUSxWx3psfyfBBScfyn/?=
 =?us-ascii?Q?yXvh6Wx8gTUXuOEeU6++MjdCVkgddvng+PDQsPjMRg1wZ4GjkCyOCGysSXqd?=
 =?us-ascii?Q?myX/K3Y0x95VUl1cMyyvuOPq+s+BfPXEY6XtAOs2f9Pe17AUpSzDcCEM1jAE?=
 =?us-ascii?Q?hNGCgawxnpMVZZJWZC/4HLA6XTEJSyZZ3DEc5hDY7lvuL4VFLGMfEk4DHCIU?=
 =?us-ascii?Q?4qGz4f62jK75oiqqm6EDaLhruXlWVaSLfNTf5RTp+D4JvGGMXu3LF4BM2Rjr?=
 =?us-ascii?Q?buU/4v3sYH45OOmgyc8zMLjUiaYWxaoB1l51z+YfPX0Ne0Do1bBIaocHRwZn?=
 =?us-ascii?Q?LFzs8MDr7MQxFSyYyajLVZB9ysdt+x7FE6tMKRCna8BuV1tzXKgJsHvhzHsy?=
 =?us-ascii?Q?PA2HcRY6hRIERV7Gh8JGoGWt3paxRkR3hbnGsxpOSVPKv0MJQihCrBGuu3Ab?=
 =?us-ascii?Q?BHhQPKtHm4oqG14M/ClJJ8WS/hPuK1VSMsGYXHiUhgNCIOMSIApZwoP4elWe?=
 =?us-ascii?Q?/sh2mcXCNiyEgniDMvlOJ3aHL2Ev1kYy1cwHAM6di54sIjR4GJXq3+wFLkh7?=
 =?us-ascii?Q?6+0WDrBHuJkq5LURRxTvBO1sVT2mvM5X4nX/TTy0nl1ggY8Yzu9tF3hpJY3B?=
 =?us-ascii?Q?hAgzW5Ecf57WQjgWx2iQCJpGSFpCZYYC7PusiQiWxQw7/RAwnP3qubxjU1fq?=
 =?us-ascii?Q?PXS7+MgiPlUv4uHcOE6/DqZudfGkFFTah4APG8EayjMn4V2DrxWqYurUsisO?=
 =?us-ascii?Q?hjv7V6uweMfLxgFzi22Z3/7wr6iP+iYpUQzQ1tODQ+R0huUq8Wl9JXv6BI6H?=
 =?us-ascii?Q?PFcbYU59Tl+E28LoU1vdatCdl9dMkTFzVz6PbGvCPwpknzFKSl0T0erC3gu4?=
 =?us-ascii?Q?r0RnBg9/29WY7vkp1xe3lKwqGpUotgrnRHeprk2V+Kl5ECZYoTPLKAg4nl2Y?=
 =?us-ascii?Q?iFPsjaQThxMs2RpcfcQ9JovlKeUqiCuFED9RX5/Ae8kkQ9PvVExmBFebon+t?=
 =?us-ascii?Q?bBjbH8qJyXR7u8hYVdWp3XcD/mk8N/6YPoG1DoagmVo9m2+KSZUSEjwmR0fd?=
 =?us-ascii?Q?bPtbc6J4VuHfZq+uNI/dEMELeG3l3QEAjSavAKEHfsI7p6vaMRuwm5Q63o2f?=
 =?us-ascii?Q?P60+fdrj41UPhjLvkthuGNw2/rw1t/Ad8EWvRII4acG2jFCozu8sxbBUH3xh?=
 =?us-ascii?Q?wHvfBwmO4GLeiRY9AvQ4YlrSKyra7DYCA9kpK1zbm1JTD7FjIpsZSexThtcK?=
 =?us-ascii?Q?sKH8eas6GA3aeAiV+rijFgH7r64SeFmkhZOGg9/1pfXhaWDffIyyQV3khmpn?=
 =?us-ascii?Q?4pShcyC1OfYz8vItFIx73XkHChI7nvGxq9Ad3eWY44D3HhcEgjNh3A8co0KP?=
 =?us-ascii?Q?+KUZQWffodu791S/tbCP2whRseaAwl5uPbIs45gVcHD/d6ccDkeynTmG74Ty?=
 =?us-ascii?Q?tuG1PsKy106nd0UzZiKIubjliYmP2dEp4aNuV4oxTFccXPqxeFcTXrA2uMZF?=
 =?us-ascii?Q?eIHsKQf1cpW+rcyqg/EFw5iUKkberox2Dk82C0OK5x9htW2jxdsMBcubyBhV?=
 =?us-ascii?Q?zF3tNQl2rklBVY0MbhTqpl+SQWKw9pz3N1a2nFAO9+5RgtD5Rku1c3ykhoQJ?=
 =?us-ascii?Q?iJoCpN5COkquXC7/xSKgZvP4NPxCQF3zNsir+h5KhNdoq+zGRhk9WbF0j0Zc?=
 =?us-ascii?Q?qyKjTZ5cWIBZ04xgKu70Pj4HVxo/iXIw2dO7KC1F6nFiROb7e9NAiC1qGAyK?=
 =?us-ascii?Q?6e6iaDP1Mw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 91110427-89d6-4881-9e94-08df5531f246
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:31.7069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /5yt0u/ViGwTUMTYlv43D1dkd4iZK95kPQZDCXzTtirvXC3SX+f5EJTU2lKN0/8YpQ6FFX/LDRirWs/Gplo/xQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1300
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5697

Its easy to forget to test in docker and host, add a test criteria
to AGENTS.md, to ensure that make test output is consistent across
runtime environments.

Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 AGENTS.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/AGENTS.md b/AGENTS.md
index 4aa5a1f..2ca08fb 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -67,6 +67,8 @@ Guidance for AI agents working in the `pseudo` repository=
.
   trees below $PWD so pseudo tracks them.
 - Changes to the server, locking or path handling: also run the
   test-parallel-* tests several times, as they are timing dependent.
+- Tests must be run in unprivileged docker containers, and on a host build
+  to ensure that no supported environment regresses.
=20
 ## Code layout
=20

--=20
2.53.0

