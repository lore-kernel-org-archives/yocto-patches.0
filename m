Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.1])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12336.1796737721915759283
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=qbGzI80n;
 spf=pass (domain: est.tech, ip: 52.101.83.1, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x1NRK+4sqGz74Uh8n2Porz4ZWGbQnaqJkIAJgHG1E4/Jp0mLWqqHTdmQhxUNtJthX7MgqEEyO840020ZrCWAiTaav0fiXy/jf1kuk/HWrOv9qyq44N2kzMA4grHdYkcI1haj4TWtCOisC/wbaNBXEIwznedvzOzfyNDDnIa4/BZZAp2aON/9GhNM66gWmi3prtSBcE70LbVj9/qLQhuLmMFce5bUyCfuamSDOUu4GjUpvumRfLuTPQSz686j8gmoHcEpbGQvS9fAzHQO/SxmEVe4N6x68ajh6MMT573Bu6UzJ2IIAs1ocAqEJeR4XcGBfhVo6rQK3PQZDaVWh9O7DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WGWKDoJ7XOyzPUikOSM1ASfuTIXAEvfR3J322n1DpqA=;
 b=HaJ/xRPlJEYbPGKxBqlD8yd5F0ber3SDGK4QO0kxrYv4XtuDxMLVeWZA0/nvYHQn9k4rF0fs/n1PWwRIOrHV2EJd9wJQxZB6EqlSAdNV01IRMxoJpS46Qffwb3AC7G+dc0xGKSRrL6QG1diFMoVblWmK79ZxlFqwHboPi70Kf15QT3vY5PxkarztMtbLwnpnPwDS3ehTQ+hlkgKlxdaItcr5pnJ+2pENiOxh5CiBYJys9w3wIb5XdNwMxqmFknCk1teER5g3+ZkdE4BxeAsdtNzNVp28jfm2NP7v4vva7DwN33ey6aHVPC+DZZ+NDIhM0rJg6IJEdT7gWF8sajsWKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WGWKDoJ7XOyzPUikOSM1ASfuTIXAEvfR3J322n1DpqA=;
 b=qbGzI80nqn8lp5MMkrFo1z+J89pAgs8ufPQgnY7s/OV04c9N2zbt5PO8iICGS5Wppkiu2IJ1UPKeBiknxOa4Fb4pf32d0bBGRWKdxT1RiSU4MpPjcFuuO/HvDzro5yGQsKpOB8WZQHkGMtjlACCVvDhFfS4sKCwxV2CcXgIc1RZNJD4LvYLjO+0w56jBN08+eo9vCcmovYwDuzREAlXeDakqd35uKvl6de1LJuRKWqoJHfJoqhA8cJCS8ThINSGY4ylhq8Pf5OUGWQsh8BUKFT7aM1kdg5HP/VZjDQDaOb5Aeap5YktXxGRyD0rOIEo0BiMySDDFwDsmwh/Ed281ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM7PPF351D2A478.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:35 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:35 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:46 +0100
Subject: [pseudo PATCH 3/7] test-open_tree: Skip when a sandbox refuses
 open_tree()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-3-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=2344;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=2DLySZV77zK2vNCOYcIm6e3gFFxxY0qlsQ2SIOFgw+g=;
 b=+QARR4h6Q4JarD6mKWRuPiOtQyQn/HdkfCVUqA8lyYKW+IFpnEeb5pT5+l7Dw9SztUi2EB24T
 qCzd7WoG32BCWOn1WjK5ZIITWPyBELDP0c46wcW2WtG4WfA3c+PfQoT
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO2P123CA0079.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::12) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM7PPF351D2A478:EE_
X-MS-PublicTrafficType: Email
client-request-id: be2a9fcc-31ec-4f59-a1e1-9af4ade5dd05
request-id: 91ace98f-d706-433d-dca5-08df5531f496
X-MS-Office365-Filtering-Correlation-Id: 91ace98f-d706-433d-dca5-08df5531f496
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|18002099003|22082099003|261028144727099003|56012099006|261022105027099003|10067099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Pgr1JoKU//55TTubIET+StZhB9rOxVfNSi8xOuL7CYNjka8sykag1veb6sFuML8skLrjfm+RErptSOkLPKWWJXU5wZxiiJpLegFretZUYgifUxABCPdBshWJe6j8dY5o+OLICjl9MH12rR9Xle8Z1YNsRs9GnkduMrxuUSTzu2KkCP9waJpvIHs6YtsYX9HReLPDHls/NEKAETI2/yyg/6M+heIvI6lJv/GGK+nzM68G+d+vCcWq2He8FMHRZubBG5jUcaMP5e+ZgjNOojtP6tdWLL7FB3U37hbKcT8qh0cBcIIM3qaqohOTENxCm8tfzK3nokbfUSazG7CfU68H25VbfrwD7xPkjhXL+PHBYCBdCsaHp6ZJBUvPyf3UA20mjMubHdBhZNNAoJLsCWzev5ThwlVII9ZndOMkIxnLdfwFwdm+7yz8Mqmx9XEySlMdR2BoeRwu7VStsMvJgTXnmAeFwhz2U8NzkAYQ//oB/I8gmwn5zVMfCBQiNCbH7q1aLWJtzMePiubzjEUdT13eHmAAiJBNgc4/8bxeesJk8Q3p34D8x1FEEaTCh0eplA6TwlcicwZ3hmTYP7AEk0cp5/Gz/Ibu5sKB9To6tgfmaU8reQwlmpOpIntOnWPfigUIs5wl9X2WLUCzMLBJbIKPnNDw9A2lygFx65QTiTUwiKM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(261028144727099003)(56012099006)(261022105027099003)(10067099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?to5hl2itNwgnqe+DcCoOQaxFzEopmztfoIrG8izS6pnCMgJ16jdNAkX/3cpp?=
 =?us-ascii?Q?1msevQQjjGonGy5l59yWBpm2aMlKB91SPzw/4NMWA3VS53WdJ6pJYCtILBGC?=
 =?us-ascii?Q?+J+3phcTLYp9LRU0tGk+4wpn0h+e0LQljAc8XpDygmG8oxXEPI9rEIDZ4hVt?=
 =?us-ascii?Q?RIMtxyIPpwFXrkv1itu8OeGKkiefxMMrm15rI/mjuHPTYg6kZ/F3PwJIGAdz?=
 =?us-ascii?Q?CsF2h+tmWUuC3MzXEblntjN90nlLjJq7bAzFMmwYbvfk9UDSz2pEv5TmisOH?=
 =?us-ascii?Q?RxIkIeCQXKR0GHJpqOdv9aO2/giZPd/gENxGiAqWgM6r/3HtEr+dwIp//467?=
 =?us-ascii?Q?OvDWlD98v9KgK2U+mDxSWLx3dazpFTWNvb9HO/DHWOTw/ombQun9PM3xOXlx?=
 =?us-ascii?Q?EO4nj40IfrhCpM3ZLeMUwqg7irDDyLMCyLcR86TX7lnPrzzN5fJCOv5mAba5?=
 =?us-ascii?Q?363DNJbeh8f1hwZF5MGwt89pH5o4B4613MbI20Kn8cXuX4m8fGwW8oKQ3ihC?=
 =?us-ascii?Q?1p/oEbMF0QCZrR9n3yEA7YLYqGZUUp8oldKHhMXH1Xl4DEDIRDIU5bmEqcLY?=
 =?us-ascii?Q?+PvJP/Cd3+6zkfWFUjxT1GR3XTyeh1ppoEE7XsbocHVaweSmPVs4N3ZiHYG1?=
 =?us-ascii?Q?J0RLYYVoXKgRoeAa3wkO3p3KUHLAvirBxJi0W9Ajq4My+LltQZFg8eYDjcSH?=
 =?us-ascii?Q?B+TLVq22NDTGWRERvLQJ4oe+b0780UeFDu6ZnUNR0wRVCo2gj+PGqFanyQ5o?=
 =?us-ascii?Q?kYa97vZ3mMWR9dG0N6LM5+jkM69wqDpBrpWnoSC8Hi8y3Q1bExEFRmNgprCu?=
 =?us-ascii?Q?fNiGlPQVK8u+Vc6XOBZjXE1yEeCJ1ocycKng/NNyBt/6ddOObn1cbiGeZWal?=
 =?us-ascii?Q?GxYxwIlfZdzPN8fy26JrTHqJpzEsk37/ZTZaUmRhNa4I21uv9D3MixCBsfOa?=
 =?us-ascii?Q?Vw1gLlaZ2CAk1t6OPYDyENHxwduzaxN+QnDgm988w+ncMMqJiTWw8r+Fp8IW?=
 =?us-ascii?Q?l+vUuo9ZMS9iiILUIoT0dzBjmo46OwH0CUAAG3eMovxrQ7KEi/eMEfHRHlIZ?=
 =?us-ascii?Q?kgO2JPyAf+/kQYb2KCc0ZpgkuU5KU3odnaGjZP4LMpJKrLXmwyUSEibifCS1?=
 =?us-ascii?Q?h+mz0szYVC8fuCQdBL1NE3A7D4xkfUX4Xq0XO6I9a4pjMxplxIas7qxXOmMT?=
 =?us-ascii?Q?t0g/MMMUKo9Jg8VNEjUypf3oO0KYXMD0EOc/rCoaESGdjIqX7f1PqPkiR8CB?=
 =?us-ascii?Q?wo+xG9vJTB3QGjHaaaer9x6m6GxVXcurijbOX2m781EAtxMhzUCmzxCl52Ah?=
 =?us-ascii?Q?1KbLGqLXGOqW7t6lv61oMPr4F7H+Kb9uNmDH8hAattkiHTwNRUVJbM0k3XJ5?=
 =?us-ascii?Q?W5ZxEH17JqtOn/Q4EXYvOB3lIs5aZcF866m6H1UiWmBF2Dg877vuoRqDxHJk?=
 =?us-ascii?Q?KtmNw0sKzva5lgTMyxe6biaFr0pwd03937hkuPQhz0XFNg2aNGhVlsXBRKiS?=
 =?us-ascii?Q?jl3SRqFtyVvXCRO+sSr91qcKS1QXIExwdSGLd/rABsoTxTMGvvM4cVFniXgt?=
 =?us-ascii?Q?YE3pc5oCsBfUBQOyda0k4mZTtQZ8oH6+aIszEROyEmKMpce+mY9pbKYsg8R+?=
 =?us-ascii?Q?7hOFxA/GAnWl7kssnjkQhrRsLqwTgLE00J+MNm4FK5Uc/aCp4RVSgGIu3CE8?=
 =?us-ascii?Q?Vvg7a8kDKHG76GUER/Tt+LualsagP0rK80jjSjxZnSq2qd4tiGmyM4Bly2WJ?=
 =?us-ascii?Q?zYrlu6w91g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 91ace98f-d706-433d-dca5-08df5531f496
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:35.5838
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DN3Cxv92W+Cb/XSSd6VX4uWUxGMbz0cH/04hU7Rt90v47jEIJV16zXDi3fQhDRWtpb1yOsetFMCAe77mGxVJ9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPF351D2A478
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5698

