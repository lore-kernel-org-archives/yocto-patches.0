Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.55])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12517.1796737732246150589
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=JT/25tlQ;
 spf=pass (domain: est.tech, ip: 52.101.84.55, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iNMLDFufbyrU1DFQAGBQDA3rgunuall383nIypYq6fmnlsHG3I5NJTc2L7iLpmDJiACQ+VG5e2EitzxlnlYig/MZZhvqSBXAloJLXoFLptITLR/mrvEYz653U/0Emsdc0hc5sfjjbV/Ty+WFFIDz/woA1L/XbUNb9EIujPM21AB/uRwiIYeuZK2Gg0P7IFniOLANgLmewEet/qZCog0Vz7QZltntYcuc6dbp4/XGx2XlzG1CTihbEq46huyvqvQ7HhAcun3IQu3pQpMG4g8e4hwKPI5MzcwVmvr/qcSQW7/KxTHqzsWN7muE0/5rCzeOE5BMu09KEiw8gT5hcJzsrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7F6Djld8TMswxndXWtE+JRZar6k8gWcXSMAu2Qxo9BQ=;
 b=d9a+j/6Ask6rPEIqk8hMeoC0rXwxo8xOF0G5+xfKqaTi6edMem8h7omlwKCqEphZ4VRdp1EkEc6CRMYN0byy6eQZNEoYwH7z9DUxeCPeSmpfoZ9jtUcEIACRyhemZD0DtRH7Kgkm91HMOCIG+SZxoOLT1oO5u5kmQCanuy7ZRoWMNXeqpkSEK1phHl8eLDke8F/o2jALEHqzVKXjYUJQWV7nzxFpX3SOBMxMtrFJQ71g4W+U0yM53gMzR9grGm+kAIy3eeLb4O9mJj3MWx80I/i/KcN/qBX6AXZ4HvWWj83Q7RZevtHMfe/8uTfLmWa1zW9RU1HDQYLvChBRqABsOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7F6Djld8TMswxndXWtE+JRZar6k8gWcXSMAu2Qxo9BQ=;
 b=JT/25tlQTmwZZDYoHsbQHI+QFu+rsDjBsfyKr+tJBHNIqU93pseMm6aDwy0KhkXpu2WrzcIM9KfaCknjOrClPKd6H7hQTjVY0Wfdm86WUYIY7+4nCq0LE3XBUC64C1jwCDAXEoqqNeCS/Mc3YYJZSbbs2ElLZn72eWe22wqqaycEv4g/MIq4VvixvxKnaNKxLrwnUxliyzgUb+1qO99UAS/bso8xAErvckYEF/EDV1AP5AL3VoZYokbEazLQ0cqqXn7BjyLPATBIMIhkfqitAoh5Xcoegy/Au0pstSrr9WyhHmYpmAvbQxf3iXIeX+HC8LpBrxW3dGxTE6x1b4RRfw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DB8P189MB1047.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:48 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:48 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:49 +0100
Subject: [pseudo PATCH 6/7] test-exec: Run the test itself through
 fexecve()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-6-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=3126;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=mjRNCVvkeh4ALJ5P84LtHihuYZvF5Q49+YSSVg5k0VM=;
 b=LseaKViAwTdsOMr7GeozTmVjnhZAwZEfmcGLnlY1zDxxmI58c/zDRXs32e1B4HQunxGvlFtwy
 DnaFu4zKL/MCRYGQao2ftZNR4Q9yZX0tV/mv/UOsB+y7Gx4k3xOx6CJ
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DUZPR01CA0135.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::6) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DB8P189MB1047:EE_
X-MS-PublicTrafficType: Email
client-request-id: c12f97b9-ebd7-477b-afae-f2ab3306c73e
request-id: 3d611c2b-6471-4199-27d6-08df5531fc66
X-MS-Office365-Filtering-Correlation-Id: 3d611c2b-6471-4199-27d6-08df5531fc66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|6133799003|22082099003|18002099003|261026121527099003|56012099006|261026140227099003|261102123227099003|10067099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: ZlXdk16eQpaX6w3wS3EiTAZ/+nXsdZ2fcyVCexHLfU6iInk/YrNMqMtAiqwv5OVK2uIInKZW1eyl3kyXcE3jp6SJK9pGUh/u5/qc38Rlg+ntzMni2AhYMYtYRwTn7vBJH4KVsHdvhi457FBy8n4FXdWfbBGF4zU8iFJ4kNh+hw86qaWCgUA/aYNiQDdAQa7yzCAuEV8K07ogHQpRLZRfOxGAkL5A+9RTQKwOFjf+Ab1zEdey6xg6BD/nn1Nyt9IekibXPfU7iYUlXjh959OnyliSMZz7xi/BH9QZNYdK87kb9KgCTBtWi9VXb3NC6C7bTaVEVy1A0fJ8KlingqoWYYrZl/zBzHMvoVjPkFBkElBB8gIscyFTNXrLc0Nn23AQLkXbLUxW+iknYN8KZxhbQe+ULzmfPl1JQP/HBPxUA+WaPos2ln2HiuG479/54jHkiABe3vUW1w1L9uaSiDY4k+DcmPina4XUMyKz/RUi65q9t2zds7IkzoMYBjeyIyfSqZiz8eA89Av7S7td5BPIbqhbTELNFGmWi5wyKMWS7qvPBRWjhTnzM9d05XjEfbUc1f0mukloClcrSPz6LcSynJfsQKA4QKyPdiySPyX10JzfVoeyalvHnAkvX2Gt5ycCUermyvBmXYduZRQkn1HD6Roaqqv9hzDkTweBnmzjMXU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(22082099003)(18002099003)(261026121527099003)(56012099006)(261026140227099003)(261102123227099003)(10067099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zazHU1hg0JhndCu9ONOdmTFu/KiQksSPPx0Q9cratFtC1wZ1o9W087gHdnUK?=
 =?us-ascii?Q?IGKF8OnBbGGXpX4LL/7obG1sQxZP2tQANZmCdesUlbBHD+//91yq5NZIu7U7?=
 =?us-ascii?Q?+Dvw394RCXcHpEJQOAJh0tG412Gshgo9EsITIagQKJTKdsaQdFetcAO+2hkz?=
 =?us-ascii?Q?MKCAReoG2QGK2WNxUwtOxHkfXN/M6CRKaNsYrkC6Q2zH5c+ByT9R441csvu+?=
 =?us-ascii?Q?z2tWu83O+OaIO7Avd4Wj0NFCwEl/Xll8pisO9VdYlZUg0KJYLGVs6E9eqTks?=
 =?us-ascii?Q?qXa73DF4elFBtv5F3/Dbf3VvqT3tQxiwqoN8npEBnq0Cy91hfv0z6nMEmr5N?=
 =?us-ascii?Q?W2loV4WvzYaDXbEHbaKdxHyUrrt+R0cwTwBY3vIuzUABdc3qGH/5Or2Q3giq?=
 =?us-ascii?Q?urGsytCWPuOV2/Nj9zQyFEv0S2nW08udbvVFCggUvSvFK7QqnKEIxXvj9+G1?=
 =?us-ascii?Q?gec3ZapaWh3oF179URQodz4aMxap4WQH31Fazew1EftuwUrlfecdoEQo+qnE?=
 =?us-ascii?Q?AvCtulXZpScP0Ah+4pDZJBa2+DZT8/2I6uCppisLhJrmHUpXsUXn0hTPHCyM?=
 =?us-ascii?Q?aDKCnetXpuxz9ugPZ6pevmJOB67XC2Onx2WSdM0Bst2sb5NsV3+QnFfIzumK?=
 =?us-ascii?Q?P1iYTX10VowkxCdGUiB+THAQCaf4vNsX2yZSDbJOeaLsSO9MWH9kn2kSnuSo?=
 =?us-ascii?Q?fhTGoso+P/j7qrXH+onFCPDGNa9w1Fse83J+yerXnQut7utYRwVmIPblbcSn?=
 =?us-ascii?Q?0m3AFy+0vz9BhzlLKkuKn4BDO8bO7rSHTOu3xk8b2vTBumbQPnjleQlywO2+?=
 =?us-ascii?Q?nLywfalUaSmlAZYIm1zntICLVy86SWmdMP8F8ZWDbHiDyqf04j2/ujkg2Uvk?=
 =?us-ascii?Q?XaIrQAbR5dkGmGIL+UbMKkIyXEpi7c2qTyRMQXFt/6CAituyR21HGra5/Tjl?=
 =?us-ascii?Q?hnhqAXyFZyVKTHVyyYo6ww0JdgiJoTzxecE7O1NBlhXAYBBWKN6EdHt/2SRh?=
 =?us-ascii?Q?HJpFlme5d4DhpdlRGqMd5+xgWFi+Q8OWE3jFZ4xhNx/DnO2SYu4daM66f3El?=
 =?us-ascii?Q?xJ82AL2zCWj/01YJFDtuhRTUWhMUpp7drrj05WlM57L68/uz8rsWOo4K5eV0?=
 =?us-ascii?Q?uc+dzIoawVB7UFrAKQbHc1YKh5MJbWD4B6Gd0b7fpUZU3DH73S/6JhzcW8fm?=
 =?us-ascii?Q?MLLjQ/HnYh1QqwOSQjGTFZqKreH2rmM/J4DR2jYkp37K1e2qc2HsL23VnJKb?=
 =?us-ascii?Q?AFyB+xWX+fUPcXgyVQt5q0Utw0PpQKl2twkBXDIAk0GOehDPTPwxjv+tdBPF?=
 =?us-ascii?Q?dcrZoEiQcfFNGqvepG+ubM6T/2FveOX57iZR5VJRHuY7FYxZy2eqAdsUDVLU?=
 =?us-ascii?Q?63U7MAlrkN8BtbO2UAdJFvzURe/4RzDBAsdVKHMnm7IBM0ExNlXIpnbalgp/?=
 =?us-ascii?Q?rRDAZqWsoR8/s/FGESNt5NyEJp9ANXkiMVWQY2UpNTSlRDJwEioagqlLTl6f?=
 =?us-ascii?Q?NxxCs2m0hIuxCt9L+c4MjHSRoTpZDL9EpBFxzUSMcArioQFeBiqEGCQiuhoN?=
 =?us-ascii?Q?m6s79f8AZPbofSUksJvA36Cx5rgslq5d0E4QXNP4xyJ+e8nP4ygQE05bEfVy?=
 =?us-ascii?Q?RUVP0hbNt+gbt+Jsk2MHrsgRxKo8xF0iPU0Rx/Lo/dcaM4xpcecwYaLfenEk?=
 =?us-ascii?Q?zIYu/eFA6SJOJrTs8JFd6VY5Zrmvspm8puDgp7SNrS8jED8K/MLwhYflYWSh?=
 =?us-ascii?Q?GgEzBfBrtg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d611c2b-6471-4199-27d6-08df5531fc66
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:48.7225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ajRMTuyMX6Q1iBpXywvqr0je8UumFOrh9DZGJfBBM6xFtPdYob8nSncSPNx/EtUEAquq4AcDiF/X+RRIEYOaqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB1047
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5701

The test failed on a host whose coreutils is one multicall binary: it
refuses to run as /dev/fd/<n>, the name the kernel gives a program
executed from a descriptor, since that no longer says which utility to
be.  Exec this program instead, in a mode that reports its arguments and
environment as env would.

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 test/test-exec.c  | 22 ++++++++++++++++++----
 test/test-exec.sh |  3 ++-
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/test/test-exec.c b/test/test-exec.c
index 82ceddf..0c930b7 100644
--- a/test/test-exec.c
+++ b/test/test-exec.c
@@ -8,6 +8,12 @@
  * execl() keeps the caller's environment; the others pass only the
  * VAR=3Dvalue arguments given, so pseudo has to add its own variables bac=
k
  * (or leave them out, if PSEUDO_UNLOAD is among them).
+ *
+ * fexecve() runs this program instead, in its "print" mode, which reports
+ * what env would.  Executing from a descriptor leaves the kernel naming
+ * the program /dev/fd/<n> in AT_EXECFN, and a coreutils built as one
+ * multicall binary refuses to run under a name that doesn't match the
+ * utility asked for.
  */
 #define _GNU_SOURCE
 #include <fcntl.h>
@@ -17,23 +23,31 @@
=20
 int main(int argc, char **argv) {
 	char *args[] =3D { "env", "A=3DA", "B=3DB", "C=3DC", NULL };
+	char *self_args[] =3D { "test-exec", "print", "A=3DA", "B=3DB", "C=3DC", =
NULL };
 	/* argv[2] onwards, followed by argv's terminating NULL */
 	char **envp =3D argc > 2 ? argv + 2 : argv + argc;
 	const char *fn =3D argc > 1 ? argv[1] : "execl";
 	int fd;
+	int i;
=20
-	if (!strcmp(fn, "execl")) {
+	if (!strcmp(fn, "print")) {
+		for (i =3D 2; i < argc; ++i)
+			puts(argv[i]);
+		for (char **e =3D environ; *e; ++e)
+			puts(*e);
+		return 0;
+	} else if (!strcmp(fn, "execl")) {
 		return execl("/usr/bin/env", "/usr/bin/env", "A=3DA", "B=3DB", "C=3DC", =
NULL);
 	} else if (!strcmp(fn, "execvpe")) {
 		/* searched for in the caller's PATH */
 		execvpe("env", args, envp);
 	} else if (!strcmp(fn, "fexecve")) {
-		fd =3D open("/usr/bin/env", O_RDONLY | O_CLOEXEC);
+		fd =3D open("/proc/self/exe", O_RDONLY | O_CLOEXEC);
 		if (fd =3D=3D -1) {
-			perror("/usr/bin/env");
+			perror("/proc/self/exe");
 			return 2;
 		}
-		fexecve(fd, args, envp);
+		fexecve(fd, self_args, envp);
 	} else if (!strcmp(fn, "execveat")) {
 		fd =3D open("/usr/bin", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
 		if (fd =3D=3D -1) {
diff --git a/test/test-exec.sh b/test/test-exec.sh
index 4308631..8d8bb5e 100755
--- a/test/test-exec.sh
+++ b/test/test-exec.sh
@@ -2,7 +2,8 @@
 #
 # SPDX-License-Identifier: LGPL-2.1-only
 #
-# Run env through each exec function pseudo wraps.  The arguments must
+# Run env through each exec function pseudo wraps, except fexecve, which
+# runs this test program instead (see test-exec.c).  The arguments must
 # get through, and for the functions given an explicit environment, an
 # empty one must get libpseudo back in LD_PRELOAD (as with env -i), and
 # one with PSEUDO_UNLOAD must not.

--=20
2.53.0

