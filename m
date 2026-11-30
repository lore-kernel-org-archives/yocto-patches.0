Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.2])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29615.1796033984316157868
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 02:19:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=K7N8/jgr;
 spf=pass (domain: est.tech, ip: 40.107.162.2, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SlDNhjv1f0Yg8/oiWRxIsOXAZIUNEf/4+2SmWnuFHfbKtCFSpBnTGjGaaQbU2RAWrdH1J8O2kEbseicKZ4OpE3SNwhEMxMiRP/DVDQNPWx1cRbJyXAKyIxDuraxch2xQUox6Fef5TQR/K79QtKVyw8xnSzlb2TIc5QMB7dYGRm6PzpPFg+EqyTMeaaky9BMF/AZGvXjXS6GkAnsJQyaAtVGt+bGHVoEjkZ0Ibkb3MglYJNcudrHertOs90X4rwEJ3YC/PuExMgYhkHedrKUoGzaJLZ/js4FpUHtwdVVo80A9+YqFRK3QLyL0XYp/bji7nPdbLRU+BtgLKhzFe26VCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pLVQtjgUcncx56CecbMC1/mRimwhpfi5mvB7bED7f2c=;
 b=UJzZL2DIrhzTsyd/WrmzX/1sx77rNR+rwaGJAsco/K/xaHiZ1o0klKyw0bmAQ+kvuVGaQCtdUA9pn3NlrFao03b//Aa5SFgBRA7DPToPb8etRoLxC01+Fns6Bk7Lf78sJFk7OoXrXZ5Va6AKEVqw0cth5Mh9sCdvNXVbtbAdI71ecUK1P4v+CPWPRYXVqpJXaomug+XrH+ESDxQtEVHoTUT3QubKLzJL2e25noqBxqUC6X4rFSs/2asNwgb0yCD0qlq3KRyepH69SkcO6gBl6xqA11iWiMnsHJz9nX5ZiWvtr3nA1Gs/3eiY+OL6bq9tJug6w4+wUyWxFD2y5H3wuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pLVQtjgUcncx56CecbMC1/mRimwhpfi5mvB7bED7f2c=;
 b=K7N8/jgrmyp4PHcruyoRuqK/EEiFlUBhXDevTZmrdvD/obbXBbQLE8320FQCfL9k5z5NiTueut/VITui4koVjjrnKDAboRu9mKFwIwat0bhKtp3fUD9zVqaXm0Y1Jjv4O43Eks4Zok8enfTimw4lZ+ohJTjW2JXKmMIfspk5hNce2c0LQJS6o8SNsTpg6DPoY1GhOX7inWDzDE+/VnjQ5KIaDz9HZPylJ8J6hY1V5fpIB60b6TyN2yMZdA/AkBjiu1C0XnWyULOOnO0nFDaHsCCGTfPrkjalvGfJyz/4QMcNvm/jFUSpKkZWOCV8ExGNaZ6DxI3wmzBhpk3oB2XuXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by GV2P189MB2984.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:269::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:19:33 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:19:33 +0000
From: =?UTF-8?q?David=20Nystr=C3=B6m?= <david.nystrom@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?UTF-8?q?David=20Nystr=C3=B6m?= <david.nystrom@est.tech>
Subject: [PATCH] test-glibc-symver: Add test for glibc version deps
Date: Mon, 30 Nov 2026 11:19:23 +0100
Message-ID: <20261130101923.906076-1-david.nystrom@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: OL1P279CA0005.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:12::10) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|GV2P189MB2984:EE_
X-MS-Office365-Filtering-Correlation-Id: f7f779f4-0dd0-4220-ea54-08df4ecb6dab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|6133799003|18002099003|10067099003|5023799004|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: uW36UE2btrdLeyq/FwBbeOQd6ugRjXwgbjF+gHXHQWCEE9n/BD47GDbPlzCplE7GUqBCdI/DvSH62p5t0Na4M/lZI/pCZ1kM7NiGnjiTRnK319tDd783pWDYN0o8B6x1UerUTZt6aZqkSjRKT0gyVGFQmWTpzpuMOxRu4vtXgC5LTbpn140t8ZvH1Q88ySoN65v7g8iUGW8mg1hJbDcI+QUCqFP5xRcBtY84J3/hYI0MvYYSLI7OefZZXKF6SbRhgXo1nC5rlcqqTbTNFWBPJPepVevvOg77NVPhIzApgIN5FF9Xuf2s93vRImBdo98qm6GwncQTr4MlVU59uc81Nr/0gnc0hX92bXmTA2YctO/Lq+Ztd10jKasyB1z1ki3yiNIpfXR3KK7g6CE2CndzRCwmf0d5StTtC7U2qVY3FgYsjD3GqUbfMLZPbjXKL805+rMIa8yolSQcJFiAz77L0mlZYp8kZDCys93kaInT3MeR53uS4E1bWovO/WNqMleVUwuKEzaSEIR1HuyrRH8w22Sl8hE41S+rQLvti+w5bo5hlsSk+lCnfMBtaUr9hEtI5aQaiqHxgODA8SC0ae8X7izRK4b9zrEUGEgnhFBn7HKCVbuX6Ymlrqdw8MXm46gPt/LPJqUyYcDlDVzHCkD2xS644qPaeTuk2TsM4mCbMzw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2P189MB691417.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(6133799003)(18002099003)(10067099003)(5023799004)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eK9iEPhyJPuHVxzldTQpQMxdQiqK6m0byxlSJlJOrNpR5FbfwrpTzRqyzhs8?=
 =?us-ascii?Q?p8bn5JAUCaOubuSOjvbn/AwArIyhoDUA6zDzudhbz0sDlq5XxIDw+u9pjSPZ?=
 =?us-ascii?Q?i5KdcjdwC38h09HilKZwNCFeVD5ahLKrmtiAgnNvz4NTzTGw2ha1iqGuLCY/?=
 =?us-ascii?Q?TLKAwJazvEqCrthvyyuxSuB88ManZqRogzFfx8n4zcfDyD78jBh1dLuZT4NX?=
 =?us-ascii?Q?EuG6JwaZ+gLNb2dsSzXIcD+QC97IQzZ3sOAx0Vzfd5keFS8KBJtQJH12WYyg?=
 =?us-ascii?Q?6/UmKpc/tRAEEZbgl+qWXGZdPt0GOiRoJo3/DdJ2GcDqcg0aJNmJczDmSv6A?=
 =?us-ascii?Q?o+dwsy8gsfJTzmiNUX63HziIr1U5GwpEhJvjZvu5uv6BqZSs1gyCb8OXCOcA?=
 =?us-ascii?Q?WBmcRk27ad8uDX18uKv/vtPdy/D8cQeKCzhs3LsvQkZpTZ8l3a68rYY9qJsO?=
 =?us-ascii?Q?htOoO2NIVWKg0Kb+imwbbx3D2u+By8tZMpqVCAfstMVYILrmV1K4z8GtZviA?=
 =?us-ascii?Q?Zh3hiLvKogKcCoGn+jzPWXJwPThPCUM7qZgaz6jZ37eaGFT6GC1UQtjW+mO0?=
 =?us-ascii?Q?wg6y5iWWiqa6RRQ+cspI/72HNL8PLC2HnzMIka+tYQwJOtCX3rrHtMvhgAhX?=
 =?us-ascii?Q?DRw/AQmzfMtwo+Lx9GeMcZZ89AQ937rW5+s3iv1EBzp1EosdyuAmUkKjS1mg?=
 =?us-ascii?Q?ERE/C+aJyWDPZIDOAMqaa+UehvOVO11gIn/6iWzhF7qaC2vQU8T9HoY0uCRN?=
 =?us-ascii?Q?nEzlZ46tOizpWXxrrBEnLGnirDga3xeIpAPJl3PztpqzmWg22/gWZkCqK63J?=
 =?us-ascii?Q?h+wJGrjFakITpLMo5c6RKNvP53za+/MWI9KNpKRuF/kPPmEB2Ro/8dWpIaEV?=
 =?us-ascii?Q?jIf+ajWRoiljfCETNhQ4jimSV2X8N76hvS0T72mjG29LQ5zKyQIhDfbxfHXL?=
 =?us-ascii?Q?sC9KtMhDfsT3VvdYF6PJI7k0eC0L4yXoHHC5Hewz9AlEQaAy90iHanAEnMRr?=
 =?us-ascii?Q?9ckiGHI+L8+V2V8J0d7Lqv7MySZIY+SXgeYrq9Jf2c7K37rhX7e9JmIzZHi0?=
 =?us-ascii?Q?m18rwXw2UNW9Igs6XU25ky7iV9SLePK4wWwru3NGzeROW1ZMdlMH1d/kF7ag?=
 =?us-ascii?Q?Uc02aXfuWaTtNl31UzV5coV9uq9P/qLwYjo/6IdtgTQpOHVC7yZS7Fnf2kg4?=
 =?us-ascii?Q?+OBm6Er51Oy+V6HK1Ejr1qYX5XoMprb4frQUYUnEk47E/CN5TYFgXPV9FruI?=
 =?us-ascii?Q?tHfVbwrXgYDTu3S8RxgZNzz7OS1/W1eoGB6aWF32032FMN1HdNhEa2TF0tDU?=
 =?us-ascii?Q?Tn6j42YYOJIap1XnAFR2lwoRE16/+9qKR8dgFeTVUATmpkugpH+vxYrDp+SR?=
 =?us-ascii?Q?mydg8BzWar9SAKF//k1AmdRAdTLuwiRQfBvlfTnoYxpePraqy62GsxnjrX85?=
 =?us-ascii?Q?AyYz9LgPLRxTTSH60/H/Eo6mOdBcdiBUy2cQFQXwqY9EdBur/nSujA4bZ56u?=
 =?us-ascii?Q?wXEvo8pfd0qwVt6a3PW2ojtHWxuAjwSItJtWlr4RQ5mVCr1s7GPcsXoMIFsK?=
 =?us-ascii?Q?8evGWE4QxgbV35aodOxdLH62rJFJoirvZQDdWy7YwMDE8UHsRHQeYOvg3ind?=
 =?us-ascii?Q?Vwoey/iqtr07W0VsjpSQO43PXT9ZmyxxBz5MeVnwUGAKpoW7dWvrmnYQddQU?=
 =?us-ascii?Q?+9TmUYexFBlZqW6FJ/jYnJX7GDzRor1DZWBwIKN2d6AsTLovt9aeK23L9+Jo?=
 =?us-ascii?Q?0UTQvQKYOid/KjoayVQEK3XwEBplxeyjRDtOzXyurr0dJCW+Vcm8FVHZmwFc?=
X-MS-Exchange-AntiSpam-MessageData-1: Igo7ocxT/QyGIQ==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f7f779f4-0dd0-4220-ea54-08df4ecb6dab
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:19:33.6376
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ddbh3tpdX7GAM2I2csZ4z+6dMQT3VHtFmmtKoSXpsDC/5fDg7LmfCeHHAWRNVPQqsug1+ymjMUsPkcqPPDWo8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2984
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 10:19:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5630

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

