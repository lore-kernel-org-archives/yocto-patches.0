Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12329.1796737707952970819
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jswwmjut;
 spf=pass (domain: est.tech, ip: 52.101.66.64, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rr8JGpIcF35vvwHDxEPRwOE99HRyi7wisjeilp4m8y+SRj29ocAPb3JwQ8tCu1J32uE+Mltij15Z3WyIgr5mVGYC43+PT36UyiqEO/Ve5J3or4ZxTjZIspKko1hJztGEKGMWtsT6qwLPgkBkAHV+MfTSEdu45QfDG7MDlBgxy+8OiaFcWaiFciGnaORyxEURZntzVniWaEyI/ItmHM/0fr8p7iI7O1x/y6qxee3FJ9HrR8Dk50PqE8lEg/jQENtaPytGPWIXKT1ibF/96PCl7kKwxvrOMVGtbIlfTfQ9+13KYtEweJQnOARr1xe2KtcZmVixMTvgpRgfGAGRoRKnUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ngasg6Z/8Dtu9ZwI9+nGPGhRuXhXIrpaJkNiGTh/GhQ=;
 b=amknoWqRgi1ngs11P9yBHkjW1KVtT7aW9HPR1mb7m+k1Krgbpz7skf3Nglba32cksYphAOT+KEIfRftWA0qvNtL2qdeK6F2lLEb2pON5q2SNfb1MSFzJAO20OIIAQ1D5Ou6RhA+zvnBvE65ms6RDPW35papBprdxkt0FH4l7ou3NOX4sXneAghEC49JM9sMDwttcg906h991MEvujoeTEFg9Q9WYgcn4tUxTsAzkdALwZjhLr5S25vCVfbDYhEI1mWo9xsb5mDl9g7ejIJlf5imEt89Fefik/9c8KWXLpxNRce05QaqwvC1i4FLA7YezpcMGjYxmI3oRUnLUVr/FdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ngasg6Z/8Dtu9ZwI9+nGPGhRuXhXIrpaJkNiGTh/GhQ=;
 b=jswwmjut0yGJ/LEHaUjRCwMWAn7RKds2LqOhA2iI73t0Eog78ADK2LH5lEYEajDSWhCgA3wsG3YcgRgo/QXSGWQgiOXEyQ1+f2Z7+n+dwUgYpvTl8xjuC2UsLRFYcb/UY/Kc9x42nl4YBMVAUpzi5dIFxul+PoN5G0Ku6QkZ+auYFwRWBluIWZ+C2eWPj8igIX9D1QOOXhXtnTF3Xrit6u1a9uuXWLIDclytd8icZ6Co4LhnYWDZJ5au1LYeceAJGtzYt5xPbt31QyVyYN1pjTslR8HjKbN4yWov3GWUHhol3SEzTGbHbhJPa4C4uTLrkIcCicZa84SfnVzI++2UDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by BESP189MB3342.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:24 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:24 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Subject: [pseudo PATCH RFC 0/7] pseudo: Fix tests on various env variations
Date: Tue, 08 Dec 2026 14:47:43 +0100
Message-ID: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQqDMBAFryLvu4GYaqBepZRi4tpusVGyRgri3
 Rv1c4ZhVghFJkFTrIi0sPAYMpSXAv7dhhcp7jLDaGNLoyv1TcPMTwqLurauvtXW6sp55H6K1PP
 veN0xCaVuxOP0ktyH/LyPsG1/LGlNn3UAAAA=
X-Change-ID: 20261204-multi_env-3ab5956604bc
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=2125;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=KqfzGtDr5mS2vbVyloK8kBo9FVgq0qjted7INi0pLbo=;
 b=kJ28B3xKPDI4vwyseFDjMI0ofDKTPZjL+u+2rbnTBCVM9a2wFHA4Wd0soz/os1j8PNrJUpEo7
 ZTQtgeBcGEYD/bmLUUI4tHJyDNOP47k4bv+ddejKTZiCT2w4h70qQtX
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DB8PR06CA0060.eurprd06.prod.outlook.com
 (2603:10a6:10:120::34) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|BESP189MB3342:EE_
X-MS-PublicTrafficType: Email
client-request-id: 989749ab-7ad5-46d1-bff7-c5e46b3cf5a9
request-id: 0df8d030-310d-411e-c3e5-08df5531edb6
X-MS-Office365-Filtering-Correlation-Id: 0df8d030-310d-411e-c3e5-08df5531edb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|6133799003|10067099003|261009223027099003|18002099003|3023799007|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|56012099006|11063799006|261102123227099003;
X-Microsoft-Antispam-Message-Info: SM5St337van3oISClJDTG91wu9eIEt7MUwcRJ74eolgC8HOC/yehKr2Y7PhwS+OcV8lOwJuBNRNJ5Oa1oJCmUlNhPt8Hq4xPHuDQPBnTlO7RUZsQMiWx1Vt4hQRzPLXnGeYInPqFaRNBv36EnFgTMEHamPuXn7BDCtVGzW9NHwvVJMevba+eRz/OH7qygaH41G526sMFgig7U0H8gwuT5tBYRZUDIeRaBIb2dOQxFtoNYdUaGAxJN3Ze2HjFqC91JR7bOCWOtq9NeXuquMPpNE3fXjM5TbnbhemxrNUSMLbzmzqwUedUZacB713fOYDQ/5qaN4e9b3dwlmRfyL1eTV2nfK5O6Q6MLAM2MZ/0aBcW2sXeuhtF1d7kbAA1M0QOzpo5DLtsnwnQhf8EhEL6/IP8ii+Vq9uZBwQrzf5n827dKFaUpOAMgGu557Xr5cqYeH9SqEt4MAlvEgOQwLJETEpRyJxnLx88qmuIAx4D4cfNpR32rD9SVKYd2BSqpaWfdUuHniAQrNNBFjWV+G+VGrvhIfmJtNki3BPAyePlOX7RYucCZwV1TnnVMuN1OR7CnfPAQ9+JTLHCcBNgIegF59yOKEnUaJfNZD+Sp0Fqofneg/MNLOTs98DJ2YZY6enPds0/fQ+5woLnlRw9+pudulUmomsavjzIT4USXGtmC2A=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(10067099003)(261009223027099003)(18002099003)(3023799007)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GMNeBtl0fBeIAvJ8pZRdfRzgRcilQl7LEq3U2FjlzYlzTBMbtyldRqqGOsOE?=
 =?us-ascii?Q?R3Yy4FAd8ylaUPImQWv/RkM06Ibtc4c67PivoIMiBCOZ3XG6zN4Csx85AJFj?=
 =?us-ascii?Q?QmtA1EWXyA9F4QfchcijZVf/0pTnpIzN3h5oc9ravSjXFTk9smXKce1Rzxo+?=
 =?us-ascii?Q?OT4nnsGrnAr4CSQctDZo4H8gaTdMp14EMiZ/6As99cOGL4kOOGpOA0p1m93w?=
 =?us-ascii?Q?PfmQezvMmhhrzK7uuMDLOIRjXouaImmXo7INReHrn0Hn0/hFv5YA3THIbpk1?=
 =?us-ascii?Q?zmcEGz3F+fKWzMk4Jzmx7tazk19I/v5ZftRqJPi0UqB0Iiooxd6C0gKoeJ9O?=
 =?us-ascii?Q?NxC/QVPHOQOzH9T3kLMnNmQmjJ0/fNuvunhE/mGl3wkNZ713SxizHDZr1FjU?=
 =?us-ascii?Q?A95/ZMQMsavh4pW6m5vxGGc3j8r+LSX3Cbv0GsSLk+DNAdKWvtADL2jiWgCr?=
 =?us-ascii?Q?d9uxWQUX70U40NjJQVUqG4YJzNNmbrSPcScAW3TaiSGrekLhiq219Z8xmDyj?=
 =?us-ascii?Q?L8aZPt9/JWEek+1SMy++W5C0SKLm1ABlLMUGq8BHpJw3SOHPwLkLxSnx9mKe?=
 =?us-ascii?Q?aTlvDTcT/6Dak3Fq8+yRc81sZJgANFX5DgTG5vPjrlgodmuc8q3SDMlEuLfb?=
 =?us-ascii?Q?yzv4ki7Gn4SvHJ4V9lvrsKG9A9inGNTVArW8c15Wew9W9xRvXWPdfZRP+Jg6?=
 =?us-ascii?Q?HbV28HOS0N3PfIU//yq4Ycax/IGdyn0VAT5zfB4mNaJjkkaOz9O3ol1+VaBT?=
 =?us-ascii?Q?rkOCP8SVUtzqPJLTvuTkNhsd9UTXpzDUJz4ZhyRJ1WMoxkG2EYCADsyJ9S98?=
 =?us-ascii?Q?L7ZYLaxGWC/1Yddk+WGbNqT2rBA3D1PVrp62LNOC20QAbZqA0ABaNatdjUHP?=
 =?us-ascii?Q?R2OBSWG6omZrug9/+UCCkLlH2K6VRedNRtz/JQtIwZmC9lp7CZ84WyQDUBLE?=
 =?us-ascii?Q?HK4Ad/izHJ5V8zcFFytuEcdawCZfhHTJoDp+OLkeCK9RaGDWVYzHBItTsbY0?=
 =?us-ascii?Q?8nooEnnhNh58yzIL69lnET49ttSuxTbUcGzyLvKpit+9QOlMu6Le3n4hUsnB?=
 =?us-ascii?Q?Gfs3IvzRj+pDpHwhyeXvFLVYVODBUtfHD7cmx2dpbHUsXzO9/h8i7P7Dmg3q?=
 =?us-ascii?Q?XJCNHBnc2K7/O3eUtzOFwjzQSyZstewSorwOObVcjufIf37j6guJdAQCUI/F?=
 =?us-ascii?Q?SP776WYC4zi8k1RbVdk7K7zaUxWPUFh6F+TKF+9qDxNEjKFf94jO8aQ5/PNo?=
 =?us-ascii?Q?WX+3/yZr0ec6hOAbfTf6121nqralZWDk3x+tl9evw6DdL8QmomhuVeG0UuPz?=
 =?us-ascii?Q?cvSFcKWo5NvkfR/K8mXdDBvPNWBIqBiRDRVBufA95aWMvleLZRQ+B4pv/ReZ?=
 =?us-ascii?Q?5EfQPYtX8sydpbihOXXSS1zAZsr3HgaEqe9vEmLZ+49naJdxGb1OrRqsDw6K?=
 =?us-ascii?Q?M1zAOiJAElgjO8AiHoX/yrVTuMITLtcC/raOq5OFJOifaLQbKDyiM4vgJJQG?=
 =?us-ascii?Q?pSZek2DjI65Qa1vkftycq1GjJMMv65lBpXZqJ+bbCfR1EoHwmU0ANb7kYCpz?=
 =?us-ascii?Q?SBHRxiVqNL5CDhwDdI3dgMtmv7xy/cmIl+9c7o+APK1wlQnPIAtD3a8wN5i5?=
 =?us-ascii?Q?ZQ2y9/tiSuRQ8WVfcwSTrH/kgfVyDQvjC8kHGcDMpjce7Q0TruDeNpotsNCJ?=
 =?us-ascii?Q?pWIr54hJCicAHsW3EiYHhI1PQdnpXR321gi0/F87cLa4GWwTKijDPm0ZCIUa?=
 =?us-ascii?Q?ucm/tWiLSg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0df8d030-310d-411e-c3e5-08df5531edb6
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:24.0774
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JMiQTlzcw4n+I00Agz671oHbs6zBVgRulOxpGs9x/OWz6qOmIYp6v1xifnMZJq22QrI18YurIulLUI1zr9Rhtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP189MB3342
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5695

pseudo needs to run in various environments, make sure testcases
are skipped in cases where they can't run.

Also, Fix a minor issue with close_range unshare on docker unpriv.
It might be even better to reject UNSHARE flag when seen, since it introduc=
es
another path towards thread safety issues. This fix
ensures consistent behaviour across envs, but introduces the thread
safety issue in Docker envs as well.

Document thread-safety issues with fd unshare.

Host failures are due to Rust coreutils, with nonatomic 'ln' on local machi=
ne.

'make test' in tested envs:
--
Host: 2 Fails
  test-parallel-ops: Failed.
  test-parallel-symlinks: Failed.
docker default unpriv: 0 Fails
docker+gVisor: 0 Fails

Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
David Nystr=C3=B6m (7):
      [RFC] ports/linux/guts: close_range: Unshare without the unshare() sy=
scall
      AGENTS.md: Add instructions on runtime environments for test scope
      test-open_tree: Skip when a sandbox refuses open_tree()
      test-open_tree-syscall: Skip when the syscall is unavailable
      test-seccomp: Compare the seccomp state across the call
      test-exec: Run the test itself through fexecve()
      pseudo.1: Document issues with unshared descriptor tables

 AGENTS.md                      |  2 ++
 ports/linux/guts/close_range.c |  2 +-
 ports/linux/portdefs.h         | 12 ++++-------
 ports/linux/pseudo_wrappers.c  | 11 ++++++++++
 pseudo.1                       | 20 ++++++++++++++++++
 test/test-exec.c               | 22 ++++++++++++++++----
 test/test-exec.sh              |  3 ++-
 test/test-open_tree-syscall.c  | 18 +++++++++++++++++
 test/test-open_tree-syscall.sh | 16 +++++++++++++--
 test/test-open_tree.c          | 13 +++++++++---
 test/test-open_tree.sh         |  3 ++-
 test/test-seccomp.c            | 46 ++++++++++++++++++++++++++++----------=
----
 12 files changed, 133 insertions(+), 35 deletions(-)
---
base-commit: 0aad512ab73cb51f1deaed0aa14f1c6638bdd1c1
change-id: 20261204-multi_env-3ab5956604bc

Best regards,
-- =20
David Nystr=C3=B6m <david.nystrom@est.tech>

