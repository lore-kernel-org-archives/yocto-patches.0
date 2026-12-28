Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32712.1798472627140628659
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 07:43:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=MpZ4QdCn;
 spf=pass (domain: axis.com, ip: 52.101.66.62, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fpUqhUW6jAntVl27rq+Ma2cGMs23FCFqPJFZsjMADhAZXy+76LwBXTRUCX3xSuOHVxwzpSYc0RmBWokrdlwMMD+x73rjU1HTBEmas21bXIWpKTRwWAgxqBQFGAyG0G6rF6xCP95qvX8n5HR/kJP50JrOnMWi+gsS9v75lHIZ10PsQtqLhTrJj4WKpNVsUnlsaL95TRiiy67ApAMpsfm+ABpEWN/9OIIY3LkWwsSmxXimuS3JImrI+ZvtK7BSCdwKGMGSscCXMkQTyfu4dd78RJIHMOQW1hwkhR/3jGTx401HHq0thu9BWyttrtpRAA2WhJ7jcQmr9Dq1ctWeBkGUUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qP1N093uRRJLpvz7BOS8a3WMK7+LbiaWe69mpd3qLzY=;
 b=i/q2tXeEoEWIYtqsfEZpHIkusf3ucoT71K3kaofNjpYc0uv32Aoe1EYQtQ8WUHNOGjRCb09+OkahWHcZEaD3mBp/1kKv9vYeR1VX/Oed54Mue/Hu5F9AqhRxRCxIlkEH0UwnO6qsn2qSRUPsutrX5Z+TbONlyQCVwUV4BbLFdcz/aWuM8ymwMxoDrkj4LjHKuBjvwFtUPi6jXDPgPC4+UQzgp0xD45gtS+yfxGzwaGkIE4lbVIoBGcdTPL3J7FQ+qDfo5Q8fHxrq7Icv5mygR1mFNX26st4y8fngkCSibuWDi5mZ4oU+0r4DO3vCRMT85365/TKd2hpRkmJkhxcH3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qP1N093uRRJLpvz7BOS8a3WMK7+LbiaWe69mpd3qLzY=;
 b=MpZ4QdCnZB+LUrkcIulZBMUyqth9/xtsznhaxQ8R3NWP7gk/gKJyZ7UByNhIa9oHD/ONdW5UyfmMuVRZNyWI0S2SsOJjmtGj5uLLS9z1ANeivwMK3Bt8ORG/ugN0hIRbM6PxIU8eVL4JfrX0rbQi11cOU/KsbgUIqWCG0jNJ9ac=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by AS8PR02MB8541.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 15:43:42 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 15:43:41 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
CC: "chee.yang.lee@intel.com" <chee.yang.lee@intel.com>
Subject: RE: [yocto-patches] [meta-zephyr][master][PATCH 7/7] meta-zephyr: Add
 AGENTS.md file
Thread-Topic: [yocto-patches] [meta-zephyr][master][PATCH 7/7] meta-zephyr:
 Add AGENTS.md file
Thread-Index: AQHdlmmTZUMkPBsjlUW6t0yaNI3qZbdylpqQ
Date: Mon, 28 Dec 2026 15:43:41 +0000
Message-ID: <DB5PR02MB1021307292EC2E5DE028F12C1EF22A@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
 <20261228011943.3231793-8-sandeep.gundlupet-raju@amd.com>
In-Reply-To: <20261228011943.3231793-8-sandeep.gundlupet-raju@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|AS8PR02MB8541:EE_
x-ms-publictraffictype: Email
client-request-id: cd2e072e-f818-4349-83d4-ed43630c027c
request-id: 42b4e513-194f-43c2-077d-08df64f95950
x-ms-office365-filtering-correlation-id: 42b4e513-194f-43c2-077d-08df64f95950
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: FhkrwurLQVTzN1Sd0kz1hwc+BXrmaul+Ga9UO7aj+FehSwXhgPCwzvfbP6c+0IT0ns98sVkZKE4XyfaonBA99UWdGUJYPDxRJw87H2eCxEQheC3A37xhAnqH72xVzTGBc5NefqsRdAaMBMeo33pVoX19OBJarsKNV88Em2pqBOT1SEEse/OUDo+jOWr5m+BT6idwr0cPpfk8pNQUZupEyy14m5A4EtW1PFTdYjPPAsUlKJS6ECFYT6ZixuNpjx52YNuPfFEuY/ciNJzRusCAo+xZJhN5gMrRra3mSZWyL3gVZYhY2Fwlv3dJhrKUOaCBtUKtXB+G5yyPQvQVFlKWp4kPJ09rqUtxzS3mHBgLFx/qFwh0e+YZotanhwxYFWx9cd/VaLwohT3+59ADF7ZyTIY2TSRXVYHr1objCMEeF5y7mTCvbZYljjayi93ZA5y5JtFGAWRnRLw6PCrInT2GTxPk+n+uu9itYl2TOMAGa7tExMgHi6N4jmRtLzEX9u5Df50WZ8WYx2eWC1K06quQ/dwYCGIGipltitaivxkFkXve+ppv+wZ0T+zsILsGLsXYK9S1G7pE4kt9F8wEb85/zuzn9Ac0Qfryu69Abao57i3I93TKhVsRcMLbI1jEBkUCglIJnZGowt3BU1bmaWE2oCosZ06+cvlen3v2SEc68DEpRxvtztwHDamQJZAVMrm8hJRkPwJb/e/llIkGOQB+hfZI/PfxqLzON5P5YhUeH8E=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N3hJSUFCcnMyTVBCYmZwNm5wVnFNbVRYTElYOXBMNGhNdjR6V09CN2Qza0xy?=
 =?utf-8?B?WjFaa0I3RkV6eWpFSTZuTGRqblBGNWFFUDhiK0ZGaFBER3UvcTd1QlRSeXMr?=
 =?utf-8?B?L0NDcDhpZnY1SGZ0bDJyS2FtZEsyWXhwK1NzaytLdy82d1hodGpzYkhHYUVW?=
 =?utf-8?B?UHdsVW5NVVBJTTBPZ0lJRWpCR3N6OU5DdWNBVGxLaitYeWpyeXRJNDhHVTNw?=
 =?utf-8?B?U1MvUVdoZVU1N3R4NWlhaDdrMjVKVXNRV001MmVTK0hGSUNUOWtNOGJRWU04?=
 =?utf-8?B?SGJlTW1ZS2YydWhTZ0hpNjZZb1Y4K0ZKdHNwNjJzNVQzQlBOUXUyNEZNa1Jv?=
 =?utf-8?B?c3RzNUtSTk9kN3hUeWFRblpDVjVwd2kyYVJ4VkJjL01kRjgwWlFndCtuNkJG?=
 =?utf-8?B?Y21pemMzOHdOeEZIaExPU1J4aHUwbTRGNDc2NlRKWlhEcHEzNzBXTElOTVZj?=
 =?utf-8?B?L0VtNE92R1k5dW9ER1IyOUlBUHVuZ3BZaDBtcEtNekVFUGNiM3FhYm5uVDV4?=
 =?utf-8?B?R3c0ekRDbVJTRXhHMHhXNUl5dWNrZGxkN2hrT2V1dXpPajdjTkpDZ1hBdGFD?=
 =?utf-8?B?clRUbnJWR2NKSFNHSnoyZVRXYzFaMDgrQzBLdlhZTGNtV3VUK2h3QSt1TmNX?=
 =?utf-8?B?eVhURjI0Mmo5bFYxUFQ4Zml0SWhKWDRsMUJZT25pNXl0UWxpdWI2Q0FVMW1j?=
 =?utf-8?B?dlNOUVdtNjIvcWpQVFR0VTdEalJ5Ykd6MzhOMmZlMmswOUpIa0hxaWp6Ri9W?=
 =?utf-8?B?ek1hbnJwdXVqekduVTlmdFRtU3lPK3ZWaXN5UkN6WnIyZENyd2s4OTJmQUxP?=
 =?utf-8?B?Mml4d3FOeGFWeDZPZUh6VjlrUzZVRTBORTBKMXYvWlNoeGFkTUVzeUs4SEJR?=
 =?utf-8?B?K2N6d2xMRStNcU1aN1Jsdk9sQ2Rzc2pZbWZOMUNwdWdUSVdkYmRJaXVVNnM2?=
 =?utf-8?B?VCtYQ3RBeU9rNEl2d0E5QkJEWW9jbk5GaG9BWW9ad01rQnhYWHNNR0NyZVd2?=
 =?utf-8?B?Y2RkTkNhTm5NTmNWY2l3Qk1yazh6Nm9lc3dReWYxeGdVTzNpMmZML0p1SzNY?=
 =?utf-8?B?K25SUERUemtpRXdvc2tvNlgwR05GOEt3ellJd0tGc3dmWFNHV1dZd05Rejcr?=
 =?utf-8?B?eDl1Q3RRODR4RzQ3VkdOUUxqd0UrY2tYVlViaWFiRXpJSmIvcnc4WTN1cmJK?=
 =?utf-8?B?Q0F2d3ZQZUs0L0FDQVZhYW9FWGd4WU96NU9WYVhZS0w4eXNoVkxreTBtNnNQ?=
 =?utf-8?B?bVhXTW9LSUppQkN4d2JaK1ZWM1I1ZFl0eDFxZXN3ejRuQUZhdVB3NWxaU3dw?=
 =?utf-8?B?VXU0ZUdDa1MwTHpSMVFYYSs2aWJWamp0UjJwTXNyL3pOZXBBemc4dVo4cTlr?=
 =?utf-8?B?eDFacFprVTJCTFF5cWVlYlo3OWt4UmpGdHVDcWRqOFNLbUlDekcwTkhSTjNC?=
 =?utf-8?B?K1J6cmllR3BoTnpXR2ZkeXVrZUt1OVUzQWhBdHFuS21aVkpydGxFZ21ndzQ5?=
 =?utf-8?B?aEdOa2FjaEFEajE2Y0NhUlBjdkNCT21jcmZ2UmlpTmM0Z2Q0NldTSTVGOGNS?=
 =?utf-8?B?bzZ2VXpESXU4cEtmL0g5bUd5RVc0NnFsOU1mTHdvQlYyQjkyc21ZNGlWb3Bw?=
 =?utf-8?B?MmtYTlRSaHR6dmZ5TkZiV2JKYzhGN2VyMXYyYjNZRGIwOWVkYmpFeXE4WVJT?=
 =?utf-8?B?d2FHNEJZajluYWtOWkRHdFRBZ2FiRm9YZVB4SmltaTMvdlRvVUQ3eFJQWG5j?=
 =?utf-8?B?OG8rWkR4U1MrbUVVL3ZyQXJyVzVLdFpUQVVzWEdSb1dqTVJzRWkrR1FTaWtN?=
 =?utf-8?B?L3ZweFBHdmg2RVNBT2Y3QlgyeXpPVmFwM1FmRXhTS1Y3WVp0QUFGRnRTS25Y?=
 =?utf-8?B?Tm1tWlBPS3U3QmxlbE5qeTJUMjFyYWZXbnloNFdFN25GWUYzaXhSUnVsVnF1?=
 =?utf-8?B?UHVKMXVEZkoyU1RGa1pTckVNWGt6M0MzTEpKY0Q5eEoyRXk3aWRqaHpSeFhD?=
 =?utf-8?B?Q1RUUUg5QTNQelFHK2NpRTZST1ZCRE9ySjNsekRnZ2RsWTNhM3lCQlF4aDA3?=
 =?utf-8?B?WlByRDJpMUtaSThyTjJoVEtrbjdRMW1CcXd6amJ6Ty9BaXoyQnEvWERzVkFi?=
 =?utf-8?B?V0JwN2hHVjZ5UlM3YkdzakMwem45S3hmdm9XWHhkRUppb3dqWmFBbGZWQnky?=
 =?utf-8?B?aFVUU3RLVnF5WW5YYWE1eHR3R0dMSmxEbWk0UjZ5TVc4em1EdFFIVGVCeVRj?=
 =?utf-8?Q?vTewt4wpmef3BcVxVM5tpvQ5eI6anLEQhD5HJwdPWM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42b4e513-194f-43c2-077d-08df64f95950
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 15:43:41.7407
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tLzBN6KnwtK6pvLeGndty3v/e4Lrt7Sh6IDdUZ+xAhOMF7LXWhtgKUwercRU0Zvk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB8541
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 15:43:56 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5831

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBTYW5kZWVwIEd1bmRsdXBldCBS
YWp1IHZpYSB5b2N0by1wYXRjaGVzIDxzYW5kZWVwLmd1bmRsdXBldC1yYWp1PWFtZC5jb21AbGlz
dHMueW9jdG9wcm9qZWN0Lm9yZz4NCj4gU2VudDogZGVuIDI4IGRlY2VtYmVyIDIwMjYgMDI6MjAN
Cj4gVG86IHlvY3RvLXBhdGNoZXNAbGlzdHMueW9jdG9wcm9qZWN0Lm9yZw0KPiBDYzogY2hlZS55
YW5nLmxlZUBpbnRlbC5jb20NCj4gU3ViamVjdDogW3lvY3RvLXBhdGNoZXNdIFttZXRhLXplcGh5
cl1bbWFzdGVyXVtQQVRDSCA3LzddIG1ldGEtemVwaHlyOiBBZGQgQUdFTlRTLm1kIGZpbGUNCj4g
DQo+IEFkZCBndWlkYW5jZSBmb3IgQUkgYWdlbnRzIHdvcmtpbmcgaW4gdGhpcyBsYXllciwgZm9s
bG93aW5nIHRoZQ0KPiBBR0VOVFMubWQgZmlsZXMgaW4gb3BlbmVtYmVkZGVkLWNvcmUsIGJpdGJh
a2UgYW5kIG1ldGEtcm9zLiBJdCBjb3ZlcnMNCj4gdGhlIGxheWVyIGxheW91dCBhbmQgbGF5ZXIg
Y29uZmlndXJhdGlvbiwgWmVwaHlyIHZlcnNpb24gYW5kIHBhdGNoDQo+IGhhbmRsaW5nLCByZWNp
cGUgYW5kIG1hY2hpbmUgY29udmVudGlvbnMsIHRoZSBicmFuY2ggbW9kZWwsIGJ1aWxkaW5nDQo+
IGFuZCB0ZXN0aW5nLCBhbmQgdGhlIG1haWxpbmcgbGlzdCBwYXRjaCB3b3JrZmxvdyBpbmNsdWRp
bmcgdGhlDQo+IEFJLWdlbmVyYXRlZCBjb250cmlidXRpb24gcnVsZXMuDQo+IA0KPiBBSS1HZW5l
cmF0ZWQ6IEdpdEh1YiBDb3BpbG90IChDbGF1ZGUgT3B1cyA1LjUpDQo+IA0KPiBTaWduZWQtb2Zm
LWJ5OiBTYW5kZWVwIEd1bmRsdXBldCBSYWp1IDxzYW5kZWVwLmd1bmRsdXBldC1yYWp1QGFtZC5j
b20+DQo+IC0tLQ0KPiAgQUdFTlRTLm1kIHwgMjAxICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDIwMSBpbnNl
cnRpb25zKCspDQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgQUdFTlRTLm1kDQo+IA0KPiBkaWZmIC0t
Z2l0IGEvQUdFTlRTLm1kIGIvQUdFTlRTLm1kDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGlu
ZGV4IDAwMDAwMDAuLmM4MzI4N2UNCj4gLS0tIC9kZXYvbnVsbA0KPiArKysgYi9BR0VOVFMubWQN
Cg0KW2N1dF0NCg0KPiArIyMjIEFJLWdlbmVyYXRlZCBjb2RlDQo+ICsNCj4gKy0gKipNYW5kYXRv
cnkqKjogYW55IEFJLWdlbmVyYXRlZCBjb2RlL2NvbW1pdCBtdXN0IGFkZCBhbiBgQUktR2VuZXJh
dGVkOmANCj4gKyAgdGFnIGxpbmUgaW4gdGhlIGNvbW1pdCBtZXNzYWdlLCBwbGFjZWQgKmJlZm9y
ZSogYFNpZ25lZC1vZmYtYnlgIChpZiBwcmVzZW50KSwNCj4gKyAgbmFtaW5nIHRoZSB0b29sIHVz
ZWQsIGUuZy46DQo+ICsNCj4gKyAgYGBgDQo+ICsgIGNvbXBvbmVudDogQWRkIHRoZSBhYmlsaXR5
IHRvIC4uLg0KPiArDQo+ICsgIEFJLUdlbmVyYXRlZDogVXNlcyBHaXRIdWIgQ29waWxvdA0KPiAr
ICBgYGANCg0KU2luY2UgSSBqdXN0IHNlbnQgcGF0Y2hlcyBmb3IgdGhlIGNvcmUgbGF5ZXJzIHRv
IG1ha2UgdGhpcyBwYXJ0IG1hdGNoIHRoZSANCllvY3RvIGRvY3VtZW50YXRpb24sIEkgc3VnZ2Vz
dCB5b3UgZG8gdGhlIHNhbWUgaGVyZToNCg0KLSAqKk1hbmRhdG9yeSoqOiBhbnkgQUktZ2VuZXJh
dGVkIGNvZGUvY29tbWl0IG11c3QgYWRkIGFuIGBBSS1HZW5lcmF0ZWQ6YA0KICB0YWcgbGluZSBp
biB0aGUgY29tbWl0IG1lc3NhZ2UsIHBsYWNlZCAqYmVmb3JlKiBgU2lnbmVkLW9mZi1ieWAgKGlm
IHByZXNlbnQpLA0KICBuYW1pbmcgdGhlIEFJIHRvb2wgb3IgZnJhbWV3b3JrIGFuZCB0aGUgc3Bl
Y2lmaWMgQUkgbW9kZWwgdXNlZCwgZS5nLjoNCg0KICBgYGANCiAgY29tcG9uZW50OiBBZGQgdGhl
IGFiaWxpdHkgdG8gLi4uDQoNCiAgQUktR2VuZXJhdGVkOiBDb3BpbG90LCBHUFQtNS41DQogIGBg
YA0KDQovL1BldGVyDQoNCg==
