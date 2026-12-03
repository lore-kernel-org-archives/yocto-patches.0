Received: from BN1PR04CU002.outbound.protection.outlook.com (BN1PR04CU002.outbound.protection.outlook.com [52.101.56.37])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11093.1796293202582741393
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 02:20:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wabtec.com header.s=selector1 header.b=hOajFJ3H;
 spf=pass (domain: wabtec.com, ip: 52.101.56.37, mailfrom: florian.leferenz@wabtec.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KRPazen0qn56JTVJ2vVrN5cdaOZ29lmCp6K36w8gdu9nA2dpbtz2FonuVeuOAo90v98J3HrPXDLHkbYXvayzv/PFJH9GuEaZL40oaj2CzbSrxH6nv+sDzYcccGtXqkiD+3x/r849i5P45joj/bUZ9BGI97kcgC1UBK0i0lmQDM+tF2WswIMQ70cmM5LpU/L1ZnvOCpUz4Pc8kT3cnOGd7IYxTJLYecCZTC8a0Irh7yAYc5n9yAFZRAjqPDNPXC7vI7qANPoipn9OAYrCNvYSt+zHBggxEK9GQg0RNxQwYQ7RHNsmfry5tm2Me5IPrID7XNSQEKjbpULm1NQhGbTAWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=asFZJDhOk7ktgunyYnToI289cbaV0KG0Kne8lWs8wqY=;
 b=O8Rycdg34WspLDIVbHKAhFdayLlH+va/+S1o51Q7YVIDLRKFL9C/an7WZsxYOzKqVvssgLWy5Vccj4IgNH8XlxPJJbKvt4Ph2fsHWp3Ps0D8622eUsaOeS6tcvKqiWIJLAcXjUXvTlO4LbjETrwOW8q4+5rZg5EWLs9BdHlE6UHujL93wj5sSwR8tsJ87GacFAWBr/WFEDNO2pGVKW/kKRjVPKK+Qw9NrDVxAgNt6kuj9zmu4mrq/qRvB9leAPAhjcZVif1DoJKNPy2S4HbTpwmEJUjsPU1Fes6LQOVc06k9YQZ7qX/vIyiNvKOVDm+L8ptn68zjHjDtHiiQ25vXeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wabtec.com; dmarc=pass action=none header.from=wabtec.com;
 dkim=pass header.d=wabtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wabtec.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=asFZJDhOk7ktgunyYnToI289cbaV0KG0Kne8lWs8wqY=;
 b=hOajFJ3HKjYH97Hf+EDQEeMA6wu+3UIv9DmXiY2SBLf1le/QLjzV1dqshtNqQsfn5hPEEwa79Jp5ZEGvGA72iKmKOVbtX9Ou0ph0ccVfwPfo7qbz2EhaOxJfmVk/3+5zfytb8RKg0np4EGtlcvUaWKllrmtQcww1kkkxSclGKwg9BsAgdutzXd4lnglYitDQXqa3gHuJamUmwhg3nyo9Zg0yVP9PT6uVe86f09gve2eggWXSHUX50GyXyBAl/JqfpP9OHaPy5GpKhh4H/gPVfyHzQ4xWF6/0qBWlwh9wAI4bdQF3w31lVRCFAbHpRIwoWwpTzDftMYNV3RVTgrG/Cg==
Received: from MN2PR07MB7245.namprd07.prod.outlook.com (2603:10b6:208:1d3::15)
 by LV8PR07MB9951.namprd07.prod.outlook.com (2603:10b6:408:1ed::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 10:19:56 +0000
Received: from MN2PR07MB7245.namprd07.prod.outlook.com
 ([fe80::636b:7b54:5bf4:e1ce]) by MN2PR07MB7245.namprd07.prod.outlook.com
 ([fe80::636b:7b54:5bf4:e1ce%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:19:56 +0000
From: "Leferenz, Florian" <florian.leferenz@wabtec.com>
To: Ross Burton <Ross.Burton@arm.com>, "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
Subject: AW: [yocto-patches] [PATCH wic] oe/path: don't follow symlinks in
 copyhardlinktree()'s hardlink test
Thread-Topic: [yocto-patches] [PATCH wic] oe/path: don't follow symlinks in
 copyhardlinktree()'s hardlink test
Thread-Index: AQHdgwDhDu1+wnUOqU+71gx3SsamsLdLEiAAgAAHKuw=
Date: Thu, 3 Dec 2026 10:19:55 +0000
Message-ID: <MN2PR07MB7245B3B05B076B022EB3BCEFE54B2@MN2PR07MB7245.namprd07.prod.outlook.com>
References: <20261203-fix-copyhardlinktree-dangling-symlink-v1-1-17e089e290a3@wabtec.com>
 <BC31ACCF-F9AC-4D58-AEFA-94125768F9B5@arm.com>
In-Reply-To: <BC31ACCF-F9AC-4D58-AEFA-94125768F9B5@arm.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d782e12-ddb7-454e-a284-595f49ae7012_Enabled=True;MSIP_Label_9d782e12-ddb7-454e-a284-595f49ae7012_SiteId=90f1aac4-c661-46a9-83fd-e021705adcc9;MSIP_Label_9d782e12-ddb7-454e-a284-595f49ae7012_SetDate=2026-12-03T10:19:55.547Z;MSIP_Label_9d782e12-ddb7-454e-a284-595f49ae7012_Name=3
 - Highly
 Confidential;MSIP_Label_9d782e12-ddb7-454e-a284-595f49ae7012_ContentBits=1;MSIP_Label_9d782e12-ddb7-454e-a284-595f49ae7012_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wabtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR07MB7245:EE_|LV8PR07MB9951:EE_
x-ms-office365-filtering-correlation-id: e48a752b-2357-4396-82ff-08df5126fa51
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|4022899009|366016|31052699007|39142699007|376014|1800799024|4143699003|6133799003|22082099003|18002099003|4133799003|13003099007|8096899003|55112099003|10067099003|11063799006|56012099006|261026140227099003|261026121527099003|261026130827099003|261013135915999006|261026135527099003|261028144727099003|261021135927099003|261022115727099003|261021130227099003|261009223027099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261021133027099003|261022075727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: SJH7Of70sniaK5CJ0vFDbKTCT3OtYnVHDV+3BAQxfLpAhflGXCPS+sXU/jaMaA+cjs171gw65rPlCFQQupBSwrHSnH6a7/oiAlwMTkTyja2qdngZetpkBji8p0t4PL+3OsjZ0HAh08KTtTri+M2KQ5XpneXNJU9VjKi4Dcz7MzC0FPW0q+8Yrv+KH1Ix2W66QB0weTijoHHz4S6iZSDPAOodbumDvMrV24gXZYrtNnaYDHb6jrBDJX0/fjH3tREcOSfMj0CUvtIuoHQ8+O0BDWGrD9rvJ+kE0VuyFBQ4Pv1hlHn9AC6FQn6bp/WAs2D/EdYWsdvmxNP/yjqHL2powYM+FvmEIZLQ66gOLs2GmQMoXKWeX9UFxj4LozRaaeZZABSlyJz8yqfSFKXcil6ZTY90I4ixZy8K+TInh0b1dmADmQ2MIYkspmfIoWh5zRKHaJ1XxWF4HVI8Ywq/Xhzi08yp0I5uIKf9mWXY/7iroqHj+YAQEZu1uNmc2LV0oCtVMVRu8sFKPLLLN48MUjl5ZKfVmjlkEe2ko6Pff9wUU1SeUaD1CagV6qA3e+OQqmnGr88CM0U8cVQfzSjfR44KuOD/owdGALJru1jmXmSTmfXCImts1uje7z2d2G6VKivCGjcNxW5eE2X3WCctQjIHiiIFml7ZCDWr9z8rGpmp+T0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR07MB7245.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(4022899009)(366016)(31052699007)(39142699007)(376014)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(4133799003)(13003099007)(8096899003)(55112099003)(10067099003)(11063799006)(56012099006)(261026140227099003)(261026121527099003)(261026130827099003)(261013135915999006)(261026135527099003)(261028144727099003)(261021135927099003)(261022115727099003)(261021130227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021133027099003)(261022075727099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?jlU+Q4VKQDqfkUsXOa3T8FVKEvRivxGRWotql0swZQBhMtLlJeiVm3vF?=
 =?Windows-1252?Q?5z/uDGi7uNtrBKYFdWmGSgNVRk5b5lOB+t026kTTSknu5LXEHDH2QVu5?=
 =?Windows-1252?Q?xlduLF+Go+bgzEv+ON3eH6cdjMkRQoGT9+IWGWyQNP4+S7b1aUYYdQHw?=
 =?Windows-1252?Q?yDNQI6zNeyWJVj4efwpwbgWdZXqqFcZjsRWu5DleSvGUewhg7zf7j1Nd?=
 =?Windows-1252?Q?LsDbyXS+qWzoaa54//9oTY11eOJk6op5wkK5DWjcJpfwrtqiUExKYxgj?=
 =?Windows-1252?Q?/0iFw8aXsJYIoGrphTApBuhwIS2O3KdNltyCcI2pH8X5tU3/R1RxEtfO?=
 =?Windows-1252?Q?dO9no0uHFg/YQLzNtQmQ+hDTWINv4TgxgpmeWQzrd159QpppzZfZ51aY?=
 =?Windows-1252?Q?257EkoaPCQIBTIHpJxB/V22EES6YpJYJ0CLYcP9lCoSKuh1FjAW3C88X?=
 =?Windows-1252?Q?DZbNRHyI08W1Xt7S11qcHz1gdqIgI4s9XjBl8oEwQoXvrQnEa6e3GqHw?=
 =?Windows-1252?Q?nkO/xengUjjeAxRTikzOxgu6UFVMEhIGC5Zrftgql4NBhQMPCPMT/ro1?=
 =?Windows-1252?Q?6n3aDi5p3hBKdd+DwaVcy5IF0xPvM6pclqdlI28biD9tIXC1zgAWI/z7?=
 =?Windows-1252?Q?lw+y/1rc61BunzUzaJTLnzb81cgo+SYaiJTS25W8ETsjRuAMnQz+SPVT?=
 =?Windows-1252?Q?HL7zZof8g0ks//b+3Cg2EfgzTybH9kMTZ87JrswIGs2gTAMjEXGcKMmT?=
 =?Windows-1252?Q?Pa6vlcemNZaY99F0Qb8j9QRnlvE3srkZJMroSjxpRJT1L2QmRakJwgp2?=
 =?Windows-1252?Q?J01bTvBdU3H0IgdkvvZvrwKODxX/FRsyOilaS4tffdz5vqi7CsPYpJBg?=
 =?Windows-1252?Q?9GUdhVMqkdeYby7jVhtXNcgT759HFscN/NBwFdyMCkF2z0EURI6Chalh?=
 =?Windows-1252?Q?4BKIu6NSM2Idfk/M68OlY31KYRRVdA/bD7kaZKHh4cptbMDyvXXThTPF?=
 =?Windows-1252?Q?wVR5Aawbe+DOuSHfbdsYkVHGe78esq/T/Yw713NpBovwciaE7Z49F32Z?=
 =?Windows-1252?Q?1W/NjUOLtzEg5mMELguQJMUMVGzm7qB6hIpE6It2vLdyK41BLeOPgTiq?=
 =?Windows-1252?Q?/XBbvlcFMeOu7xdxHwlqrPCmtqphMdFiEInNrVmRgKa8gKotJ8P6Gcuj?=
 =?Windows-1252?Q?LTg8B1UckskzyX4tylwP/A5xn9lQ7aUolEsHVyeGDTuoRAaBqb1I9oe9?=
 =?Windows-1252?Q?YmP8/kuxsFbhEs12TeiALWyS5T/TwSQcR6VD0TTVEAoJ6XDu5B9Ou5LY?=
 =?Windows-1252?Q?a8usVnTBD/N1cDO5jUXl2C3OM4DELwEIOo9oL0dk5xIJ59YHmJjv9VSj?=
 =?Windows-1252?Q?Kg6ZrZ28OQswsjpQjIUQTFFSNhRedMnH0CbRXdcOyb0swI8NORq0gF4E?=
 =?Windows-1252?Q?TXj4BN6M3R/EUjPOlyIniF9VyF71VxMdQG8to+zfVJ8Zwozqs/cbq4ie?=
 =?Windows-1252?Q?p19mE9DBR3em8xyZjmGfBK9N2xg4EW2sSTYU6237sQ556WDVtpdH2/S0?=
 =?Windows-1252?Q?AnXm84YV1yhsDiDrRbYr7vkWlceGlSAedH4IDsTNCKkmJRNZgg63EpA/?=
 =?Windows-1252?Q?w49SwQhbwpiARciSEPolZrpYnqyeMLTW+JEjMacy1dCe/VK9HT+zaIn3?=
 =?Windows-1252?Q?qoo5MWw16O4wL+qhYZSw7ylDyyfFdS/PSekGhpjW8HelAVNDVB3beTgn?=
 =?Windows-1252?Q?PsnRsd/wm8Br/718xoERIlYRyTR9T6X64QxqG858iHECLmTYtTn69QfD?=
 =?Windows-1252?Q?W9PoI/sbedwz+S8uSvmyYj7/pwQiDHPDpRWFCzAXxFISH29DpVh+RRyF?=
 =?Windows-1252?Q?GMtDS4skqXwu+UeYOk21s6iJeYzQ1b/5hxg=3D?=
Content-Type: multipart/alternative;
	boundary="_000_MN2PR07MB7245B3B05B076B022EB3BCEFE54B2MN2PR07MB7245namp_"
MIME-Version: 1.0
X-OriginatorOrg: wabtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR07MB7245.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e48a752b-2357-4396-82ff-08df5126fa51
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 10:19:56.0135
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 90f1aac4-c661-46a9-83fd-e021705adcc9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PlnflFbumYBn/sF9XUDQC1AuEq4d0w+Pf1n38PK8AKNlqtIPlz63/7z3O9XD+QjY3lRk4upt5aSjfNClP5PWukeknjz/kqarltWoP1GeMKA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR07MB9951
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 10:20:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5656

--_000_MN2PR07MB7245B3B05B076B022EB3BCEFE54B2MN2PR07MB7245namp_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

3 - Highly Confidential

Hi Ross,

Thanks for having a look. I've now also sent same patch to oe-core.

Regards,
Florian
________________________________
Von: Ross Burton <Ross.Burton@arm.com>
Gesendet: Donnerstag, 3. Dezember 2026 10:52
An: yocto-patches@lists.yoctoproject.org <yocto-patches@lists.yoctoproject.=
org>
Cc: Leferenz, Florian <florian.leferenz@wabtec.com>
Betreff: Re: [yocto-patches] [PATCH wic] oe/path: don't follow symlinks in =
copyhardlinktree()'s hardlink test

[Sie erhalten nicht h=E4ufig E-Mails von ross.burton@arm.com. Weitere Infor=
mationen, warum dies wichtig ist, finden Sie unter https://aka.ms/LearnAbou=
tSenderIdentification ]

Hi Florian,

Well that=92s a fun bug!  Could you also send the same patch to oe-core, as=
 wic=92s path.py is a copy of oe-core=92s meta/lib/oe/path.py.

Cheers,
Ross

> On 3 Dec 2026, at 08:32, Florian Leferenz via B4 Relay via yocto-patches =
<florian.leferenz=3Dwabtec.com@lists.yoctoproject.org> wrote:
>
> From: Florian Leferenz <florian.leferenz@wabtec.com>
>
> copyhardlinktree() decides between hardlinking and a full tar copy by
> hardlinking the first file os.walk() returns. os.link() follows symlinks
> by default, so when that entry is a symlink whose target does not exist
> on the build host (e.g. var/lock -> /run/lock in a target rootfs) the
> test fails with ENOENT and the whole tree is copied with tar instead.
> Which entry comes first depends on the directory order of the host
> filesystem, so the same rootfs is hardlinked on one build host and fully
> copied on another.
>
> Link the entry itself instead of its target and add a regression test.
>
> Signed-off-by: Florian Leferenz <florian.leferenz@wabtec.com>
> ---
> wic: fix copyhardlinktree() hardlink test with dangling symlinks
> ---
> src/wic/oe/path.py         |  2 +-
> tests/unit/test_oe_path.py | 29 +++++++++++++++++++++++++++--
> 2 files changed, 28 insertions(+), 3 deletions(-)
>
> diff --git a/src/wic/oe/path.py b/src/wic/oe/path.py
> index 95bb964..6d61a6c 100644
> --- a/src/wic/oe/path.py
> +++ b/src/wic/oe/path.py
> @@ -112,7 +112,7 @@ def copyhardlinktree(src, dst):
>
>     if testfile is not None:
>         try:
> -            os.link(testfile, os.path.join(dst, 'testfile'))
> +            os.link(testfile, os.path.join(dst, 'testfile'), follow_syml=
inks=3DFalse)
>             os.unlink(os.path.join(dst, 'testfile'))
>             canhard =3D True
>         except Exception as e:
> diff --git a/tests/unit/test_oe_path.py b/tests/unit/test_oe_path.py
> index 3abe1f0..181128b 100644
> --- a/tests/unit/test_oe_path.py
> +++ b/tests/unit/test_oe_path.py
> @@ -1,8 +1,9 @@
> """
> Unit tests for wic/oe/path.py, covering wic's own path logic: join,
> is_path_parent, symlink, make_relative_symlink, canonicalize, which_wild,
> -and realpath. Thin standard-library wrappers (relative -> os.path.relpat=
h,
> -find -> os.walk) are left to the standard library.
> +realpath and copyhardlinktree. Thin standard-library wrappers
> +(relative -> os.path.relpath, find -> os.walk) are left to the standard
> +library.
> """
> import errno
> import os
> @@ -23,6 +24,7 @@ from wic.oe.path import (
>     canonicalize,
>     which_wild,
>     realpath,
> +    copyhardlinktree,
> )
>
>
> @@ -376,3 +378,26 @@ class TestRealpath:
>
>         monkeypatch.setattr(os.path, "isdir", boom)
>         assert realpath(str(sub), str(tmp_path), use_physdir=3DFalse) =3D=
=3D str(sub)
> +
> +
> +class TestCopyhardlinktree:
> +    def test_hardlinks_files(self, tmp_path):
> +        src =3D tmp_path / "src"
> +        (src / "sub").mkdir(parents=3DTrue)
> +        (src / "sub" / "file").write_text("data")
> +        dst =3D tmp_path / "dst"
> +        copyhardlinktree(str(src), str(dst))
> +        assert os.path.samefile(src / "sub" / "file", dst / "sub" / "fil=
e")
> +
> +    def test_dangling_symlink_as_first_entry_still_hardlinks(self, tmp_p=
ath):
> +        # The hardlink test uses the first file os.walk() returns. A roo=
tfs
> +        # symlink such as var/lock -> /run/lock dangles on the build hos=
t and
> +        # must not make the test fail and force a full tar copy.
> +        src =3D tmp_path / "src"
> +        (src / "sub").mkdir(parents=3DTrue)
> +        os.symlink("/nonexistent/target", str(src / "dangling"))
> +        (src / "sub" / "file").write_text("data")
> +        dst =3D tmp_path / "dst"
> +        copyhardlinktree(str(src), str(dst))
> +        assert os.path.samefile(src / "sub" / "file", dst / "sub" / "fil=
e")
> +        assert os.readlink(dst / "dangling") =3D=3D "/nonexistent/target=
"
>
> ---
> base-commit: 610a61a25e5fad0b62abd19d60f0b0e210b1df34
> change-id: 20261203-fix-copyhardlinktree-dangling-symlink-81576ddd1b24
>
> Best regards,
> --
> Florian Leferenz <florian.leferenz@wabtec.com>
>
>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5654): https://nam04.safelinks.protection.outlook.com=
/?url=3Dhttps%3A%2F%2Flists.yoctoproject.org%2Fg%2Fyocto-patches%2Fmessage%=
2F5654&data=3D05%7C02%7Cflorian.leferenz%40wabtec.com%7C5f97164fde4648839e4=
308df51234da6%7C90f1aac4c66146a983fde021705adcc9%7C0%7C0%7C6393188842530951=
22%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAi=
OiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DUnM3c70fO=
Xh9o959Rvs7OhdIcEKplflB%2Bf2dDvJPPPw%3D&reserved=3D0<https://lists.yoctopro=
ject.org/g/yocto-patches/message/5654>
> Mute This Topic: https://nam04.safelinks.protection.outlook.com/?url=3Dht=
tps%3A%2F%2Flists.yoctoproject.org%2Fmt%2F122570680%2F6875888&data=3D05%7C0=
2%7Cflorian.leferenz%40wabtec.com%7C5f97164fde4648839e4308df51234da6%7C90f1=
aac4c66146a983fde021705adcc9%7C0%7C0%7C639318884253132726%7CUnknown%7CTWFpb=
GZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoi=
TWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DbFQhDDLaNEOur8%2FtLO%2B171dwx=
4TMujR9N4Kflb6k6l8%3D&reserved=3D0<https://lists.yoctoproject.org/mt/122570=
680/6875888>
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%=
3A%2F%2Flists.yoctoproject.org%2Fg%2Fyocto-patches%2Fleave%2F13162211%2F687=
5888%2F133974524%2Fxyzzy&data=3D05%7C02%7Cflorian.leferenz%40wabtec.com%7C5=
f97164fde4648839e4308df51234da6%7C90f1aac4c66146a983fde021705adcc9%7C0%7C0%=
7C639318884253154676%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOi=
IwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C=
&sdata=3DMn%2BaVRvuEfiJYpa%2F4%2B%2BBOhLqziz6OfDgMahb2rIaUlM%3D&reserved=3D=
0<https://lists.yoctoproject.org/g/yocto-patches/leave/13162211/6875888/133=
974524/xyzzy> [ross.burton@arm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.
This email and any attachments are only for use by the intended recipient(s=
) and may contain legally privileged, confidential, proprietary or otherwis=
e private information. Any unauthorized use, reproduction, dissemination, d=
istribution or other disclosure of the contents of this e-mail or its attac=
hments is strictly prohibited. If you have received this email in error, pl=
ease notify the sender immediately and delete the original. Neither this in=
formation block, the typed name of the sender, nor anything else in this me=
ssage is intended to constitute an electronic signature unless a specific s=
tatement to the contrary is included in this message.

--_000_MN2PR07MB7245B3B05B076B022EB3BCEFE54B2MN2PR07MB7245namp_
Content-Type: text/html; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DWindows-1=
252">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div>
<div style=3D"font-family: Calibri; text-align: right; color: rgb(255, 0, 0=
); margin-left: 5pt; font-size: 7pt;">
3 - Highly Confidential</div>
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hi Ross,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Thanks for having a look. I've now also sent same patch to oe-core.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Florian</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>Von:</b> Ross Burton &lt;Ross.B=
urton@arm.com&gt;<br>
<b>Gesendet:</b> Donnerstag, 3. Dezember 2026 10:52<br>
<b>An:</b> yocto-patches@lists.yoctoproject.org &lt;yocto-patches@lists.yoc=
toproject.org&gt;<br>
<b>Cc:</b> Leferenz, Florian &lt;florian.leferenz@wabtec.com&gt;<br>
<b>Betreff:</b> Re: [yocto-patches] [PATCH wic] oe/path: don't follow symli=
nks in copyhardlinktree()'s hardlink test</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">[Sie erhalten nicht h=E4ufig E-Mails von ross.burt=
on@arm.com. Weitere Informationen, warum dies wichtig ist, finden Sie unter
<a href=3D"https://aka.ms/LearnAboutSenderIdentification">https://aka.ms/Le=
arnAboutSenderIdentification</a> ]<br>
<br>
Hi Florian,<br>
<br>
Well that=92s a fun bug!&nbsp; Could you also send the same patch to oe-cor=
e, as wic=92s path.py is a copy of oe-core=92s meta/lib/oe/path.py.<br>
<br>
Cheers,<br>
Ross<br>
<br>
&gt; On 3 Dec 2026, at 08:32, Florian Leferenz via B4 Relay via yocto-patch=
es &lt;florian.leferenz=3Dwabtec.com@lists.yoctoproject.org&gt; wrote:<br>
&gt;<br>
&gt; From: Florian Leferenz &lt;florian.leferenz@wabtec.com&gt;<br>
&gt;<br>
&gt; copyhardlinktree() decides between hardlinking and a full tar copy by<=
br>
&gt; hardlinking the first file os.walk() returns. os.link() follows symlin=
ks<br>
&gt; by default, so when that entry is a symlink whose target does not exis=
t<br>
&gt; on the build host (e.g. var/lock -&gt; /run/lock in a target rootfs) t=
he<br>
&gt; test fails with ENOENT and the whole tree is copied with tar instead.<=
br>
&gt; Which entry comes first depends on the directory order of the host<br>
&gt; filesystem, so the same rootfs is hardlinked on one build host and ful=
ly<br>
&gt; copied on another.<br>
&gt;<br>
&gt; Link the entry itself instead of its target and add a regression test.=
<br>
&gt;<br>
&gt; Signed-off-by: Florian Leferenz &lt;florian.leferenz@wabtec.com&gt;<br=
>
&gt; ---<br>
&gt; wic: fix copyhardlinktree() hardlink test with dangling symlinks<br>
&gt; ---<br>
&gt; src/wic/oe/path.py&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&n=
bsp; 2 +-<br>
&gt; tests/unit/test_oe_path.py | 29 +++++++++++++++++++++++++++--<br>
&gt; 2 files changed, 28 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/src/wic/oe/path.py b/src/wic/oe/path.py<br>
&gt; index 95bb964..6d61a6c 100644<br>
&gt; --- a/src/wic/oe/path.py<br>
&gt; +++ b/src/wic/oe/path.py<br>
&gt; @@ -112,7 +112,7 @@ def copyhardlinktree(src, dst):<br>
&gt;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; if testfile is not None:<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; try:<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; os=
.link(testfile, os.path.join(dst, 'testfile'))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; os=
.link(testfile, os.path.join(dst, 'testfile'), follow_symlinks=3DFalse)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; os.unlink(os.path.join(dst, 'testfile'))<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; canhard =3D True<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; except Exception as e:=
<br>
&gt; diff --git a/tests/unit/test_oe_path.py b/tests/unit/test_oe_path.py<b=
r>
&gt; index 3abe1f0..181128b 100644<br>
&gt; --- a/tests/unit/test_oe_path.py<br>
&gt; +++ b/tests/unit/test_oe_path.py<br>
&gt; @@ -1,8 +1,9 @@<br>
&gt; &quot;&quot;&quot;<br>
&gt; Unit tests for wic/oe/path.py, covering wic's own path logic: join,<br=
>
&gt; is_path_parent, symlink, make_relative_symlink, canonicalize, which_wi=
ld,<br>
&gt; -and realpath. Thin standard-library wrappers (relative -&gt; os.path.=
relpath,<br>
&gt; -find -&gt; os.walk) are left to the standard library.<br>
&gt; +realpath and copyhardlinktree. Thin standard-library wrappers<br>
&gt; +(relative -&gt; os.path.relpath, find -&gt; os.walk) are left to the =
standard<br>
&gt; +library.<br>
&gt; &quot;&quot;&quot;<br>
&gt; import errno<br>
&gt; import os<br>
&gt; @@ -23,6 +24,7 @@ from wic.oe.path import (<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; canonicalize,<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; which_wild,<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; realpath,<br>
&gt; +&nbsp;&nbsp;&nbsp; copyhardlinktree,<br>
&gt; )<br>
&gt;<br>
&gt;<br>
&gt; @@ -376,3 +378,26 @@ class TestRealpath:<br>
&gt;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; monkeypatch.setattr(os=
.path, &quot;isdir&quot;, boom)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; assert realpath(str(su=
b), str(tmp_path), use_physdir=3DFalse) =3D=3D str(sub)<br>
&gt; +<br>
&gt; +<br>
&gt; +class TestCopyhardlinktree:<br>
&gt; +&nbsp;&nbsp;&nbsp; def test_hardlinks_files(self, tmp_path):<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; src =3D tmp_path / &quot;s=
rc&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (src / &quot;sub&quot;).mk=
dir(parents=3DTrue)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (src / &quot;sub&quot; / &=
quot;file&quot;).write_text(&quot;data&quot;)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; dst =3D tmp_path / &quot;d=
st&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; copyhardlinktree(str(src),=
 str(dst))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; assert os.path.samefile(sr=
c / &quot;sub&quot; / &quot;file&quot;, dst / &quot;sub&quot; / &quot;file&=
quot;)<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp; def test_dangling_symlink_as_first_entry_still_har=
dlinks(self, tmp_path):<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # The hardlink test uses t=
he first file os.walk() returns. A rootfs<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # symlink such as var/lock=
 -&gt; /run/lock dangles on the build host and<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # must not make the test f=
ail and force a full tar copy.<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; src =3D tmp_path / &quot;s=
rc&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (src / &quot;sub&quot;).mk=
dir(parents=3DTrue)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; os.symlink(&quot;/nonexist=
ent/target&quot;, str(src / &quot;dangling&quot;))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (src / &quot;sub&quot; / &=
quot;file&quot;).write_text(&quot;data&quot;)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; dst =3D tmp_path / &quot;d=
st&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; copyhardlinktree(str(src),=
 str(dst))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; assert os.path.samefile(sr=
c / &quot;sub&quot; / &quot;file&quot;, dst / &quot;sub&quot; / &quot;file&=
quot;)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; assert os.readlink(dst / &=
quot;dangling&quot;) =3D=3D &quot;/nonexistent/target&quot;<br>
&gt;<br>
&gt; ---<br>
&gt; base-commit: 610a61a25e5fad0b62abd19d60f0b0e210b1df34<br>
&gt; change-id: 20261203-fix-copyhardlinktree-dangling-symlink-81576ddd1b24=
<br>
&gt;<br>
&gt; Best regards,<br>
&gt; --<br>
&gt; Florian Leferenz &lt;florian.leferenz@wabtec.com&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
&gt; Links: You receive all messages sent to this group.<br>
&gt; View/Reply Online (#5654): <a href=3D"https://lists.yoctoproject.org/g=
/yocto-patches/message/5654">
https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Flists.y=
octoproject.org%2Fg%2Fyocto-patches%2Fmessage%2F5654&amp;data=3D05%7C02%7Cf=
lorian.leferenz%40wabtec.com%7C5f97164fde4648839e4308df51234da6%7C90f1aac4c=
66146a983fde021705adcc9%7C0%7C0%7C639318884253095122%7CUnknown%7CTWFpbGZsb3=
d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpb=
CIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DUnM3c70fOXh9o959Rvs7OhdIcEKplf=
lB%2Bf2dDvJPPPw%3D&amp;reserved=3D0</a><br>
&gt; Mute This Topic: <a href=3D"https://lists.yoctoproject.org/mt/12257068=
0/6875888">
https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Flists.y=
octoproject.org%2Fmt%2F122570680%2F6875888&amp;data=3D05%7C02%7Cflorian.lef=
erenz%40wabtec.com%7C5f97164fde4648839e4308df51234da6%7C90f1aac4c66146a983f=
de021705adcc9%7C0%7C0%7C639318884253132726%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0=
eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjo=
yfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DbFQhDDLaNEOur8%2FtLO%2B171dwx4TMujR9N4Kf=
lb6k6l8%3D&amp;reserved=3D0</a><br>
&gt; Group Owner: yocto-patches+owner@lists.yoctoproject.org<br>
&gt; Unsubscribe: <a href=3D"https://lists.yoctoproject.org/g/yocto-patches=
/leave/13162211/6875888/133974524/xyzzy">
https://nam04.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Flists.y=
octoproject.org%2Fg%2Fyocto-patches%2Fleave%2F13162211%2F6875888%2F13397452=
4%2Fxyzzy&amp;data=3D05%7C02%7Cflorian.leferenz%40wabtec.com%7C5f97164fde46=
48839e4308df51234da6%7C90f1aac4c66146a983fde021705adcc9%7C0%7C0%7C639318884=
253154676%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwM=
CIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=
=3DMn%2BaVRvuEfiJYpa%2F4%2B%2BBOhLqziz6OfDgMahb2rIaUlM%3D&amp;reserved=3D0<=
/a>
 [ross.burton@arm.com]<br>
&gt; -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
&gt;<br>
&gt;<br>
<br>
IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose,
 or store or copy the information in any medium. Thank you.<br>
</div>
</span></font></div>
<font size=3D"1"><i>This email and any attachments are only for use by the =
intended recipient(s) and may contain legally privileged, confidential, pro=
prietary or otherwise private information. Any unauthorized use, reproducti=
on, dissemination, distribution or
 other disclosure of the contents of this e-mail or its attachments is stri=
ctly prohibited. If you have received this email in error, please notify th=
e sender immediately and delete the original. Neither this information bloc=
k, the typed name of the sender,
 nor anything else in this message is intended to constitute an electronic =
signature unless a specific statement to the contrary is included in this m=
essage.
</i></font>
</body>
</html>

--_000_MN2PR07MB7245B3B05B076B022EB3BCEFE54B2MN2PR07MB7245namp_--
