Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3147.1796755962948306661
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 10:52:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=X11opycb;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: nirameka@qti.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I7PE01463862;
	Tue, 8 Dec 2026 18:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3Wy3O1P1CP4BJcHTVkMcLMDy
	ijXG/FjHJfVBY5UhJ8g=; b=X11opycbJtSlOeDYmztw7PrvLcU46N5pj9MUJ6Ee
	rqh2qJ3zZ6TAcJMtAeFBTGgoq8VyBXmzlgkt7VfsssjXtHyHHjf1sF2ov0TW7St0
	GIwzHu4/djUFJf1ZcfcVloh88qgQXKdRixOXzMp/D2EqBzF+Nm+cVOi6Fo6SqEag
	mADy4436hXrEaR+Gj1pZ9H3ZFN+qQrFz815TFsISdVwBWNKt/CCwq6BHW6ioQsUg
	ZkBZloMf4RKdOXkTltg7Sj22k8Pb1Elb47ZFl4fhg4m9Fa5/80wfIojF8IYQdvnY
	+hnRgXnpKm8yWkC/gPWtoYvaIZsPELaasA3kMbNrUMrnew==
Received: from bl2pr08cu001.outbound.protection.outlook.com (mail-bl2pr08cu00105.outbound.protection.outlook.com [40.93.4.13])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892jsq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:52:32 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c2ZYBBBieWuScZ1ew/HPfU6kf65OoK7yro3TUHvgatpg9CKGUbYvGgssbrGZATce7ebbMJtP4hqFyJa+hLSjlQbNdIl8KksJhcbpzo7RCriZy2Jcto+EE7BFFxoIig1nVrxWqi3bzQ9aXZL2X+fbMsasutbkzcRcCVUzvDIKleP62asvUnwW/TkdgMi9tYGjvkTWk3AiTjmCOBgnJpKW6R7t7u0Hm6+ZwzvqXhf+H2SLIbWO69PLmnJSVrD8QZK+ximiig8WPcaKRf87v/XDWZ5qOulBvkBy/87yNSV6/Ys2HaxTNHunUgFWOONEYEaPFye++bXcChXdqYzNm765rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Wy3O1P1CP4BJcHTVkMcLMDyijXG/FjHJfVBY5UhJ8g=;
 b=NVqXuGIyw+efymTGVQdmXI1Axk5xi+fJSaUGN8A/0LCdasb/bgt9UaGhoFSjirXemYk/L3cKqYoPuO2x4vLvZ39N49cwbi9TiMKu6rmdnRIL5Y4Yk6R+2TIPoCK4Qrl3a8c974FtCLAyGdafrVelTzjBQpbng+OO55aCGjfjaKOFXKMMNTuXxa6sZtLncA9BlDX6qj36ulUmhIGh5NaIDYgcItQ9S1t7ZpJYihbWB9mtAfpqCkjpwpmXrIsGE92bdXIAJHxIoW8iGr/mzK/HzioRJH1Dliy+FiluYfCsugYxEOx0YAnME14l8lMezUS9GfnK7OxsqHHUYPC/XG2wLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=qti.qualcomm.com; dmarc=pass action=none
 header.from=qti.qualcomm.com; dkim=pass header.d=qti.qualcomm.com; arc=none
