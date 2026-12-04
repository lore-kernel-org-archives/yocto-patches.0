Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4279.1796376679359562862
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 01:31:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=OIsN9U3+;
 spf=pass (domain: ericsson.com, ip: 52.101.70.49, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q43CzU6BuYUnQ5Gh9i4NyeX4tz4Qx0yAMXNzlVxragB4r1TN0DWZ1K0i/iCXI1ZS31FTn0M1DHDNtMVmCD336N+gwGeJv9cPz7dz1h0qomV3hAt+6QQJ+AVGDPqgNEwxaD8v8hX9OJEqODcTKlXc4lK5N3rLjLGRCKvbBnTfafSPGnKiapczqpYe2dzhdZZenSplbBt1cL/cQGsweU3DUBdQ9ozInA27QfEigvtQjgzJnPR2/U/rlIPt0YxJqdeRyllD4q3hFoDq9JFOeKo9SFNS6oCzJGXCJtaveE7cPcllhdD6bfwpEyETEOc99l+xtaP275qlp7j1g89uJmev3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kweHPKAYyupHwA77m5P+wIT/8j9s0yv897dXZqUpm6M=;
 b=QGalpPVxyLRMb7bSeZuuPKsnkx8QNtV+hvdVDmEqO8+xJpGdNoCnXrQwhDdq4co3u0lq/p8ngB5P+WWAcJd8uefsDREs2pii4pyXZ4E62zutzELIY6kFoXh0+3ej3dlDPSpoj0Vw1Xo7kvZe0P7NHHb1Ucxby8V7flG2+5gKJxH017kFMD4FdUPW7/MZJ4f4U51RV4++KCj9GRD2rfY932FeNaAxSl4QneZ3igCQd4d8/5rsC5ISloUh1m7QWmDY3+dH1nJZgf7iKwY4/o38BflErLnSjKCsHuN6qsdVzHdxrVZ30qXhURbtpx8xg5D/gFGXnsr3Bp1gMbLVBHMHag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kweHPKAYyupHwA77m5P+wIT/8j9s0yv897dXZqUpm6M=;
 b=OIsN9U3+Ieyv0/DhOHZDGfRxQXbM8WhBZjr8WkSFkau43zzamaB/2kbHbJidBoA9oZW1Dez9CsFcgCr/Ehx43ZJ1J/vRhoaflgz00fktjKeUMc3lpydLqqousKC92QAm9tQOWKMr9i3JVtyGw2rVJ6qgnQHV+uNrVU8EdBq6dpFxoj3sSzQmtZIMc8g+Blv30yaeDY4UYkfKkK4S58GOtI+kE3ryPMsH+1zcG1+RzVSUkrXC/hGoEzdMGS/36YZ4fTmqofZPzRmRewjFAeHgvartpyJsmSoMhvVkI6LTQrqAcj4btsvvdEmBy1fwJO6/pQEQh8SUvRrDLITHjaJ/Lw==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by BESPR07MB997900.eurprd07.prod.outlook.com with HTTP via P2P; Fri, 4 Dec
 2026 09:31:15 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 09:31:15 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>, "alex.kanavin@gmail.com"
	<alex.kanavin@gmail.com>
CC: "alex@linutronix.de" <alex@linutronix.de>
Subject: Re: [auh][PATCH v2 3/3] tests: add unit tests for modules/state.py
 and modules/statistics.py
Thread-Topic: [auh][PATCH v2 3/3] tests: add unit tests for modules/state.py
 and modules/statistics.py
Thread-Index: AQHdg2w3JtiZHrM7lkq9meamruGuxbdMnZAA
Date: Fri, 4 Dec 2026 09:31:15 +0000
Message-ID: <399d8bde717012d06b02a68d62bec2a88bfe34d5.camel@ericsson.com>
References: <20261203212050.799982-1-alex@linutronix.de>
	 <20261203212050.799982-3-alex@linutronix.de>
In-Reply-To: <20261203212050.799982-3-alex@linutronix.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|BESPR07MB997900:EE_
x-ms-publictraffictype: Email
client-request-id: 07de3c7c-2c4a-44a0-8c2d-e2c8fff7e1d3
request-id: ec34e144-57a5-4b75-4b79-08df51e95805
x-ms-office365-filtering-correlation-id: ec34e144-57a5-4b75-4b79-08df51e95805
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|38070700021|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|22082099003|18002099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 8z130sBA3481QM5SHEt7KYhHi2d3E/LWFJougWmjHRHY9+/swInqs1IOhFNQPw3Y7TkLY+/9A1jdcw0vIXMZ9j2Y6Z3HTtWs+ea8K8HLyQJO897KHX1TBYHHh2ymlDpC7YXg0EeU3WjkoMwS+KqIpoCrEIZ7UpFdlK6UKm3ImUt8b64DYKp5OZes2uCxcE7kypa3Zr0EZRdkzo58bnIqgWuOS9JOZ38b2emCY2R0G5KcWIz8x3BIaRRnsBuTtkUDGZ61BnQMNErSFrTZ7IYO8OmR+tkcFtlZDqsXQYxgqtzHa7Mye+mk5YOM74Du5Z4Gxz5qI4ARM5tdFOCBeQ3Vqv0E2qlfa5ODo/0/ZcMxSV1q3mhpT0i1N/e71FA/VVqXlytACr5DHoY0U6FFDUF8zSHIqQMnWG6xovqyBxMwHa/B/LhV7ofZRGzP7rFY/BeT6WJLVsvui6jUFZvVi5/dtLgIquHqkXU6ab8fCg6wmQGNIMwq3M5obE79GHsU4qGlA4MYyKf8tpNtA5ygpHIzIuOc+hvJsBG+Nz4Tz89DZGwzVWbrjKvoE/Jf2DxvdepoYxlH6zObko7zy5+fv7JJwDwqt+jwPR72l8wfn+GPudpeA0wcRVIn02q1//VkQVvKN3QuU6fqMMCqw43xwbkOQlt4CUKSi6bEez4SvLbkRi9hdZvMz7hEnBrS9xgFQJh8uJzwKh21WL8JaNdEcb8U+9Cd+aGppu/f+w2yKThenhw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RE1JUnRoaThRalh3ME81bVRtZHl0V3g3bUlaaTNTL1paNW5BTkpyYk8wZHpt?=
 =?utf-8?B?N3VpUkJrYTRYK3M3WHcvYzRKL0xoV1dKMWplUVJRMUdHL0VXc2ZQR0VqTHNK?=
 =?utf-8?B?d0RtSTBjc21nMXM5N3VwdDdZTFZVVHYrbUlQdVpqMjBxS0tEWncxeGRKZkVk?=
 =?utf-8?B?eDFVSzZvWWVVVFh5alVjd2M5eHNTME55VGRmUGhhSSsxeVh4ZTFjWnZPZmh3?=
 =?utf-8?B?N05BK1o3eGZzUnJ4cEJLZEl4Q25tQjJBYkZPWDFnV2k1Nkc5UTNZaXg4cVND?=
 =?utf-8?B?VGhzWXFHN016TTlBTU9HVkNhS1VlUlg5NXZXRXNDRVk3aDBJTy9qT0JFVmJq?=
 =?utf-8?B?U01NMmhYMnBheVZZU1AxeG4xZ3J4UDlZQ2RGejNnbHlsRCtndXJtNk10Ukdz?=
 =?utf-8?B?RjhHOEo0emlnVzhTQTNlQ2ZFYXNMVWhpNzhBdGxxclBucFNYYytXT0J3UFE4?=
 =?utf-8?B?MzFBNXdIKzE4TmRBRVllaGdWaU5WYkJEUDR5dHkxWjNXNXk4VHppaWtCMTQr?=
 =?utf-8?B?a3M5Q21pWFo3cTN2VVR0Y3plNlgvUDNhWEh3aWJOQ2U0bG0rTUQ2ZU12eVZQ?=
 =?utf-8?B?UldDb1poU1Z2enB0Z2lIenB2VklXYWswQis4dU5STVREQ3pSY0czdUd3L2F6?=
 =?utf-8?B?UjI5dG1YaWJDTkdiWjdXMmEzWCtHSDJHVkZQYnlYaVlZbUZtTjN4bkhaUkZz?=
 =?utf-8?B?WVUrcnZlUGk3bWVScEpUbXpJbUE0blFjWEpmMUNDYnNDVTFNTTdsYTZvcHpN?=
 =?utf-8?B?Y3R1NHJNZURLN3JuTVRVUUxIc2E1ZUdwR2ZIYm5qS0FYUDVxSGtrRFFDSmQ5?=
 =?utf-8?B?VWVON1VVcmhCNmZwZEZqdm1CRFhILzk4QkUxMjJ3d2k3eWZnYXBrRkhyWld4?=
 =?utf-8?B?VUhVWmlHdGQvK3VRdVA5bzZDUFJYTHJBazI2dU8wbk9TVE5qc0Qxb2wwa3Fz?=
 =?utf-8?B?V0hTL1RXcmJBQmtYblcxbzhOOS91RG05Q1hiV0tSZTNSSmsxdUxHSzgwci8x?=
 =?utf-8?B?bU5jckhoODJ3Ri9adCs1TFJGVEd3bWhBL3dIR0U0QWV0eDBoSVYrZVpyOExa?=
 =?utf-8?B?UmtWUCtDU2FjUXpheXMxci9Id0FqaEdycEhHSzBUY0h5TUVXY0QzZDlzRC9S?=
 =?utf-8?B?clU3VFB6VzcwSnE1YzQzaXBEUXdaNEsrRTI1V2JHaVpmd0VVbGJET2R6eitN?=
 =?utf-8?B?alZ1TElZdENGeWpVREZKSmZ3c3NiajFpVUVCSVJabHdISUtZcmpHSDF6UVJh?=
 =?utf-8?B?dVhaR1A2WTFVcW5uVEZaTWZDV3RTam84d3FnM0hpL1FXbDhwZldSZ0c0aC9B?=
 =?utf-8?B?TVFOVlVQQ0thaERWNG1pR1VXZmhJNmx2dXVJU3pkWjhDTThIcEFiV3BEZGNV?=
 =?utf-8?B?U3Q1WlkvL2NKZWorZGRWV3VhUDVWK3k0ZXNkcnUrZVZnZVN2cW0zZnlNSkQ2?=
 =?utf-8?B?NDZ5bGdUSVVwdFZIUE9hWHdzU09yYmx6ZWEvcmZtTktmL05GQ3RvQTZvTCtt?=
 =?utf-8?B?OWhxWWtwakxCTWMrVW1WZTZXU2ovcVU2Uzdwa1ZuU1R3NVI3Z1RCSVFxdS80?=
 =?utf-8?B?ek5PcXZxeHdOWG5abmpMb0FTL2ZjdnJhQVNkNUV2M21wNEJmNktycDAwYnVq?=
 =?utf-8?B?MU5MdjRUUlUvY1F6QTRxVHQvcjFUTzRNUHJDMFpFMkw0Z3NJTXd4OVNnampW?=
 =?utf-8?B?bXp4VFQ1bkZNSkw1TVowVitpMlN6U0x0MkphcW1Pemx4eGQzM3JjTzNXUUFr?=
 =?utf-8?B?RXR0Q3hSRFJGNEdvbTlvVUlHajBqTHRZYTA4QXJ2cUlGODBMclhYRUpNc1hP?=
 =?utf-8?B?dFQ4amR0YWNvVDg1L2ZBMlpTQ3lHdlQ5QnZ1SGtDWUF5TnhyZXpmZnpJaGNt?=
 =?utf-8?B?RGpHanlHQlo2eWlMSDNweU1NSlAwa0crNWRxZXNjT0toWWJ5VkRjUjVkdUF5?=
 =?utf-8?B?aUlkbTNkSE15WURJN2RsR0xkSHNGbzdCdHYwZTZRaklvR0JiYWttMGtIeWhP?=
 =?utf-8?B?UnpVeXh2aUhmSGk1Ky9rd0w0Z2p2U0VnWnRaVkhsZnlVYU5SL0lTRDNMMHN6?=
 =?utf-8?B?SlhVR3RRSmFBaDRwOXFYS2J1cVJKQU1GRGk4T3N4MUxkTEwwSk1EenVvZDRy?=
 =?utf-8?B?MzdsSVJvN0ZuUHJvNVJtQW9IVlVSWHdRZFF5a2Z1QmlnWklRd1VkVW15K2Ru?=
 =?utf-8?B?ai9kc0dKbmxZWlZpSktkQkxuK2ZqRW1KdDlQS2huZVRHY1VVYy9nd0VCZHo0?=
 =?utf-8?B?T2Z0S1VpVUhUODVBU3N1T0RMSHY1bkkzYWlob0hLTUpTSldJMWd0TDMvb1JG?=
 =?utf-8?B?WVBPUGhBT0N5WXhlRC95UGY5eTZvc2dCcloxeUZNNDNHU09Sek8xUWo4TmhR?=
 =?utf-8?Q?xUPfVwplgqpDNqsE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7B5F78E4C8B74842AE79D2F7C2A2A1F7@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec34e144-57a5-4b75-4b79-08df51e95805
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 09:31:15.4933
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /KUA5k5T/Wnep+HORSoAK4pd2nuqzCuXWHT35et0GwEMksXZOH1JWggrGoRRsOgr499CFMCSMXi24k6uCktMU+As7ZtCee2BaQqfQJuLtgU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR07MB997900
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 09:31:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5671

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDIyOjIwICswMTAwLCBBbGV4YW5kZXIgS2FuYXZpbiB3cm90
ZToNCj4gQVVIIGhhcyBubyBidWlsdC1pbiB0ZXN0cywgYW5kIGNvcm5lciBjYXNlcyBhcmUgb25s
eSBoaXQgaW4gcHJvZHVjdGlvbg0KPiBhdXRvYnVpbGRlciBydW5zLiBTdGF0ZSBhbmQgc3RhdGlz
dGljcyBhcmUgcHVyZSBsb2dpYywgc28gY292ZXIgdGhlDQo+IHZlcnNpb24tY2hhbmdlLCBleHBp
cnksIHN0YXRlLWxlc3MgKG5vbiAtLWluY3JlbWVudGFsKSBhbmQgcGFydGlhbC1ydW4NCj4gY2Fz
ZXMgd2l0aCBzdGRsaWIgdW5pdHRlc3QuDQo+IA0KPiBSdW4gZnJvbSB0aGUgdG9wIG9mIHRoZSB0
cmVlOiBweXRob24zIC1tIHVuaXR0ZXN0IGRpc2NvdmVyIC1zIHRlc3RzIC12DQo+IA0KPiBBSS1H
ZW5lcmF0ZWQ6IENsYXVkZSBTb25uZXQgNS41DQo+IFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBL
YW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+DQoNCkkgaGF2ZSB0ZXN0ZWQgdGhlIHdob2xlIHNl
cmllcyBhbmQgaXQgd29ya3Mgd2VsbC4gU2hvdWxkIHdlIHVwZGF0ZSB0aGUgUkVBRE1FIHRvDQpp
bmNsdWRlIHRoZSB0ZXN0IHNlY3Rpb24gaG93IHRvIHJ1biB0aGUgdGVzdHM/DQoNCkFsc28gSSBk
b24ndCBrbm93IGlmIGl0IGlzIGFuIGlzc3VlIHRvIGhhdmUgdGhlIGNvbW1pdCBtZXNzYWdlcyB3
aXRoIGEgd3JhcHBpbmcNCm9mIDEwMCBjaGFyYWN0ZXJzLg0KDQpDaGVlcnMsDQpEYW5pZWwNCg==
