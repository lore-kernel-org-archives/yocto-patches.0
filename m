Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14656.1796743780266095120
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 07:29:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=f8q9tfWl;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: kshakir@qti.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjujS1972278;
	Tue, 8 Dec 2026 15:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TEYKcJQNQgUxYlz7hfvG1jWh
	uMoQGHkcIlrMUrgUIEY=; b=f8q9tfWlEYZcuV0dNpE1fCisJRQU7Ik8A2eHAKXa
	A3akFdl8hJidTx9CZV3tSXnWA4q5e5b6lXBiUR9IVBN/riYCG6gbdJtxx4Ej3Hxf
	9vc6N3DPpiBx+2u3rep9ha9rTiAeTtLVci1Dt3fUyw0YO1obiVtWB+i2d8KLLpaJ
	4v5i0sODosuD39a6sWQVvPA6aQSd5DsxweWIHChfLYGtHumS7QEPgDB1hm6S8D+4
	BpEveev9KBEGjD+bdqyIRWhsvgX3I5s9+Qafeq3QIsPSARyKvYimb8sa7rTXLGw/
	JvnOo1ckb680HZWPfIUnxG4mHI9DEgGoVKXQO/Ysk1hCtQ==
Received: from sj0pr08cu001.outbound.protection.outlook.com (mail-sj0pr08cu00102.outbound.protection.outlook.com [40.93.1.74])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fkgsj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:29:17 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mKNZNHvks+WIGMSTgMXtcaTiMnqcBaCxQVAjYXnHF2h6jyUiETp2umLbcY3azXBL9EGsJa20YZtWq6hC2xodFhUnDPneBBwz3RCihCpPUlM9RbWlM03XMM2O2xFLVeyukL2NRySC8gi6FbKPNYLQExVxmZhBWnCLYmsXIx8fLmtk5/7n+IEu5gqRCdqz7FwK2SjJgHTC0rRV61RcSVuupcAcWe421wx+nhYufdnlkLd+ZW58jVFFtkGFvxhkXenqnFbcDiGOEclmvtyVtnxA7ZW8eBiPi8MQv8xfccQQBtxsWQswmBqjxx3Z5njmosYuMAd1EztK0kHewmOjdM5zGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TEYKcJQNQgUxYlz7hfvG1jWhuMoQGHkcIlrMUrgUIEY=;
 b=ukdWZa1/dPSKLhs+J1o6+iipgXoqZuElnNM+ShJjopT172E8v/hr5ObmzGDGnmC0tQaxnv/vMRKfqnLDo5yeHiS3g1Hbbxm81pQzE3TWsLqgfcpJBdk3RlD7vorZbXVw/M+dbqPReV6gbRA3oVUveDOuYE2B4hP4QzKFTQl4IoCQklNUyrJL+fbLqS9JrO8KsHCIB6ByKEjCtTYTSkdLIOlo3keeSMpgmGuuMzrdzocvBiHmnkG8V6NO1qWUQobYle6sghsArBpMaiFkDxv3C+TXYkltuNaGEJ/dIQdmE9QvJC4agusovJusaYo1YMcCEMGCV2Kdtl68xcsRcOz2uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=qti.qualcomm.com; dmarc=pass action=none
 header.from=qti.qualcomm.com; dkim=pass header.d=qti.qualcomm.com; arc=none
