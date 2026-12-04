Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.9])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5244.1796380554259185178
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 02:35:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=ImsUS5jB;
 spf=pass (domain: ericsson.com, ip: 52.101.65.9, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ld6mAPIbCPkyZIyQYXMw0fLBYLia4hRpM553T0IpfDRQPdJwBfbRDZrMxn/DBCrxGsZKFYii2FwuVmpFy6ajQPDzpp+VNAtUHrdAB0HEO3VgYdhe/LxY/DreSkadzDTYmJl8q6CEmo1jL6xxMy7AQaxpH0gBIihTV1zU6G6cH9g9ixJb0JFyFWsgZimN/DkDz6PnhN4oAFnNICjEYP6aZ9C/qbmPQ93BnfUMTWfrFZ88tyCor/2bZemUPg3FrnjUq/u3Q9kLDKFacDSAQ0fpPNlzFQAjkaqh9lXWQdcM8Vqgl1oDBSzNC313aU/wQaw90Q0SmjZ2zjV4QJoattCQQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ulg4kyKZQ9P5pJ6+6CBbmRyUXDBxlVWa7DNcF0BD/jQ=;
 b=Kz5NHoFJvmYLuvroYcjJbfBL9SakHSv0c/Uy1sSUqYLhG9ERAkuT6IrQVlH+4AWyR1n2VaTV7GC6OUnSR3cLCQjDFtkH2lLg6MV8FbmotKjGJclbo8Rdvkffd2O47CoNWrIsj6E+WWwMQ2vmQiHlMReturnSyBf/jadR9pe0c55n+F75F3IBnwQ3orHjEPqSiS5FwGVimCDXTWJ/lDMOa0khfc/6djNbxaCluObQ/j0RVzn1V7hwYo0HWPazJKMrQ4U91+a9oYzRFk+lKo6MPcsWK44pRvFMgOgkHjS6A2uQScLORr6oH2MVVo7tqeNtvxiTowmpFYbeD8PiLcWlJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ulg4kyKZQ9P5pJ6+6CBbmRyUXDBxlVWa7DNcF0BD/jQ=;
 b=ImsUS5jBDVVf8bVDBPEhNxTbE39et/uq8apog8E/VjrIJ9tsSRQsDQWeed/rZ3u+c3UAxRLtDGO76id1a8yQV8UHnX0X3xw8NK/E3LYIUjO81SCtyHp7Y8peQ6jWCZhwbKiJOUwTXGAmoEnmuWy2BVzmTxc0vODkVGcP2Y1G1vDJv31BVLlheIl+PzPEIapZObJBWlA7+vDmp9P+zU4ViiwIvCLUVve2Fj30b7k4J2dBGL73AZSnrjEIzzqly/EXYSD5E9iA9xvGnmwsB5k7BWvHUJPwVT8joPc5gstwcY+JH1v+1f+i1qR3Na+RnGuBFPzEfv8P2CCFpY006kijWg==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by DB9PR07MB9222.eurprd07.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 10:35:50 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 10:35:50 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "alex.kanavin@gmail.com" <alex.kanavin@gmail.com>
CC: "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>, "alex@linutronix.de"
	<alex@linutronix.de>
Subject: Re: [auh][PATCH v2 3/3] tests: add unit tests for modules/state.py
 and modules/statistics.py
Thread-Topic: [auh][PATCH v2 3/3] tests: add unit tests for modules/state.py
 and modules/statistics.py
Thread-Index: AQHdg2w3JtiZHrM7lkq9meamruGuxbdMnZAAgAAO8oCAAAMagA==
Date: Fri, 4 Dec 2026 10:35:50 +0000
Message-ID: <5b209b7f803ff924254ac3e9ff14e06321601ab2.camel@ericsson.com>
References: <20261203212050.799982-1-alex@linutronix.de>
	 <20261203212050.799982-3-alex@linutronix.de>
	 <399d8bde717012d06b02a68d62bec2a88bfe34d5.camel@ericsson.com>
	 <CANNYZj-TEe01r8q8d5d4tk++BAzaj5C+M8CuAZtmUXnLUbcsCg@mail.gmail.com>
In-Reply-To: <CANNYZj-TEe01r8q8d5d4tk++BAzaj5C+M8CuAZtmUXnLUbcsCg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|DB9PR07MB9222:EE_
x-ms-publictraffictype: Email
client-request-id: bc20dab5-cd01-4ee8-8395-38ce6ff6e682
request-id: d34c5c6b-d977-40ab-4d15-08df51f25db8
x-ms-office365-filtering-correlation-id: d34c5c6b-d977-40ab-4d15-08df51f25db8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|22082099003|18002099003|38070700021|261026121527099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|4143699003|11063799006;
x-microsoft-antispam-message-info: Yt40h8UoOpL+7skMIxzhbfslem4QQ3+VgTAsNPms+iKKHBzoOmyRXLHDG9U8xcvL/H8h3Kc9byIFoITxBFWhheJYAwPCkKkA86kUWwOlRogX+OlFDaFfO1C0+2bOEj10WF/ZS5PV0nBkHdDaTdLYT8NlfbjQqKuDh1EaQTweVfeKuY3cSyd6Lvs3X+hVnd/TEg8zHxFvHxS6Kn72n85SDWpcSksYsW/0doMGqfVOVjEQZlmh2Mw8FP0NIrCZmHSMOmEsxoIiAcDTcu0kTzfN0Ry/696hQm1e+RVT3TYst1OZH6ijTGw31eeKcLighvM3Vt3SJKtJny9YJZFFmquGuvVQOyFgnF6P5VlVHp9YLwMWEHW0NK3p+ml5Kty1/PAm41OCfVMF4eSf73hSeZ1vpi3raPqriO2rYcuHv/wWEiiUFAtwpF4+tmocZ9QOsGQM8nNoLtlkBj0rH1qP5TuhfzG2Rllk1eMvgn6expGy9BKiz692Cuh/mgAm/gTvgoVPYHAy0x/vtUVacWNOC6w2C0iIWMKQFKI6ixwFY0YzEDDgN5rzJQVEeGk1eARJP53LBHtbUmefIK+M3SqtIQTleMtI3dvid15zSYqMTyPYEj2tww4vBuLLmYsYu5cVCvVxZOVpea394kPj7WI/H9olGyaZJ+aQJvppVY2xX+SQd8c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(22082099003)(18002099003)(38070700021)(261026121527099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U0hDM1NkVlVKRUxQYXZaTStNeldDVFRwa3VPdzdJaldEVEJxZDY4Y083RHVh?=
 =?utf-8?B?V3NTaUlEWGMwbWdmREpzcVVwbE1ScElmOEc2RlZIbXYzcVVjNkp6T2s5ZXFC?=
 =?utf-8?B?WVRldllPNTBaOWh6cDlENWNGdDk5cmxGVmpuSUhXZndWbG1aL2lOaGFYUnlx?=
 =?utf-8?B?bk5nTDc1MjVTNTd2MkQwdzJyblFmYVRHYVpjb3Jrc3dyQ0VHN0VnZkltR2o4?=
 =?utf-8?B?YS9XTXVSdEJyeGJqd0NmTGxzcmdYa3plNkRnd2RRQTR6alBMak4zUitlZG5t?=
 =?utf-8?B?VnhqQnQzeVFnd3FocTdWd0RUNk1LUlU2bWRaMS8zN0l3N2JpWFZwWkExVTM1?=
 =?utf-8?B?U284a2tyblZFdXBiNStZZ2d0STExbC9tZ05iTlRjeGxBblBGZjRRZCt2NmJY?=
 =?utf-8?B?MVZ0RjZMWVJaSHNFYVFJQ3ZUYkJYVEtEODdYVFZlL1d0b2phK1A1a0NQdGNl?=
 =?utf-8?B?d2UzN2ZjSUNERVJUY3VDcEhGV0hFT0ZrQ05UU0lNZENVRVdpS0tHNkJadVg4?=
 =?utf-8?B?MlhsMkRrbDhoNUI1ZzVZd2hMUUthVTI5ZmR5THF3UWgvRjlVaU9mY2w0TmZu?=
 =?utf-8?B?a2tYOE12YXZmZGdSMEVyOHRGZUxaeTB4anRsSlJxZDA1dGJCUk5QbDJWUWNM?=
 =?utf-8?B?a0ErKzYxTytlU2lmY043dkc2ZlRIaEpEZ2Z1d1F4SjRiZytjRVJ0THU1djIv?=
 =?utf-8?B?V0ZEYlVna3hRa0pBc3B5ZHJKRlE5VmduemVMR1pIZ1Y2VUFydlk1SFpDVE9J?=
 =?utf-8?B?SWRWSlNPL2Z2RDg0dE9KeGMwT1E3RjZSN0MrdTVzVjNKYThERGVBZ1JHV3dy?=
 =?utf-8?B?SzlUMEthUHpsM0hnTUl0OUV3cTBDRnVOT0N3TDA4MWRWdDBjV2U0eVR2NW1E?=
 =?utf-8?B?MzhXZ3h2WWRJTEF2S09Qcm5kdU52emlXMGdTbUQwaCtLT3VuQUtGd0E0aVRU?=
 =?utf-8?B?TWdQVkJEYi81cGtOSXZldVpKTHluWEF4SmNWR2pWbk11UnFKekxoTW1MT01G?=
 =?utf-8?B?SVE4bDNXM05GSytEMURoUy9Xd25YTjJYamFaMFBubzdKcWMyWDJPMDU5Zkps?=
 =?utf-8?B?T1NrY3V1UUJsYjhFMTcwYngyejFVdjVnb1U3ZHc1RjBDZUkwWnczK0xKUWtv?=
 =?utf-8?B?VTI2OHRrZEhCQzZSa1ZUTzdBQUtYbzJEWmtLK0pZeWhzZDI3OTNsVVVjNXhQ?=
 =?utf-8?B?UnhLS2hRNC9QWmNqTTFzYllNRnhYQ2xjQ3d3TW1rNUVWZlZKQ1JFMU5kMFRX?=
 =?utf-8?B?dGI0azJHN3Q3Q1BPdXBKcmxoN2tlc1VBOE55L2RpNHZaVndwZFRGV2ZTVllm?=
 =?utf-8?B?aXpxUktzY2x1THl3ZjFEUE5TdjYyWG9uSjZkZGR6ZE5NeFB0T0pzcTZCZ0sx?=
 =?utf-8?B?RDVHUFVBaklnZ2Nmd1FSVUVkcXMxQzdDNnJYMDlSUHV2Uy9jTXV1OTcxUkRW?=
 =?utf-8?B?aHNIZFFMVWRQVk9kWDJKZ0xkWFdyN1NKVUtZUUYvSXA3S21iOVNBNFArNHdN?=
 =?utf-8?B?SFZ3K1pZbWRDRVQ4NDBpbWFIOWg1WXVPdHo4RGFnd1VCTTFaRUUwMlF3UDJX?=
 =?utf-8?B?VmQ3bHZJamY1QUFsRHRDR1gxNmRGdE9BNnp4YmZvM3VmMjRpSDFmTmNFSi9w?=
 =?utf-8?B?UEM1Rjc4NHJWQkFtWnFvM1R3b3JPVzNuYjkxUmxIRkthVGZLWURCZVdpQzly?=
 =?utf-8?B?Tm8vTlFTQ2lUZkNTeHRwbWFrWGF3ZzdVWm5RMXlHN0pCV09ZWEdlVTR5ZnRu?=
 =?utf-8?B?bTVnR3RyR2Z2TDVpazZHOGtwN3VPWXd0K3RndEtJSktoQ21id0ZNN1FSRFdG?=
 =?utf-8?B?QVhKYUlMYW5oUG5vbGFGMSs5Z3dJcVplWStGVjh3cnQ5RURiOWtoLzlOYVAw?=
 =?utf-8?B?LzREQkpvalo2aGtGSVdQT3d0MFU2YnQyM2FBMzN1Z3MycEo2RzZycW1Dcjg2?=
 =?utf-8?B?VlkvM0ViSmhWWlJFNFM0R1JyZGlNM0hxWFpWS005MG80NlpGNDlFV0NYNG9W?=
 =?utf-8?B?QkZtZS9oL0JieE5MZm5mTE9JYXlnWXZaWGhma2tZc0JIQ2lZS0VYd3Z0b1pk?=
 =?utf-8?B?TkZLaWx2OUtOSFdRUGxXODV0SWFrWFpVaGlOYWlvTVVDeVVESXJGVFkyV3BU?=
 =?utf-8?B?N0dMcDVFQzB0aWxqdWlMaEdvRGk2QjE5Um9uell2UGt0eFZUd2J3S3lzb2gw?=
 =?utf-8?B?elN3d2pHTzU3SlZzRDBUeUl2ZUFZZWR4QnJiWVFzQkVBZS8weWxERHJ6SDNK?=
 =?utf-8?B?NnVvNDB4Z3o3RlpYTktYTGluT2V3Q0tNRjFZeWpmekhyOTFpbUV2UWNqM1Zm?=
 =?utf-8?B?akZNbmxyOFZjMEM0SEQyZHA2K3BReFhya256aWNub2ZFRWNGZWpCU1FyRjBl?=
 =?utf-8?Q?znYzfTctCLvA86xJYA3tvMKqra8n+OjmNkldVc9OtEr0e?=
x-ms-exchange-antispam-messagedata-1: d9GuzQ8Cs9BZvI+SSPweBi6AGIDNmpJiPgk=
Content-Type: text/plain; charset="utf-8"
Content-ID: <27AA059A3A94164098BC12C58EB704AA@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d34c5c6b-d977-40ab-4d15-08df51f25db8
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 10:35:50.6022
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4YobGIBAEHfyRl3i6JDayJOY/9/k07otE5TKpMnVkAJLD+ZEAGqAX6aVRxfDeLplTWMDfKxKnZ6+WgT+kUPME+IuhJ+OG+oP7euq2n3+rcE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR07MB9222
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5673

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDExOjI0ICswMTAwLCBBbGV4YW5kZXIgS2FuYXZpbiB3cm90
ZToNCj4gT24gRnJpLCA0IERlYyAyMDI2IGF0IDEwOjMxLCBEYW5pZWwgVHVydWxsIDxkYW5pZWwu
dHVydWxsQGVyaWNzc29uLmNvbT4gd3JvdGU6DQo+ID4gSSBoYXZlIHRlc3RlZCB0aGUgd2hvbGUg
c2VyaWVzIGFuZCBpdCB3b3JrcyB3ZWxsLiBTaG91bGQgd2UgdXBkYXRlIHRoZSBSRUFETUUgdG8N
Cj4gPiBpbmNsdWRlIHRoZSB0ZXN0IHNlY3Rpb24gaG93IHRvIHJ1biB0aGUgdGVzdHM/DQo+ID4g
DQo+ID4gQWxzbyBJIGRvbid0IGtub3cgaWYgaXQgaXMgYW4gaXNzdWUgdG8gaGF2ZSB0aGUgY29t
bWl0IG1lc3NhZ2VzIHdpdGggYSB3cmFwcGluZw0KPiA+IG9mIDEwMCBjaGFyYWN0ZXJzLg0KPiA+
IA0KPiANCj4gVGhhbmtzISBJIHB1c2hlZCB0aGVzZSB0byBtYXN0ZXIsIHNvIHRoZXJlIGNhbiBi
ZSBhIHByb2R1Y3Rpb24tZ3JhZGUgcnVuIHRvIHJlLXBvcHVsYXRlIHRoZSBzdGF0ZSAodGhlcmUg
d2lsbCBiZSBhIHBhdGNoYm9tYiBpbiBvZS1jb3JlIGxpc3QgaWYgZXZlcnl0aGluZyBnb2VzIHdl
bGwpOg0KPiBodHRwczovL2F1dG9idWlsZGVyLnlvY3RvcHJvamVjdC5vcmcvdmFsa3lyaWUvIy9i
dWlsZGVycy8zOC9idWlsZHMvMjQ2DQo+IA0KPiBDYW4geW91IHVwZGF0ZSB0aGUgUkVBRE1FIGFu
ZCBkbyBvdGhlciB0d2Vha3MgaWYgeW91IGhhdmUgYW55IGluIG1pbmQ/DQo+IA0KU3VyZSwgSSds
bCBzZW5kIGEgcGF0Y2ggZm9yIHRoZSBSRUFETUUNCg0KRGFuaWVsDQoNCj4gQWxleA0KDQo=
