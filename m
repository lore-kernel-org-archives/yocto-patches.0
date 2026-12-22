Received: from SY8PR01CU002.outbound.protection.outlook.com (SY8PR01CU002.outbound.protection.outlook.com [52.103.72.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74721.1797945007825443282
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 05:10:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@hotmail.com header.s=selector1 header.b=XRU1Ltb7;
 spf=pass (domain: hotmail.com, ip: 52.103.72.22, mailfrom: yanglei_fage@hotmail.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rDCf+yEjngfDQR+wKCMMlidDmkrUDNpypcj8J7fHwdZlPHOk8qFrIcd/PEBCY1nsj/y7qPPJxWXiL3fpqJmdJmlYlqxhLr922urLzAT8eSQwatxStOcoAQDGt6o8yYX+7EE8rsh8ggQdpuGQQlEgf3fQvqEzgaGCnHGAfU9R5LB5gbJ3gdBH1DgNlkzwLP4bkHK+vZzukDDQM4OCMULxPTzV5T1NYlDREYkkHtU3Si/UlRzIKq1rBkPwBtWKdM38X15Kgv1IgED6isWC6CQ5QvFjNcS452/9jL1cOBz8Ds3i8MEW+pqA475ZsOKdB9PShqDNk1JbZnXuj80Q0Dhzpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=upHpUqmB29+WWA7wxQW8kLX3rwq3z3goWaS9xtx2YPY=;
 b=VpW2tFj4BuGeGS7oqgEM9W61fox+6kBHI7Q+ftJuCVHIzrqEUIGbKoTIaZkt/CaEua5O0v7/WTun/2UqnoezEUrL6d+kb7IPTpSHqSyC6r3CsbbPHI728y0ASmc+rGxxdZLzScQtL1zJloU1SEnJnNCI4YY5iX419gyvxyQtX2nrj96KxJ+K6y21DLc6X3rCKKRiKMrE1BWcKgYzsAp/6AuWuqlZAe/6Q/duntWshFC53K1EFsTlhuuUcINUhHrbdWHzsPSUMRjsxcqoaLW0fSIw72KBbm+j/ZYp4SEKYOL+GraP67IQAeEAgQrHHmexkeL0CFp6+rag26Q0cKrc5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=upHpUqmB29+WWA7wxQW8kLX3rwq3z3goWaS9xtx2YPY=;
 b=XRU1Ltb7/Af5aEAqEa8YfJx672c3N4klBFa+xkU3eQpUuydvllnSIJqnSyDpgvv0Mqsi87Tq7g0pSbbGQaw8jENeZRyxpTWyLHBhypjt6nuvZey2cUGgMPsg/YnCa43tdFojnQXn2Cn0chFCrerOKr8hxizbi5BkvtlzW2f5iWePeCoWQvuUFO2jHnMa4HGdQLD7EhGIJTgrn/W+bBLYOHr2Rz+oZTl5W8WVOdvTdVz1vfvXVTTYlTASwXr+leSWIsw93p8q6BgmejBh1yoa4+jeCJNlceZadxcnbyIEqjznBy+hgcY974e1AWNXNeTss7HjSkWg2OJJtEL2q6rkgw==
Received: from SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:281::20)
 by SY8P300MB0269.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:267::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 13:10:02 +0000
Received: from SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
 ([fe80::3ebf:7be5:cf76:5af0]) by SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
 ([fe80::3ebf:7be5:cf76:5af0%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 13:10:02 +0000
From: yang lei <yanglei_fage@hotmail.com>
To: "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
CC: Trevor Woerner <twoerner@gmail.com>
Subject: [meta-rockchip][PATCH] rockchip-gpt-img: preserve the backup GPT when
 writing the rootfs
Thread-Topic: [meta-rockchip][PATCH] rockchip-gpt-img: preserve the backup GPT
 when writing the rootfs
Thread-Index: AQHdkhXBzLDXiimKnEqCDwlSKLJ6kw==
Date: Tue, 22 Dec 2026 13:10:02 +0000
Message-ID: <20261222130956.3070984-1-yanglei_fage@hotmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY0P300MB0964:EE_|SY8P300MB0269:EE_
x-ms-office365-filtering-correlation-id: f524696e-0985-4f08-c08a-08df602ce3a9
x-microsoft-antispam: BCL:0;ARA:14566002|55001999006|24021099003|25031999004|15080799012|25010399006|51005399006|31061999003|38102599003|8062599012|19110799012|8060799015|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info: =?utf-8?B?M3RrMU5HQWxMcWxkOEpsUFh3Y0UydlhQeVNWd01pSXlTOXlVZDlCVFZnMW1L?=
 =?utf-8?B?Nyt5WUZNN0JmclB5T1hTNVB4SXVTWFpEUmUydE8wajJIR1V3YnpuN3JQZi8r?=
 =?utf-8?B?dEMxb1VjaXRhVnNLZHU4OWtYUk5VaGVka2kzZEhMdHNkN2xpaVM3NE5vQWlS?=
 =?utf-8?B?aTlRTjJwQ05nZ2JrU3dLT2FnendMTU5ISW9pTkhaZVFKRlpCUVcvSlZoZURE?=
 =?utf-8?B?SXRaWG44RGc4UE5GZnFlaVBCa3EveklQSUJHbnBYeHV3ejM1c0E2bmh5UmV1?=
 =?utf-8?B?RTREN3FrYm9VaHVEYlozRk9zM3FScEVsVklmUUhBQk8rbTFOUDZLNmc2ei9n?=
 =?utf-8?B?MzYyODlUNTZuSVIyZ05YVXhrNUgzQTBxeEppMjI4OXVVT2U5eHQzWHBEVEZH?=
 =?utf-8?B?M00wZTF2cDdpOEdBVUl2TGhJanNHQ3dOTUExeEFhUVBlOCs5S1ZOYTFDdVVP?=
 =?utf-8?B?Y3VqSFZVMVlMM3ZmazFMVEpaWWdLaU1Cd0Mwc2p5bXFSbHN2enBDL2lFYU9H?=
 =?utf-8?B?TkVtd05LNGU5OS83S290M2VOdG50RnVla2ZibzZoZnk4SnFwUWRXbWwwWFVL?=
 =?utf-8?B?djNON1NhK0k2aVIxTW80aFpYR3ZIS051Y29QbFY0T2VGMm9lZWsvc3VXMy9U?=
 =?utf-8?B?WkY4MXVGeDY2cCswUVZubFBIL0p4NzBVZ0pwRUNVUW15WUorWTRBdXJXeW5w?=
 =?utf-8?B?VmpHdzI3TTdOcjM1NEtadkJ4d0UzYmRabzlmVmZmVTl6OCtpTnBZWVhiUFZs?=
 =?utf-8?B?RCtLRGZBaHVUdS9PV1dkL1VORWd2Q0IzaC9ZVDFocU5tbWlBTG56bXM3VkpO?=
 =?utf-8?B?OVVIMmZaUEhkR0ovR2hJSXVHSEhhODJxQklHa2JqTmhiSkh4TkZCeE5wYyti?=
 =?utf-8?B?ZCtVQlNFb0UvSnZpYVY3dHNyWEF4YVBPdW5qVGRZYnhVczNtUG5tNWRyV2w2?=
 =?utf-8?B?eENtNEg5QjFOVHAwaUZFMlNjeTdGNk1FYWZKYTgxVGltVnJwbXpTRVlBRVE3?=
 =?utf-8?B?WUV6eU5jK0hTbmdSQmszVDRFV1FxcmlLUFkydklsdmxWRW9nVW9XdFFsQ3d5?=
 =?utf-8?B?WHhLMWhXeXFDenlreUdWV25CRUpDSGR6K0hvd1d6Y0dpdlkvME1VcjI3NGhB?=
 =?utf-8?B?MjVEU3FUWjdXWVVaOXJCRnJHVzNRZFMxSXowT3BkL2RqYWx1SU5WcjVET2Fr?=
 =?utf-8?B?elZZZ2c0a2pnMGVIVWk2OU1pTmRHeEkrYVdQa2QzbVg0K1ljNEF3Tm9ZL0px?=
 =?utf-8?B?STF4aENEYVVUMGRkRHZTNjJzaUwrVlc2QlVQTjVreEFtMjM1ZEVXdjBkMTFl?=
 =?utf-8?B?TlB1Ly9rN0tZaHRydUQzZVIrM3BUdmFIZWFPTG5YSVJGRkdoOEw1S3RSdFht?=
 =?utf-8?B?ZkJjSGg0dkpGU0E9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NWV5NWxZekxRVi8rSzcvS1c1TXR5blVZbi9ONWI1RE9aaVpvV0dOOFhSVk5D?=
 =?utf-8?B?RFJoZ2NZSlVKcDI3elFlTUJENm9xN1NmeE1qODdDUExWNUNFWFJEODdQQUVk?=
 =?utf-8?B?Z2VEeVpsRXNJWWt6M0hiaVIvdkNWdGYvREJFZlFzZ1BIOW9VSEJyN0ZpZzdD?=
 =?utf-8?B?ZGJPak1keWwvSGwwR2lQd2J0Y1dLMUVyVUxXMUZHaGNjaUJoYnNNSzdxYkl2?=
 =?utf-8?B?ZXVMR09jZElVRzMxRXBUdzBES0R5RGF2WG1nTVp6R1pjMDBnREVadUswem9T?=
 =?utf-8?B?amVSS0VEVFV3T3MzZXZEZUVjbE9PTW1CSlZ2aElMRnk1c2JvUWluZWhnOEZw?=
 =?utf-8?B?NEw5VVJLY1p0L2p4WnpyKzc5ZnBoSE1Pb2llckNPQ0hzUEt5MVZ2SVhGdWdm?=
 =?utf-8?B?elJSRHVOeXMxTUJ5cG12U0VoQjduMFIwSmF2UjVMUk8vaHc0d3VCMW9DTm1M?=
 =?utf-8?B?R1IwQi9LWUd3UTFETW95OThnNVlFVDdZd21YMXJPRmZLdjgrdkNCY3MzRDJh?=
 =?utf-8?B?djhCSWJDckJTbDhpVjkrQmJDcWxvdXpsaXhnVDVGSnF1dTc3ZzFOSXc1Mjda?=
 =?utf-8?B?V0dRRGRUN1lldVIzaUZ5Q0ZBYURVVmY0Y2JxeEtqMzhmYlh5ZW1Lc0ZOeVNJ?=
 =?utf-8?B?dVpYUWxOVWJzV0Rkd3FYVnNmK2UyVjVvUVZ4RDQyYWk4QUY5bllkcTZLMnBY?=
 =?utf-8?B?QVVXQWVzbmR6bnl6ekVEaGlrSFl2Q1piWlRjeDBKbTlVclFSWUkwMWNxNHZw?=
 =?utf-8?B?dytZWm9JMjBwQ1hieGJwaG1rbGVxeW5EREdyQmsxa1NpUmh3THdnaXc4d1Jh?=
 =?utf-8?B?QVNqVjB5blRlOTJadU1DN3JjcnU0NW9SdkNrVCtYZDZVRS9zYlVxVFAvL1FB?=
 =?utf-8?B?Wi9sK0ZpeElCaUJKamxRY2Q3Q3RYUHpMNXd4cXd5YVFOVW1jdlZySWNiYXIv?=
 =?utf-8?B?VmZ0ZHFUZ2x0RzJIcjNPRFZWcUhEQ1BENkJ0aHpTd2daRGRZOHhKSE1pVWdJ?=
 =?utf-8?B?OUNwNFZsekdmVTRGYWxXUWdDbHpGQ1FHVXFNaThyQVd2WHc5T2M4NFg0WXh6?=
 =?utf-8?B?Q0R0NzZXQklFcVlUeHVQMklmSlBnYVNOK0c0dk9ucTdndDJ1NVk4RGNzSzVZ?=
 =?utf-8?B?QVJ3MUZSNXJLWDNycG5BcWsvKzFVRW9ZYlU4VUY1VjRmQnk3NzExMmgzZjBz?=
 =?utf-8?B?Uk8yeTkwT0VhdlA1RE90ZS9WSkovQWU0UWJwYm1TbndNc3RFNjl1K2h5RkU2?=
 =?utf-8?B?eEF6ak1xaGtxeVRXNytFMHlqVkdJcTdtSUhGNmZYcHBBYUxuQ05mdXZwVTBa?=
 =?utf-8?B?Y3V0ajI3ajBuWWx5S044NlVUd0JmR0ZzNFNaQ3NnN21RbmhkbHBZRE1taXUr?=
 =?utf-8?B?VTZyVnl6YmgzTDRTTTJHNzBNbDZGSmZ0VDk5ZkI0cmNkZUFyM0lvQnBWUC85?=
 =?utf-8?B?NklhWlFON3NyaUt4Z0Z2Mm9XM0thRExwN3plZm4waDZoU2tuZGRGeVJycjhz?=
 =?utf-8?B?TytGTTgxTVIxdEtsWXNOVjJha01PZUpHbnFIem5GVzV2N1NydTZBc2piZzdo?=
 =?utf-8?B?NmNrc0VWaHBJMmNpWWZGcnMvZUVjZHR6VXQzalk3enJNbk4rVmh1WnBoS3Jh?=
 =?utf-8?B?ZFkwa0FLOXU2Zmx3TkVUbS9DckI2dzZrTmZkMEwzWjYrZEZ3NitNVHRGNXlT?=
 =?utf-8?B?WUtPZTNmSVIreC8zMFd6ZFlabEc3RHlmU0JyRXlYMW5EYUd5QlM5THRQWGRr?=
 =?utf-8?B?VlhIek9NcjhHaXg5MUFPTHRmMDdsM2ZxdzZBbWt2MktKQnVxUmo1bjluVUtK?=
 =?utf-8?B?STA1WmowdERCTWx5WS9KVDlmU2pFUVBxQXd3a2M0UWRrMkRsZlErYzlOa0lJ?=
 =?utf-8?Q?BxStiQ95/gUeS?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: f524696e-0985-4f08-c08a-08df602ce3a9
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 13:10:02.4048
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0269
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 13:10:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5793

QnkgZGVmYXVsdCwgZGQgdHJ1bmNhdGVzIHRoZSBkaXNrIGltYWdlIGF0IHRoZSBlbmQgb2YgdGhl
IHJvb3QNCmZpbGVzeXN0ZW0sIHJlbW92aW5nIHRoZSBiYWNrdXAgR1BULiBVc2UgY29udj1ub3Ry
dW5jIHRvIHByZXNlcnZlDQp0aGUgaW1hZ2Ugc2l6ZSBhbmQgcGFydGl0aW9uIHRhYmxlIGNyZWF0
ZWQgYnkgcGFydGVkLg0KDQpTaWduZWQtb2ZmLWJ5OiBMZWkgWWFuZyA8eWFuZ2xlaV9mYWdlQGhv
dG1haWwuY29tPg0KLS0tDQogY2xhc3Nlcy9yb2NrY2hpcC1ncHQtaW1nLmJiY2xhc3MgfCAyICst
DQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYg
LS1naXQgYS9jbGFzc2VzL3JvY2tjaGlwLWdwdC1pbWcuYmJjbGFzcyBiL2NsYXNzZXMvcm9ja2No
aXAtZ3B0LWltZy5iYmNsYXNzDQppbmRleCAxZWVmNGZmLi5kYjE5ZWEzIDEwMDY0NA0KLS0tIGEv
Y2xhc3Nlcy9yb2NrY2hpcC1ncHQtaW1nLmJiY2xhc3MNCisrKyBiL2NsYXNzZXMvcm9ja2NoaXAt
Z3B0LWltZy5iYmNsYXNzDQpAQCAtMTMwLDcgKzEzMCw3IEBAIEVPRg0KIAlkZCBpZj0ke1dPUktE
SVJ9LyR7Qk9PVF9JTUd9IG9mPSR7R1BUSU1HfSBjb252PW5vdHJ1bmMsZnN5bmMgc2Vlaz0ke0JP
T1RfU1RBUlR9DQogDQogCSMgQnVybiBSb290ZnMgUGFydGl0aW9uDQotCWRkIGlmPSR7SU1HX1JP
T1RGU30gb2Y9JHtHUFRJTUd9IHNlZWs9JHtST09URlNfU1RBUlR9DQorCWRkIGlmPSR7SU1HX1JP
T1RGU30gb2Y9JHtHUFRJTUd9IGNvbnY9bm90cnVuYyBzZWVrPSR7Uk9PVEZTX1NUQVJUfQ0KIA0K
IH0NCiANCg==
