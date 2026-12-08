Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.65])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12339.1796737729693062122
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ThC+FiDW;
 spf=pass (domain: est.tech, ip: 40.107.130.65, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SVSo2jvqgsSyLUNsgrAEld0fWzTDR/aG3EShG40Si4UX2AF4BP7EeTbbBWk+oYu6BbnpnXzaX58yCmlmnhrrETRDSR/xgcEO84+xOJ2VeFACnaUpbq0UawK2nN0PUOqnBj+86Z2g/YJ1wSyZ66c3vH5BJPiuBr/fAnH9wymrgBGU011WoaxI3uuxSPYm2DiNN03HvMj9x8YakZu5VsEfpUcru58012BiXEXEbwh7XfPNhnwL8Lh1a5ewMbsCbbJvH8gGkcX7PnkiDp1D1b7nc0NnhienZ0ZTB3IVn12JyirihtGI971oCjHa7x8ZLcG7hP/BwTzBKEDhRbP3hh/zbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5+MSUC0+Hc38p1P6kuqYCgCbFCNKhXviryz9RR0c060=;
 b=k9nFRJtRWnwgTnKvAorC5oUpXCwFPketpReRV64neQH+3n4icdm3mY5dp4762lFCn+A+S2Ywap/tUH4X0RmheMPencN7K/Dn/dDoKytt8EoaohuVK+1mmcdYPqDL+suSLWpiLY/Fwmlv1N+ONp4xSZRB68SKSR1Zd0d50rh/M/6EblujMbXyjFo85VrmJ8g/U5QlTjv8Ts2HO+p08s0EJHjSrsIkzTC9tsA2KYmZHAwHHXGeaOtO/K6xrzfmAzEg4BpQy/26qM/Tl4Y2MBaSGV/B382195Z+eN6PaV/S/mU6o90N4hfzn+4uXGpVeBfKY8nbl7oGrk88zldu/Xzrdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+MSUC0+Hc38p1P6kuqYCgCbFCNKhXviryz9RR0c060=;
 b=ThC+FiDWQ6Mu9+xsqIrmrhhm5OBj34b1PbplzQp6rWT1Cc8WBwy0Uoer7NMlwxZ9DxSz8c56FOh6EhRSvB1f8I9X+aTvmZ4/5zxXaeDWAIbGt34sJ3Jlt248D84xkwq0RPmiboqyadsDns4+68YrD8XfV9GOF4T3U8lZ7kFR4Yfuhl6jpOc0wbfl5bhG740Gt7/jqBPx+Msr4iuiG6QbfZ74xuHrr9MZRsxa63ugdJ77Qlti9N2W44JaFiJlSqxaoUMRcg22jw2XnTjQc00TGhqzPyPCXFXh4RIBBrym1jRwJItT+WZOUyXgTh0KJMHCLTGunUTAa68XSzYW8DZiFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AS8P189MB1301.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:44 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:44 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:48 +0100
Subject: [pseudo PATCH 5/7] test-seccomp: Compare the seccomp state across
 the call
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-5-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=4110;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=djcIEmEpO33clHJnFwpnaH7P3xRbvAasw5tYNLJHKVw=;
 b=JGHjzmjyVMM4ntR8M2N7cJo4o1dmCj6PkqKJAd0dsGDwuckzIhBdCrYBWbPODMaflhvPoI64B
 /5b6hc7bdAbAo5mrp7iPw/dmF85ATDNdI5YjtXjiorwJWpSB7aVxCN+
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DUZP191CA0059.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::13) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AS8P189MB1301:EE_
X-MS-PublicTrafficType: Email
client-request-id: 085556b1-be0e-496b-b346-6f35e07c4203
request-id: 9e45a347-3040-4ac1-e0f0-08df5531f9da
X-MS-Office365-Filtering-Correlation-Id: 9e45a347-3040-4ac1-e0f0-08df5531f9da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261026140227099003|56012099006|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|10067099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 8jog79O0sUapvfcuGByTnLHf6YJrHoswcKPUhkX6Wp0t6hBcIuRSmyI7yl74PJePFbq8yGrTP1K7kUMZ79F3BSGsCAZAtd3JgzY1bw0QRD32ht7TAK/vnaDu+dEUKpM8wPdRHVu6Dz2ObAUX0ZjZN8BlmG4bj4qb5WWHm0Ngr6b58iHtccFEAvEdkObWE4iQ9w45yZ6ntSEtibQj+4ECM0bkK61+lo8kEWEYO0MwZqaRmQzEZLUVYYtwknYd1OOTt/pnjlC2Wx3mn+LhuXPuBV8Ejw1STyX6STWnKx46uDnUOSm1EbueNC1pxp0+SGrmWfJvn3RjIin25Gr5IcWVqJs4a4LykTcVcsxSPt+Cno9yaLp+XT4Mb4Q+x5+gTAZT678Br3ARdahasVZxkPKRUUz8rbc3DkFnpqCZBVw4cTwBnd7o9Cli75LKbV3sbpsFkfGbMeowdycaHQx80RgKXzYdC7v7uPWiQ7eNJrlOKpVWVre3vT5po7nlupNECqeMPrZJfhH/9xkWpHrn+ld+psKOXJ60Ypud6v+/EwqbRLpBjj4RqVPznaCJVvMG9w4QtE5XJVOt0bOZtYeS90JQLuk4wkMxJE/pIsssrI2/S4udjnpsTQQbHn/5js2Mu5HN1SjjxlUw6PASschI2S2ZGrObn+Ku5b5KlVrBLeSglaw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261026140227099003)(56012099006)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(10067099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rfSnDDwSAHdAuR86iRk91/wR896t13+jp+/9ESURJGIPDvwzecbfFTv4PqBK?=
 =?us-ascii?Q?nTJoOW3Ldk6ke94K/FXZfceLM2vjG9QNmYP85DVunU7Coe9agqfXNt9pwBGM?=
 =?us-ascii?Q?ifL16cM2JOx20ZZs+uGGDpU9nfSpUMSA4Pd21+n8nH7c2HEwHMvnIRrmUqvQ?=
 =?us-ascii?Q?+U2JYF/ne26Jv8aGYPlFQl1YB3EOZfhqfn4iJJIkhyo0RHz23FKxelfd+5nE?=
 =?us-ascii?Q?if82FdzzNMfrCP0/KlM/9An1m5HpRcWy3oNWQTwZeB0xAZv6V2/vfoPyIvy1?=
 =?us-ascii?Q?nXVLaSCCoDgiNi09PHlIR8F/OEGjzIlEH+rnZ0/f9BSuSmONeZefdjnB2YRD?=
 =?us-ascii?Q?0Nw12pIIttflEyyjElwPAtM/kbsr7dtGxwaszvRnfCrgCTIMUB8vVzPHzYN1?=
 =?us-ascii?Q?s4XQFHduCzsEgnq95tFGCriUhV2Y8Lsu43qs2+Pk5EDgyptvxaaz2WI4duAu?=
 =?us-ascii?Q?g6dMUBKOseXe5xxwoqnwxVxG1Mhf07tPsQQ0W6ow+Z2DLHEbQXStN9TZKWUT?=
 =?us-ascii?Q?ZmryyDmxUPrd2nNLnI7ACwKHZYyD9LfFMTEGs1t2O9UXUdVZjI5GI0qki1fa?=
 =?us-ascii?Q?dlOExvr7V4DZzB/uduBoxeSOGyPrBkEXoKWgMYt+bFepoYfPLbVt/c8NMKK2?=
 =?us-ascii?Q?v0ravqO3Cfy4hPWlzHBg6fnG4DMUj8/s+ow6RE8ZlfouWTlMlhv7DA8fjZh4?=
 =?us-ascii?Q?Hxurmxw5+8hD1Z5DLmxsFryjCevjgPelIXMdtF3VycroEEycBh5MgyQB1Jbj?=
 =?us-ascii?Q?SV2w9PLaigyC2WvhtYrqYBbrDSpPVOlyjDe1fGWtm5+lFt+iOEPe9b3X6g9a?=
 =?us-ascii?Q?GnWo8eCW8UmixoKSl2wZEAZPVLxosIWAn4kRKRLo9YRdwsnFAdimXMdq3XL0?=
 =?us-ascii?Q?lEWnhfIfa2Akj13bUhA2vErpqiPXlWaME+S8WUy/5GB4EElzv8V5kpjvJnQZ?=
 =?us-ascii?Q?kfsVIRRJsxsSyKD14UOCaYhR6aOv8BdOewpuBun09ZyI3HcgX+Nh2nGObqFW?=
 =?us-ascii?Q?NhoIEd1qGzKaAcrjDie2U6N3fBqLzVd17GOtLGjLQe4+2+bRxpf6EtwzEMlC?=
 =?us-ascii?Q?wFr3FJ2aIGbjffRMKcN807IOl3F23u+oSjTCEV89Wd2iXZH6CkeJUGxljXEt?=
 =?us-ascii?Q?vk6emwt/izjLOm5jNUJ0iW+EqBNQ0cU0gUW6aN6Idok+oYW39TCGGjVoiHtx?=
 =?us-ascii?Q?7qzfFEBFUFqB08YkC/Bjw+uwtuAmqtaPN1/GfYKJzdz/ezMBvj/xYCnbl5gm?=
 =?us-ascii?Q?l2Ni+H1QBehuhsrqDdEHgZJUjyj05HZ3eKLhj6vPCqRYFjcx9OhMaLqAhxsW?=
 =?us-ascii?Q?V7yE0AEDyYmof87sTI0I3VjD6uEXBHK6TxHSFYlJv6Gj2mLndtSVjBNoTzWw?=
 =?us-ascii?Q?o8t9Z5NRZIafZ3Qw+Wm18aQvghKhGb3wtxGHbs/se8QKBD/FWun73tsv6dJa?=
 =?us-ascii?Q?5iYvtKm/uR4CUh7QWh/4id6evDArFK+JacaivhZTlbIQCdJ6uj3cedEEu9gi?=
 =?us-ascii?Q?ChBw07b0VeMm+gEzSYlFFHe8KqwWjrM5v2DoIKvu/JDiD66Is9oSV0IT1M4z?=
 =?us-ascii?Q?ja60ie0w2vrQsnk9BZkuHbqGux+c0RWLWT6Z3ssQKZYPGiQOFI4/HQvgWNel?=
 =?us-ascii?Q?XiErPoXXA1KfVHwQl9TUNm+nWxM2hLIUiNQWVRU4dCvjOQr4eWHkenj1BMke?=
 =?us-ascii?Q?PndZWjqpxqgBGTQeSgMG2Vbt0qGUfxxdRDymSO6Vef1G1+H0oA19FoZydnqz?=
 =?us-ascii?Q?Cv8YyBskxA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e45a347-3040-4ac1-e0f0-08df5531f9da
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:44.4541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ljwWLOs9O6juN9PrN7xFtpDRV0qUdZ239ck24MNCgZO9DrHLDBO5pDzkHVCG/A06H3Xz8nglvD3TDHTS20kEjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1301
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5700

The test required Seccomp: 0 in /proc/self/status after pseudo swallowed
a seccomp request, and so failed in a default Docker container, where the
container's own filter puts the process in mode 2 before the test starts.
A process cannot leave seccomp, so the state pseudo must not change is
the one it found, not zero.

Compare Seccomp: and Seccomp_filters: before and after instead.  This
also sharpens the check where the old one was blind: a filter pseudo
really installed on top of an existing one leaves the mode at 2 and only
shows up in the filter count.  Verified by running the test without
pseudo, where the real prctl() and seccomp() calls are caught as
Seccomp_filters: 1 -> 2.

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 test/test-seccomp.c | 46 +++++++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/test/test-seccomp.c b/test/test-seccomp.c
index b600716..a2bc205 100644
--- a/test/test-seccomp.c
+++ b/test/test-seccomp.c
@@ -4,9 +4,12 @@
  * A seccomp sandbox restricts libpseudo along with the program, so pseudo
  * pretends to install one.  Check that every way of asking for one, by
  * prctl() and by the seccomp() system call, in strict and filter mode,
- * returns success without leaving the process under seccomp.  Strict mode
- * would kill the process at the next call other than read(), write() or
- * exit(), so each case runs in a child of its own.
+ * returns success without installing anything.  The process may already
+ * be under seccomp before the call -- a container typically has a filter
+ * of its own -- so what has to hold is that the call leaves the seccomp
+ * state as it found it.  Strict mode would kill the process at the next
+ * call other than read(), write() or exit(), so each case runs in a child
+ * of its own.
  */
 #define _GNU_SOURCE
=20
@@ -25,20 +28,30 @@
 /* matches test-openat2-syscall: the shell wrapper turns 77 into "skipped"=
 */
 #define SKIP 77
=20
-/* Seccomp: field of /proc/self/status, or -1 if there is none */
-static int seccomp_mode(void) {
+/* Seccomp: and Seccomp_filters: of /proc/self/status.  Either field is -1
+ * if the kernel does not report it; Seccomp_filters arrived in Linux 5.9.
+ */
+struct seccomp_state {
+	int mode;
+	int filters;
+};
+
+static struct seccomp_state seccomp_state(void) {
+	struct seccomp_state st =3D { -1, -1 };
 	char line[256];
-	int mode =3D -1;
 	FILE *f;
=20
 	f =3D fopen("/proc/self/status", "r");
 	if (!f)
-		return -1;
-	while (fgets(line, sizeof(line), f))
+		return st;
+	while (fgets(line, sizeof(line), f)) {
 		if (!strncmp(line, "Seccomp:", 8))
-			mode =3D atoi(line + 8);
+			st.mode =3D atoi(line + 8);
+		else if (!strncmp(line, "Seccomp_filters:", 16))
+			st.filters =3D atoi(line + 16);
+	}
 	fclose(f);
-	return mode;
+	return st;
 }
=20
 static struct sock_filter allow_all[] =3D {
@@ -73,22 +86,25 @@ static int check(const char *how) {
 		return 1;
 	}
 	if (pid =3D=3D 0) {
+		struct seccomp_state before, after;
 		long rc;
-		int mode;
=20
 		if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) =3D=3D -1) {
 			perror("prctl(PR_SET_NO_NEW_PRIVS)");
 			_exit(1);
 		}
+		before =3D seccomp_state();
 		rc =3D request(how);
 		if (rc !=3D 0) {
 			fprintf(stderr, "%s: returned %ld (%s)\n", how, rc,
 				rc =3D=3D -1 ? strerror(errno) : "?");
 			_exit(1);
 		}
-		mode =3D seccomp_mode();
-		if (mode !=3D 0) {
-			fprintf(stderr, "%s: Seccomp: %d after the call\n", how, mode);
+		after =3D seccomp_state();
+		if (after.mode !=3D before.mode || after.filters !=3D before.filters) {
+			fprintf(stderr, "%s: Seccomp: %d -> %d, Seccomp_filters: %d -> %d\n",
+				how, before.mode, after.mode,
+				before.filters, after.filters);
 			_exit(1);
 		}
 		_exit(0);
@@ -111,7 +127,7 @@ int main(void) {
 	size_t i;
 	int failed =3D 0;
=20
-	if (seccomp_mode() =3D=3D -1) {
+	if (seccomp_state().mode =3D=3D -1) {
 		fprintf(stderr, "no Seccomp: in /proc/self/status\n");
 		return SKIP;
 	}

--=20
2.53.0

