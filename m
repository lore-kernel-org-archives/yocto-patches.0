Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.3])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31797.1796044044728116442
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 05:07:25 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=MjYLUlef;
 spf=pass (domain: est.tech, ip: 52.101.70.3, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gtykdFcmDrMlkoApghmyrKu/nSzLQEae0Mcg6syypSRK/hmHUf81r+Q95YafsVEcZBGGwxa4Jd2Qln7Z+rrClg8dkbcnEe3VpTX4PJYiYhF08+2LBkVxssvfDyJxm7mbuBjNC92mYg+iMqh+CYyfU76vcpO8Nvb73jeLq32SNV8NhMel/0LbUfidIZOHYAFI6aaTMjlofxTtmXAalP/nckgoHK/HAlOGcwoZn1IuyhG5orKmnnffRXHlO7/WuTQ4D9GPgnF8+7QL4GhKIZvgaQNaCdbBZvOYU1NbiQvrt/ZYt8EZCSE4M+uqo1HwNU/StoCrfJE05BvjvcdwX7W2HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pLVQtjgUcncx56CecbMC1/mRimwhpfi5mvB7bED7f2c=;
 b=RBsBf9lTjx9S4dsIFh4wz51ll8XOrZgNc/U/p4Foqspu8/BwS30Z3BZM/jKR0VweB97f9Tzhlwqk/HjyTHqhDM5XQ+lVr8GzY2Ky6cvnwHqhXIOuP1tRY3DqT/eM9WKqtDn+p2I/KtE2XOAqh9mOYtPY34n2kxDPqqiAtOyBDe/cBpNaSVnUX/+kEb8sL+JwGY1iWM7+/QhCbozkZMKc5jkFKfFars8UVFdYPxgpIzwR2bMT96q5FrsxujaSNygqIFiqdzJ+3/7k9ndzTt7Ns9oJ+zvin+IDgh0gVcJzM1SGJUtr3EVTUEa1X84Uk7m5aUHAdA4EQJ6vhwLHn2LiGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pLVQtjgUcncx56CecbMC1/mRimwhpfi5mvB7bED7f2c=;
 b=MjYLUlef6Yl+ftiVsSXGXLg0SSYcMnmiEO0YhEfC5HRdGkoZEWnjRDiVc84jVVSEy6rtBGQeMinQ7pgq2b8gtnyXie5AAMCSNiRZJJFpX5j0pgT+Y7p5RwOkI6eN9aI09FiVn2VYzpP5ROb4N7LZLYoTD3oTQlEqgfOLuOKIYlErIOmlWZ2HDJEzgCs048xzDE0OOeFCpk3XsAOSuT7PMY1CRP8FEUJJ5JAt1tm3SmkX+8dIChSyAnih5LH7nt3fDqRR7uqrOUEYfLRftfTPXVaykhxwMf053mxqR4+4s/eYCRXYvp/EhsVrVUjsJl+hPdBOcket4pTPMFAT5yST6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM0P189MB0723.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:208:192::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:07:20 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:07:20 +0000
From: =?UTF-8?q?David=20Nystr=C3=B6m?= <david.nystrom@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?UTF-8?q?David=20Nystr=C3=B6m?= <david.nystrom@est.tech>
Subject: [pseudo][PATCH] test-glibc-symver: Add test for glibc version deps
Date: Mon, 30 Nov 2026 14:06:50 +0100
Message-ID: <20261130130650.942556-1-david.nystrom@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: GVX0EPF0009E2FE.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::3ee) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM0P189MB0723:EE_
X-MS-Office365-Filtering-Correlation-Id: 28eb3b77-0a30-4abd-b3bc-08df4ee2dde0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10070799003|10067099003|56012099006|5023799004|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: yjOVHtmBXaLWZdJ/2CMXtORkqN8UhSzVT2PWlHcM/42F1TSweiNP3kPJiWe2ou1Dfo6IgpF82TW/vrMKnCVDo3Ih6xw+7h1OPywJ4Qh2EioFIbogn5tuVTNszV8QcTpAmLVueFQd7dIIVMm0+f1vP1sYMc/vw+JotJyRcErVDyxCLoTsxBRJnYFyN33wN6hJ5C0igeCKw2/1KymFmJtlFAmNNQnbeXnhnWe1aaCqCgdXOvL6RMxfxT1gwTKdWj2/lCM7TWwZ9fTK7GWorPD8NrUVTXlUpvSDfYWeGoVUHrKCG8mADZdrzd8jObHrEWv4E9vkUc8eIiPPXuPQ/ySWDHRz933ncC+cy9TsL5ANLE8Xu4wZq3DxmX6Pm5FTuwvLLqprCw9kphGqAspIX+GAdy9ZXea+onTX6NctLiR3Jg4gG5sXcdYAkYthrQsvoCnYnaIlRAplYNM1ZLUQSvqM1Iag9qNlZnjp+z5nDF3RPeHq+HL51MrJvQDxPsHz/TYlzStLPKn1csmva151FZUR9Peh1zsC9d0rFr6h6LbGSteQfbpKTWFt8EurzJP5BbRA83OlVMbPQ5msGXkbQqBNIePig4cjc9iKF/uuBle9FlW6OhpDHIG7BSt5e5vN+cNXLctjcs+cLWxWkgcAB/0KTCsT6GcuYPea5h01FogDwmY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2P189MB691417.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10070799003)(10067099003)(56012099006)(5023799004)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?704PEIT9ZQLyj+6fNOXkWDUXjGfGQ3BQfuqvZ3p9b9h4ax1B3cWAJlRt1LYW?=
 =?us-ascii?Q?Hr9t75X7t9BfQDaz7NZdEF2dqBNikXHRMURft3lu2EN4rToOrsdmuvWbzyYF?=
 =?us-ascii?Q?+7NH381H8OA/A+Q3SsUIWUDWmr+rpTDVsOsP6OrPJNlhHgaVdr8jd8nzP6Bd?=
 =?us-ascii?Q?5tvZftq6sy+QZ5nN2qCPrqBUlebkvkgXIWoJwtyBwwhQPQEt9W7DVdrN8M5W?=
 =?us-ascii?Q?vj+bREvyuLCMfjY1GEKnUy9474OSA0NEntfrOL5Om/8HzDMmpJQROZLZ8bGu?=
 =?us-ascii?Q?IYuJno3kU9g9EZJUbGPPHUDxGpxhWl4VZdGkchuyso9HMUDk48OjqyOX/gpY?=
 =?us-ascii?Q?YmSvdNhETi7qc96sL/1qnFW7gtF0aclmGjTpSUetC1PUwUJLjj2tqsol3fcd?=
 =?us-ascii?Q?3Pt5lWdYg9c9KcQ1jHHycnc+y+iEbHhPKhTrbrM6uu+DRkCD8UrI+t3kSOHz?=
 =?us-ascii?Q?+yrqq506EexbV5uT+xwSxn6XjfqgbY56EOlSFCFE2jmLkGUX84YTvYtvDxg5?=
 =?us-ascii?Q?i++JzTcbpM2SEFmaB/rOZI3v9/7fxPPL0Kr1//JpDJzl4xG1J2mU2aovhdNJ?=
 =?us-ascii?Q?Z64s1/FbR94pZMlVdnoz17zkgLfLlDv7uhoZ0z6IGE52/LNdHNHlymmc9AcH?=
 =?us-ascii?Q?wuJv2bhT5aTn+8I0BeGXTxpgtRDJoWOdb9nlh/G7KLPYKWCwgTN5Fp4zramK?=
 =?us-ascii?Q?RD+c4WELlt10wyQa40k0KBI29517omG3uXgIuuvdeI3PJWFOGsN1tCRtdv2f?=
 =?us-ascii?Q?/9RyiAq8rSYrETC3fhF0Lr/qSqi/4PzGtG/+/0TOlM/NXfDAQpYs8eyiiNRH?=
 =?us-ascii?Q?nmSD0FRJ4FJj9Oq4Ko0oETAwACs28lg+S2tJKmKGoe/zGPMjPf0nCI4U1KZj?=
 =?us-ascii?Q?U+v94DisRUVsopTBNNLBiA2uwL5CJAGM6wFIEC4IWf+axqcmWSe0aDATXANE?=
 =?us-ascii?Q?5Ui0wwl1ZYhR8GpRJ7xF3DukmeeWAMsivYNIXbn8hP+WiTRiccQlwTjDAT87?=
 =?us-ascii?Q?4ZD9+9Tc4uyZnbdcM1WvFe03mGvDPjS8UPxfuwPZ9+d9Gh2fRc6VCq2u2yjX?=
 =?us-ascii?Q?bqn8vSSBXd6ENG+maoaRAwO0kFwQjHgAVyExo44UGh2s5JGmGp7wxcriDt7q?=
 =?us-ascii?Q?Pij91dAc00xHvdlnzCToFuUhn9v+abvJUETxDFRbJ7pOCU3BqaNP/3ocE0Fr?=
 =?us-ascii?Q?4bxCcpvsp+Bq9an5UjyC6qcOfRouerWQGbcZOVS7yCgKfYlxwv+2SnvCkzlA?=
 =?us-ascii?Q?TPdUrJXdPdjLASGihV/0bh4M3I4wkoD2BHQ4mOzKqfrisQolfQS1dlnk2+wf?=
 =?us-ascii?Q?BpS+MbMBUPvtWf3XJTGEzHo6cvLvmcxU+qSQ0y2pxsvDe+G63tmHp20piDRU?=
 =?us-ascii?Q?g+ruRzi/ef68jTViF9jI8X3lYFDeWx3hOJ1MtrGyeIpcKXmCapZKWoKgyD1o?=
 =?us-ascii?Q?bmYliTCII3RXw16wb2x9DK8pnzGrzG0AzF2cri+Jz3JpyBele9//xYixhpwm?=
 =?us-ascii?Q?lN4DoLchiXuMGA+b0EheeXz6hRsUkRIQ3z4i9LkIcEmQ8sU5RXo9rFcOV57l?=
 =?us-ascii?Q?h7rbxGNFrfe/wCpwwkiZyXuFZ6rQfcivmLRc5qhBsl+YxSs9YxhanVTguvxo?=
 =?us-ascii?Q?SgD0M++LXnlUK9yak70rEV8bkxQmDAtUxeno1sl544scEQlcB/1LPhcENShF?=
 =?us-ascii?Q?H99V1mS2masW6oazJstkPI76mlWavoGak/b8WpxyWHXBP9ZCLm5lez15kG1p?=
 =?us-ascii?Q?Ro0M25c50ojYiP56p5m/uw/QA00OnoTbYR+aDmpcFIi1Gk2uyORfkMXlS4SX?=