The test failed in a default Docker container: open_tree() returned
EPERM, because the default seccomp profile only allows the system call
with CAP_SYS_ADMIN.  The kernel itself asks for no privilege when flags
is 0 (only OPEN_TREE_CLONE and OPEN_TREE_NAMESPACE are gated), so EPERM
says the call is unavailable, not that pseudo got it wrong.  Treat it
like the ENOSYS the probe already skips on.

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 test/test-open_tree.c  | 13 ++++++++++---
 test/test-open_tree.sh |  3 ++-
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/test/test-open_tree.c b/test/test-open_tree.c
index 3b1b7ea..c0c857b 100644
--- a/test/test-open_tree.c
+++ b/test/test-open_tree.c
@@ -3,6 +3,7 @@
 #include <errno.h>
 #include <fcntl.h>
 #include <stdio.h>
+#include <string.h>
 #include <unistd.h>
 #include <sys/stat.h>
 #include <sys/mount.h>
@@ -139,10 +140,16 @@ int main(void) {
         return 77;
     }
=20
-    /* pseudo exports open_tree() but returns ENOSYS if libc lacks it */
+    /* pseudo exports open_tree() but returns ENOSYS if libc lacks it.
+     * EPERM means a sandbox refuses the system call: Docker's default
+     * seccomp profile only allows open_tree() with CAP_SYS_ADMIN, while
+     * the kernel asks for no privilege at all for flags =3D=3D 0.  Either=
 way
+     * the call is unavailable rather than broken.
+     */
     probefd =3D open_tree(AT_FDCWD, ".", 0);
-    if (probefd =3D=3D -1 && errno =3D=3D ENOSYS) {
-        fprintf(stderr, "open_tree() returned ENOSYS, skipping.\n");
+    if (probefd =3D=3D -1 && (errno =3D=3D ENOSYS || errno =3D=3D EPERM)) =
{
+        fprintf(stderr, "open_tree() unavailable (%s), skipping.\n",
+                strerror(errno));
         return 77;
     }
     if (probefd !=3D -1) {
diff --git a/test/test-open_tree.sh b/test/test-open_tree.sh
index 274c654..2f21d42 100755
--- a/test/test-open_tree.sh
+++ b/test/test-open_tree.sh
@@ -1,7 +1,8 @@
 #!/bin/sh
=20
 # rc 77 indicates open_tree() is not available, so report skipped (255).
-# This usually indicates that glibc does not have the open_tree function.
+# Either glibc does not have the open_tree function, or a sandbox refuses
+# the system call.
 run_test() {
 	"$@"
 	rc=3D$?

--=20
2.53.0

