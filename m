Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.58])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12330.1796737711099749683
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=CMzNXT3p;
 spf=pass (domain: est.tech, ip: 52.101.65.58, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wzy0DWoXh8uwmMGf0kvIXNgIE/b5TDEFiStWlsFMuac9AMAapUIoUnWGCtKWgjcQ9YpFs5ZKQzn6tvhpNaBulCFvOLAZlhf8BoUii2NthbzTSpgZ1Zsevzg5ny3VwuZCIUSd6/h9o2XuibDTusXrOM/hcWlHORQib6BTTt77ol1PHPud+gvsgJSroYKob4hGatvpf7+Ek4UCxTNe1UPN0qZbOoHyXMxVb0WIOKZtA3+mb+oInkoTg6tWOOaxWG5IUyJ/5IfhATFbUaTLyP2L/TFXMrpG78aT/Dn8qVIONx+gAGplBlK7Gojpr3F7Uiyv6p38q5RzpVq3bPkivD1hVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iAm2T9B3u9BkdFYvHNAqlPEJLYbI4z3tg+f8DuJyV6w=;
 b=bHBv47dLu3NFwyTa6zEhkSu8wNYFycYVSaHoAMXvbpcyMWvMfdniRQg9NdespRWcJXZUfw+CHesCZrhvnj9bm7BWu6hZW9lwY/TBfcI2EDC9odTpWHiJnr4n2lerW/t/8xKUC2IaSmQp4Hkc7JF8pJNlepWIhXgfHLkyvOvTaGZepd2d5MkgJW2/aoHVMaSQJz0hLF9vdmp1okUBD1/jsl1nvgDfUkiq0hzCbZ5iTUaS0B2R6FHFwd9ES5WBf1/fcnqMNaXvwf4Y3Wsjjg7PwCMwkZxLkKujsmxG0x4IjRSsZkbSyGKuFt/9rEzRRhan+UxfT2S/ohmBV1sOZ0O8cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iAm2T9B3u9BkdFYvHNAqlPEJLYbI4z3tg+f8DuJyV6w=;
 b=CMzNXT3ptoELAwaWL/zUId7SxJR9frtU8POcgpEZtYVr63nGedr7OJqezMSh88iyZGG8g2yAPB80+emIO5ff+yuGNI2hqdgVKfGgsaSIkNkSUOEW+l438eyqEDhdEIBOVGyJrKaNpd1QAravAwg+ikdsilM3bzEIDweSV+W7RkoDVk2Us6zSxF23AWtGl7ZL1BqyQPuOKeS3fVlx8iu/vhIi7ZE3CIAlCsQf/sBGPaRrIqUX2/zIb4w2uZ2HC4T4AQE5jPgAhWYr3jsTV5eBm/aHxbMqacgzyU73VmMi6GUKYKYd3RodclfQ6p+aJMtIJKOzUiT5PsrK6LaOVj463g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM8P189MB1300.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:27 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:27 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:44 +0100
Subject: [pseudo PATCH RFC 1/7] ports/linux/guts: close_range: Unshare
 without the unshare() syscall
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-1-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=3679;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=pVyzoCRSjWxRHDDAQQ61cd+O5Hf0ZqBTyq59rb2IbzM=;
 b=/rFa313tcgrVcn51v6Ee6a5DPFexNgGOpSPiEaLPgKZWh8l2T7xPPtog1CxltynoVBkbMhrY+
 G0SfoMw9K9oClZn8m1vqjJqacPsLsiOsswpiL/XSoySpKZIj7MfOlp0
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P302CA0043.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:317::16) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM8P189MB1300:EE_
X-MS-PublicTrafficType: Email
client-request-id: 253badca-78f5-4b00-b7fc-1e9122591a22
request-id: 19c92ea3-ce68-4968-09e6-08df5531efee
X-MS-Office365-Filtering-Correlation-Id: 19c92ea3-ce68-4968-09e6-08df5531efee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|5023799004|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022075727099003|261022113327099003|261026130827099003|261026121527099003|261026135527099003|261028144727099003|261026140227099003|261021133027099003|261021135927099003|261021121427099003|261102123227099003|261022115727099003|261021123027099003|261021130227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 7t/MnwqtfTyJ2fF2EXNzrueRRUT0V61B9nc5hnI4oo3AhiDFq/hfRq+fVxw4li/DCTxKwaNjnQ9+Mh/S1FKf2ZPUT5TGKRYwHaQWjW93DUk1Yc/AetR75/bvzC9y2B0/9QH+h74akAt0Gkl+4qNh7wbgZHWpCMbvjRk+m1uJD2qY8Xhu5HUkhQnuozqPbUD4x/liGDKskDdcxKjyTa0ey61zR88Ee7XcvfzHPfLzSnJlOXEnq8XxJupj/qIk5J1KyKgOQ0pXJzvKTTw8PocHJoI/jrqvT9TU9nLJg3UIVc95t7dgQ8rwm2gtVGNSHp+UKh2h5ViehbwrzinyF2PTAdL9jRjK+XgkOHDrJF/FaZTmZH6973ZhdAr+jL20DGo3YEXpa1NA22hvOx3OL57eUp7Ca228t1w1QWlWJjN+6er/VEHAmeMyggZlstGj1mkFBcFjNVPuqwtPOeiHLFGL+ggktsxzSv/4+krw5xWSO4+2msvXUIZMLr3zbnXwltFUiUxVdjAErDsOB0xzqNFPwdPvX65tQmjwTJdhQn+MxRejXgtmKJtBvDdZvL6hSvEtFLaSHG6MLZ9PVYveJhEtJLoU35Mao0KBxHHTHZZ2PFpH4NMuWW+KzQ8dZmqQ/QwBSh9AjckRQlRXTRIT5jfArQ9cPvq3xZW2Jsscm++z8/U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(5023799004)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261022113327099003)(261026130827099003)(261026121527099003)(261026135527099003)(261028144727099003)(261026140227099003)(261021133027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022115727099003)(261021123027099003)(261021130227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?v0wCvw+MG0zke2WD0xLeTyWhYR4aiAKFYRHp+bnk9TEhCWs9EfJcnsP7zS11?=
 =?us-ascii?Q?hX+qFLTKksm/yMGwRCfbspsZCbm4E9qJ26DHisWxU2YALCsm5Zs0wb+jzKsw?=
 =?us-ascii?Q?nK+X72zDC6J+L0RwIjTcPLdlXZ+Wxg6E84ELPg+lrNrJz7rzQAPdFsjk5oHQ?=
 =?us-ascii?Q?zab5/qUCIRfF4yT4QIMsYTpw6HvIUFY6djZRyuraLBrUhVml9m4sZABjZusv?=
 =?us-ascii?Q?RBVbjMAXgH9vHg3vu6VSIMqr9F6ahGPZhLrJF2J30xN5JvlfaQp5jH0IwQlO?=
 =?us-ascii?Q?YJ1B7/p47lAkJZ6FJ7Ui3H1STFQcuIpZZf7Tb2YwCLbjTefkotlRDA5pAvcg?=
 =?us-ascii?Q?Nq33OdgxJrDyiiR/MZpKGfHxDqbZTgheN7UamSXRwcThYekcOfTjQ/Vd8TNf?=
 =?us-ascii?Q?nX4pD6QtTNDhYo5a/hjLh1f4xkKDNjGu8Od2r1VGRrQhdV9hjoTw8KfYktjm?=
 =?us-ascii?Q?+EWuvGee9h9caX80RBmXlEAxYujMCtxT1FHFrMPzIJ+/V2o6x/Q6w4x0Iw/X?=
 =?us-ascii?Q?EWJGTcVdVyukRw0tf5F5Q7mQ6mVNxvhKY8ibu14xCd14MxJz9HxYLQC+uxr/?=
 =?us-ascii?Q?f0VsqOdphlaDmJOj07I2/rsMz3ZSgUyaM0kjGdhNpZ2+fmBaHVQlYFaybTdW?=
 =?us-ascii?Q?vglECKDtzowpEUEFtV71gtSQigkglNGjB/GMt7n0QQWyNtTjPcUsyOvkOjwF?=
 =?us-ascii?Q?BBL+eyHyyEeOet3iA7wfTkTt6F/woKSOlAtr/fPrHmCKHFBWZltbE1avSR/9?=
 =?us-ascii?Q?N83iWvl6XgraCgi41Ae605M03Tx7EHK3tFQYfD7cE3NhRGMadIf8fIm1z6fg?=
 =?us-ascii?Q?skCVFuwWZNlLPYPq2BIQUP1sUPcfzIFk870igzJQVp3oN4X6mODYnuOjHG3D?=
 =?us-ascii?Q?/PhENBP9i/Gc6foi0tI1drLctPTJYqisFoh+mHYXl28YyV7gVyP5J381cz8F?=
 =?us-ascii?Q?GRuoHCqOU53LquT55Qbw7M5N5ibRgZZ+6BRjv4nwpPb7QmSqnbwI/dxjUi9e?=
 =?us-ascii?Q?/y1/CUXsHBD9NhIfxqphT1ZiObxGul9EQAZWmlxOOS9/WX2hD+jmVyiRD8lH?=
 =?us-ascii?Q?MrPODfPkXvWPfwWbZJOZ7n2SxJFEmwWqrBmSNdJwVc3hkXpYBGoChkfUwCvz?=
 =?us-ascii?Q?HIIgAE/WGNa+VcJ8IWLJVE+MY4N+nQdc2NDK8FxXile/kaQT66CNbSYKakP9?=
 =?us-ascii?Q?w+Q+GVPy6cI2UbrqADkZLHLKAMfCv7g1qkiHPeDkqTVzWNEPkD7Y6+O2L2AC?=
 =?us-ascii?Q?eSPvAUIIvtFyn11cEROSkKByd3TKx19fp1cH/HGNGX6HbdMUmfrcaWtZFKbs?=
 =?us-ascii?Q?IpT8XOi0aHoJS73zNg29ttwIcbFN9geZe6maDiUYKqBE+OA4CGmBPf9moPBW?=
 =?us-ascii?Q?HDj741JGGYjj1gThKYl63jRfEpg5cXFGhtuFKybaTsIgMRm6x+Ot/NPXitKl?=
 =?us-ascii?Q?hu1P1NqasP7neaSWB1isD6htpzFewNRnsACXPsDstpbVB39q1AJfvkpdGx9H?=
 =?us-ascii?Q?q58BGygZVpUuHLbDoATlY4k1JnpeZxUYUCcsitbn6DiimGbYNJkmgNVb2RlD?=
 =?us-ascii?Q?ueXQxwkBcuwiwv9iq/CFe9ZCT3CgPCJVCQkC8x+T2tmsVeX4DVWL6nomiX5c?=
 =?us-ascii?Q?0mlIwMoNyz2XGTYDHXfyhjnIVMeqOSNtWOd4IbTyZx/jzDjJ/rnaqDvYZp6F?=
 =?us-ascii?Q?089A2tYYfZnqlNnU9A0XvXkNHSbcuBZrQfN/HdYO7e5Pameg9Nj4ipWyghby?=
 =?us-ascii?Q?xQdkbgP0GQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 19c92ea3-ce68-4968-09e6-08df5531efee
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:27.7979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SNSonEiUpdgA6BzAIXIHYPrmubPpLcjsCpiYnbmNtHgAPOKFTzjCv5nnrh8/CcEXnUsRWRunz3UUyuSg9CziWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1300
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5696

Before patch: close_range() with CLOSE_RANGE_UNSHARE returned -1/EPERM
in a default Docker container, because the emulation went through
unshare(CLONE_FILES), which the default seccomp profile refuses without
CAP_SYS_ADMIN, and 0 on the host.  EPERM is not an error close_range()
can otherwise return, so a caller could not recognise it and the
descriptors it asked to close stayed open.

After patch: 0 in both, descriptors closed.  The unshare comes from
close_range() itself, over a range above INT_MAX which can hold no
descriptor, so it unshares and closes nothing and needs no syscall the
caller has not already used.  That leaves the unshare() declaration and
CLONE_FILES in portdefs.h unused, so drop them.

test-close-range failed in a default Docker container and now passes,
with the rest of the suite unchanged.

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 ports/linux/guts/close_range.c |  2 +-
 ports/linux/portdefs.h         | 12 ++++--------
 ports/linux/pseudo_wrappers.c  | 11 +++++++++++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/ports/linux/guts/close_range.c b/ports/linux/guts/close_range.=
c
index 1964c70..d2336d7 100644
--- a/ports/linux/guts/close_range.c
+++ b/ports/linux/guts/close_range.c
@@ -26,7 +26,7 @@
 	 * would close it for everyone sharing the table, not just for us.
 	 */
 	if (flags & CLOSE_RANGE_UNSHARE) {
-		if (unshare(CLONE_FILES) =3D=3D -1)
+		if (pseudo_unshare_fds() =3D=3D -1)
 			return -1;
 		flags &=3D ~CLOSE_RANGE_UNSHARE;
 	}
diff --git a/ports/linux/portdefs.h b/ports/linux/portdefs.h
index e0addcf..9053518 100644
--- a/ports/linux/portdefs.h
+++ b/ports/linux/portdefs.h
@@ -35,10 +35,10 @@ GLIBC_COMPAT_SYMBOL(memcpy,2.0);
 #include <linux/seccomp.h>
 #include <sys/mount.h>
=20
-/* close_range()'s flags, and unshare(), are only declared by glibc under
- * _GNU_SOURCE, which pseudo does not build with. <linux/close_range.h> is
- * not an option either: it is absent on hosts with pre-5.9 kernel headers=
,
- * the same problem SYS_openat2 has below. Both values are kernel ABI.
+/* close_range()'s flags are only declared by glibc under _GNU_SOURCE, whi=
ch
+ * pseudo does not build with. <linux/close_range.h> is not an option eith=
er:
+ * it is absent on hosts with pre-5.9 kernel headers, the same problem
+ * SYS_openat2 has below. Both values are kernel ABI.
  */
 #ifndef CLOSE_RANGE_UNSHARE
 #define CLOSE_RANGE_UNSHARE (1U << 1)
@@ -46,10 +46,6 @@ GLIBC_COMPAT_SYMBOL(memcpy,2.0);
 #ifndef CLOSE_RANGE_CLOEXEC
 #define CLOSE_RANGE_CLOEXEC (1U << 2)
 #endif
-#ifndef CLONE_FILES
-#define CLONE_FILES 0x00000400
-#endif
-extern int unshare(int flags);
=20
 #ifndef _STAT_VER
 #if defined (__aarch64__) || defined (__riscv)
diff --git a/ports/linux/pseudo_wrappers.c b/ports/linux/pseudo_wrappers.c
index ebf73b3..c2027e3 100644
--- a/ports/linux/pseudo_wrappers.c
+++ b/ports/linux/pseudo_wrappers.c
@@ -77,6 +77,17 @@ int pseudo_capset(cap_user_header_t hdrp, const cap_user=
_data_t datap) {
 	return 0;
 }
=20
+/* Hand the caller a descriptor table of its own, for CLOSE_RANGE_UNSHARE.
+ *
+ * A range above INT_MAX can hold no descriptor, so this unshares and clos=
es
+ * nothing.  unshare() would do the same job in one call, but Docker's
+ * default seccomp profile refuses it with EPERM without CAP_SYS_ADMIN.
+ */
+static int
+pseudo_unshare_fds(void) {
+	return real_close_range((unsigned int) INT_MAX + 1, ~0U, CLOSE_RANGE_UNSH=
ARE);
+}
+
 /* open_by_handle_at() emulation.
  *
  * The kernel only decodes a file handle for a caller with

--=20
2.53.0