X-MS-Exchange-AntiSpam-MessageData-1: O+Qyxyb4q1swag==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 28eb3b77-0a30-4abd-b3bc-08df4ee2dde0
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:07:20.3001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A/7bFylvhUQ8n6qWkmhOceFAjr0BOPEyr1rNp5o6G2Ljg8WGj+0wt7NB1cz0S8x9sh939L5yUJxTckFQBumpFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P189MB0723
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 13:07:27 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5633

A symbol version the host's glibc doesn't have makes every process
libpseudo.so is preloaded into die, so it is worth noticing at build
time rather than on whichever host is oldest.  Fail on the __isoc23_*
redirects, and on anything future needing more than
PSEUDO_MAX_GLIBC_VERSION (2.34 today)

Checked against both revisions of the io_uring mode parsing: it fails
on strtol() and passes on pseudo_strtol_wrapper().

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 test/test-glibc-symver.sh | 68 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100755 test/test-glibc-symver.sh

diff --git a/test/test-glibc-symver.sh b/test/test-glibc-symver.sh
new file mode 100755
index 0000000..da3d4c3
--- /dev/null
+++ b/test/test-glibc-symver.sh
@@ -0,0 +1,68 @@
+#!/bin/bash
+#
+# SPDX-License-Identifier: LGPL-2.1-only
+#
+# libpseudo.so is preloaded into every process of a build, and a native bu=
ild
+# of pseudo is shared between hosts (Yocto ships one in sstate).  A symbol
+# version the running host's glibc doesn't have is not ignored like a miss=
ing
+# preload: it is a fatal relocation error for every process, which is the
+# bitbake fakeroot worker dying before it reads its first byte.
+#
+# glibc 2.38 and later headers turn strtol(), strtoll() and atoi() into
+# __isoc23_* calls when _GNU_SOURCE is defined, which pseudo defines
+# everywhere, so those have to be reached through the wrappers in strtol.c=
 and