Received: from PH0PR02MB7416.namprd02.prod.outlook.com (2603:10b6:510:18::15)
 by LV0PR02MB085912.namprd02.prod.outlook.com (2603:10b6:408:607::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:29:12 +0000
Received: from PH0PR02MB7416.namprd02.prod.outlook.com
 ([fe80::81f7:6e15:b461:84c]) by PH0PR02MB7416.namprd02.prod.outlook.com
 ([fe80::81f7:6e15:b461:84c%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:29:12 +0000
From: "Kemal Rasim Sh (Consultant)" <kshakir@qti.qualcomm.com>
To: Chen Qi <chenqi_hycx@cetc.com.cn>,
        "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
CC: Rohith Chiluka <rchiluka@qti.qualcomm.com>,
        "Ivan Evlogiev (Consultant)"
	<ievlogie@qti.qualcomm.com>
Subject: Re: [yocto-patches] [PATCH 1/1] refpolicy: backport pipewire and cdi
 updates
Thread-Topic: [yocto-patches] [PATCH 1/1] refpolicy: backport pipewire and cdi
 updates
Thread-Index: AQHdhk7qtv61jmQp306hHsvkGcXEJbdSU6YAgADwRvI=
Date: Tue, 8 Dec 2026 15:29:12 +0000
Message-ID: <PH0PR02MB7416E8DD347BB8E841BF6C7CBE562@PH0PR02MB7416.namprd02.prod.outlook.com>
References: <20261207132849.1349047-1-kshakir@qti.qualcomm.com>
 <e9011cd6-5341-4db6-ad30-76ffb2c1c1e2@cetc.com.cn>
In-Reply-To: <e9011cd6-5341-4db6-ad30-76ffb2c1c1e2@cetc.com.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=qti.qualcomm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR02MB7416:EE_|LV0PR02MB085912:EE_
x-ms-office365-filtering-correlation-id: 40cfe3c3-962a-43d8-9eb8-08df554002e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|6133799003|261009221227099003|261009220027099003|261009223327099003|261009223027099003|261021135927099003|261009221727099003|261021121427099003|8096899003|3023799007|13003099007|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261022113327099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: SGvZGfiDjdfePvXRpA4vPB5D+3GNO+9bR6b7nSixRslVjVOJvNzdQSA5UV2EXzjtgrmlDS/+Lm5YAfacK/suLuF3lVbu/bB6GO2ReatUoLebDTdt8PP8w45ZqMfstp31hzuiyGbjCaHkd6HbssTyH/Z9c+KASLke/9U1nRYgR7VpG8XmQEwxUodJFGjZkNxlJ6dtJxm+ALCaXhlc2d5oIji39Bbe4p/Ctxh1IfgcQ6GUmpTfkTS9+VNtqL4LKcYxZMHrBzyw/lN2MhCoTxuzU15n8votwoEwcl8+Un+kqTawgMj0/HPTJJWWBh6/YjyHojzSixUGkVmVdfH5WsKVYCgQWdj5cpEro6ndqllT9UYLcnNZ+b/kux77yZi+gtEohgkF/9Kwdpam0/7Yrb61v0c5205So7xtWmDmQYHuRKH1UUxK0IUK0F0g6YNygTzBDLAhaV7B6FoOGNtkrstQ7cxdwxFgimxgBNrWoFatBfuXIpc9x/gyifjH8iBen2wqJkd6nvj6Qg0nRc8Jae+CZWbYJ/YxkpaCvgiyqDU25MOI9Is8ZytqtAyLII3orinUTxHtPYU1pRBCLR59NG/NJjyQWBLttPk5zwE3ZUxDOnPFBnrcUs10dNZ6cZe07Zz1VJ+jXro5O89QpRzkX5Pgxvd1LaR0ElQ7Z49AIeGqQyPbzCP3bE3Au4kbdPUP3ic8
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR02MB7416.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009221227099003)(261009220027099003)(261009223327099003)(261009223027099003)(261021135927099003)(261009221727099003)(261021121427099003)(8096899003)(3023799007)(13003099007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261022113327099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?ZQqEn4gj1l/DSy/nW5GrHuvmBOr4VKtEKnNy7C8gE+IWTRMz+zC82Wk0?=
 =?Windows-1252?Q?ny6afU4y605SdUiTFwnDi1FghH3uMI/Scw03NIa79fqYn+uW112Tf+rM?=
 =?Windows-1252?Q?PadBKSbaiWoi6wqV0ZoykSk+NFwbrL33edyg8BPOEhp9T7IkCq9rof4b?=
 =?Windows-1252?Q?9BNKHA+JAKRCiu+dSRn4yh0Xpa2qpG0jRfDGXvj59w8iCFpId3lNEuYN?=
 =?Windows-1252?Q?Mpsv0/faHeykGA+M4tw42RhskAI/tHum5fnkIrVSXNgvHDKWhd5tYOsK?=
 =?Windows-1252?Q?e5KDClBPt2TWnXbOTrFH9kMZsdUlqz1vaUEEk8WoQmpg3Ym155d/skYK?=
 =?Windows-1252?Q?TDuCwa/tK9w+eDV83Hcca2omYnHNhEGLxbq3e+tidx9LlfmYDVwVg/Cm?=
 =?Windows-1252?Q?GcWtTxczswzAkhIgrfoimcHRd+O8iELL1YPrsnlq9Pc+g8OGtyBHC0Gl?=
 =?Windows-1252?Q?X+WIqSMi0ARXuvflRsHKM+OOzPbj6EHrMv4oUNBy0EgzhzAenhIBdQ6F?=
 =?Windows-1252?Q?K1oeQAgdiTMRyMX8APzHwW86BiwRy6lgNkloUYAOBUt/+WcS00jVp8oT?=
 =?Windows-1252?Q?geSpfkzAKrL7yJu3kDYd0DFz5WW+6POeB5726c2YWxdANQ9hm7eyQZU7?=
 =?Windows-1252?Q?9GLIqnHZTSisup8NKWpdDqiZajcJoZfWQ+JHoGqyQlhOQu7dPBPlKFfV?=
 =?Windows-1252?Q?5VNssiW/99m5jpCmSmdqPPRYlUKozf5SeUvHShplXu1nKq4k1YEjQixl?=
 =?Windows-1252?Q?lLYuXTFrWb/6dYxdmB1gKyejGYctWa7USPB8kqTBGjj/Z+/OF5o1z1Kh?=
 =?Windows-1252?Q?52456scQH9XyfNDI/hWnHMafiN5GQDPC9XSnj0xlraf1oF2o/j0qwKSB?=
 =?Windows-1252?Q?1tOaXq5GbkvuM33KmcPO0BQ79SLkpx77vbo6kcAZwZBsVgdAOK0BEBmR?=
 =?Windows-1252?Q?fLPTP1KS7APM3kTk5efehjD/vZuLjUKxGCP74YrSKAZn8zOmvI3MYbzR?=
 =?Windows-1252?Q?LTgY4rQD2u7xkakkmrQ5yTGxoMWJ4YPVv+l9Dg5fs1tuqjqxuIhD/MyR?=
 =?Windows-1252?Q?N37ChqLiSDkXwbQNU6k4LHK+/XEr0lVI9gtOEvTmo6T+UoKWNR+mf6MM?=
 =?Windows-1252?Q?xp7kYV7FBiRJZdTI5YqTcFiRWpF6h54xIuEHsAUwApMFPAt966vGDCBf?=
 =?Windows-1252?Q?/Zr6cA3vN4eIFpUSfpn2J+7lc3sGof9DOXemuLpU6mcTAlC8hcbpfs03?=
 =?Windows-1252?Q?u+MkpVtprpKsdlNNv7niRpuRVX4XkHgohJ0V4r/GItHF6q87jKUFf3LC?=
 =?Windows-1252?Q?YbVM9JdYtjgqgBfSMIt9Y/oowUvFx5J7OSFGH/tCB7vT8S/vCXe83+VD?=
 =?Windows-1252?Q?7cpBnPQ2E4gASPQyYaQBg3/LtYWfok5JFT0YXJcxjqKXKL0UQQTidEe6?=
 =?Windows-1252?Q?yKuAZLo/4MZMXlUPPeETzP+oMSdfIQbLtjPPS2YB2MDrvcfsbote5eFH?=
 =?Windows-1252?Q?jQvp0iP2jnN4tpaWkeEX+UYwPry/uHVGSFxEJn/pIoO0R2p6MNXLF5cz?=
 =?Windows-1252?Q?3OHQIG+n+m5H2A22ti3cyynJH3oc+/pwgznYZOShzE+6Y708v8YfTpRk?=
 =?Windows-1252?Q?6MzGh+yNqFgpDetXRIUAMYEiSnrOFZ2GRMNB4U9k/Ovx+1DBMcL+/uNo?=
 =?Windows-1252?Q?t7EJiYvq/uEyu9O1Pk9TdDIGJ5KP3dy23DoQKwbM9GrdtYxAERkN3ZGN?=
 =?Windows-1252?Q?BYCfW1mHs83RdidNsObI0xLWt037079jW565Fes29/alx/2sMS9l/Njg?=
 =?Windows-1252?Q?pf5gX5N9wpqvodwgF583Q3BRBKAz0M0Zy1s7NEJz0dbIwTs2HEAg+c4G?=
 =?Windows-1252?Q?IkW2F87tMUbHfQ=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_PH0PR02MB7416E8DD347BB8E841BF6C7CBE562PH0PR02MB7416namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eKTcVixVDZAo5XwWsOSt2u/P/vY1KXsU1Od5ZqeiJXMxJfWU07+j27xnuiQOZOMQxCNGQjy9W/CmH6inCh2R+sV4Fhc7fmMhDCFdYRI64W2SkjCA6BXRi9Oq1LPis5+uYLUep2OwFCHTm5fGcYwpTArAe5jc33H15gxWQRadxSHro3ng/vr0J7Mu03JI5KR3OGxin4SM+E4TS9L1h33QOhdYJZWAJDa3ff+p8JrTp4qafBEaE3xWr8FQ/Llfm2mrGK7lL456iI9bOWuyKX+hahd7w+fkQDSbAl7NrC03SkEEa0mCgOELkA5Z4O1/RindQICeRkgZG+mLcOOcZdr8og==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: I1OFWbQh8UGxDSZSEcSjzorHoZf7lGcibh3A2AzvMaLu16QjjeUH+AU0P6hcswPzz8S3tnNkyZL+w6rT/xoHL7Nkhau0PwGvUL4Rtd5egoASTzPzOtnvlxydz1wp4eHXnV4RbbkCuKMrbK1REWdVbBBqePOe2u47EavaARowK2TtXrwWRHTCTfuiqyLYnFLC9AkD1ERgS+ww1hL4faMn9jeTTyBWwopDeSs1FUeGh4kRazwboBZ4QAdRpD9jro+nReQvbkpq3G9IwzSfVx/wLeF0eFQ6wlnGo5j4GmCEED7GF/bVBb/GEFu9CJQiQxD3VzRVSt4ij1x6mmPbGOQMUHhxrezebAVviqdtuWo9YdDkLtL6FHXU3fv4MEmnHSanQdwvRYiSHz/VfM/H/y1i2jF2y4QjbamtKCRdm+NQ6RvDK+0e28o0uX/WqLXNftdAeJbYGH8bQHGVTkjJAhuch2+9paP2pE9j4z6BontOC+c0clcbbF0az2c+8dQUJmJBQtgZypbh0i0lAtNd5XUEN4bmRAz/iYF2eJj2OsaZU5nKNtq8c4NLPaaGLy8Dtmjrwys7/ktawqudWLiso4Y6I3ilif64YJTb8inw+A9XDn3p1Ej3GbCykUJFumZHQ22O
X-OriginatorOrg: qti.qualcomm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7416.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40cfe3c3-962a-43d8-9eb8-08df554002e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:29:12.4388
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 98e9ba89-e1a1-4e38-9007-8bdabc25de1d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x63I6Glos+EQjE/icw81gfcmHNEnPBNqEkLvkawvIofBVGZuwUnDW+Eg0H4yKQipSZpDxAdWO2SoZmO5KbHgAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR02MB085912
X-Proofpoint-GUID: eJZ6sqZsR-CAkbQy-ICN8-I69mmP_kd9
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b18224d cx=c_pps
 a=i5O+0KHWwz6AHTILDS7dZA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=iGHA9ds3AAAA:8 a=NEAV23lmAAAA:8 a=l1Qx80aHAAAA:8 a=EUspDBNiAAAA:8
 a=5qEse9fgDKwBGwruEpUA:9 a=fUwrxuGyVlKnbHDo:21 a=pILNOxqGKmIA:10
 a=nxnTb4ozvsuOcyLeCkMA:9 a=ObTisqZOy8V1PsJZ:21 a=frz4AuCg-hUA:10
 a=_W_S_7VecoQA:10 a=nM-MV4yxpKKO9kiQg6Ot:22 a=WgdIQCTgsCNV9betECkp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX656yQ315XGdS
 6fN5bXx+TbZ+sGgbKwk9av2cZR6f3EPXg8XgX8tWNhImDlhpHrhWRhChyNGUtGYfslyhm0sy+83
 34i8TaDb6Jcju6KbpSUdG3NZYXRafeg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfXz3tUz9KG5xd4
 IPbk0TaYOApuKRvBgUHHhu+VZQbd1AqiTJjsuv9+UWku1SE9Wwy8c5hyOpPWHUNkSJ5mdAK0T+s
 wqlZBQ0vE/EYrGKTBpwjiu5neeh/D9N8D/qcVJoBa76BbYW2sGTneOI0Ze93aU7f4bHbnOpQGVu
 Cf4EuDNDAFEPEiZqdBzlWVrE/696GsGUpIXljsEAptLqVB6ylwbhQOltKyiRMs5ZnuKvMx4ZOjl
 zD8HnODWs0zYj1RR+QEWvcZwORSZ/rbrb0MSDiEqQMsvaPk7XwK55+i3F2M0bWsI1PCmtDYEUnh
 4gFGM43EKbse7ko/NMiL1HlbuBhRuoS9FhvrNTBoJBvjZ0My2YdWeMscEtoT43shTOlUahNo/ZV
 il2ds3ROlDoP+szN688oj0pDVCybORoikBad3uLRB1gqN4Q8oK8y7gNIDplNfTXp3wtCtLFapGc
 X44vxIZR67coTmErmOQ==
X-Proofpoint-ORIG-GUID: eJZ6sqZsR-CAkbQy-ICN8-I69mmP_kd9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1011 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080054
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 15:29:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5705

--_000_PH0PR02MB7416E8DD347BB8E841BF6C7CBE562PH0PR02MB7416namp_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hi Qi,

Thanks for the review.

This change is intended as a backport for the wrynose branch. I have moved =
the changes to refpolicy_common.inc so they apply to all refpolicy variants=
.
Sorry about the missing [meta-selinux] tag. It seems not to appear when I s=
end the patch unless I use git send-email -1.

I have resent the patch in a new thread:
https://lists.yoctoproject.org/g/yocto-patches/topic/meta_selinux_wrynose_p=
atch/122655292

Please disregard the previous two emails.

Regards,
Kemal Rasim Sh
________________________________
From: Chen Qi <chenqi_hycx@cetc.com.cn>
Sent: Tuesday, December 8, 2026 3:04 AM
To: yocto-patches@lists.yoctoproject.org <yocto-patches@lists.yoctoproject.=
org>
Cc: Rohith Chiluka <rchiluka@qti.qualcomm.com>; Ivan Evlogiev (Consultant) =
<ievlogie@qti.qualcomm.com>; Kemal Rasim Sh (Consultant) <kshakir@qti.qualc=
omm.com>
Subject: Re: [yocto-patches] [PATCH 1/1] refpolicy: backport pipewire and c=
di updates

WARNING: This email originated from outside of Qualcomm. Please be wary of =
any links or attachments, and do not enable macros.

Hi Kemal,

For master branch, you only need to bump SRCREV to include these fixes.

For LTS branches, you need to do backport. But these backported patches
need to be in refpolicy_common.inc because they apply to all refpolicy
variants.

A kind reminder: this patch does not have [meta-selinux] in the title.

Regards,
Qi

On 12/7/26 21:28, Kemal Rasim Sh (Consultant) via yocto-patches wrote:
> Backport upstream refpolicy changes required for PipeWire
> support in containerized environments on the wrynose
> branch.
>
> The backport includes:
> - labeling CDI runtimes as container_runtime_t
> - allowing dockerd to connect to PipeWire sockets
> - adding SELinux policy support for the PipeWire daemon
>
> Update refpolicy-targeted to include the backported
> patches.
>
> Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> ---
>   .../refpolicy/refpolicy-targeted_git.bb       |   3 +
>   ...Label-run-cdi-as-container_runtime_t.patch |  52 ++
>   ...allow-dockerd-to-connect-to-pipewire.patch |  47 ++
>   ...olicy-for-PipeWire-multimedia-daemon.patch | 580 ++++++++++++++++++
>   4 files changed, 682 insertions(+)
>   create mode 100644 recipes-security/refpolicy/refpolicy/0008-container-=
Label-run-cdi-as-container_runtime_t.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0009-docker-all=
ow-dockerd-to-connect-to-pipewire.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0010-pipewire-a=
dd-policy-for-PipeWire-multimedia-daemon.patch
>
> diff --git a/recipes-security/refpolicy/refpolicy-targeted_git.bb b/recip=
es-security/refpolicy/refpolicy-targeted_git.bb
> index b4bec46..4c7c2af 100644
> --- a/recipes-security/refpolicy/refpolicy-targeted_git.bb
> +++ b/recipes-security/refpolicy/refpolicy-targeted_git.bb
> @@ -14,4 +14,7 @@ include refpolicy_${PV}.inc
>   SRC_URI +=3D " \
>           file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-d=
efinition-to-unconfi.patch \
>           file://0002-refpolicy-targeted-make-unconfined_u-the-default-se=
l.patch \
> +        file://0008-container-Label-run-cdi-as-container_runtime_t.patch=
 \
> +        file://0009-docker-allow-dockerd-to-connect-to-pipewire.patch \
> +        file://0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.p=
atch \
>           "
> diff --git a/recipes-security/refpolicy/refpolicy/0008-container-Label-ru=
n-cdi-as-container_runtime_t.patch b/recipes-security/refpolicy/refpolicy/0=
008-container-Label-run-cdi-as-container_runtime_t.patch
> new file mode 100644
> index 0000000..9c57de7
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0008-container-Label-run-cdi-a=
s-container_runtime_t.patch
> @@ -0,0 +1,52 @@
> +From 6fbd66150ea407a697922da73bb3515bc4cc61d8 Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Tue, 1 Dec 2026 16:14:19 +0200
> +Subject: [PATCH 8/8] container: Label /run/cdi as container_runtime_t
> +
> +The Container Device Interface (CDI) specification defines two
> +default locations for CDI specification files:
> +
> +  /etc/cdi
> +  /run/cdi
> +
> +While /etc/cdi contains persistent CDI configuration and is labeled
> +as container_config_t, the /run/cdi directory contains runtime-generated
> +CDI specifications that are recreated dynamically and do not persist
> +across reboots.
> +
> +Without a dedicated label, /run/cdi inherits the generic var_run_t
> +type, preventing containerd from monitoring CDI specifications and
> +resulting in denials such as:
> +
> +  avc: denied { watch } for pid=3D917 comm=3D"containerd"
> +  path=3D"/run/cdi" dev=3D"tmpfs" ino=3D5459
> +  scontext=3Dsystem_u:system_r:dockerd_t:s0
> +  tcontext=3Dsystem_u:object_r:var_run_t:s0
> +  tclass=3Ddir
> +
> +Label /run/cdi as container_runtime_t to match its runtime nature
> +and allow container runtimes to access and monitor CDI specifications
> +stored in the runtime CDI directory.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/p=
ull/1295]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/container.fc | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/policy/modules/services/container.fc b/policy/modules/servi=
ces/container.fc
> +index fbeec81db..3944888f0 100644
> +--- a/policy/modules/services/container.fc
> ++++ b/policy/modules/services/container.fc
> +@@ -44,6 +44,7 @@ HOME_DIR/\.docker(/.*)?            gen_context(system_=
u:object_r:container_conf_home_t,s0)
> + /etc/docker(/.*)?           gen_context(system_u:object_r:container_con=
fig_t,s0)
> + /etc/containerd(/.*)?               gen_context(system_u:object_r:conta=
iner_config_t,s0)
> +
> ++/run/cdi(/.*)?              gen_context(system_u:object_r:container_run=
time_t,s0)
> + /run/containers(/.*)?               gen_context(system_u:object_r:conta=
iner_runtime_t,s0)
> + /run/crun(/.*)?             gen_context(system_u:object_r:container_run=
time_t,s0)
> + /run/libpod(/.*)?           gen_context(system_u:object_r:container_run=
time_t,s0)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0009-docker-allow-docke=
rd-to-connect-to-pipewire.patch b/recipes-security/refpolicy/refpolicy/0009=
-docker-allow-dockerd-to-connect-to-pipewire.patch
> new file mode 100644
> index 0000000..86c006c
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0009-docker-allow-dockerd-to-c=
onnect-to-pipewire.patch
> @@ -0,0 +1,47 @@
> +From f25d2311a830be56dbbd274c7196c680987478fd Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Wed, 2 Dec 2026 13:30:24 +0200
> +Subject: [PATCH 9/9] docker: allow dockerd to connect to pipewire
> +
> +Extend the existing dockerd_connect_user_services
> +tunable to include PipeWire support by adding:
> +
> +    pipewire_stream_connect(dockerd_t)
> +
> +This allows dockerd to communicate with PipeWire user
> +session services when the tunable is enabled.
> +
> +The rule is wrapped in an optional_policy block so it
> +is only applied when the PipeWire policy module is
> +present.
> +
> +This brings PipeWire support in line with the existing
> +PulseAudio and Wayland permissions.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/p=
ull/1296]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/docker.te | 6 ++++++
> + 1 file changed, 6 insertions(+)
> +
> +diff --git a/policy/modules/services/docker.te b/policy/modules/services=
/docker.te
> +index c038a7ba3..db6ee3c45 100644
> +--- a/policy/modules/services/docker.te
> ++++ b/policy/modules/services/docker.te
> +@@ -93,6 +93,12 @@ ifdef(`init_systemd',`
> +     init_stop_generic_units(dockerd_t)
> + ')
> +
> ++optional_policy(`
> ++    tunable_policy(`dockerd_connect_user_services',`
> ++            pipewire_stream_connect(dockerd_t)
> ++    ')
> ++')
> ++
> + optional_policy(`
> +     tunable_policy(`dockerd_connect_user_services',`
> +             pulseaudio_stream_connect(dockerd_t)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0010-pipewire-add-polic=
y-for-PipeWire-multimedia-daemon.patch b/recipes-security/refpolicy/refpoli=
cy/0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
> new file mode 100644
> index 0000000..b57a11e
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0010-pipewire-add-policy-for-P=
ipeWire-multimedia-daemon.patch
> @@ -0,0 +1,580 @@
> +From 74cdfe59a8da9493516e1b510f0568fa36d5b75c Mon Sep 17 00:00:00 2001
> +From: Chiluka Rohith <rchiluka@qti.qualcomm.com>
> +Date: Thu, 30 Apr 2026 14:59:49 +0530
> +Subject: [PATCH 10/10] pipewire: add policy for PipeWire multimedia daem=
on
> +
> +Add a new SELinux policy module for the PipeWire multimedia daemon.
> +PipeWire is a low-latency audio/video server that replaces PulseAudio
> +and JACK on modern Linux systems.
> +
> +The policy supports two mutually exclusive modes selected at build time
> +via ifdef(`pipewire_system_service'):
> +
> +User-service mode (default):
> +- userdom_user_application_domain for pipewire_t
> +- Role access via pipewire_role template in .if, called from
> +  unprivuser.te and staff.te following the pulseaudio_role pattern
> +- Runtime socket directory under $XDG_RUNTIME_DIR/pipewire via
> +  userdom_user_runtime_filetrans
> +- Home state under ~/.local/share/pipewire (pipewire_home_t)
> +- systemd --user integration via systemd_user_daemon_domain and
> +  systemd_user_app_status/systemd_user_app_socket_create
> +- Session D-Bus via dbus_all_session_bus_client and
> +  dbus_connect_all_session_bus
> +- Validated on Fedora VM (aarch64) in enforcing mode
> +
> +System-service mode (ifdef pipewire_system_service):
> +- init_daemon_domain for pipewire_t
> +- dac_override for /dev/snd/* access when running as system user
> +- Persistent state under /var/lib/pipewire (pipewire_var_lib_t)
> +- Runtime socket under /run/pipewire via files_runtime_filetrans
> +- DMA buffer access via dev_rw_dma_dev
> +- System D-Bus registration via dbus_system_domain
> +
> +Common to both modes:
> +- pipewire_client_t: separate domain for pw-cat and client utilities
> +  (pw-play, pw-record etc. are symlinks to pw-cat and inherit its label)
> +- ALSA sound device access via dev_read_sound/dev_write_sound
> +- Shared memory (memfd) via pipewire_tmpfs_t for zero-copy audio buffers
> +- sysfs read for hardware discovery, procfs read for scheduling info
> +- NSS lookups via auth_use_nsswitch
> +- ALSA config via alsa_read_config (optional)
> +- RTKit scheduling via rtkit_scheduled (optional)
> +- PulseAudio compatibility via pulseaudio_stream_connect (optional)
> +- Suppress harmless /proc scan denials via
> +  domain_dontaudit_read_all_domains_state
> +
> +Interfaces added in pipewire.if:
> +- pipewire_role: 4-arg template matching pulseaudio_role pattern
> +- pipewire_stream_connect: connect to daemon socket
> +- pipewire_rw_stream_sockets: post-connect socket I/O
> +- pipewire_rw_tmpfs_files: shared memory buffer access
> +- pipewire_use_fds / pipewire_use_client_fds: fd inheritance
> +- pipewire_domtrans / pipewire_domtrans_client: domain transitions
> +- pipewire_read_home_files: read pipewire home content
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/p=
ull/1109]
> +
> +Signed-off-by: Chiluka Rohith <rchiluka@qti.qualcomm.com>
> +---
> + policy/modules/apps/pipewire.fc    |  21 +++
> + policy/modules/apps/pipewire.if    | 225 +++++++++++++++++++++++++++++
> + policy/modules/apps/pipewire.te    | 214 +++++++++++++++++++++++++++
> + policy/modules/roles/staff.te      |   4 +
> + policy/modules/roles/unprivuser.te |   4 +
> + 5 files changed, 468 insertions(+)
> + create mode 100644 policy/modules/apps/pipewire.fc
> + create mode 100644 policy/modules/apps/pipewire.if
> + create mode 100644 policy/modules/apps/pipewire.te
> +
> +diff --git a/policy/modules/apps/pipewire.fc b/policy/modules/apps/pipew=
ire.fc
> +new file mode 100644
> +index 000000000..10276c7d9
> +--- /dev/null
> ++++ b/policy/modules/apps/pipewire.fc
> +@@ -0,0 +1,21 @@
> ++# PipeWire daemon executable.
> ++/usr/bin/pipewire           --      gen_context(system_u:object_r:pipew=
ire_exec_t,s0)
> ++
> ++# pw-cat is a standalone client utility (plays/captures audio via a run=
ning
> ++# PipeWire daemon); it runs in pipewire_client_t, not pipewire_t.
> ++# pw-play, pw-record, pw-midiplay etc. are symlinks to pw-cat and
> ++# automatically inherit this label =97 no separate entries needed.
> ++/usr/bin/pw-cat                     --      gen_context(system_u:object=
_r:pipewire_client_exec_t,s0)
> ++
> ++# System-service runtime directory (/run/pipewire).
> ++/run/pipewire(/.*)?         gen_context(system_u:object_r:pipewire_runt=
ime_t,s0)
> ++
> ++# User-session runtime sockets live under $XDG_RUNTIME_DIR/pipewire and=
 are
> ++# labelled at runtime via userdom_user_runtime_filetrans; no static ent=
ry needed.
> ++
> ++# Persistent system-service state.
> ++/var/lib/pipewire(/.*)?             gen_context(system_u:object_r:pipew=
ire_var_lib_t,s0)
> ++
> ++# User home configuration and state.
> ++HOME_DIR/\.config/pipewire(/.*)?    gen_context(system_u:object_r:pipew=
ire_home_t,s0)
> ++HOME_DIR/\.local/share/pipewire(/.*)?       gen_context(system_u:object=
_r:pipewire_home_t,s0)
> +diff --git a/policy/modules/apps/pipewire.if b/policy/modules/apps/pipew=
ire.if
> +new file mode 100644
> +index 000000000..f24a7466f
> +--- /dev/null
> ++++ b/policy/modules/apps/pipewire.if
> +@@ -0,0 +1,225 @@
> ++## <summary>PipeWire multimedia daemon.</summary>
> ++
> ++########################################
> ++## <summary>
> ++##  Role access for PipeWire (user-service mode).
> ++##  Call this from unprivuser.te / staff.te in the same
> ++##  way pulseaudio_role is called.
> ++## </summary>
> ++## <param name=3D"role_prefix">
> ++##  <summary>
> ++##  The prefix of the user role (e.g., "user" for user_r).
> ++##  </summary>
> ++## </param>
> ++## <param name=3D"user_domain">
> ++##  <summary>
> ++##  User domain for the role (e.g., user_t).
> ++##  </summary>
> ++## </param>
> ++## <param name=3D"user_exec_domain">
> ++##  <summary>
> ++##  User exec domain for execute and transition access
> ++##  (e.g., user_application_exec_domain).
> ++##  </summary>
> ++## </param>
> ++## <param name=3D"role">
> ++##  <summary>
> ++##  Role allowed access (e.g., user_r).
> ++##  </summary>
> ++## </param>
> ++#
> ++template(`pipewire_role',`
> ++    gen_require(`
> ++            attribute_role pipewire_roles;
> ++            type pipewire_t, pipewire_exec_t;
> ++            type pipewire_client_t, pipewire_client_exec_t;
> ++            type pipewire_home_t, pipewire_tmpfs_t, pipewire_runtime_t;
> ++    ')
> ++
> ++    roleattribute $4 pipewire_roles;
> ++
> ++    domtrans_pattern($2, pipewire_exec_t, pipewire_t)
> ++    domtrans_pattern($3, pipewire_exec_t, pipewire_t)
> ++    domtrans_pattern($2, pipewire_client_exec_t, pipewire_client_t)
> ++    domtrans_pattern($3, pipewire_client_exec_t, pipewire_client_t)
> ++
> ++    allow $3 pipewire_t:process { ptrace signal_perms };
> ++    allow $3 pipewire_t:fd use;
> ++    ps_process_pattern($3, pipewire_t)
> ++
> ++    allow pipewire_t $3:unix_stream_socket connectto;
> ++    allow pipewire_t $3:process signull;
> ++
> ++    # Allow the user domain to manage and relabel pipewire home state f=
iles
> ++    # (e.g. restorecon after reinstall, stale file cleanup).
> ++    allow $2 pipewire_home_t:dir { manage_dir_perms relabel_dir_perms }=
;
> ++    allow $2 pipewire_home_t:file { mmap_manage_file_perms relabel_file=
_perms };
> ++    allow $2 pipewire_home_t:lnk_file { manage_lnk_file_perms relabel_l=
nk_file_perms };
> ++
> ++    # Allow the user domain to manage and relabel runtime sock files
> ++    # (e.g. stale socket cleanup after daemon crash).
> ++    allow $2 pipewire_runtime_t:dir { manage_dir_perms relabel_dir_perm=
s };
> ++    allow $2 pipewire_runtime_t:sock_file { manage_sock_file_perms rela=
bel_sock_file_perms };
> ++
> ++    # Allow the user domain to manage shared memory files created by th=
e daemon.
> ++    pipewire_mmap_rw_tmpfs_files($2)
> ++    allow $2 pipewire_tmpfs_t:file relabel_file_perms;
> ++
> ++    optional_policy(`
> ++            systemd_user_app_status($1, pipewire_t)
> ++            systemd_user_app_socket_create($1, pipewire_t, pipewire_run=
time_t)
> ++    ')
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Execute a domain transition to run the PipeWire daemon.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed to transition.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_domtrans',`
> ++    gen_require(`
> ++            type pipewire_t, pipewire_exec_t;
> ++    ')
> ++
> ++    corecmd_search_bin($1)
> ++    domtrans_pattern($1, pipewire_exec_t, pipewire_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Execute a domain transition to run a PipeWire client utility
> ++##  (e.g. pw-cat).
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed to transition.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_domtrans_client',`
> ++    gen_require(`
> ++            type pipewire_client_t, pipewire_client_exec_t;
> ++    ')
> ++
> ++    corecmd_search_bin($1)
> ++    domtrans_pattern($1, pipewire_client_exec_t, pipewire_client_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Connect to the PipeWire daemon over a Unix stream socket.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed access.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_stream_connect',`
> ++    gen_require(`
> ++            type pipewire_t, pipewire_runtime_t;
> ++    ')
> ++
> ++    files_search_runtime($1)
> ++    stream_connect_pattern($1, pipewire_runtime_t, pipewire_runtime_t, =
pipewire_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Read and write connected PipeWire daemon stream sockets.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed access.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_rw_stream_sockets',`
> ++    gen_require(`
> ++            type pipewire_t;
> ++    ')
> ++
> ++    allow $1 pipewire_t:unix_stream_socket rw_socket_perms;
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Allow a domain to use file descriptors passed from PipeWire.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed access.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_use_fds',`
> ++    gen_require(`
> ++            type pipewire_t;
> ++    ')
> ++
> ++    allow $1 pipewire_t:fd use;
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Use file descriptors inherited from PipeWire clients.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed access.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_use_client_fds',`
> ++    gen_require(`
> ++            type pipewire_client_t;
> ++    ')
> ++
> ++    allow $1 pipewire_client_t:fd use;
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Allow a domain to read, write, and map PipeWire shared memory (tmpf=
s) files.
> ++##  These are memfd files passed between the daemon and its clients for
> ++##  zero-copy audio buffer sharing.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed access.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_mmap_rw_tmpfs_files',`
> ++    gen_require(`
> ++            type pipewire_tmpfs_t;
> ++    ')
> ++
> ++    fs_search_tmpfs($1)
> ++    mmap_rw_files_pattern($1, pipewire_tmpfs_t, pipewire_tmpfs_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##  Allow a domain to read PipeWire home directory content.
> ++## </summary>
> ++## <param name=3D"domain">
> ++##  <summary>
> ++##  Domain allowed access.
> ++##  </summary>
> ++## </param>
> ++#
> ++interface(`pipewire_read_home_files',`
> ++    gen_require(`
> ++            type pipewire_home_t;
> ++    ')
> ++
> ++    userdom_search_user_home_dirs($1)
> ++    read_files_pattern($1, pipewire_home_t, pipewire_home_t)
> ++    read_lnk_files_pattern($1, pipewire_home_t, pipewire_home_t)
> ++')
> +diff --git a/policy/modules/apps/pipewire.te b/policy/modules/apps/pipew=
ire.te
> +new file mode 100644
> +index 000000000..a30e2da62
> +--- /dev/null
> ++++ b/policy/modules/apps/pipewire.te
> +@@ -0,0 +1,214 @@
> ++policy_module(pipewire)
> ++
> ++########################################
> ++#
> ++# Declarations
> ++#
> ++
> ++## <desc>
> ++##  <p>
> ++##  Run PipeWire as a system-wide daemon launched by the systemd system
> ++##  instance.  When false (default), PipeWire runs as a per-user sessio=
n
> ++##  service launched by systemd --user.
> ++##  Define pipewire_system_service at build time to enable system-servi=
ce mode.
> ++##  </p>
> ++## </desc>
> ++
> ++attribute_role pipewire_roles;
> ++
> ++#
> ++# pipewire_t =97 the PipeWire multimedia daemon.
> ++#
> ++type pipewire_t;
> ++type pipewire_exec_t;
> ++ifdef(`pipewire_system_service',`
> ++    init_daemon_domain(pipewire_t, pipewire_exec_t)
> ++',`
> ++    userdom_user_application_domain(pipewire_t, pipewire_exec_t)
> ++    role pipewire_roles types pipewire_t;
> ++')
> ++
> ++#
> ++# pipewire_client_t =97 domain for pw-cat and other PipeWire client uti=
lities.
> ++# pw-cat, pw-play, pw-record, etc. are standalone clients that connect =
to a
> ++# running PipeWire daemon; they are separate programs and must not run =
in
> ++# pipewire_t.
> ++#
> ++type pipewire_client_t;
> ++type pipewire_client_exec_t;
> ++userdom_user_application_domain(pipewire_client_t, pipewire_client_exec=
_t)
> ++role pipewire_roles types pipewire_client_t;
> ++
> ++type pipewire_home_t alias pipewire_var_lib_t;
> ++userdom_user_home_content(pipewire_home_t)
> ++
> ++type pipewire_runtime_t;
> ++files_runtime_file(pipewire_runtime_t)
> ++
> ++type pipewire_tmpfs_t;
> ++userdom_user_tmpfs_file(pipewire_tmpfs_t)
> ++
> ++########################################
> ++#
> ++# pipewire_t =97 common policy (both system and user instances)
> ++#
> ++
> ++allow pipewire_t self:capability sys_nice;
> ++allow pipewire_t self:process { getsched setsched signal sigchld };
> ++allow pipewire_t self:fifo_file rw_fifo_file_perms;
> ++allow pipewire_t self:unix_stream_socket { create_stream_socket_perms c=
onnectto };
> ++
> ++# Manage the daemon's own runtime socket/pid directory.
> ++manage_dirs_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtime_t)
> ++manage_files_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtime_t=
)
> ++manage_sock_files_pattern(pipewire_t, pipewire_runtime_t, pipewire_runt=
ime_t)
> ++
> ++# Shared memory (memfd) files passed to clients via file-descriptor pas=
sing
> ++# for zero-copy audio buffer sharing.
> ++mmap_manage_files_pattern(pipewire_t, pipewire_tmpfs_t, pipewire_tmpfs_=
t)
> ++fs_tmpfs_filetrans(pipewire_t, pipewire_tmpfs_t, file)
> ++
> ++# Audio hardware access.
> ++dev_read_sound(pipewire_t)
> ++dev_write_sound(pipewire_t)
> ++
> ++# Device enumeration via sysfs (discovering ALSA/USB audio devices at s=
tartup).
> ++dev_read_sysfs(pipewire_t)
> ++
> ++# Suppress noisy denials when PipeWire probes /proc/<pid>/status of oth=
er
> ++# processes during client enumeration; these are harmless stat-only cal=
ls.
> ++domain_dontaudit_read_all_domains_state(pipewire_t)
> ++
> ++# Read /proc state for scheduling and memory info.
> ++kernel_read_system_state(pipewire_t)
> ++
> ++files_read_etc_files(pipewire_t)
> ++files_read_usr_files(pipewire_t)
> ++files_map_usr_files(pipewire_t)
> ++
> ++logging_send_syslog_msg(pipewire_t)
> ++
> ++miscfiles_read_localization(pipewire_t)
> ++
> ++# NSS/name-service lookups to resolve user names for session ownership =
checks.
> ++auth_use_nsswitch(pipewire_t)
> ++
> ++# ALSA configuration files (/etc/alsa/*, ~/.asoundrc).
> ++optional_policy(`
> ++    alsa_read_config(pipewire_t)
> ++')
> ++
> ++# PulseAudio compatibility layer (pipewire-pulse connects to PulseAudio=
 clients).
> ++optional_policy(`
> ++    pulseaudio_stream_connect(pipewire_t)
> ++')
> ++
> ++# Real-time scheduling priority via rtkit-daemon.
> ++optional_policy(`
> ++    rtkit_scheduled(pipewire_t)
> ++')
> ++
> ++# Read systemd journal for log correlation.
> ++optional_policy(`
> ++    systemd_read_journal_files(pipewire_t)
> ++')
> ++
> ++########################################
> ++#
> ++# pipewire_t =97 system-service-only policy
> ++#
> ++
> ++ifdef(`pipewire_system_service',`
> ++    # CAP_DAC_OVERRIDE is required to open /dev/snd/* devices that are =
owned
> ++    # by root:audio when PipeWire runs as a system-wide daemon (not as =
the
> ++    # session user).
> ++    allow pipewire_t self:capability dac_override;
> ++
> ++    # Persistent state directory under /var/lib/pipewire.
> ++    manage_dirs_pattern(pipewire_t, pipewire_var_lib_t, pipewire_var_li=
b_t)
> ++    manage_files_pattern(pipewire_t, pipewire_var_lib_t, pipewire_var_l=
ib_t)
> ++    files_var_lib_filetrans(pipewire_t, pipewire_var_lib_t, { dir file =
})
> ++
> ++    # Runtime socket/pid directory transition under /run/pipewire.
> ++    files_runtime_filetrans(pipewire_t, pipewire_runtime_t, dir, "pipew=
ire")
> ++
> ++    # DMA buffer access for zero-copy audio with hardware that supports=
 it
> ++    # (e.g. /dev/dma_heap on newer kernels).
> ++    dev_rw_dma_dev(pipewire_t)
> ++
> ++    # System D-Bus registration (org.PipeWire.* service name on the sys=
tem bus).
> ++    optional_policy(`
> ++            dbus_system_domain(pipewire_t, pipewire_exec_t)
> ++    ')
> ++')
> ++
> ++########################################
> ++#
> ++# pipewire_t =97 user-service-only policy
> ++#
> ++
> ++ifndef(`pipewire_system_service',`
> ++    # Home directory state (~/.local/share/pipewire).
> ++    # mmap_manage_file_perms includes map permission needed for config =
file mmap.
> ++    manage_dirs_pattern(pipewire_t, pipewire_home_t, pipewire_home_t)
> ++    allow pipewire_t pipewire_home_t:file mmap_manage_file_perms;
> ++    manage_lnk_files_pattern(pipewire_t, pipewire_home_t, pipewire_home=
_t)
> ++
> ++    # Runtime socket directory transition under $XDG_RUNTIME_DIR/pipewi=
re.
> ++    userdom_user_runtime_filetrans(pipewire_t, pipewire_runtime_t, dir,=
 "pipewire")
> ++
> ++    # Session D-Bus (register org.PipeWire.* on the per-user session bu=
s).
> ++    optional_policy(`
> ++            dbus_all_session_bus_client(pipewire_t)
> ++            dbus_connect_all_session_bus(pipewire_t)
> ++    ')
> ++
> ++    # Allow systemd --user to start the user-service instance.
> ++    optional_policy(`
> ++            systemd_user_daemon_domain(user, pipewire_exec_t, pipewire_=
t)
> ++            systemd_user_daemon_domain(staff, pipewire_exec_t, pipewire=
_t)
> ++    ')
> ++')
> ++
> ++########################################
> ++#
> ++# pipewire_client_t =97 pw-cat and other client utilities
> ++#
> ++# pw-cat is a standalone client that connects to a running PipeWire dae=
mon
> ++# to play back or capture audio; it does not implement the daemon itsel=
f.
> ++#
> ++
> ++allow pipewire_client_t self:process { getsched signal };
> ++allow pipewire_client_t self:fifo_file rw_fifo_file_perms;
> ++allow pipewire_client_t self:unix_stream_socket { create_stream_socket_=
perms connectto };
> ++
> ++auth_use_nsswitch(pipewire_client_t)
> ++
> ++files_read_usr_files(pipewire_client_t)
> ++files_map_usr_files(pipewire_client_t)
> ++
> ++kernel_read_system_state(pipewire_client_t)
> ++
> ++miscfiles_read_localization(pipewire_client_t)
> ++
> ++# Connect to the PipeWire daemon socket and map its shared memory buffe=
rs.
> ++pipewire_stream_connect(pipewire_client_t)
> ++pipewire_rw_stream_sockets(pipewire_client_t)
> ++pipewire_mmap_rw_tmpfs_files(pipewire_client_t)
> ++pipewire_use_fds(pipewire_client_t)
> ++pipewire_use_client_fds(pipewire_t)
> ++
> ++# Read media files from the user's home, and allow capture tools such a=
s
> ++# pw-record to manage user-selected output files in /tmp.
> ++userdom_read_user_home_content_files(pipewire_client_t)
> ++userdom_manage_user_tmp_files(pipewire_client_t)
> ++userdom_tmp_filetrans_user_tmp(pipewire_client_t, file)
> ++
> ++optional_policy(`
> ++    alsa_read_config(pipewire_client_t)
> ++')
> ++
> ++optional_policy(`
> ++    dbus_all_session_bus_client(pipewire_client_t)
> ++    dbus_connect_all_session_bus(pipewire_client_t)
> ++')
> +diff --git a/policy/modules/roles/staff.te b/policy/modules/roles/staff.=
te
> +index b464dc219..dfd4bfca8 100644
> +--- a/policy/modules/roles/staff.te
> ++++ b/policy/modules/roles/staff.te
> +@@ -166,6 +166,10 @@ ifndef(`distro_redhat',`
> +             pulseaudio_role(staff, staff_t, staff_application_exec_doma=
in, staff_r)
> +     ')
> +
> ++    optional_policy(`
> ++            pipewire_role(staff, staff_t, staff_application_exec_domain=
, staff_r)
> ++    ')
> ++
> +     optional_policy(`
> +             pyzor_role(staff, staff_t, staff_application_exec_domain, s=
taff_r)
> +     ')
> +diff --git a/policy/modules/roles/unprivuser.te b/policy/modules/roles/u=
nprivuser.te
> +index d8d0e0278..888950f7c 100644
> +--- a/policy/modules/roles/unprivuser.te
> ++++ b/policy/modules/roles/unprivuser.te
> +@@ -134,6 +134,10 @@ ifndef(`distro_redhat',`
> +             pulseaudio_role(user, user_t, user_application_exec_domain,=
 user_r)
> +     ')
> +
> ++    optional_policy(`
> ++            pipewire_role(user, user_t, user_application_exec_domain, u=
ser_r)
> ++    ')
> ++
> +     optional_policy(`
> +             pyzor_role(user, user_t, user_application_exec_domain, user=
_r)
> +     ')
> +--
> +2.43.0
> +


--_000_PH0PR02MB7416E8DD347BB8E841BF6C7CBE562PH0PR02MB7416namp_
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
<div class=3D"elementToProof" style=3D"line-height: 20px; margin-top: 1em; =
margin-bottom: 1em; font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, -apple-system, BlinkMacSystemFont, Roboto, &quot;Helv=
etica Neue&quot;, sans-serif; font-size: 11pt; color: rgb(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">Hi Qi,</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);"><br>
</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">Thanks for the review.</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);"><br>
</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">This change is intended as a backport for the wrynose branch. I =
have moved the changes to refpolicy_common.inc so they apply to all refpoli=
cy variants.</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">Sorry about the missing [meta-selinux] tag. It seems not to appe=
ar when I send the patch unless I use git send-email -1.</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);"><br>
</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">I have resent the patch in a new thread:</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);"><a href=3D"https://lists.yoctoproject.org/g/yocto-patches/topic/=
meta_selinux_wrynose_patch/122655292">https://lists.yoctoproject.org/g/yoct=
o-patches/topic/meta_selinux_wrynose_patch/122655292</a></span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);"><br>
</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">Please disregard the previous two emails.</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);"><br>
</span></div>
<div class=3D"elementToProof" style=3D"font-family: &quot;Segoe UI&quot;, &=
quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacSystemFont,=
 Roboto, &quot;Helvetica Neue&quot;, sans-serif; font-size: 11pt; color: rg=
b(66, 66, 66);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgba(0, =
0, 0, 0);">Regards,</span></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<span class=3D"spanWithBackgroundColor" style=3D"font-family: &quot;Segoe U=
I&quot;, &quot;Segoe UI Web (West European)&quot;, -apple-system, BlinkMacS=
ystemFont, Roboto, &quot;Helvetica Neue&quot;, sans-serif; color: rgb(66, 6=
6, 66); background-color: rgba(0, 0, 0, 0);">Kemal Rasim Sh</span><span sty=
le=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size: 12pt;"=
><br>
</span></div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Chen Qi &lt;chenqi_hycx@cetc.com.cn&gt;<br>
<b>Sent:</b> Tuesday, December 8, 2026 3:04 AM<br>
<b>To:</b> yocto-patches@lists.yoctoproject.org &lt;yocto-patches@lists.yoc=
toproject.org&gt;<br>
<b>Cc:</b> Rohith Chiluka &lt;rchiluka@qti.qualcomm.com&gt;; Ivan Evlogiev =
(Consultant) &lt;ievlogie@qti.qualcomm.com&gt;; Kemal Rasim Sh (Consultant)=
 &lt;kshakir@qti.qualcomm.com&gt;<br>
<b>Subject:</b> Re: [yocto-patches] [PATCH 1/1] refpolicy: backport pipewir=
e and cdi updates
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">WARNING: This email originated from outside=
 of Qualcomm. Please be wary of any links or attachments, and do not enable=
 macros.<br>
<br>
Hi Kemal,<br>
<br>
For master branch, you only need to bump SRCREV to include these fixes.<br>
<br>
For LTS branches, you need to do backport. But these backported patches<br>
need to be in refpolicy_common.inc because they apply to all refpolicy<br>
variants.<br>
<br>
A kind reminder: this patch does not have [meta-selinux] in the title.<br>
<br>
Regards,<br>
Qi<br>
<br>
On 12/7/26 21:28, Kemal Rasim Sh (Consultant) via yocto-patches wrote:<br>
&gt; Backport upstream refpolicy changes required for PipeWire<br>
&gt; support in containerized environments on the wrynose<br>
&gt; branch.<br>
&gt;<br>
&gt; The backport includes:<br>
&gt; - labeling CDI runtimes as container_runtime_t<br>
&gt; - allowing dockerd to connect to PipeWire sockets<br>
&gt; - adding SELinux policy support for the PipeWire daemon<br>
&gt;<br>
&gt; Update refpolicy-targeted to include the backported<br>
&gt; patches.<br>
&gt;<br>
&gt; Signed-off-by: Kemal Rasim Sh &lt;kshakir@qti.qualcomm.com&gt;<br>
&gt; ---<br>
&gt;&nbsp;&nbsp; .../refpolicy/refpolicy-targeted_git.bb&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 3 +<br>
&gt;&nbsp;&nbsp; ...Label-run-cdi-as-container_runtime_t.patch |&nbsp; 52 +=
+<br>
&gt;&nbsp;&nbsp; ...allow-dockerd-to-connect-to-pipewire.patch |&nbsp; 47 +=
+<br>
&gt;&nbsp;&nbsp; ...olicy-for-PipeWire-multimedia-daemon.patch | 580 ++++++=
++++++++++++<br>
&gt;&nbsp;&nbsp; 4 files changed, 682 insertions(+)<br>
&gt;&nbsp;&nbsp; create mode 100644 recipes-security/refpolicy/refpolicy/00=
08-container-Label-run-cdi-as-container_runtime_t.patch<br>
&gt;&nbsp;&nbsp; create mode 100644 recipes-security/refpolicy/refpolicy/00=
09-docker-allow-dockerd-to-connect-to-pipewire.patch<br>
&gt;&nbsp;&nbsp; create mode 100644 recipes-security/refpolicy/refpolicy/00=
10-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch<br>
&gt;<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy-targeted_git.bb b/re=
cipes-security/refpolicy/refpolicy-targeted_git.bb<br>
&gt; index b4bec46..4c7c2af 100644<br>
&gt; --- a/recipes-security/refpolicy/refpolicy-targeted_git.bb<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy-targeted_git.bb<br>
&gt; @@ -14,4 +14,7 @@ include refpolicy_${PV}.inc<br>
&gt;&nbsp;&nbsp; SRC_URI +=3D &quot; \<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D=
"file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-definition-t=
o-unconfi.patch" id=3D"OWA4870d307-0a7f-0aa2-96ca-0523c80959d3" class=3D"OW=
AAutoLink" data-auth=3D"NotApplicable">
file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-definition-to=
-unconfi.patch</a> \<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D=
"file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel.patch" id=
=3D"OWA2652f876-e404-cda6-2ac7-dee5a4ab9e47" class=3D"OWAAutoLink" data-aut=
h=3D"NotApplicable">
file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel.patch</a> =
\<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://0008-con=
tainer-Label-run-cdi-as-container_runtime_t.patch" id=3D"OWAb50c67ea-84ac-f=
8c5-717d-00f639fdc849" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://0008-container-Label-run-cdi-as-container_runtime_t.patch</a> \<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://0009-doc=
ker-allow-dockerd-to-connect-to-pipewire.patch" id=3D"OWA20e37a07-ba04-2843=
-dfca-890792b8b54f" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://0009-docker-allow-dockerd-to-connect-to-pipewire.patch</a> \<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://0010-pip=
ewire-add-policy-for-PipeWire-multimedia-daemon.patch" id=3D"OWA163eb770-88=
dc-8eea-6590-65f6ace57cf0" class=3D"OWAAutoLink" data-auth=3D"NotApplicable=
">
file://0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch</a> \<=
br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy/0008-container-Label=
-run-cdi-as-container_runtime_t.patch b/recipes-security/refpolicy/refpolic=
y/0008-container-Label-run-cdi-as-container_runtime_t.patch<br>
&gt; new file mode 100644<br>
&gt; index 0000000..9c57de7<br>
&gt; --- /dev/null<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy/0008-container-Label-run-cd=
i-as-container_runtime_t.patch<br>
&gt; @@ -0,0 +1,52 @@<br>
&gt; +From 6fbd66150ea407a697922da73bb3515bc4cc61d8 Mon Sep 17 00:00:00 200=
1<br>
&gt; +From: Kemal Rasim Sh &lt;kshakir@qti.qualcomm.com&gt;<br>
&gt; +Date: Tue, 1 Dec 2026 16:14:19 +0200<br>
&gt; +Subject: [PATCH 8/8] container: Label /run/cdi as container_runtime_t=
<br>
&gt; +<br>
&gt; +The Container Device Interface (CDI) specification defines two<br>
&gt; +default locations for CDI specification files:<br>
&gt; +<br>
&gt; +&nbsp; /etc/cdi<br>
&gt; +&nbsp; /run/cdi<br>
&gt; +<br>
&gt; +While /etc/cdi contains persistent CDI configuration and is labeled<b=
r>
&gt; +as container_config_t, the /run/cdi directory contains runtime-genera=
ted<br>
&gt; +CDI specifications that are recreated dynamically and do not persist<=
br>
&gt; +across reboots.<br>
&gt; +<br>
&gt; +Without a dedicated label, /run/cdi inherits the generic var_run_t<br=
>
&gt; +type, preventing containerd from monitoring CDI specifications and<br=
>
&gt; +resulting in denials such as:<br>
&gt; +<br>
&gt; +&nbsp; avc: denied { watch } for pid=3D917 comm=3D&quot;containerd&qu=
ot;<br>
&gt; +&nbsp; path=3D&quot;/run/cdi&quot; dev=3D&quot;tmpfs&quot; ino=3D5459=
<br>
&gt; +&nbsp; scontext=3Dsystem_u:system_r:dockerd_t:s0<br>
&gt; +&nbsp; tcontext=3Dsystem_u:object_r:var_run_t:s0<br>
&gt; +&nbsp; tclass=3Ddir<br>
&gt; +<br>
&gt; +Label /run/cdi as container_runtime_t to match its runtime nature<br>
&gt; +and allow container runtimes to access and monitor CDI specifications=
<br>
&gt; +stored in the runtime CDI directory.<br>
&gt; +<br>
&gt; +Upstream-Status: Backport [<a href=3D"https://github.com/SELinuxProje=
ct/refpolicy/pull/1295" id=3D"OWAf014b3e0-cba4-8537-0a1d-0f3c29be9702" clas=
s=3D"OWAAutoLink" data-auth=3D"NotApplicable">https://github.com/SELinuxPro=
ject/refpolicy/pull/1295</a>]<br>
&gt; +<br>
&gt; +Signed-off-by: Kemal Rasim Sh &lt;kshakir@qti.qualcomm.com&gt;<br>
&gt; +---<br>
&gt; + policy/modules/services/container.fc | 1 +<br>
&gt; + 1 file changed, 1 insertion(+)<br>
&gt; +<br>
&gt; +diff --git a/policy/modules/services/container.fc b/policy/modules/se=
rvices/container.fc<br>
&gt; +index fbeec81db..3944888f0 100644<br>
&gt; +--- a/policy/modules/services/container.fc<br>
&gt; ++++ b/policy/modules/services/container.fc<br>
&gt; +@@ -44,6 +44,7 @@ HOME_DIR/\.docker(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:contai=
ner_conf_home_t,s0)<br>
&gt; + /etc/docker(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; gen_context(system_u:object_r:container_config_t,s0)<br>
&gt; + /etc/containerd(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:contain=
er_config_t,s0)<br>
&gt; +<br>
&gt; ++/run/cdi(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:container_runtime_t,=
s0)<br>
&gt; + /run/containers(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:contain=
er_runtime_t,s0)<br>
&gt; + /run/crun(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:container_runtime_t,s0)<b=
r>
&gt; + /run/libpod(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; gen_context(system_u:object_r:container_runtime_t,s0)<br>
&gt; +--<br>
&gt; +2.43.0<br>
&gt; +<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy/0009-docker-allow-do=
ckerd-to-connect-to-pipewire.patch b/recipes-security/refpolicy/refpolicy/0=
009-docker-allow-dockerd-to-connect-to-pipewire.patch<br>
&gt; new file mode 100644<br>
&gt; index 0000000..86c006c<br>
&gt; --- /dev/null<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy/0009-docker-allow-dockerd-t=
o-connect-to-pipewire.patch<br>
&gt; @@ -0,0 +1,47 @@<br>
&gt; +From f25d2311a830be56dbbd274c7196c680987478fd Mon Sep 17 00:00:00 200=
1<br>
&gt; +From: Kemal Rasim Sh &lt;kshakir@qti.qualcomm.com&gt;<br>
&gt; +Date: Wed, 2 Dec 2026 13:30:24 +0200<br>
&gt; +Subject: [PATCH 9/9] docker: allow dockerd to connect to pipewire<br>
&gt; +<br>
&gt; +Extend the existing dockerd_connect_user_services<br>
&gt; +tunable to include PipeWire support by adding:<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp; pipewire_stream_connect(dockerd_t)<br>
&gt; +<br>
&gt; +This allows dockerd to communicate with PipeWire user<br>
&gt; +session services when the tunable is enabled.<br>
&gt; +<br>
&gt; +The rule is wrapped in an optional_policy block so it<br>
&gt; +is only applied when the PipeWire policy module is<br>
&gt; +present.<br>
&gt; +<br>
&gt; +This brings PipeWire support in line with the existing<br>
&gt; +PulseAudio and Wayland permissions.<br>
&gt; +<br>
&gt; +Upstream-Status: Backport [<a href=3D"https://github.com/SELinuxProje=
ct/refpolicy/pull/1296" id=3D"OWA1e5d0ee5-ccb8-e796-7888-f1f24b6fe584" clas=
s=3D"OWAAutoLink" data-auth=3D"NotApplicable">https://github.com/SELinuxPro=
ject/refpolicy/pull/1296</a>]<br>
&gt; +<br>
&gt; +Signed-off-by: Kemal Rasim Sh &lt;kshakir@qti.qualcomm.com&gt;<br>
&gt; +---<br>
&gt; + policy/modules/services/docker.te | 6 ++++++<br>
&gt; + 1 file changed, 6 insertions(+)<br>
&gt; +<br>
&gt; +diff --git a/policy/modules/services/docker.te b/policy/modules/servi=
ces/docker.te<br>
&gt; +index c038a7ba3..db6ee3c45 100644<br>
&gt; +--- a/policy/modules/services/docker.te<br>
&gt; ++++ b/policy/modules/services/docker.te<br>
&gt; +@@ -93,6 +93,12 @@ ifdef(`init_systemd',`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; init_stop_generic_units(dockerd_t)<br>
&gt; + ')<br>
&gt; +<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; tunable_policy(`dockerd_connect_user_services',`<=
br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p=
ipewire_stream_connect(dockerd_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++')<br>
&gt; ++<br>
&gt; + optional_policy(`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; tunable_policy(`dockerd_connect_user_service=
s',`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; pulseaudio_stream_connect(dockerd_t)<br>
&gt; +--<br>
&gt; +2.43.0<br>
&gt; +<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy/0010-pipewire-add-po=
licy-for-PipeWire-multimedia-daemon.patch b/recipes-security/refpolicy/refp=
olicy/0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch<br>
&gt; new file mode 100644<br>
&gt; index 0000000..b57a11e<br>
&gt; --- /dev/null<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy/0010-pipewire-add-policy-fo=
r-PipeWire-multimedia-daemon.patch<br>
&gt; @@ -0,0 +1,580 @@<br>
&gt; +From 74cdfe59a8da9493516e1b510f0568fa36d5b75c Mon Sep 17 00:00:00 200=
1<br>
&gt; +From: Chiluka Rohith &lt;rchiluka@qti.qualcomm.com&gt;<br>
&gt; +Date: Thu, 30 Apr 2026 14:59:49 +0530<br>
&gt; +Subject: [PATCH 10/10] pipewire: add policy for PipeWire multimedia d=
aemon<br>
&gt; +<br>
&gt; +Add a new SELinux policy module for the PipeWire multimedia daemon.<b=
r>
&gt; +PipeWire is a low-latency audio/video server that replaces PulseAudio=
<br>
&gt; +and JACK on modern Linux systems.<br>
&gt; +<br>
&gt; +The policy supports two mutually exclusive modes selected at build ti=
me<br>
&gt; +via ifdef(`pipewire_system_service'):<br>
&gt; +<br>
&gt; +User-service mode (default):<br>
&gt; +- userdom_user_application_domain for pipewire_t<br>
&gt; +- Role access via pipewire_role template in .if, called from<br>
&gt; +&nbsp; unprivuser.te and staff.te following the pulseaudio_role patte=
rn<br>
&gt; +- Runtime socket directory under $XDG_RUNTIME_DIR/pipewire via<br>
&gt; +&nbsp; userdom_user_runtime_filetrans<br>
&gt; +- Home state under ~/.local/share/pipewire (pipewire_home_t)<br>
&gt; +- systemd --user integration via systemd_user_daemon_domain and<br>
&gt; +&nbsp; systemd_user_app_status/systemd_user_app_socket_create<br>
&gt; +- Session D-Bus via dbus_all_session_bus_client and<br>
&gt; +&nbsp; dbus_connect_all_session_bus<br>
&gt; +- Validated on Fedora VM (aarch64) in enforcing mode<br>
&gt; +<br>
&gt; +System-service mode (ifdef pipewire_system_service):<br>
&gt; +- init_daemon_domain for pipewire_t<br>
&gt; +- dac_override for /dev/snd/* access when running as system user<br>
&gt; +- Persistent state under /var/lib/pipewire (pipewire_var_lib_t)<br>
&gt; +- Runtime socket under /run/pipewire via files_runtime_filetrans<br>
&gt; +- DMA buffer access via dev_rw_dma_dev<br>
&gt; +- System D-Bus registration via dbus_system_domain<br>
&gt; +<br>
&gt; +Common to both modes:<br>
&gt; +- pipewire_client_t: separate domain for pw-cat and client utilities<=
br>
&gt; +&nbsp; (pw-play, pw-record etc. are symlinks to pw-cat and inherit it=
s label)<br>
&gt; +- ALSA sound device access via dev_read_sound/dev_write_sound<br>
&gt; +- Shared memory (memfd) via pipewire_tmpfs_t for zero-copy audio buff=
ers<br>
&gt; +- sysfs read for hardware discovery, procfs read for scheduling info<=
br>
&gt; +- NSS lookups via auth_use_nsswitch<br>
&gt; +- ALSA config via alsa_read_config (optional)<br>
&gt; +- RTKit scheduling via rtkit_scheduled (optional)<br>
&gt; +- PulseAudio compatibility via pulseaudio_stream_connect (optional)<b=
r>
&gt; +- Suppress harmless /proc scan denials via<br>
&gt; +&nbsp; domain_dontaudit_read_all_domains_state<br>
&gt; +<br>
&gt; +Interfaces added in pipewire.if:<br>
&gt; +- pipewire_role: 4-arg template matching pulseaudio_role pattern<br>
&gt; +- pipewire_stream_connect: connect to daemon socket<br>
&gt; +- pipewire_rw_stream_sockets: post-connect socket I/O<br>
&gt; +- pipewire_rw_tmpfs_files: shared memory buffer access<br>
&gt; +- pipewire_use_fds / pipewire_use_client_fds: fd inheritance<br>
&gt; +- pipewire_domtrans / pipewire_domtrans_client: domain transitions<br=
>
&gt; +- pipewire_read_home_files: read pipewire home content<br>
&gt; +<br>
&gt; +Upstream-Status: Backport [<a href=3D"https://github.com/SELinuxProje=
ct/refpolicy/pull/1109" id=3D"OWA0e2c1d43-3b03-6c61-c8b9-61e7df75c603" clas=
s=3D"OWAAutoLink" data-auth=3D"NotApplicable">https://github.com/SELinuxPro=
ject/refpolicy/pull/1109</a>]<br>
&gt; +<br>
&gt; +Signed-off-by: Chiluka Rohith &lt;rchiluka@qti.qualcomm.com&gt;<br>
&gt; +---<br>
&gt; + policy/modules/apps/pipewire.fc&nbsp;&nbsp;&nbsp; |&nbsp; 21 +++<br>
&gt; + policy/modules/apps/pipewire.if&nbsp;&nbsp;&nbsp; | 225 ++++++++++++=
+++++++++++++++++<br>
&gt; + policy/modules/apps/pipewire.te&nbsp;&nbsp;&nbsp; | 214 ++++++++++++=
+++++++++++++++<br>
&gt; + policy/modules/roles/staff.te&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp;&=
nbsp; 4 +<br>
&gt; + policy/modules/roles/unprivuser.te |&nbsp;&nbsp; 4 +<br>
&gt; + 5 files changed, 468 insertions(+)<br>
&gt; + create mode 100644 policy/modules/apps/pipewire.fc<br>
&gt; + create mode 100644 policy/modules/apps/pipewire.if<br>
&gt; + create mode 100644 policy/modules/apps/pipewire.te<br>
&gt; +<br>
&gt; +diff --git a/policy/modules/apps/pipewire.fc b/policy/modules/apps/pi=
pewire.fc<br>
&gt; +new file mode 100644<br>
&gt; +index 000000000..10276c7d9<br>
&gt; +--- /dev/null<br>
&gt; ++++ b/policy/modules/apps/pipewire.fc<br>
&gt; +@@ -0,0 +1,21 @@<br>
&gt; ++# PipeWire daemon executable.<br>
&gt; ++/usr/bin/pipewire&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; --&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:pi=
pewire_exec_t,s0)<br>
&gt; ++<br>
&gt; ++# pw-cat is a standalone client utility (plays/captures audio via a =
running<br>
&gt; ++# PipeWire daemon); it runs in pipewire_client_t, not pipewire_t.<br=
>
&gt; ++# pw-play, pw-record, pw-midiplay etc. are symlinks to pw-cat and<br=
>
&gt; ++# automatically inherit this label =97 no separate entries needed.<b=
r>
&gt; ++/usr/bin/pw-cat&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:pipewire_client_exe=
c_t,s0)<br>
&gt; ++<br>
&gt; ++# System-service runtime directory (/run/pipewire).<br>
&gt; ++/run/pipewire(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
gen_context(system_u:object_r:pipewire_runtime_t,s0)<br>
&gt; ++<br>
&gt; ++# User-session runtime sockets live under $XDG_RUNTIME_DIR/pipewire =
and are<br>
&gt; ++# labelled at runtime via userdom_user_runtime_filetrans; no static =
entry needed.<br>
&gt; ++<br>
&gt; ++# Persistent system-service state.<br>
&gt; ++/var/lib/pipewire(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; gen_context(system_u:object_r:pipewire_var_lib_=
t,s0)<br>
&gt; ++<br>
&gt; ++# User home configuration and state.<br>
&gt; ++HOME_DIR/\.config/pipewire(/.*)?&nbsp;&nbsp;&nbsp; gen_context(syste=
m_u:object_r:pipewire_home_t,s0)<br>
&gt; ++HOME_DIR/\.local/share/pipewire(/.*)?&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp; gen_context(system_u:object_r:pipewire_home_t,s0)<br>
&gt; +diff --git a/policy/modules/apps/pipewire.if b/policy/modules/apps/pi=
pewire.if<br>
&gt; +new file mode 100644<br>
&gt; +index 000000000..f24a7466f<br>
&gt; +--- /dev/null<br>
&gt; ++++ b/policy/modules/apps/pipewire.if<br>
&gt; +@@ -0,0 +1,225 @@<br>
&gt; ++## &lt;summary&gt;PipeWire multimedia daemon.&lt;/summary&gt;<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Role access for PipeWire (user-service mode).<br>
&gt; ++##&nbsp; Call this from unprivuser.te / staff.te in the same<br>
&gt; ++##&nbsp; way pulseaudio_role is called.<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;role_prefix&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; The prefix of the user role (e.g., &quot;user&quot; for use=
r_r).<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++## &lt;param name=3D&quot;user_domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; User domain for the role (e.g., user_t).<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++## &lt;param name=3D&quot;user_exec_domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; User exec domain for execute and transition access<br>
&gt; ++##&nbsp; (e.g., user_application_exec_domain).<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++## &lt;param name=3D&quot;role&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Role allowed access (e.g., user_r).<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++template(`pipewire_role',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; a=
ttribute_role pipewire_roles;<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_t, pipewire_exec_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_client_t, pipewire_client_exec_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_home_t, pipewire_tmpfs_t, pipewire_runtime_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; roleattribute $4 pipewire_roles;<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; domtrans_pattern($2, pipewire_exec_t, pipewire_t)=
<br>
&gt; ++&nbsp;&nbsp;&nbsp; domtrans_pattern($3, pipewire_exec_t, pipewire_t)=
<br>
&gt; ++&nbsp;&nbsp;&nbsp; domtrans_pattern($2, pipewire_client_exec_t, pipe=
wire_client_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; domtrans_pattern($3, pipewire_client_exec_t, pipe=
wire_client_t)<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $3 pipewire_t:process { ptrace signal_perms=
 };<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $3 pipewire_t:fd use;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ps_process_pattern($3, pipewire_t)<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow pipewire_t $3:unix_stream_socket connectto;=
<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow pipewire_t $3:process signull;<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Allow the user domain to manage and relabel pip=
ewire home state files<br>
&gt; ++&nbsp;&nbsp;&nbsp; # (e.g. restorecon after reinstall, stale file cl=
eanup).<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $2 pipewire_home_t:dir { manage_dir_perms r=
elabel_dir_perms };<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $2 pipewire_home_t:file { mmap_manage_file_=
perms relabel_file_perms };<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $2 pipewire_home_t:lnk_file { manage_lnk_fi=
le_perms relabel_lnk_file_perms };<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Allow the user domain to manage and relabel run=
time sock files<br>
&gt; ++&nbsp;&nbsp;&nbsp; # (e.g. stale socket cleanup after daemon crash).=
<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $2 pipewire_runtime_t:dir { manage_dir_perm=
s relabel_dir_perms };<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $2 pipewire_runtime_t:sock_file { manage_so=
ck_file_perms relabel_sock_file_perms };<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Allow the user domain to manage shared memory f=
iles created by the daemon.<br>
&gt; ++&nbsp;&nbsp;&nbsp; pipewire_mmap_rw_tmpfs_files($2)<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $2 pipewire_tmpfs_t:file relabel_file_perms=
;<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s=
ystemd_user_app_status($1, pipewire_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s=
ystemd_user_app_socket_create($1, pipewire_t, pipewire_runtime_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Execute a domain transition to run the PipeWire daemon.<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed to transition.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_domtrans',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_t, pipewire_exec_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; corecmd_search_bin($1)<br>
&gt; ++&nbsp;&nbsp;&nbsp; domtrans_pattern($1, pipewire_exec_t, pipewire_t)=
<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Execute a domain transition to run a PipeWire client utilit=
y<br>
&gt; ++##&nbsp; (e.g. pw-cat).<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed to transition.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_domtrans_client',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_client_t, pipewire_client_exec_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; corecmd_search_bin($1)<br>
&gt; ++&nbsp;&nbsp;&nbsp; domtrans_pattern($1, pipewire_client_exec_t, pipe=
wire_client_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Connect to the PipeWire daemon over a Unix stream socket.<b=
r>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed access.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_stream_connect',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_t, pipewire_runtime_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; files_search_runtime($1)<br>
&gt; ++&nbsp;&nbsp;&nbsp; stream_connect_pattern($1, pipewire_runtime_t, pi=
pewire_runtime_t, pipewire_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Read and write connected PipeWire daemon stream sockets.<br=
>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed access.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_rw_stream_sockets',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $1 pipewire_t:unix_stream_socket rw_socket_=
perms;<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Allow a domain to use file descriptors passed from PipeWire=
.<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed access.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_use_fds',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $1 pipewire_t:fd use;<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Use file descriptors inherited from PipeWire clients.<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed access.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_use_client_fds',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_client_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow $1 pipewire_client_t:fd use;<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Allow a domain to read, write, and map PipeWire shared memo=
ry (tmpfs) files.<br>
&gt; ++##&nbsp; These are memfd files passed between the daemon and its cli=
ents for<br>
&gt; ++##&nbsp; zero-copy audio buffer sharing.<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed access.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_mmap_rw_tmpfs_files',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_tmpfs_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; fs_search_tmpfs($1)<br>
&gt; ++&nbsp;&nbsp;&nbsp; mmap_rw_files_pattern($1, pipewire_tmpfs_t, pipew=
ire_tmpfs_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++## &lt;summary&gt;<br>
&gt; ++##&nbsp; Allow a domain to read PipeWire home directory content.<br>
&gt; ++## &lt;/summary&gt;<br>
&gt; ++## &lt;param name=3D&quot;domain&quot;&gt;<br>
&gt; ++##&nbsp; &lt;summary&gt;<br>
&gt; ++##&nbsp; Domain allowed access.<br>
&gt; ++##&nbsp; &lt;/summary&gt;<br>
&gt; ++## &lt;/param&gt;<br>
&gt; ++#<br>
&gt; ++interface(`pipewire_read_home_files',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; gen_require(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; t=
ype pipewire_home_t;<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; userdom_search_user_home_dirs($1)<br>
&gt; ++&nbsp;&nbsp;&nbsp; read_files_pattern($1, pipewire_home_t, pipewire_=
home_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; read_lnk_files_pattern($1, pipewire_home_t, pipew=
ire_home_t)<br>
&gt; ++')<br>
&gt; +diff --git a/policy/modules/apps/pipewire.te b/policy/modules/apps/pi=
pewire.te<br>
&gt; +new file mode 100644<br>
&gt; +index 000000000..a30e2da62<br>
&gt; +--- /dev/null<br>
&gt; ++++ b/policy/modules/apps/pipewire.te<br>
&gt; +@@ -0,0 +1,214 @@<br>
&gt; ++policy_module(pipewire)<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++#<br>
&gt; ++# Declarations<br>
&gt; ++#<br>
&gt; ++<br>
&gt; ++## &lt;desc&gt;<br>
&gt; ++##&nbsp; &lt;p&gt;<br>
&gt; ++##&nbsp; Run PipeWire as a system-wide daemon launched by the system=
d system<br>
&gt; ++##&nbsp; instance.&nbsp; When false (default), PipeWire runs as a pe=
r-user session<br>
&gt; ++##&nbsp; service launched by systemd --user.<br>
&gt; ++##&nbsp; Define pipewire_system_service at build time to enable syst=
em-service mode.<br>
&gt; ++##&nbsp; &lt;/p&gt;<br>
&gt; ++## &lt;/desc&gt;<br>
&gt; ++<br>
&gt; ++attribute_role pipewire_roles;<br>
&gt; ++<br>
&gt; ++#<br>
&gt; ++# pipewire_t =97 the PipeWire multimedia daemon.<br>
&gt; ++#<br>
&gt; ++type pipewire_t;<br>
&gt; ++type pipewire_exec_t;<br>
&gt; ++ifdef(`pipewire_system_service',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; init_daemon_domain(pipewire_t, pipewire_exec_t)<b=
r>
&gt; ++',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; userdom_user_application_domain(pipewire_t, pipew=
ire_exec_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; role pipewire_roles types pipewire_t;<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++#<br>
&gt; ++# pipewire_client_t =97 domain for pw-cat and other PipeWire client =
utilities.<br>
&gt; ++# pw-cat, pw-play, pw-record, etc. are standalone clients that conne=
ct to a<br>
&gt; ++# running PipeWire daemon; they are separate programs and must not r=
un in<br>
&gt; ++# pipewire_t.<br>
&gt; ++#<br>
&gt; ++type pipewire_client_t;<br>
&gt; ++type pipewire_client_exec_t;<br>
&gt; ++userdom_user_application_domain(pipewire_client_t, pipewire_client_e=
xec_t)<br>
&gt; ++role pipewire_roles types pipewire_client_t;<br>
&gt; ++<br>
&gt; ++type pipewire_home_t alias pipewire_var_lib_t;<br>
&gt; ++userdom_user_home_content(pipewire_home_t)<br>
&gt; ++<br>
&gt; ++type pipewire_runtime_t;<br>
&gt; ++files_runtime_file(pipewire_runtime_t)<br>
&gt; ++<br>
&gt; ++type pipewire_tmpfs_t;<br>
&gt; ++userdom_user_tmpfs_file(pipewire_tmpfs_t)<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++#<br>
&gt; ++# pipewire_t =97 common policy (both system and user instances)<br>
&gt; ++#<br>
&gt; ++<br>
&gt; ++allow pipewire_t self:capability sys_nice;<br>
&gt; ++allow pipewire_t self:process { getsched setsched signal sigchld };<=
br>
&gt; ++allow pipewire_t self:fifo_file rw_fifo_file_perms;<br>
&gt; ++allow pipewire_t self:unix_stream_socket { create_stream_socket_perm=
s connectto };<br>
&gt; ++<br>
&gt; ++# Manage the daemon's own runtime socket/pid directory.<br>
&gt; ++manage_dirs_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtime=
_t)<br>
&gt; ++manage_files_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtim=
e_t)<br>
&gt; ++manage_sock_files_pattern(pipewire_t, pipewire_runtime_t, pipewire_r=
untime_t)<br>
&gt; ++<br>
&gt; ++# Shared memory (memfd) files passed to clients via file-descriptor =
passing<br>
&gt; ++# for zero-copy audio buffer sharing.<br>
&gt; ++mmap_manage_files_pattern(pipewire_t, pipewire_tmpfs_t, pipewire_tmp=
fs_t)<br>
&gt; ++fs_tmpfs_filetrans(pipewire_t, pipewire_tmpfs_t, file)<br>
&gt; ++<br>
&gt; ++# Audio hardware access.<br>
&gt; ++dev_read_sound(pipewire_t)<br>
&gt; ++dev_write_sound(pipewire_t)<br>
&gt; ++<br>
&gt; ++# Device enumeration via sysfs (discovering ALSA/USB audio devices a=
t startup).<br>
&gt; ++dev_read_sysfs(pipewire_t)<br>
&gt; ++<br>
&gt; ++# Suppress noisy denials when PipeWire probes /proc/&lt;pid&gt;/stat=
us of other<br>
&gt; ++# processes during client enumeration; these are harmless stat-only =
calls.<br>
&gt; ++domain_dontaudit_read_all_domains_state(pipewire_t)<br>
&gt; ++<br>
&gt; ++# Read /proc state for scheduling and memory info.<br>
&gt; ++kernel_read_system_state(pipewire_t)<br>
&gt; ++<br>
&gt; ++files_read_etc_files(pipewire_t)<br>
&gt; ++files_read_usr_files(pipewire_t)<br>
&gt; ++files_map_usr_files(pipewire_t)<br>
&gt; ++<br>
&gt; ++logging_send_syslog_msg(pipewire_t)<br>
&gt; ++<br>
&gt; ++miscfiles_read_localization(pipewire_t)<br>
&gt; ++<br>
&gt; ++# NSS/name-service lookups to resolve user names for session ownersh=
ip checks.<br>
&gt; ++auth_use_nsswitch(pipewire_t)<br>
&gt; ++<br>
&gt; ++# ALSA configuration files (/etc/alsa/*, ~/.asoundrc).<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; alsa_read_config(pipewire_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++# PulseAudio compatibility layer (pipewire-pulse connects to PulseAu=
dio clients).<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; pulseaudio_stream_connect(pipewire_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++# Real-time scheduling priority via rtkit-daemon.<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; rtkit_scheduled(pipewire_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++# Read systemd journal for log correlation.<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; systemd_read_journal_files(pipewire_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++#<br>
&gt; ++# pipewire_t =97 system-service-only policy<br>
&gt; ++#<br>
&gt; ++<br>
&gt; ++ifdef(`pipewire_system_service',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; # CAP_DAC_OVERRIDE is required to open /dev/snd/*=
 devices that are owned<br>
&gt; ++&nbsp;&nbsp;&nbsp; # by root:audio when PipeWire runs as a system-wi=
de daemon (not as the<br>
&gt; ++&nbsp;&nbsp;&nbsp; # session user).<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow pipewire_t self:capability dac_override;<br=
>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Persistent state directory under /var/lib/pipew=
ire.<br>
&gt; ++&nbsp;&nbsp;&nbsp; manage_dirs_pattern(pipewire_t, pipewire_var_lib_=
t, pipewire_var_lib_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; manage_files_pattern(pipewire_t, pipewire_var_lib=
_t, pipewire_var_lib_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; files_var_lib_filetrans(pipewire_t, pipewire_var_=
lib_t, { dir file })<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Runtime socket/pid directory transition under /=
run/pipewire.<br>
&gt; ++&nbsp;&nbsp;&nbsp; files_runtime_filetrans(pipewire_t, pipewire_runt=
ime_t, dir, &quot;pipewire&quot;)<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # DMA buffer access for zero-copy audio with hard=
ware that supports it<br>
&gt; ++&nbsp;&nbsp;&nbsp; # (e.g. /dev/dma_heap on newer kernels).<br>
&gt; ++&nbsp;&nbsp;&nbsp; dev_rw_dma_dev(pipewire_t)<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # System D-Bus registration (org.PipeWire.* servi=
ce name on the system bus).<br>
&gt; ++&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; d=
bus_system_domain(pipewire_t, pipewire_exec_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++#<br>
&gt; ++# pipewire_t =97 user-service-only policy<br>
&gt; ++#<br>
&gt; ++<br>
&gt; ++ifndef(`pipewire_system_service',`<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Home directory state (~/.local/share/pipewire).=
<br>
&gt; ++&nbsp;&nbsp;&nbsp; # mmap_manage_file_perms includes map permission =
needed for config file mmap.<br>
&gt; ++&nbsp;&nbsp;&nbsp; manage_dirs_pattern(pipewire_t, pipewire_home_t, =
pipewire_home_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; allow pipewire_t pipewire_home_t:file mmap_manage=
_file_perms;<br>
&gt; ++&nbsp;&nbsp;&nbsp; manage_lnk_files_pattern(pipewire_t, pipewire_hom=
e_t, pipewire_home_t)<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Runtime socket directory transition under $XDG_=
RUNTIME_DIR/pipewire.<br>
&gt; ++&nbsp;&nbsp;&nbsp; userdom_user_runtime_filetrans(pipewire_t, pipewi=
re_runtime_t, dir, &quot;pipewire&quot;)<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Session D-Bus (register org.PipeWire.* on the p=
er-user session bus).<br>
&gt; ++&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; d=
bus_all_session_bus_client(pipewire_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; d=
bus_connect_all_session_bus(pipewire_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; ++&nbsp;&nbsp;&nbsp; # Allow systemd --user to start the user-service =
instance.<br>
&gt; ++&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s=
ystemd_user_daemon_domain(user, pipewire_exec_t, pipewire_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s=
ystemd_user_daemon_domain(staff, pipewire_exec_t, pipewire_t)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++########################################<br>
&gt; ++#<br>
&gt; ++# pipewire_client_t =97 pw-cat and other client utilities<br>
&gt; ++#<br>
&gt; ++# pw-cat is a standalone client that connects to a running PipeWire =
daemon<br>
&gt; ++# to play back or capture audio; it does not implement the daemon it=
self.<br>
&gt; ++#<br>
&gt; ++<br>
&gt; ++allow pipewire_client_t self:process { getsched signal };<br>
&gt; ++allow pipewire_client_t self:fifo_file rw_fifo_file_perms;<br>
&gt; ++allow pipewire_client_t self:unix_stream_socket { create_stream_sock=
et_perms connectto };<br>
&gt; ++<br>
&gt; ++auth_use_nsswitch(pipewire_client_t)<br>
&gt; ++<br>
&gt; ++files_read_usr_files(pipewire_client_t)<br>
&gt; ++files_map_usr_files(pipewire_client_t)<br>
&gt; ++<br>
&gt; ++kernel_read_system_state(pipewire_client_t)<br>
&gt; ++<br>
&gt; ++miscfiles_read_localization(pipewire_client_t)<br>
&gt; ++<br>
&gt; ++# Connect to the PipeWire daemon socket and map its shared memory bu=
ffers.<br>
&gt; ++pipewire_stream_connect(pipewire_client_t)<br>
&gt; ++pipewire_rw_stream_sockets(pipewire_client_t)<br>
&gt; ++pipewire_mmap_rw_tmpfs_files(pipewire_client_t)<br>
&gt; ++pipewire_use_fds(pipewire_client_t)<br>
&gt; ++pipewire_use_client_fds(pipewire_t)<br>
&gt; ++<br>
&gt; ++# Read media files from the user's home, and allow capture tools suc=
h as<br>
&gt; ++# pw-record to manage user-selected output files in /tmp.<br>
&gt; ++userdom_read_user_home_content_files(pipewire_client_t)<br>
&gt; ++userdom_manage_user_tmp_files(pipewire_client_t)<br>
&gt; ++userdom_tmp_filetrans_user_tmp(pipewire_client_t, file)<br>
&gt; ++<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; alsa_read_config(pipewire_client_t)<br>
&gt; ++')<br>
&gt; ++<br>
&gt; ++optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp; dbus_all_session_bus_client(pipewire_client_t)<br=
>
&gt; ++&nbsp;&nbsp;&nbsp; dbus_connect_all_session_bus(pipewire_client_t)<b=
r>
&gt; ++')<br>
&gt; +diff --git a/policy/modules/roles/staff.te b/policy/modules/roles/sta=
ff.te<br>
&gt; +index b464dc219..dfd4bfca8 100644<br>
&gt; +--- a/policy/modules/roles/staff.te<br>
&gt; ++++ b/policy/modules/roles/staff.te<br>
&gt; +@@ -166,6 +166,10 @@ ifndef(`distro_redhat',`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; pulseaudio_role(staff, staff_t, staff_application_exec_domain, staff_r)=
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ')<br>
&gt; +<br>
&gt; ++&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p=
ipewire_role(staff, staff_t, staff_application_exec_domain, staff_r)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; pyzor_role(staff, staff_t, staff_application_exec_domain, staff_r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ')<br>
&gt; +diff --git a/policy/modules/roles/unprivuser.te b/policy/modules/role=
s/unprivuser.te<br>
&gt; +index d8d0e0278..888950f7c 100644<br>
&gt; +--- a/policy/modules/roles/unprivuser.te<br>
&gt; ++++ b/policy/modules/roles/unprivuser.te<br>
&gt; +@@ -134,6 +134,10 @@ ifndef(`distro_redhat',`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; pulseaudio_role(user, user_t, user_application_exec_domain, user_r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ')<br>
&gt; +<br>
&gt; ++&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; ++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p=
ipewire_role(user, user_t, user_application_exec_domain, user_r)<br>
&gt; ++&nbsp;&nbsp;&nbsp; ')<br>
&gt; ++<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; optional_policy(`<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; pyzor_role(user, user_t, user_application_exec_domain, user_r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ')<br>
&gt; +--<br>
&gt; +2.43.0<br>
&gt; +<br>
<br>
</div>
</body>
</html>

--_000_PH0PR02MB7416E8DD347BB8E841BF6C7CBE562PH0PR02MB7416namp_--