Received: from CO1PR02MB8570.namprd02.prod.outlook.com (2603:10b6:303:15a::17)
 by DS0PR02MB9223.namprd02.prod.outlook.com (2603:10b6:8:11e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 18:52:27 +0000
Received: from CO1PR02MB8570.namprd02.prod.outlook.com
 ([fe80::4903:6f91:5b15:7d6b]) by CO1PR02MB8570.namprd02.prod.outlook.com
 ([fe80::4903:6f91:5b15:7d6b%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:52:27 +0000
From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
To: Chen Qi <chenqi_hycx@cetc.com.cn>,
        "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
Subject: Re: [yocto-patches] [meta-selinux] [wrynose] [PATCH] refpolicy:
 backport libvirt swtpm and namespace fixes
Thread-Topic: [yocto-patches] [meta-selinux] [wrynose] [PATCH] refpolicy:
 backport libvirt swtpm and namespace fixes
Thread-Index: AQHdhoOSm+jTlGY5mEiA7EuCwSfBHrdSUVAAgAErUEw=
Date: Tue, 8 Dec 2026 18:52:27 +0000
Message-ID: <CO1PR02MB8570970CE39876E274BADE2AC9562@CO1PR02MB8570.namprd02.prod.outlook.com>
References: <20261207194546.3301384-1-nirameka@qti.qualcomm.com>
 <9cd8c8aa-e94d-425a-aee5-1666ab5ef8db@cetc.com.cn>
In-Reply-To: <9cd8c8aa-e94d-425a-aee5-1666ab5ef8db@cetc.com.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=qti.qualcomm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR02MB8570:EE_|DS0PR02MB9223:EE_
x-ms-office365-filtering-correlation-id: 7c2daf4d-1139-4f2a-a680-08df555c679c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|11063799006|6133799003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|8096899003|13003099007|18002099003|22082099003|10067099003|261026121527099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261021135927099003|261022115727099003|38070700021;
x-microsoft-antispam-message-info: LNO/qvl0i3LEVPhRHW5RMOiCNIpsNkPnQh+GNAw1p/GV5ZO2JWOejT78Lle3iyxKqiQ3OsgnBgn3FldqkWX5OIp5mXD8gLcd9MvaZpZKo2GNAQMU34pzfcJ+/jT5Eafp/yIPonpjCn+lgvJTe/8NFuvXimEUNkfeDPGsb6+uix2acxvorOzPh+bbgKTCdCF4Ogjc/KW4BobRLhR5YoQsRsaHoDEys+B/1R0M/k6eNDsiIulKv6b5n1KY/Ll9mU3Xsu/DmhJjw/XBRU5wDABCw13LNITJgDCtwefgBmDnDigR2GZjHnoVS9G24/wS+ZCEwZ248/n2g5E3NQ+LDRLPygu/cNIU7531ktMWcBfmmTxpMZRvY4mPwJTnm+NuQ0e1HUGF+AT7mDX+VN9FF1Z8sQCMM105GFvT2EcnsbyfNpt3MxstKsMyA9M+g7381WDV3dq2n33h6DOnFkDBXZMOyS3CrJhFmniHW3jEtw+jh9Rm31i/tQTzvK1+gvPDIowkyJXC4sZmeTXTeBiP1/B5wMDSS/PfbvGpc5qFK5GWoSb4CGIHmMc7I3ZwfJBNkAV9J00FJzElJ4umwiuvcqndrm+Sv0xImZp9Zk6UhE5YZ/z3x8lh/THACEslZYwkNxLGZD++596kizTpCNrDzuHxSxiOtc+c82fyFDpBPQ2g050=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR02MB8570.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(11063799006)(6133799003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(8096899003)(13003099007)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021135927099003)(261022115727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?Ey33HPCrneDL26R1f6r1PyTrVlMXDtfAlQw2MiBQjSfUn3AhU++ey0CoPI?=
 =?iso-8859-1?Q?g1S3zHaIyFTXHC5By5fjidrAPiOd3Lx0ldybwMc8pdi7elxRbuGes51WWK?=
 =?iso-8859-1?Q?aMUf2j+xNyPdjW/whcRnN0jHpKHb86casKCnVPr1R3MyHRjXoMhT8hoetz?=
 =?iso-8859-1?Q?DAOXb67iU5iXXMn94cexCkRdszZTHSpDIn+GkRL4OgsGnAJQh4/CoPBh8c?=
 =?iso-8859-1?Q?ziFwXAP7193fbG4adqujOWlBu2K6yybO3p9dfrxhfSKqS+I52IigogFKCZ?=
 =?iso-8859-1?Q?q2aP1C1kjZH/cbBvYLUnjYDWhYcYwnlksbZc+QK1MtqS7shN8bpsLg7ScT?=
 =?iso-8859-1?Q?0a/VVwQYPqz22HO/LFwDlQgq/COoq3dYJvvYZkhmqOAXiI4OLj7r8kpJXo?=
 =?iso-8859-1?Q?x1tvD2s7Tz+yMhLjhRjSPxNSgiCN0QIF5BtbOLzTRadBgc9KsnNxAl7L1e?=
 =?iso-8859-1?Q?Pjl7Mcy8/7xwptOp4jeGHNnhtO5BXYRSATEwkwazHENGDah/Tbvvsvngiq?=
 =?iso-8859-1?Q?hNsi2IlscM4y1/U1FAcfnhvmXhKQeVzWEhoPIUFsQivHFwhPHz+TBRaSHz?=
 =?iso-8859-1?Q?or3lrqKkySe4CjjCbd4Eqjzuotvg9PR2vMRYKDbY1NdP6lT+IQVRiUCRrV?=
 =?iso-8859-1?Q?LwejRlQpJsOFQJ+fsuc6wGoQHbQWVvayS4nuZfht/ICxDuRpYt4tolEZWn?=
 =?iso-8859-1?Q?bZIVoQ67gbTa2hOcmTCUlOAod0jl0JpK4OV26Cpn9HokC4Egvb+twlsayF?=
 =?iso-8859-1?Q?9Ba7iN+tRJOzzHf+v+j1VrOMf0EodGNPkLkhcKt2hCdsWL2Kkr9dwCqyyk?=
 =?iso-8859-1?Q?DcP335+t5fp3CFu8NPnJkqcTJ0FpW0SqZuBUdVgRjc0ju5hpAMkzL5uAAb?=
 =?iso-8859-1?Q?7EyEQqOMjXyVP4TwoHwoJtAkP71rPIuG3NRGwO+vWw3P3DXtq3zcefAhv2?=
 =?iso-8859-1?Q?TOgWFSpwyh9OxmP+QvwqYzLHwG9qIbz2rmf32XDC6HA9R1MfplJyKlkYnm?=
 =?iso-8859-1?Q?OjFxR7NIKkyoOLWP3pi1xNbCvjzavDDrw+DUcz2LxE5L6yezuefjrZidg2?=
 =?iso-8859-1?Q?5HtmEFrCoYLeEOAoYFSzxpJDETbqtbvGKCDnMWtGp4QxIlWO0VnCdvyAug?=
 =?iso-8859-1?Q?lMz3kC99nNK19Bg9BTmHNt0KcH8hF8b8Q/Nhcb2g8fTSPmP21PfC1Nkg9a?=
 =?iso-8859-1?Q?ynrc9GXNrHOErNJA2wa1A1uBtRT9vdfiBm7AsuPKqLm7NC7tn1OsMRwAHU?=
 =?iso-8859-1?Q?rEn4nBdTX+klweKqe7qE/0FIKlkxuBoHhmVl/GNPuPcKnBEs/cXvxpWFGS?=
 =?iso-8859-1?Q?HjEJSjQDeCOoWn4UStn1+WFBMV8oWNO0ENPjKIAPZpvkMh0J29VM2g+lH7?=
 =?iso-8859-1?Q?khEAV2N31nm23xvz5RUTHbhojyqZvVcwclnpqgZlwEy6mdNW4w+Zy8gFbJ?=
 =?iso-8859-1?Q?sOBvpt4NXWndRJLoaSP8dt4zLmWRj0i96OHVGKkWz2O0jtyI/iM8uDR/VQ?=
 =?iso-8859-1?Q?KvfNyilFBdSkAZU4b2XXKTc7B0oCUXwAUtAbRlqLxmoDCajgqXNj4qmp/3?=
 =?iso-8859-1?Q?Dc+Xy3KoMZ9N0gM6zBkZ+2KpTCUI4AbfnGpCxDmp0FxntFhVUztj6HyHQX?=
 =?iso-8859-1?Q?riEFU7ph0INMue/00H9R8jxr51UtCwl7UySdKHuH9s5v1fIXhTZR05TvX0?=
 =?iso-8859-1?Q?X/cON+wT9eJcaYkPBjjK8Svn1ehk0cE51xzOhv0aoP99jXMnUKwLz496tm?=
 =?iso-8859-1?Q?e8ScdDlGEWSV7nAvY6FRJodGbyzx8207wteiuzp1xetOfDavzZsIIy/1TD?=
 =?iso-8859-1?Q?vhVsTUnueA=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_CO1PR02MB8570970CE39876E274BADE2AC9562CO1PR02MB8570namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SIsGWFCIUgAdjBGF1I8Poqha+B4jqoHG9qXEZe0aTYbDKCTbYaSjo4jAIeDVUJvlc1L254O+0PfQLnLkOFia90XGeRfgZxBKbgD4dtNRMfp3qYRR4IqPMJOXgd1fDB9Sx2DicAOJuyctZFzS+nYxWh/bvR89PCUWSrcFSNarhzdGQyRZfSmSbsQCOPnF/3fW6Tg7OT2QN6gSMZNuIfPS9uATXCRsCDrynhHnfR4uUBDFtI2N9x/fA/qa4Y3gkLfPl4DZ9oz7yfUAQ+viuZ73v+RzQagYEVqCWqCXFi0Y2W7o2K5VsgiXz/nmE8oWOy/RtfdirkLjEoeTeT4po/ae0A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: U3/MctUyFDL79KMbpqJM2mNzcHEXZVRb8CyjQTa8upKoMtqw02a/GkvEcREFIRBvmC2Xy+oz2Ii+VOOLMvZP9//qepl++KKyzQ5vXrgCuZNxRnjSjYtPAaLOSIr8Io9GzEcXITQIosJzyhFkxbQfYSnbWehAPgwN5NvySeSGIXNHPngekMlWnw9KmIQTY+bg9SjF29deoSwUMzUvGmPAtT3ZzB8yoAmFtPE6m2NmGQVbe7wmdMxwbyil3/fa/RQCzY0lzjHZuGtBywv8bYOFb5EcmVeqCb5S1HoFHRsSS8qqRYmd0RXU4scNjPvhNsPOJhKkx51dx9rh+8t3nkY2Vx2Agoot3bu1k7S4CzVqE6d9+kO5uvbz5XJxQOj7pl6isMLT67y0j0Br644ZieNIscPaUUcOxzhr7s4o6r60Pj1/PVhV0Co4+quJZiUg4rBInSgAiH+vUeu6Cuthauz8hrPhw7oP8+dgBLNmZI0ABAA2AQqw4mdhuv98xzmDISh/YH8P8eaLlQd1uGL9/jzef7RxmrDW+WSKN+dceEhEvAumJLuO9eQp8nWAY2FcjoZFqM7Of6fVzYy8DIT4nJn0y7E3cAT/lci+QuEEss8fx5li/KiQjBcKU+pJtx8u87SA
X-OriginatorOrg: qti.qualcomm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR02MB8570.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c2daf4d-1139-4f2a-a680-08df555c679c
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 18:52:27.2770
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 98e9ba89-e1a1-4e38-9007-8bdabc25de1d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: z7wen66FqqGf8WDeM55nX6oT1NyAc8i6DfEV3mJqbJx4iDb5fdtKkNTdu+FG20LWTs3nwidWxJHqeU7KU22gaw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR02MB9223
X-Proofpoint-GUID: YgZ5Y_WewpeYsJ9HicS46LpL19e8uWKa
X-Proofpoint-ORIG-GUID: YgZ5Y_WewpeYsJ9HicS46LpL19e8uWKa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2OCBTYWx0ZWRfX4FicDmwiEbHu
 p6x12OZDIFz+mWhmxx53d2FVig7wd1djVGAFMzaVwWPLt5OpiMRHd58jb4I7dkuLz4sDBfrMtUW
 lz+V2yTvLCMjyQ40nw4mHT7P5MjMndXXgy0oQQFG2r75rGN73ZpymSJcimM7KCVZFce8yj05NTd
 o9H0p/mP/pdhHH8LCaOcIriltnkdliuiYBbKaG29sAcUDiIH81uW+28PKDci+yUXB7GxXDazuzO
 KiosukdO28DG9LweSEZ00Pp+/daN7VLOH/Xd0jKsuRnNFECSlpATMWChk95BUnhU7I6vlBa0QWV
 JFz5qA7KZSXUUtXpIqiyryHOcQKZhZ9ObLadxlt4D7zNnNm9BUYQOD3dJWMcpyXhf3/hRMDkNef
 vt+ISbGGAorvZ/1ui/A2+BjeaxigrovnURLNMlQKCmoOQGe5U2nU0XYXIpJvn7ArpgQJgqVjXIZ
 KYTmCwjcno1KYqx72QQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b1851f0 cx=c_pps
 a=WHMxPjh99mgIbxfTu2n2Qg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=iGHA9ds3AAAA:8 a=NEAV23lmAAAA:8 a=l1Qx80aHAAAA:8 a=EUspDBNiAAAA:8
 a=zOhDi36pb_XnV4rIUq4A:9 a=wPNLvfGTeEIA:10 a=O8hF6Hzn-FEA:10
 a=TwHJu0dqdx4Wpp1w:21 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=WgdIQCTgsCNV9betECkp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2OCBTYWx0ZWRfX2Uq0idK+DeQt
 y/utKgrh8SPP3T9acl3O4syh3L/e9Yl7hQBA+YLioyqSbW/nvHBbzjxOkpehBy76mcQ38sJXLA0
 jvflO+AU8ndAXYWttp8fvG1XGisMLUo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080068
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 18:52:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5708

--_000_CO1PR02MB8570970CE39876E274BADE2AC9562CO1PR02MB8570namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Qi,
Thanks for the review. I've addressed this in v2 by moving the backported p=
atches to refpolicy_common.inc.
v2 submission:   https://lists.yoctoproject.org/g/yocto-patches/message/569=
3
Regards,
Niranjan Reddy Mekala


________________________________
From: Chen Qi <chenqi_hycx@cetc.com.cn>
Sent: Monday, December 7, 2026 4:58 PM
To: yocto-patches@lists.yoctoproject.org <yocto-patches@lists.yoctoproject.=
org>
Cc: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
Subject: Re: [yocto-patches] [meta-selinux] [wrynose] [PATCH] refpolicy: ba=
ckport libvirt swtpm and namespace fixes

WARNING: This email originated from outside of Qualcomm. Please be wary of =
any links or attachments, and do not enable macros.

Hi Niranjan,

The backported patches should be in refpolicy_common.inc as they apply
to all refpolicy variants.

Regards,
Qi

On 12/8/26 03:45, Niranjan Reddy Mekala via yocto-patches wrote:
> Backport upstream refpolicy changes required for libvirt-managed
> swtpm guest vTPMs on the wrynose branch.
>
> The swtpm change adds the file contexts and permissions needed for
> libvirt to manage and execute swtpm under guest virtualization
> domains.
>
> The namespace change allows virtd_t to detach the inherited /dev
> mount while setting up a QEMU private mount namespace.
>
> Both changes are already merged in upstream refpolicy and apply
> cleanly to the refpolicy revision used by wrynose.
>
> Apply the backports to refpolicy-targeted.
>
> Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> ---
>   .../refpolicy/refpolicy-targeted_git.bb       |   8 +-
>   ...ules-services-virt-add-swtpm-support.patch | 146 ++++++++++++++++++
>   ...ervices-virt-mount-namespace-cleanup.patch |  58 +++++++
>   3 files changed, 209 insertions(+), 3 deletions(-)
>   create mode 100644 recipes-security/refpolicy/refpolicy/0008-policy-mod=
ules-services-virt-add-swtpm-support.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0009-policy-mod=
ules-services-virt-mount-namespace-cleanup.patch
>
> diff --git a/recipes-security/refpolicy/refpolicy-targeted_git.bb b/recip=
es-security/refpolicy/refpolicy-targeted_git.bb
> index b4bec46..def8e2e 100644
> --- a/recipes-security/refpolicy/refpolicy-targeted_git.bb
> +++ b/recipes-security/refpolicy/refpolicy-targeted_git.bb
> @@ -12,6 +12,8 @@ POLICY_TYPE =3D "mcs"
>   include refpolicy_${PV}.inc
>
>   SRC_URI +=3D " \
> -        file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-de=
finition-to-unconfi.patch \
> -        file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel=
.patch \
> -        "
> +    file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-defini=
tion-to-unconfi.patch \
> +    file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel.pat=
ch \
> +    file://0008-policy-modules-services-virt-add-swtpm-support.patch \
> +    file://0009-policy-modules-services-virt-mount-namespace-cleanup.pat=
ch \
> +"
> diff --git a/recipes-security/refpolicy/refpolicy/0008-policy-modules-ser=
vices-virt-add-swtpm-support.patch b/recipes-security/refpolicy/refpolicy/0=
008-policy-modules-services-virt-add-swtpm-support.patch
> new file mode 100644
> index 0000000..ed7f43c
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-v=
irt-add-swtpm-support.patch
> @@ -0,0 +1,146 @@
> +From 911579187e2dfba17bbc4a5b9fff8cce16511ff6 Mon Sep 17 00:00:00 2001
> +From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +Date: Mon, 16 Nov 2026 14:45:01 -0800
> +Subject: [PATCH 1/2] virt: allow libvirt to run swtpm for guest vTPMs
> +
> +Libvirt uses swtpm to provide TPM functionality for guest VMs.
> +During vTPM provisioning and runtime, libvirt manages swtpm
> +log files, TPM state, and communication sockets, and launches
> +swtpm under the guest security context.
> +
> +The current virt policy lacks permissions required for these
> +operations, resulting in AVC denials when using swtpm-backed
> +guest vTPMs. In particular:
> +
> + - virtd_t only has append access to virt_log_t, while libvirt
> +   may open swtpm log files with O_WRONLY|O_CREAT
> + - libvirt relabels TPM state, log files, and sockets during
> +   VM lifecycle operations
> + - swtpm is executed using the guest label via setexeccon()
> + - guest domains need to connect to swtpm UNIX sockets
> + - swtpm log access may traverse a var_log_t symlink
> +   (e.g. /var/log -> volatile/log)
> + - qemu ramfb uses memfd-backed shared memory which requires
> +   mapping svirt_tmpfs_t files
> +
> +Add file contexts for swtpm, allow the required relabel
> +operations, permit guest socket connections, allow guest
> +domains to search generic log paths using the existing logging
> +interface, and enable execution of swtpm under guest
> +virtualization domains.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/c=
ommit/61ec9616974d6cdc7ca06991fb217eb0589890f9]
> +Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +(cherry picked from commit 61ec9616974d6cdc7ca06991fb217eb0589890f9)
> +---
> + policy/modules/services/virt.fc |  3 +++
> + policy/modules/services/virt.te | 18 ++++++++++++++----
> + 2 files changed, 17 insertions(+), 4 deletions(-)
> +
> +diff --git a/policy/modules/services/virt.fc b/policy/modules/services/v=
irt.fc
> +index a890ee24f..cded8d72e 100644
> +--- a/policy/modules/services/virt.fc
> ++++ b/policy/modules/services/virt.fc
> +@@ -35,6 +35,7 @@ HOME_DIR/VirtualMachines/isos(/.*)?        gen_context=
(system_u:object_r:virt_content_t
> + /usr/bin/fence_virtd        --      gen_context(system_u:object_r:virsh=
_exec_t,s0)
> + /usr/bin/libvirt-qmf        --      gen_context(system_u:object_r:virt_=
qmf_exec_t,s0)
> + /usr/bin/libvirtd   --      gen_context(system_u:object_r:virtd_exec_t,=
s0)
> ++/usr/bin/swtpm      --      gen_context(system_u:object_r:swtpm_exec_t,=
s0)
> + /usr/bin/virsh              --      gen_context(system_u:object_r:virsh=
_exec_t,s0)
> + /usr/bin/virtlockd  --      gen_context(system_u:object_r:virtlockd_exe=
c_t,s0)
> + /usr/bin/virtlogd   --      gen_context(system_u:object_r:virtlogd_exec=
_t,s0)
> +@@ -55,9 +56,11 @@ HOME_DIR/VirtualMachines/isos(/.*)?       gen_context=
(system_u:object_r:virt_content_t
> + /var/lib/libvirt/isos(/.*)? gen_context(system_u:object_r:virt_content_=
t,s0)
> + /var/lib/libvirt/qemu(/.*)? gen_context(system_u:object_r:svirt_runtime=
_t,s0-mls_systemhigh)
> + /var/lib/libvirt/lockd(/.*)?        gen_context(system_u:object_r:virtl=
ockd_var_lib_t,s0)
> ++/var/lib/swtpm-localca(/.*)?    gen_context(system_u:object_r:virt_var_=
lib_t,s0)
> +
> + /var/log/log(/.*)?  gen_context(system_u:object_r:virt_log_t,s0)
> + /var/log/libvirt(/.*)?      gen_context(system_u:object_r:virt_log_t,s0=
)
> ++/var/log/swtpm(/.*)?    gen_context(system_u:object_r:virt_log_t,s0)
> + /var/log/vdsm(/.*)? gen_context(system_u:object_r:virt_log_t,s0)
> +
> + /var/vdsm(/.*)?             gen_context(system_u:object_r:virt_runtime_=
t,s0)
> +diff --git a/policy/modules/services/virt.te b/policy/modules/services/v=
irt.te
> +index 0f6dc341e..e0eb28fd1 100644
> +--- a/policy/modules/services/virt.te
> ++++ b/policy/modules/services/virt.te
> +@@ -120,6 +120,9 @@ type svirt_runtime_t alias svirt_var_run_t;
> + files_runtime_file(svirt_runtime_t)
> + mls_trusted_object(svirt_runtime_t)
> +
> ++type swtpm_exec_t;
> ++domain_entry_file(virt_domain, swtpm_exec_t)
> ++
> + type virt_image_t; # customizable
> + virt_image(virt_image_t)
> + files_mountpoint(virt_image_t)
> +@@ -230,7 +233,7 @@ allow virt_domain self:netlink_kobject_uevent_socket=
 create_socket_perms;
> + allow virt_domain self:netlink_route_socket r_netlink_socket_perms;
> + allow virt_domain self:shm create_shm_perms;
> + allow virt_domain self:tcp_socket create_stream_socket_perms;
> +-allow virt_domain self:unix_stream_socket { accept listen };
> ++allow virt_domain self:unix_stream_socket { accept connectto listen };
> + allow virt_domain self:unix_dgram_socket sendto;
> +
> + allow virt_domain virtd_t:fd use;
> +@@ -257,8 +260,10 @@ stream_connect_pattern(virt_domain, virt_runtime_t,=
 virtlockd_run_t, virtlockd_t
> +
> + dontaudit virt_domain virt_tmpfs_type:file { read write };
> +
> +-append_files_pattern(virt_domain, virt_log_t, virt_log_t)
> ++# qemu ramfb uses memfd-backed shared memory requiring mmap
> ++allow virt_domain svirt_tmpfs_t:file map;
> +
> ++append_files_pattern(virt_domain, virt_log_t, virt_log_t)
> + append_files_pattern(virt_domain, virt_var_lib_t, virt_var_lib_t)
> +
> + kernel_read_system_state(virt_domain)
> +@@ -320,6 +325,7 @@ term_getattr_pty_fs(virt_domain)
> + term_use_generic_ptys(virt_domain)
> + term_use_ptmx(virt_domain)
> +
> ++logging_search_logs(virt_domain)
> + logging_send_syslog_msg(virt_domain)
> +
> + miscfiles_read_localization(virt_domain)
> +@@ -499,6 +505,7 @@ filetrans_pattern(virtd_t, virt_home_t, virt_content=
_t, dir, "isos")
> + allow virtd_t virtd_keytab_t:file read_file_perms;
> +
> + allow virtd_t svirt_runtime_t:file relabel_file_perms;
> ++allow virtd_t svirt_runtime_t:sock_file relabel_sock_file_perms;
> + allow virtd_t svirt_runtime_t:dir { mounton relabel_dir_perms };
> + manage_dirs_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)
> + manage_files_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)
> +@@ -558,15 +565,18 @@ manage_lnk_files_pattern(virtd_t, virt_lock_t, vir=
t_lock_t)
> + files_lock_filetrans(virtd_t, virt_lock_t, { dir file lnk_file })
> +
> + manage_dirs_pattern(virtd_t, virt_log_t, virt_log_t)
> +-append_files_pattern(virtd_t, virt_log_t, virt_log_t)
> ++write_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + create_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + read_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + setattr_files_pattern(virtd_t, virt_log_t, virt_log_t)
> ++relabel_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + logging_log_filetrans(virtd_t, virt_log_t, { file dir })
> +
> + manage_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> + manage_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> + manage_sock_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> ++relabel_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> ++relabel_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> + files_var_lib_filetrans(virtd_t, virt_var_lib_t, { file dir })
> +
> + manage_dirs_pattern(virtd_t, virt_runtime_t, virt_runtime_t)
> +@@ -583,7 +593,7 @@ stream_connect_pattern(virtd_t, { virt_image_type sv=
irt_runtime_t }, { virt_imag
> + stream_connect_pattern(virtd_t, virt_runtime_t, virtlockd_run_t, virtlo=
ckd_t)
> + stream_connect_pattern(virtd_t, virt_runtime_t, virtlogd_run_t, virtlog=
d_t)
> +
> +-can_exec(virtd_t, virt_tmp_t)
> ++can_exec(virtd_t, { swtpm_exec_t virt_tmp_t })
> +
> + kernel_read_system_state(virtd_t)
> + kernel_read_network_state(virtd_t)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0009-policy-modules-ser=
vices-virt-mount-namespace-cleanup.patch b/recipes-security/refpolicy/refpo=
licy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch
> new file mode 100644
> index 0000000..f27fa77
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-v=
irt-mount-namespace-cleanup.patch
> @@ -0,0 +1,58 @@
> +From f0a5bd3b3998cef71dfbed94af08f57c3928371e Mon Sep 17 00:00:00 2001
> +From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +Date: Wed, 18 Nov 2026 15:51:38 -0800
> +Subject: [PATCH 2/2] virt: allow libvirt to unmount /dev in QEMU namespa=
ces
> +
> +Libvirt creates a private mount namespace while setting up a
> +QEMU domain. The namespace initially contains the inherited
> +/dev mount tree.
> +
> +During namespace setup, qemuDomainUnshareNamespace() preserves
> +mounts below /dev and explicitly detaches the inherited /dev
> +mount with:
> +
> +  umount2("/dev", MNT_DETACH)
> +
> +SELinux denies this operation for virtd_t when /dev is labeled
> +device_t:
> +
> +  avc: denied { unmount } for comm=3D"rpc-libvirtd"
> +  scontext=3Dsystem_u:system_r:virtd_t:s0
> +  tcontext=3Dsystem_u:object_r:device_t:s0
> +  tclass=3Dfilesystem
> +
> +Allow virtd_t to unmount the device filesystem using the
> +existing dev_unmount_fs() interface.
> +
> +Validated on AArch64 with a Windows 11 IoT guest. The loaded
> +policy was verified to grant device_t filesystem unmount
> +access to virtd_t without granting tmpfs_t, hugetlbfs_t, or
> +devpts_t filesystem unmount access.
> +
> +VM start/destroy/start cycles completed successfully in both
> +permissive and enforcing modes. No additional filesystem
> +unmount AVCs were observed, and no stale mounts remained under
> +/run/libvirt/qemu.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/c=
ommit/4643998d0c60999be10dbc626aa780ba60d60c25]
> +Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +(cherry picked from commit 4643998d0c60999be10dbc626aa780ba60d60c25)
> +---
> + policy/modules/services/virt.te | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/policy/modules/services/virt.te b/policy/modules/services/v=
irt.te
> +index e0eb28fd1..e9dc0bf6c 100644
> +--- a/policy/modules/services/virt.te
> ++++ b/policy/modules/services/virt.te
> +@@ -640,6 +640,7 @@ dev_relabel_generic_usb_dev(virtd_t)
> + dev_relabel_all_dev_nodes(virtd_t)
> + dev_relabel_generic_symlinks(virtd_t)
> + dev_mounton(virtd_t)
> ++dev_unmount_fs(virtd_t)
> +
> + domain_use_interactive_fds(virtd_t)
> + domain_read_all_domains_state(virtd_t)
> +--
> +2.43.0
> +


--_000_CO1PR02MB8570970CE39876E274BADE2AC9562CO1PR02MB8570namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Hi Qi,</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Thanks for the review. I've addressed this in v2 by moving the backported p=
atches to refpolicy_common.inc.</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
v2 submission:&nbsp; &nbsp;<a href=3D"https://lists.yoctoproject.org/g/yoct=
o-patches/message/5693" id=3D"OWA119ce06c-2009-8436-96aa-d90fb60169e5" clas=
s=3D"OWAAutoLink">https://lists.yoctoproject.org/g/yocto-patches/message/56=
93</a></div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Regards, </div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Niranjan Reddy Mekala</div>
<div id=3D"appendonsend"></div>
<div><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Chen Qi &lt;chenqi_hycx@cetc.com.cn&gt;<br>
<b>Sent:</b> Monday, December 7, 2026 4:58 PM<br>
<b>To:</b> yocto-patches@lists.yoctoproject.org &lt;yocto-patches@lists.yoc=
toproject.org&gt;<br>
<b>Cc:</b> Niranjan Reddy Mekala &lt;nirameka@qti.qualcomm.com&gt;<br>
<b>Subject:</b> Re: [yocto-patches] [meta-selinux] [wrynose] [PATCH] refpol=
icy: backport libvirt swtpm and namespace fixes
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">WARNING: This email originated from outside=
 of Qualcomm. Please be wary of any links or attachments, and do not enable=
 macros.<br>
<br>
Hi Niranjan,<br>
<br>
The backported patches should be in refpolicy_common.inc as they apply<br>
to all refpolicy variants.<br>
<br>
Regards,<br>
Qi<br>
<br>
On 12/8/26 03:45, Niranjan Reddy Mekala via yocto-patches wrote:<br>
&gt; Backport upstream refpolicy changes required for libvirt-managed<br>
&gt; swtpm guest vTPMs on the wrynose branch.<br>
&gt;<br>
&gt; The swtpm change adds the file contexts and permissions needed for<br>
&gt; libvirt to manage and execute swtpm under guest virtualization<br>
&gt; domains.<br>
&gt;<br>
&gt; The namespace change allows virtd_t to detach the inherited /dev<br>
&gt; mount while setting up a QEMU private mount namespace.<br>
&gt;<br>
&gt; Both changes are already merged in upstream refpolicy and apply<br>
&gt; cleanly to the refpolicy revision used by wrynose.<br>
&gt;<br>
&gt; Apply the backports to refpolicy-targeted.<br>
&gt;<br>
&gt; Signed-off-by: Niranjan Reddy Mekala &lt;nirameka@qti.qualcomm.com&gt;=
<br>
&gt; ---<br>
&gt;&nbsp;&nbsp; .../refpolicy/refpolicy-targeted_git.bb&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 8 +-<br>
&gt;&nbsp;&nbsp; ...ules-services-virt-add-swtpm-support.patch | 146 ++++++=
++++++++++++<br>
&gt;&nbsp;&nbsp; ...ervices-virt-mount-namespace-cleanup.patch |&nbsp; 58 +=
++++++<br>
&gt;&nbsp;&nbsp; 3 files changed, 209 insertions(+), 3 deletions(-)<br>
&gt;&nbsp;&nbsp; create mode 100644 recipes-security/refpolicy/refpolicy/00=
08-policy-modules-services-virt-add-swtpm-support.patch<br>
&gt;&nbsp;&nbsp; create mode 100644 recipes-security/refpolicy/refpolicy/00=
09-policy-modules-services-virt-mount-namespace-cleanup.patch<br>
&gt;<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy-targeted_git.bb b/re=
cipes-security/refpolicy/refpolicy-targeted_git.bb<br>
&gt; index b4bec46..def8e2e 100644<br>
&gt; --- a/recipes-security/refpolicy/refpolicy-targeted_git.bb<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy-targeted_git.bb<br>
&gt; @@ -12,6 +12,8 @@ POLICY_TYPE =3D &quot;mcs&quot;<br>
&gt;&nbsp;&nbsp; include refpolicy_${PV}.inc<br>
&gt;<br>
&gt;&nbsp;&nbsp; SRC_URI +=3D &quot; \<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://0001-ref=
policy-targeted-Revert-users-Move-unconfined_u-definition-to-unconfi.patch"=
 data-auth=3D"NotApplicable" id=3D"OWA0ed6fac9-f820-84c0-c8c1-911cd50d8dcd"=
 class=3D"OWAAutoLink">
file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-definition-to=
-unconfi.patch</a> \<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://0002-ref=
policy-targeted-make-unconfined_u-the-default-sel.patch" data-auth=3D"NotAp=
plicable" id=3D"OWA81c29845-4a01-0983-2720-d2aaa64d18c4" class=3D"OWAAutoLi=
nk">
file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel.patch</a> =
\<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;<br>
&gt; +&nbsp;&nbsp;&nbsp; <a href=3D"file://0001-refpolicy-targeted-Revert-u=
sers-Move-unconfined_u-definition-to-unconfi.patch" data-auth=3D"NotApplica=
ble" id=3D"OWA21c9afff-a372-8191-d30a-a0b3d82f4f58" class=3D"OWAAutoLink">
file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-definition-to=
-unconfi.patch</a> \<br>
&gt; +&nbsp;&nbsp;&nbsp; <a href=3D"file://0002-refpolicy-targeted-make-unc=
onfined_u-the-default-sel.patch" data-auth=3D"NotApplicable" id=3D"OWA7718c=
2e8-1337-11a6-1a3e-1fcecc2dbcb8" class=3D"OWAAutoLink">
file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel.patch</a> =
\<br>
&gt; +&nbsp;&nbsp;&nbsp; <a href=3D"file://0008-policy-modules-services-vir=
t-add-swtpm-support.patch" data-auth=3D"NotApplicable" id=3D"OWAd2baa76c-7f=
b9-3241-1d77-df3ebc91f3b1" class=3D"OWAAutoLink">
file://0008-policy-modules-services-virt-add-swtpm-support.patch</a> \<br>
&gt; +&nbsp;&nbsp;&nbsp; <a href=3D"file://0009-policy-modules-services-vir=
t-mount-namespace-cleanup.patch" data-auth=3D"NotApplicable" id=3D"OWA97578=
eaa-1f7c-6838-bfaa-c48002d728a9" class=3D"OWAAutoLink">
file://0009-policy-modules-services-virt-mount-namespace-cleanup.patch</a> =
\<br>
&gt; +&quot;<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy/0008-policy-modules-=
services-virt-add-swtpm-support.patch b/recipes-security/refpolicy/refpolic=
y/0008-policy-modules-services-virt-add-swtpm-support.patch<br>
&gt; new file mode 100644<br>
&gt; index 0000000..ed7f43c<br>
&gt; --- /dev/null<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy/0008-policy-modules-service=
s-virt-add-swtpm-support.patch<br>
&gt; @@ -0,0 +1,146 @@<br>
&gt; +From 911579187e2dfba17bbc4a5b9fff8cce16511ff6 Mon Sep 17 00:00:00 200=
1<br>
&gt; +From: Niranjan Reddy Mekala &lt;nirameka@qti.qualcomm.com&gt;<br>
&gt; +Date: Mon, 16 Nov 2026 14:45:01 -0800<br>
&gt; +Subject: [PATCH 1/2] virt: allow libvirt to run swtpm for guest vTPMs=
<br>
&gt; +<br>
&gt; +Libvirt uses swtpm to provide TPM functionality for guest VMs.<br>
&gt; +During vTPM provisioning and runtime, libvirt manages swtpm<br>
&gt; +log files, TPM state, and communication sockets, and launches<br>
&gt; +swtpm under the guest security context.<br>
&gt; +<br>
&gt; +The current virt policy lacks permissions required for these<br>
&gt; +operations, resulting in AVC denials when using swtpm-backed<br>
&gt; +guest vTPMs. In particular:<br>
&gt; +<br>
&gt; + - virtd_t only has append access to virt_log_t, while libvirt<br>
&gt; +&nbsp;&nbsp; may open swtpm log files with O_WRONLY|O_CREAT<br>
&gt; + - libvirt relabels TPM state, log files, and sockets during<br>
&gt; +&nbsp;&nbsp; VM lifecycle operations<br>
&gt; + - swtpm is executed using the guest label via setexeccon()<br>
&gt; + - guest domains need to connect to swtpm UNIX sockets<br>
&gt; + - swtpm log access may traverse a var_log_t symlink<br>
&gt; +&nbsp;&nbsp; (e.g. /var/log -&gt; volatile/log)<br>
&gt; + - qemu ramfb uses memfd-backed shared memory which requires<br>
&gt; +&nbsp;&nbsp; mapping svirt_tmpfs_t files<br>
&gt; +<br>
&gt; +Add file contexts for swtpm, allow the required relabel<br>
&gt; +operations, permit guest socket connections, allow guest<br>
&gt; +domains to search generic log paths using the existing logging<br>
&gt; +interface, and enable execution of swtpm under guest<br>
&gt; +virtualization domains.<br>
&gt; +<br>
&gt; +Upstream-Status: Backport [<a href=3D"https://github.com/SELinuxProje=
ct/refpolicy/commit/61ec9616974d6cdc7ca06991fb217eb0589890f9" data-auth=3D"=
NotApplicable" id=3D"OWA791ad088-710b-1d23-a870-0e36d763e931" class=3D"OWAA=
utoLink">https://github.com/SELinuxProject/refpolicy/commit/61ec9616974d6cd=
c7ca06991fb217eb0589890f9</a>]<br>
&gt; +Signed-off-by: Niranjan Reddy Mekala &lt;nirameka@qti.qualcomm.com&gt=
;<br>
&gt; +(cherry picked from commit 61ec9616974d6cdc7ca06991fb217eb0589890f9)<=
br>
&gt; +---<br>
&gt; + policy/modules/services/virt.fc |&nbsp; 3 +++<br>
&gt; + policy/modules/services/virt.te | 18 ++++++++++++++----<br>
&gt; + 2 files changed, 17 insertions(+), 4 deletions(-)<br>
&gt; +<br>
&gt; +diff --git a/policy/modules/services/virt.fc b/policy/modules/service=
s/virt.fc<br>
&gt; +index a890ee24f..cded8d72e 100644<br>
&gt; +--- a/policy/modules/services/virt.fc<br>
&gt; ++++ b/policy/modules/services/virt.fc<br>
&gt; +@@ -35,6 +35,7 @@ HOME_DIR/VirtualMachines/isos(/.*)?&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:virt_content_t<br>
&gt; + /usr/bin/fence_virtd&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:virsh_exec_t,s0)<=
br>
&gt; + /usr/bin/libvirt-qmf&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:virt_qmf_exec_t,s=
0)<br>
&gt; + /usr/bin/libvirtd&nbsp;&nbsp; --&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_c=
ontext(system_u:object_r:virtd_exec_t,s0)<br>
&gt; ++/usr/bin/swtpm&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; gen_context(system_u:object_r:swtpm_exec_t,s0)<br>
&gt; + /usr/bin/virsh&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; --&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(syste=
m_u:object_r:virsh_exec_t,s0)<br>
&gt; + /usr/bin/virtlockd&nbsp; --&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_contex=
t(system_u:object_r:virtlockd_exec_t,s0)<br>
&gt; + /usr/bin/virtlogd&nbsp;&nbsp; --&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_c=
ontext(system_u:object_r:virtlogd_exec_t,s0)<br>
&gt; +@@ -55,9 +56,11 @@ HOME_DIR/VirtualMachines/isos(/.*)?&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:virt_content_t<br>
&gt; + /var/lib/libvirt/isos(/.*)? gen_context(system_u:object_r:virt_conte=
nt_t,s0)<br>
&gt; + /var/lib/libvirt/qemu(/.*)? gen_context(system_u:object_r:svirt_runt=
ime_t,s0-mls_systemhigh)<br>
&gt; + /var/lib/libvirt/lockd(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p; gen_context(system_u:object_r:virtlockd_var_lib_t,s0)<br>
&gt; ++/var/lib/swtpm-localca(/.*)?&nbsp;&nbsp;&nbsp; gen_context(system_u:=
object_r:virt_var_lib_t,s0)<br>
&gt; +<br>
&gt; + /var/log/log(/.*)?&nbsp; gen_context(system_u:object_r:virt_log_t,s0=
)<br>
&gt; + /var/log/libvirt(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(sys=
tem_u:object_r:virt_log_t,s0)<br>
&gt; ++/var/log/swtpm(/.*)?&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r=
:virt_log_t,s0)<br>
&gt; + /var/log/vdsm(/.*)? gen_context(system_u:object_r:virt_log_t,s0)<br>
&gt; +<br>
&gt; + /var/vdsm(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:virt_runtime_t,s0)<br>
&gt; +diff --git a/policy/modules/services/virt.te b/policy/modules/service=
s/virt.te<br>
&gt; +index 0f6dc341e..e0eb28fd1 100644<br>
&gt; +--- a/policy/modules/services/virt.te<br>
&gt; ++++ b/policy/modules/services/virt.te<br>
&gt; +@@ -120,6 +120,9 @@ type svirt_runtime_t alias svirt_var_run_t;<br>
&gt; + files_runtime_file(svirt_runtime_t)<br>
&gt; + mls_trusted_object(svirt_runtime_t)<br>
&gt; +<br>
&gt; ++type swtpm_exec_t;<br>
&gt; ++domain_entry_file(virt_domain, swtpm_exec_t)<br>
&gt; ++<br>
&gt; + type virt_image_t; # customizable<br>
&gt; + virt_image(virt_image_t)<br>
&gt; + files_mountpoint(virt_image_t)<br>
&gt; +@@ -230,7 +233,7 @@ allow virt_domain self:netlink_kobject_uevent_soc=
ket create_socket_perms;<br>
&gt; + allow virt_domain self:netlink_route_socket r_netlink_socket_perms;<=
br>
&gt; + allow virt_domain self:shm create_shm_perms;<br>
&gt; + allow virt_domain self:tcp_socket create_stream_socket_perms;<br>
&gt; +-allow virt_domain self:unix_stream_socket { accept listen };<br>
&gt; ++allow virt_domain self:unix_stream_socket { accept connectto listen =
};<br>
&gt; + allow virt_domain self:unix_dgram_socket sendto;<br>
&gt; +<br>
&gt; + allow virt_domain virtd_t:fd use;<br>
&gt; +@@ -257,8 +260,10 @@ stream_connect_pattern(virt_domain, virt_runtime=
_t, virtlockd_run_t, virtlockd_t<br>
&gt; +<br>
&gt; + dontaudit virt_domain virt_tmpfs_type:file { read write };<br>
&gt; +<br>
&gt; +-append_files_pattern(virt_domain, virt_log_t, virt_log_t)<br>
&gt; ++# qemu ramfb uses memfd-backed shared memory requiring mmap<br>
&gt; ++allow virt_domain svirt_tmpfs_t:file map;<br>
&gt; +<br>
&gt; ++append_files_pattern(virt_domain, virt_log_t, virt_log_t)<br>
&gt; + append_files_pattern(virt_domain, virt_var_lib_t, virt_var_lib_t)<br=
>
&gt; +<br>
&gt; + kernel_read_system_state(virt_domain)<br>
&gt; +@@ -320,6 +325,7 @@ term_getattr_pty_fs(virt_domain)<br>
&gt; + term_use_generic_ptys(virt_domain)<br>
&gt; + term_use_ptmx(virt_domain)<br>
&gt; +<br>
&gt; ++logging_search_logs(virt_domain)<br>
&gt; + logging_send_syslog_msg(virt_domain)<br>
&gt; +<br>
&gt; + miscfiles_read_localization(virt_domain)<br>
&gt; +@@ -499,6 +505,7 @@ filetrans_pattern(virtd_t, virt_home_t, virt_cont=
ent_t, dir, &quot;isos&quot;)<br>
&gt; + allow virtd_t virtd_keytab_t:file read_file_perms;<br>
&gt; +<br>
&gt; + allow virtd_t svirt_runtime_t:file relabel_file_perms;<br>
&gt; ++allow virtd_t svirt_runtime_t:sock_file relabel_sock_file_perms;<br>
&gt; + allow virtd_t svirt_runtime_t:dir { mounton relabel_dir_perms };<br>
&gt; + manage_dirs_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)<br>
&gt; + manage_files_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)<br>
&gt; +@@ -558,15 +565,18 @@ manage_lnk_files_pattern(virtd_t, virt_lock_t, =
virt_lock_t)<br>
&gt; + files_lock_filetrans(virtd_t, virt_lock_t, { dir file lnk_file })<br=
>
&gt; +<br>
&gt; + manage_dirs_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; +-append_files_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; ++write_files_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; + create_files_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; + read_files_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; + setattr_files_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; ++relabel_files_pattern(virtd_t, virt_log_t, virt_log_t)<br>
&gt; + logging_log_filetrans(virtd_t, virt_log_t, { file dir })<br>
&gt; +<br>
&gt; + manage_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)<br>
&gt; + manage_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)<br>
&gt; + manage_sock_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)<b=
r>
&gt; ++relabel_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)<br>
&gt; ++relabel_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)<br>
&gt; + files_var_lib_filetrans(virtd_t, virt_var_lib_t, { file dir })<br>
&gt; +<br>
&gt; + manage_dirs_pattern(virtd_t, virt_runtime_t, virt_runtime_t)<br>
&gt; +@@ -583,7 +593,7 @@ stream_connect_pattern(virtd_t, { virt_image_type=
 svirt_runtime_t }, { virt_imag<br>
&gt; + stream_connect_pattern(virtd_t, virt_runtime_t, virtlockd_run_t, vir=
tlockd_t)<br>
&gt; + stream_connect_pattern(virtd_t, virt_runtime_t, virtlogd_run_t, virt=
logd_t)<br>
&gt; +<br>
&gt; +-can_exec(virtd_t, virt_tmp_t)<br>
&gt; ++can_exec(virtd_t, { swtpm_exec_t virt_tmp_t })<br>
&gt; +<br>
&gt; + kernel_read_system_state(virtd_t)<br>
&gt; + kernel_read_network_state(virtd_t)<br>
&gt; +--<br>
&gt; +2.43.0<br>
&gt; +<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy/0009-policy-modules-=
services-virt-mount-namespace-cleanup.patch b/recipes-security/refpolicy/re=
fpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch<br>
&gt; new file mode 100644<br>
&gt; index 0000000..f27fa77<br>
&gt; --- /dev/null<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy/0009-policy-modules-service=
s-virt-mount-namespace-cleanup.patch<br>
&gt; @@ -0,0 +1,58 @@<br>
&gt; +From f0a5bd3b3998cef71dfbed94af08f57c3928371e Mon Sep 17 00:00:00 200=
1<br>
&gt; +From: Niranjan Reddy Mekala &lt;nirameka@qti.qualcomm.com&gt;<br>
&gt; +Date: Wed, 18 Nov 2026 15:51:38 -0800<br>
&gt; +Subject: [PATCH 2/2] virt: allow libvirt to unmount /dev in QEMU name=
spaces<br>
&gt; +<br>
&gt; +Libvirt creates a private mount namespace while setting up a<br>
&gt; +QEMU domain. The namespace initially contains the inherited<br>
&gt; +/dev mount tree.<br>
&gt; +<br>
&gt; +During namespace setup, qemuDomainUnshareNamespace() preserves<br>
&gt; +mounts below /dev and explicitly detaches the inherited /dev<br>
&gt; +mount with:<br>
&gt; +<br>
&gt; +&nbsp; umount2(&quot;/dev&quot;, MNT_DETACH)<br>
&gt; +<br>
&gt; +SELinux denies this operation for virtd_t when /dev is labeled<br>
&gt; +device_t:<br>
&gt; +<br>
&gt; +&nbsp; avc: denied { unmount } for comm=3D&quot;rpc-libvirtd&quot;<br=
>
&gt; +&nbsp; scontext=3Dsystem_u:system_r:virtd_t:s0<br>
&gt; +&nbsp; tcontext=3Dsystem_u:object_r:device_t:s0<br>
&gt; +&nbsp; tclass=3Dfilesystem<br>
&gt; +<br>
&gt; +Allow virtd_t to unmount the device filesystem using the<br>
&gt; +existing dev_unmount_fs() interface.<br>
&gt; +<br>
&gt; +Validated on AArch64 with a Windows 11 IoT guest. The loaded<br>
&gt; +policy was verified to grant device_t filesystem unmount<br>
&gt; +access to virtd_t without granting tmpfs_t, hugetlbfs_t, or<br>
&gt; +devpts_t filesystem unmount access.<br>
&gt; +<br>
&gt; +VM start/destroy/start cycles completed successfully in both<br>
&gt; +permissive and enforcing modes. No additional filesystem<br>
&gt; +unmount AVCs were observed, and no stale mounts remained under<br>
&gt; +/run/libvirt/qemu.<br>
&gt; +<br>
&gt; +Upstream-Status: Backport [<a href=3D"https://github.com/SELinuxProje=
ct/refpolicy/commit/4643998d0c60999be10dbc626aa780ba60d60c25" data-auth=3D"=
NotApplicable" id=3D"OWA0cf261d0-5f8f-420f-498d-915cea5ede72" class=3D"OWAA=
utoLink">https://github.com/SELinuxProject/refpolicy/commit/4643998d0c60999=
be10dbc626aa780ba60d60c25</a>]<br>
&gt; +Signed-off-by: Niranjan Reddy Mekala &lt;nirameka@qti.qualcomm.com&gt=
;<br>
&gt; +(cherry picked from commit 4643998d0c60999be10dbc626aa780ba60d60c25)<=
br>
&gt; +---<br>
&gt; + policy/modules/services/virt.te | 1 +<br>
&gt; + 1 file changed, 1 insertion(+)<br>
&gt; +<br>
&gt; +diff --git a/policy/modules/services/virt.te b/policy/modules/service=
s/virt.te<br>
&gt; +index e0eb28fd1..e9dc0bf6c 100644<br>
&gt; +--- a/policy/modules/services/virt.te<br>
&gt; ++++ b/policy/modules/services/virt.te<br>
&gt; +@@ -640,6 +640,7 @@ dev_relabel_generic_usb_dev(virtd_t)<br>
&gt; + dev_relabel_all_dev_nodes(virtd_t)<br>
&gt; + dev_relabel_generic_symlinks(virtd_t)<br>
&gt; + dev_mounton(virtd_t)<br>
&gt; ++dev_unmount_fs(virtd_t)<br>
&gt; +<br>
&gt; + domain_use_interactive_fds(virtd_t)<br>
&gt; + domain_read_all_domains_state(virtd_t)<br>
&gt; +--<br>
&gt; +2.43.0<br>
&gt; +<br>
<br>
</div>
</body>
</html>

--_000_CO1PR02MB8570970CE39876E274BADE2AC9562CO1PR02MB8570namp_--