+# pseudo_client_scanf.c.  This checks none of them, and nothing else newer
+# than PSEUDO_MAX_GLIBC_VERSION, has crept back in.
+#
+# A host whose own glibc is no newer than PSEUDO_MAX_GLIBC_VERSION cannot =
link
+# anything too new in the first place, so a pass there says nothing about =
the
+# source: pre-2.38 headers emit no __isoc23_* redirect at all, and the sam=
e
+# tree built on a newer host can still fail.
+
+: "${PSEUDO_PREFIX:=3D$PWD}"
+: "${PSEUDO_MAX_GLIBC_VERSION:=3D2.34}"
+
+if ! command -v nm >/dev/null 2>&1; then
+	echo "no nm to read symbol versions with" >&2
+	exit 255
+fi
+
+files=3D()
+for f in "$PSEUDO_PREFIX"/lib*/libpseudo.so \
+	 "$PSEUDO_PREFIX"/lib*/*/libpseudo.so \
+	 "$PSEUDO_PREFIX"/bin/pseudo "$PSEUDO_PREFIX"/bin/pseudodb; do
+	[ -f "$f" ] && files+=3D("$f")
+done
+
+if [ ${#files[@]} -eq 0 ]; then
+	echo "nothing built to check in $PSEUDO_PREFIX" >&2
+	exit 255
+fi
+
+newer_than_max() {
+	[ "$(printf '%s\n%s\n' "$1" "$PSEUDO_MAX_GLIBC_VERSION" | sort -V |
+	     tail -n 1)" !=3D "$PSEUDO_MAX_GLIBC_VERSION" ]
+}
+
+# nm -D -u lists the symbols an object needs from elsewhere with the versi=
on
+# each resolves against, "U strtol@GLIBC_2.2.5", so what is left of those
+# lines once sed drops the symbol is the set of versions needed.
+rc=3D0
+seen=3D
+for f in "${files[@]}"; do
+	for v in $(nm -D -u "$f" 2>/dev/null | sed -n 's/.*@GLIBC_//p' | sort -u =
-V); do
+		seen=3Dy
+		newer_than_max "$v" || continue
+
+		echo "$f needs GLIBC_$v, newer than the" >&2
+		echo "  GLIBC_$PSEUDO_MAX_GLIBC_VERSION pseudo has to run against" >&2
+		rc=3D1
+	done
+done
+
+# nm prints @GLIBC_ only from binutils 2.35(2020) on, and everything check=
ed here
+# needs something from glibc, so no versions at all means the check could =
not
+# be made rather than that it passed.
+[ -n "$seen" ] || { echo "nm reports no symbol versions" >&2; exit 255; }
+
+exit $rc
--=20
2.53.0

