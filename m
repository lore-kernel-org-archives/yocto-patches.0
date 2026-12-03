Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10808.1796291620124578117
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 01:53:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=aQVDY/6K;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=aQVDY/6K;
 spf=pass (domain: arm.com, ip: 40.107.130.29, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=sy+kyLwML8uqhsyDeSPjkqBjdazuwHIcy6ZEE7elBxVYzs7qeaSyXTkEdy0FYyZOJzjec1HDLqGvoERH+n2zCgM+YS+RCWdaIFggye9yOjAUzPumlOE2Uz9PXRq6NTsertB1Il8IVmw3m9T+wrIr9DrC3CrCdd/saguJpsFBpU/y13/NUTVVE8KOcU2fNRJlpFYesFF6q4QT1v4KTuu/I+RHiNUgALyraxYzOM0PIO3z4LTZEZSim5ksrsocEgNcppDCLy8UeT8A9NyTX/6tgMtIohEQq23TBcYRJnIDq0zTiCQVgE9KLBQulsNNl7QIRL7Ag475r0SXIKSdrMuR8A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vyG6dYAVkS+4iies2vWebBuPzC2j5wtkzm0D9PYXF0=;
 b=kpd8Un6d+Fkw5DbLv+B2HmYlxfmBWprnxzXTVj3zkalaCzoNFYDtkvZndQNgcSlaNP/vNFg/rGB3zdkNc4QPjS7otL8osw1pKJqQKcA90qHhsEvAF6si9hmH99/liAKz0c1YFPWAteB12EUFCglgPVFER9k5EeVzYn39+t1Yb9FPEEkeaoepKxFDKtssVr4Ln4EBM/KAwaeJE/tWWKo8MNgGy1VeTz5UO5caqcAbmHwVAGDSk3j3lldKo7sGmYbkyHDIV62MqGx9/K4Ki5IIbP1wUjWfZWqPpwm/dIAHf/BDHdyxf6gtlENHffgBTZo2m3xp0sl8GdMRN818q+v8QA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2vyG6dYAVkS+4iies2vWebBuPzC2j5wtkzm0D9PYXF0=;
 b=aQVDY/6KHKEEFEAYsqdEicjiwFXfu3dAMZVnBF2g0nyWO3otiwb7yfLqg1NmwSWG8TNed8HREUnX1P2Y9sqYGzVwnfgieK5XhOb2Eq23kCl/e9MRh+Mm0GvFcLWOr7q8RqON25rUn4usx2WAThqtUU0Lq2ipBRhHuuyGyPzKiSI=
Received: from DUZPR01CA0229.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::26) by GVXPR08MB11095.eurprd08.prod.outlook.com
 (2603:10a6:150:1fb::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:53:29 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::18) by DUZPR01CA0229.outlook.office365.com
 (2603:10a6:10:4b4::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 09:53:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 09:53:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LyPMlTFg7WSWQxXQzYXZdpTzrJOQIBh4G7y2ZaKOxElfOfqPkwPyK017z9GSx3ZGThpTtIbUjhE0pXDLHZJxzwK0FQGy6bfQOBkwPGSs4iyic9SCF8Bpkf2rnUHoDLkh+SI9PmhUBRd8ZzxV8uFN82V6OS9OAEvbttf7lZ3x+YhWKXvYrO9jtTxVQvf7t4zvJ8LVZAeqb5Ka7pj2i/8qGH9s7STRBfgp4+Sm83QMnFzlbvOVveFduTKdq35PYUbnpj59h6saRtQHPnCGfBEhhyEaV2Z3yKiatzA3Rr69VVxtNyKdYArGnMYG4/RKjvtxkYMhHc81r3Hq2FPrSihiiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vyG6dYAVkS+4iies2vWebBuPzC2j5wtkzm0D9PYXF0=;
 b=o5mvHsOe0t/ZVNnqimJqI6TIuhHDnNu8kzuwwq11QCKxJGdvZE7h2bYT/exg6HIW3GOz4Hv39HIJ3sqhFdiapJWAcBvBEbfLesaQvKnLGVfa08U/c9B69MBdKP2QpSMO3G+MMwy4r8Fanu/QsnYGPe1AVxASHBqRep945aP6A4YLfEfHsAnhOOSEiEdKhiAz2T3gIESAWrjldpVxc0EDRtg41zgefBurtNOW/BqkW1v1mMeHfZ/7reh0MALjqi1uZLuhCbvTrHodnitHbXFWg1+Q3lbUvKYo9L9wWc4D9OEAx236W0D+FxZqOiR4kR4guRrMXSQ/cYlOvyV0XZw67Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2vyG6dYAVkS+4iies2vWebBuPzC2j5wtkzm0D9PYXF0=;
 b=aQVDY/6KHKEEFEAYsqdEicjiwFXfu3dAMZVnBF2g0nyWO3otiwb7yfLqg1NmwSWG8TNed8HREUnX1P2Y9sqYGzVwnfgieK5XhOb2Eq23kCl/e9MRh+Mm0GvFcLWOr7q8RqON25rUn4usx2WAThqtUU0Lq2ipBRhHuuyGyPzKiSI=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by PA1PR08MB11623.eurprd08.prod.outlook.com (2603:10a6:102:554::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 09:52:54 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:52:54 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
CC: Florian Leferenz <florian.leferenz@wabtec.com>
Subject: Re: [yocto-patches] [PATCH wic] oe/path: don't follow symlinks in
 copyhardlinktree()'s hardlink test
Thread-Topic: [yocto-patches] [PATCH wic] oe/path: don't follow symlinks in
 copyhardlinktree()'s hardlink test
Thread-Index: AQHdgwtlTqq5EdEt10OJy+ZRxXO6TLdLEf6A
Date: Thu, 3 Dec 2026 09:52:54 +0000
Message-ID: <BC31ACCF-F9AC-4D58-AEFA-94125768F9B5@arm.com>
References: <20261203-fix-copyhardlinktree-dangling-symlink-v1-1-17e089e290a3@wabtec.com>
In-Reply-To: <20261203-fix-copyhardlinktree-dangling-symlink-v1-1-17e089e290a3@wabtec.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|PA1PR08MB11623:EE_|DB1PEPF000509F1:EE_|GVXPR08MB11095:EE_
X-MS-Office365-Filtering-Correlation-Id: 17d42f95-52b6-47b6-52a1-08df512347e9
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|4022899009|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261021135927099003|261026121527099003|261026140227099003|261022105027099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original: uyOQRkJXKleUpISKaXUQxkFXsEsRt+5B5SM2CZ4sabIRQWSn4AoPZMm1cY7P2TCVuVSRfx+aduTaY+f6qbD48qsclG5wueQu457ompvr3b8haLpLr9AVVF35B3nQ/nyyVWU/pEMX8ZhI7GT+M3bxMdshtu1rIwPAGIp+xzNht/qt9Xi3RKQHwHhC91X8ADfRN4cNCQFuOWuriMhGKoh7hPCGHHtVsR3R+MXIfDhFNeoJ0WYoFedwkPYNf3lBVymJ417hgQ4J/mvG1Zun5jTmg2GaPHhMfOdHNIkIvQtjkKu4KHPARVzizckbCvW2Smq+dTPHIHc3QA+R7B8e+5w4Eqfq29RXNCxdEihgQm0xIpjFw28jzRXNsHvSmvLTJZa0aMdrR6sniOIphctHAXYczXKpgxNBRXhbNq2reogCmEdCFPHaz/+XT8ar28YV1uoHVToe82tIx4/IOsEckNr9KvYEevpMAqVLTtWQYB04wVGuo4HjFLXpLzu1JwwN3NSaMGUrKZyM5RCIgosw8DR6pYpfgbvF9JwcoNbwgC7pZDkmOC7Ooesq0AQCkMdiAh4loDIUCCMJP/ORHlw/4pd/4Ga+wndlzWmfAJv6jSCSpykGxUjkxphd36QzS1JEfh4ZgwSP/nU1c9+dg+VeZ8BGm3R7kF1er/ynN/mQXRukOiI=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <37A9D679424C7C44A8A4F94D7F7943CD@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PQ+zpMpOXwPBLonx38cu/xqbEPJ0bG9uECYyS/i77gmdUyxi2fEipZ2MdssoC0jOGrIFO0Ib2cYJnB0L2FRe0Tf5t4LgPs/dzIWyamCQ8TxkkVorMSNLJNuyaxB1h7TayRwZOvtChQ3ye+mDMqKMItA8T/Poxd8KYF6P8GQHCwEGuR4XR9lgqq6s4KS/RTFKE8lGwEJXm7EUTry8iy4wRUEaR/raITaKtbNTj40Z6umYwe5dInxiL2y7rCqj9PchNZdM+1S2ImrseHoVDfq16sJr9ZIWo8UcfmpZ6MnTOkD2lJtng2wcujdBFSMwLlNC5okErQaScM9A+AbNMdXNIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR08MB11623
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: d8f9aa01-1ae5-4869-74df-08df512333b4
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|14060799003|35042699022|376014|4022899009|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: qFlpKMx4as4jV+UxusNT1YAAFvzKqqCek9B5kRaFtP4qFIdiMjGm7xg/7FSb8Nah7ydUvUkapXLeqZpNVtLkgI+he0rxySnE9Cg/EisHXb39NkiYSLHJsty0kPwe507iudf4X0vrKkMeeM856Eedz9y7su8AzIO/6R7JyAuaQk9efwho3hU0SOjPX6a423GVVx7HRPZRmxTSbJBwlydVPeFcnEijCSh/uz6mfLfKLNyEEiaL/hUJ1zn/oQJeF+6u6xnUUgeyXdmmOSGwJJBqrhhl8kXwIAMhN3TNAKJsQPBcwB1ADZ2iUJiblI8sAqoCwlza+vNQZYV5Z8se9C/ZW1SOVvNsn/0RmznHSjstoBMvZ7Au1cl4RJbLNt5RrZuIGQ0X9DL9F+M9mHOy11CP/iIyViTenl+yFXV/wk8vRCNLX2r0ebJob1V5dWaenodTRMV+Zz8x3tpf2OPCWLqHN3+8fI8fC7C5M8GXJ/3Ll3DCDNPBeiMZNgnCQ2jWXl6tvcKsb1iStxxnXZLcmQsW2wupVEgfoRqgPYsOPRFPvb4/k3tNxGv3mjs9Hr5o8kLRsZNm6rw1hnH0VEGfb3V31is9Yq4u9VaOTab+o3wD83v2/xztpvVt7GgvswK9Kd7u1sGfGI9HagHY0F0HLbEITg==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(14060799003)(35042699022)(376014)(4022899009)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mJNzj5BHawq41A1KscgiVttzv4RZsK9HJlnMTe+HMbwFMpCt1CzR+rfTzZjjRl2b61uykIkQk2pgor0pw0WLPcXIFXDDa/2GbL/x/JxT0NIHQYjvnxk62ceYcBPc/VmjygdoFW0TJhmOMYnuEUvOzo5giTj8j08WHpz0USoPmLFBVAK2oIygyomjSD41MdxHFetwU/XACVJV6ajaJgFG4/cjCXLxEsfT019jl44c6oobdoJQSYJNpykGmsk/lCJxcRSv0kXxJ+Th5p27IpOqWRYxYeu2DYu62ebJ7Kf/PnWe+Ft7kXdZ39e7sZzVIDShAOD+XlKKFJFf0gvEVMtRkpd1gMAAhmR+fxMJCAwZBiiqTmuSTiq+DF3nqSdMtPlIIu510C679z+fhI74Umxn24IXdknpaJpUmbf5KZ86HZAh5KYiJqmeluV1wQycy0Sw
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:53:28.1487
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17d42f95-52b6-47b6-52a1-08df512347e9
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11095
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 09:53:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5655

SGkgRmxvcmlhbiwNCg0KV2VsbCB0aGF04oCZcyBhIGZ1biBidWchICBDb3VsZCB5b3UgYWxzbyBz
ZW5kIHRoZSBzYW1lIHBhdGNoIHRvIG9lLWNvcmUsIGFzIHdpY+KAmXMgcGF0aC5weSBpcyBhIGNv
cHkgb2Ygb2UtY29yZeKAmXMgbWV0YS9saWIvb2UvcGF0aC5weS4NCg0KQ2hlZXJzLA0KUm9zcw0K
DQo+IE9uIDMgRGVjIDIwMjYsIGF0IDA4OjMyLCBGbG9yaWFuIExlZmVyZW56IHZpYSBCNCBSZWxh
eSB2aWEgeW9jdG8tcGF0Y2hlcyA8Zmxvcmlhbi5sZWZlcmVuej13YWJ0ZWMuY29tQGxpc3RzLnlv
Y3RvcHJvamVjdC5vcmc+IHdyb3RlOg0KPg0KPiBGcm9tOiBGbG9yaWFuIExlZmVyZW56IDxmbG9y
aWFuLmxlZmVyZW56QHdhYnRlYy5jb20+DQo+DQo+IGNvcHloYXJkbGlua3RyZWUoKSBkZWNpZGVz
IGJldHdlZW4gaGFyZGxpbmtpbmcgYW5kIGEgZnVsbCB0YXIgY29weSBieQ0KPiBoYXJkbGlua2lu
ZyB0aGUgZmlyc3QgZmlsZSBvcy53YWxrKCkgcmV0dXJucy4gb3MubGluaygpIGZvbGxvd3Mgc3lt
bGlua3MNCj4gYnkgZGVmYXVsdCwgc28gd2hlbiB0aGF0IGVudHJ5IGlzIGEgc3ltbGluayB3aG9z
ZSB0YXJnZXQgZG9lcyBub3QgZXhpc3QNCj4gb24gdGhlIGJ1aWxkIGhvc3QgKGUuZy4gdmFyL2xv
Y2sgLT4gL3J1bi9sb2NrIGluIGEgdGFyZ2V0IHJvb3RmcykgdGhlDQo+IHRlc3QgZmFpbHMgd2l0
aCBFTk9FTlQgYW5kIHRoZSB3aG9sZSB0cmVlIGlzIGNvcGllZCB3aXRoIHRhciBpbnN0ZWFkLg0K
PiBXaGljaCBlbnRyeSBjb21lcyBmaXJzdCBkZXBlbmRzIG9uIHRoZSBkaXJlY3Rvcnkgb3JkZXIg
b2YgdGhlIGhvc3QNCj4gZmlsZXN5c3RlbSwgc28gdGhlIHNhbWUgcm9vdGZzIGlzIGhhcmRsaW5r
ZWQgb24gb25lIGJ1aWxkIGhvc3QgYW5kIGZ1bGx5DQo+IGNvcGllZCBvbiBhbm90aGVyLg0KPg0K
PiBMaW5rIHRoZSBlbnRyeSBpdHNlbGYgaW5zdGVhZCBvZiBpdHMgdGFyZ2V0IGFuZCBhZGQgYSBy
ZWdyZXNzaW9uIHRlc3QuDQo+DQo+IFNpZ25lZC1vZmYtYnk6IEZsb3JpYW4gTGVmZXJlbnogPGZs
b3JpYW4ubGVmZXJlbnpAd2FidGVjLmNvbT4NCj4gLS0tDQo+IHdpYzogZml4IGNvcHloYXJkbGlu
a3RyZWUoKSBoYXJkbGluayB0ZXN0IHdpdGggZGFuZ2xpbmcgc3ltbGlua3MNCj4gLS0tDQo+IHNy
Yy93aWMvb2UvcGF0aC5weSAgICAgICAgIHwgIDIgKy0NCj4gdGVzdHMvdW5pdC90ZXN0X29lX3Bh
dGgucHkgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKystLQ0KPiAyIGZpbGVzIGNoYW5n
ZWQsIDI4IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+DQo+IGRpZmYgLS1naXQgYS9z
cmMvd2ljL29lL3BhdGgucHkgYi9zcmMvd2ljL29lL3BhdGgucHkNCj4gaW5kZXggOTViYjk2NC4u
NmQ2MWE2YyAxMDA2NDQNCj4gLS0tIGEvc3JjL3dpYy9vZS9wYXRoLnB5DQo+ICsrKyBiL3NyYy93
aWMvb2UvcGF0aC5weQ0KPiBAQCAtMTEyLDcgKzExMiw3IEBAIGRlZiBjb3B5aGFyZGxpbmt0cmVl
KHNyYywgZHN0KToNCj4NCj4gICAgIGlmIHRlc3RmaWxlIGlzIG5vdCBOb25lOg0KPiAgICAgICAg
IHRyeToNCj4gLSAgICAgICAgICAgIG9zLmxpbmsodGVzdGZpbGUsIG9zLnBhdGguam9pbihkc3Qs
ICd0ZXN0ZmlsZScpKQ0KPiArICAgICAgICAgICAgb3MubGluayh0ZXN0ZmlsZSwgb3MucGF0aC5q
b2luKGRzdCwgJ3Rlc3RmaWxlJyksIGZvbGxvd19zeW1saW5rcz1GYWxzZSkNCj4gICAgICAgICAg
ICAgb3MudW5saW5rKG9zLnBhdGguam9pbihkc3QsICd0ZXN0ZmlsZScpKQ0KPiAgICAgICAgICAg
ICBjYW5oYXJkID0gVHJ1ZQ0KPiAgICAgICAgIGV4Y2VwdCBFeGNlcHRpb24gYXMgZToNCj4gZGlm
ZiAtLWdpdCBhL3Rlc3RzL3VuaXQvdGVzdF9vZV9wYXRoLnB5IGIvdGVzdHMvdW5pdC90ZXN0X29l
X3BhdGgucHkNCj4gaW5kZXggM2FiZTFmMC4uMTgxMTI4YiAxMDA2NDQNCj4gLS0tIGEvdGVzdHMv
dW5pdC90ZXN0X29lX3BhdGgucHkNCj4gKysrIGIvdGVzdHMvdW5pdC90ZXN0X29lX3BhdGgucHkN
Cj4gQEAgLTEsOCArMSw5IEBADQo+ICIiIg0KPiBVbml0IHRlc3RzIGZvciB3aWMvb2UvcGF0aC5w
eSwgY292ZXJpbmcgd2ljJ3Mgb3duIHBhdGggbG9naWM6IGpvaW4sDQo+IGlzX3BhdGhfcGFyZW50
LCBzeW1saW5rLCBtYWtlX3JlbGF0aXZlX3N5bWxpbmssIGNhbm9uaWNhbGl6ZSwgd2hpY2hfd2ls
ZCwNCj4gLWFuZCByZWFscGF0aC4gVGhpbiBzdGFuZGFyZC1saWJyYXJ5IHdyYXBwZXJzIChyZWxh
dGl2ZSAtPiBvcy5wYXRoLnJlbHBhdGgsDQo+IC1maW5kIC0+IG9zLndhbGspIGFyZSBsZWZ0IHRv
IHRoZSBzdGFuZGFyZCBsaWJyYXJ5Lg0KPiArcmVhbHBhdGggYW5kIGNvcHloYXJkbGlua3RyZWUu
IFRoaW4gc3RhbmRhcmQtbGlicmFyeSB3cmFwcGVycw0KPiArKHJlbGF0aXZlIC0+IG9zLnBhdGgu
cmVscGF0aCwgZmluZCAtPiBvcy53YWxrKSBhcmUgbGVmdCB0byB0aGUgc3RhbmRhcmQNCj4gK2xp
YnJhcnkuDQo+ICIiIg0KPiBpbXBvcnQgZXJybm8NCj4gaW1wb3J0IG9zDQo+IEBAIC0yMyw2ICsy
NCw3IEBAIGZyb20gd2ljLm9lLnBhdGggaW1wb3J0ICgNCj4gICAgIGNhbm9uaWNhbGl6ZSwNCj4g
ICAgIHdoaWNoX3dpbGQsDQo+ICAgICByZWFscGF0aCwNCj4gKyAgICBjb3B5aGFyZGxpbmt0cmVl
LA0KPiApDQo+DQo+DQo+IEBAIC0zNzYsMyArMzc4LDI2IEBAIGNsYXNzIFRlc3RSZWFscGF0aDoN
Cj4NCj4gICAgICAgICBtb25rZXlwYXRjaC5zZXRhdHRyKG9zLnBhdGgsICJpc2RpciIsIGJvb20p
DQo+ICAgICAgICAgYXNzZXJ0IHJlYWxwYXRoKHN0cihzdWIpLCBzdHIodG1wX3BhdGgpLCB1c2Vf
cGh5c2Rpcj1GYWxzZSkgPT0gc3RyKHN1YikNCj4gKw0KPiArDQo+ICtjbGFzcyBUZXN0Q29weWhh
cmRsaW5rdHJlZToNCj4gKyAgICBkZWYgdGVzdF9oYXJkbGlua3NfZmlsZXMoc2VsZiwgdG1wX3Bh
dGgpOg0KPiArICAgICAgICBzcmMgPSB0bXBfcGF0aCAvICJzcmMiDQo+ICsgICAgICAgIChzcmMg
LyAic3ViIikubWtkaXIocGFyZW50cz1UcnVlKQ0KPiArICAgICAgICAoc3JjIC8gInN1YiIgLyAi
ZmlsZSIpLndyaXRlX3RleHQoImRhdGEiKQ0KPiArICAgICAgICBkc3QgPSB0bXBfcGF0aCAvICJk
c3QiDQo+ICsgICAgICAgIGNvcHloYXJkbGlua3RyZWUoc3RyKHNyYyksIHN0cihkc3QpKQ0KPiAr
ICAgICAgICBhc3NlcnQgb3MucGF0aC5zYW1lZmlsZShzcmMgLyAic3ViIiAvICJmaWxlIiwgZHN0
IC8gInN1YiIgLyAiZmlsZSIpDQo+ICsNCj4gKyAgICBkZWYgdGVzdF9kYW5nbGluZ19zeW1saW5r
X2FzX2ZpcnN0X2VudHJ5X3N0aWxsX2hhcmRsaW5rcyhzZWxmLCB0bXBfcGF0aCk6DQo+ICsgICAg
ICAgICMgVGhlIGhhcmRsaW5rIHRlc3QgdXNlcyB0aGUgZmlyc3QgZmlsZSBvcy53YWxrKCkgcmV0
dXJucy4gQSByb290ZnMNCj4gKyAgICAgICAgIyBzeW1saW5rIHN1Y2ggYXMgdmFyL2xvY2sgLT4g
L3J1bi9sb2NrIGRhbmdsZXMgb24gdGhlIGJ1aWxkIGhvc3QgYW5kDQo+ICsgICAgICAgICMgbXVz
dCBub3QgbWFrZSB0aGUgdGVzdCBmYWlsIGFuZCBmb3JjZSBhIGZ1bGwgdGFyIGNvcHkuDQo+ICsg
ICAgICAgIHNyYyA9IHRtcF9wYXRoIC8gInNyYyINCj4gKyAgICAgICAgKHNyYyAvICJzdWIiKS5t
a2RpcihwYXJlbnRzPVRydWUpDQo+ICsgICAgICAgIG9zLnN5bWxpbmsoIi9ub25leGlzdGVudC90
YXJnZXQiLCBzdHIoc3JjIC8gImRhbmdsaW5nIikpDQo+ICsgICAgICAgIChzcmMgLyAic3ViIiAv
ICJmaWxlIikud3JpdGVfdGV4dCgiZGF0YSIpDQo+ICsgICAgICAgIGRzdCA9IHRtcF9wYXRoIC8g
ImRzdCINCj4gKyAgICAgICAgY29weWhhcmRsaW5rdHJlZShzdHIoc3JjKSwgc3RyKGRzdCkpDQo+
ICsgICAgICAgIGFzc2VydCBvcy5wYXRoLnNhbWVmaWxlKHNyYyAvICJzdWIiIC8gImZpbGUiLCBk
c3QgLyAic3ViIiAvICJmaWxlIikNCj4gKyAgICAgICAgYXNzZXJ0IG9zLnJlYWRsaW5rKGRzdCAv
ICJkYW5nbGluZyIpID09ICIvbm9uZXhpc3RlbnQvdGFyZ2V0Ig0KPg0KPiAtLS0NCj4gYmFzZS1j
b21taXQ6IDYxMGE2MWEyNWU1ZmFkMGI2MmFiZDE5ZDYwZjBiMGUyMTBiMWRmMzQNCj4gY2hhbmdl
LWlkOiAyMDI2MTIwMy1maXgtY29weWhhcmRsaW5rdHJlZS1kYW5nbGluZy1zeW1saW5rLTgxNTc2
ZGRkMWIyNA0KPg0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0tDQo+IEZsb3JpYW4gTGVmZXJlbnogPGZs
b3JpYW4ubGVmZXJlbnpAd2FidGVjLmNvbT4NCj4NCj4NCj4NCj4NCj4gLT0tPS09LT0tPS09LT0t
PS09LT0tPS0NCj4gTGlua3M6IFlvdSByZWNlaXZlIGFsbCBtZXNzYWdlcyBzZW50IHRvIHRoaXMg
Z3JvdXAuDQo+IFZpZXcvUmVwbHkgT25saW5lICgjNTY1NCk6IGh0dHBzOi8vbGlzdHMueW9jdG9w
cm9qZWN0Lm9yZy9nL3lvY3RvLXBhdGNoZXMvbWVzc2FnZS81NjU0DQo+IE11dGUgVGhpcyBUb3Bp
YzogaHR0cHM6Ly9saXN0cy55b2N0b3Byb2plY3Qub3JnL210LzEyMjU3MDY4MC82ODc1ODg4DQo+
IEdyb3VwIE93bmVyOiB5b2N0by1wYXRjaGVzK293bmVyQGxpc3RzLnlvY3RvcHJvamVjdC5vcmcN
Cj4gVW5zdWJzY3JpYmU6IGh0dHBzOi8vbGlzdHMueW9jdG9wcm9qZWN0Lm9yZy9nL3lvY3RvLXBh
dGNoZXMvbGVhdmUvMTMxNjIyMTEvNjg3NTg4OC8xMzM5NzQ1MjQveHl6enkgW3Jvc3MuYnVydG9u
QGFybS5jb21dDQo+IC09LT0tPS09LT0tPS09LT0tPS09LT0tDQo+DQo+DQoNCklNUE9SVEFOVCBO
T1RJQ0U6IFRoZSBjb250ZW50cyBvZiB0aGlzIGVtYWlsIGFuZCBhbnkgYXR0YWNobWVudHMgYXJl
IGNvbmZpZGVudGlhbCBhbmQgbWF5IGFsc28gYmUgcHJpdmlsZWdlZC4gSWYgeW91IGFyZSBub3Qg
dGhlIGludGVuZGVkIHJlY2lwaWVudCwgcGxlYXNlIG5vdGlmeSB0aGUgc2VuZGVyIGltbWVkaWF0
ZWx5IGFuZCBkbyBub3QgZGlzY2xvc2UgdGhlIGNvbnRlbnRzIHRvIGFueSBvdGhlciBwZXJzb24s
IHVzZSBpdCBmb3IgYW55IHB1cnBvc2UsIG9yIHN0b3JlIG9yIGNvcHkgdGhlIGluZm9ybWF0aW9u
IGluIGFueSBtZWRpdW0uIFRoYW5rIHlvdS4NCg==
