Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13991.1798632621733423589
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 04:10:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=VZNOWI1Y;
 spf=pass (domain: intel.com, ip: 198.175.65.15, mailfrom: chee.yang.lee@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798632622; x=1830168622;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=20hL2NJD0AdfiU/X6zCTKQ/kRg6h2ItMJwpfY3ymd4c=;
  b=VZNOWI1Y8cqxLLdS6dd4ISY0FlU5N+SbETWtzyMvLnxj1Ryzb3cOOE6T
   t62sMrBGISerlVkjvkWcITkq7IybYs8T/KJydxfQSBn6TAHgNXIvmVBWV
   9d2cG8gnlOOIdG5TURRW2bL5UyPSeN/qadiHyyJm1fbMFnIVxKZ9v+llb
   dEywPqNHl71JoHyK9n1CcNNXMStqwHmKwJyTXqAFPEp2peEeNggGbSl25
   OftNaidPRfqwbDBB384thRue+M/MlUe9pKGTuvYLtvt/JQGOcaLTpgY0R
   TUhRrpwjVeUZLOOr+gvcevrF8rpONrphw9TZC3d4B6QPse8SHncRJOIaC
   w==;
X-CSE-ConnectionGUID: 4LMl7f1lQJydEY/0MEh44A==
X-CSE-MsgGUID: ndM4WJjfSUyvrKZCHGcVAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7568536"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7568536"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:10:22 -0800
X-CSE-ConnectionGUID: VmfgkGSYQxSPXWtrHCDJNQ==
X-CSE-MsgGUID: dI/Q5hd1SPOn7uS5b5FsiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21380602"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:10:21 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 04:10:20 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 04:10:20 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.48) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 04:10:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UVM2Bf2i0upyY8gHiWk6ObuQdRoI0yEmujpFKHxwvs/AJHtvcHe21zVUbOaVIJLkSkuskpt2ztUiNF6IaLLAhAYfjkqfpBbLUou+/5NMPeN8kAuGwEAQYPijJOr4odNmHFGSKLwwk/mm7VAPkljTeChviPDDKFR6/Xt6vY4/lW+RP9oiq3EV81afnN3GVFSMDexSwofsqP+QnU3ZIsmSzv50iaR7snTjzfO6rT/VwuxGMSsNOBtbzmqZjTDVIGTgFxULeypr7t3ajDLXxvQOhVtv3NNZOYSMhlYEZJwNGgrasPSqn8yWOjabRduD9bOJorjnaLiIBBy2JeWuO27g9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=20hL2NJD0AdfiU/X6zCTKQ/kRg6h2ItMJwpfY3ymd4c=;
 b=GJpibOFWQv70bvGU8xkUm0kdQQy/6X/nGukKgUDbqFCXrTpW24BjDRh6NJOpVtkLFwKD0fFS9YYHNbnPVI2XeJPvri4X2Z3DPGHKjJU/57KFjTu9favDUd6V6xz79Bxh4hBw2jhYiGrqTXGlM9IvgPE4H5bjsffKHJodmPjaqyxhRkCZvyhG5sOPfsn1DnYhv2GC0CuZcXxdkXJ1uYSSpzljgisCIw31LQEv9oHUusJBF6x4vfcJz3dOC/4vsCWTowGvH1cRtiLRpfZ54zSuGl/Iv45ZnQn06SEklz+RDfsMsDnUKyvJQThr8L4gWm8ubxTvzc2vULWb6Kxmsi7cww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS0PR11MB6518.namprd11.prod.outlook.com (2603:10b6:8:d2::11) by
 DM3PPF5AD378C3B.namprd11.prod.outlook.com (2603:10b6:f:fc00::f24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 12:10:15 +0000
Received: from DS0PR11MB6518.namprd11.prod.outlook.com
 ([fe80::ea21:9eb2:1a65:afa8]) by DS0PR11MB6518.namprd11.prod.outlook.com
 ([fe80::ea21:9eb2:1a65:afa8%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 12:10:15 +0000
From: "Lee, Chee Yang" <chee.yang.lee@intel.com>
To: "vince_chang@aspeedtech.com" <vince_chang@aspeedtech.com>
CC: "sandeep.gundlupet-raju@amd.com" <sandeep.gundlupet-raju@amd.com>,
	"jamin_lin@aspeedtech.com" <jamin_lin@aspeedtech.com>, "Lee, Troy"
	<troy_lee@aspeedtech.com>, "yocto-patches@lists.yoctoproject.org"
	<yocto-patches@lists.yoctoproject.org>
Subject: Re: [yocto-patches] [meta-zephyr][master][PATCH 4/4] zephyr-kernel:
 Drop unused IMAGE_NO_MANIFEST
Thread-Topic: [yocto-patches] [meta-zephyr][master][PATCH 4/4] zephyr-kernel:
 Drop unused IMAGE_NO_MANIFEST
Thread-Index: AQHdlo0nTduMYysnhkO/Q5sF98RQUrdzObIC
Date: Wed, 30 Dec 2026 12:10:15 +0000
Message-ID: <DS0PR11MB65182D9AAC4CDD6D2B452CD7B921A@DS0PR11MB6518.namprd11.prod.outlook.com>
References: <20261228053429.2320163-1-vince_chang@aspeedtech.com>
 <20261228053429.2320163-5-vince_chang@aspeedtech.com>
In-Reply-To: <20261228053429.2320163-5-vince_chang@aspeedtech.com>
Accept-Language: en-SG, en-US
Content-Language: en-SG
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR11MB6518:EE_|DM3PPF5AD378C3B:EE_
x-ms-office365-filtering-correlation-id: b601477b-3df7-4a33-aaae-08df666ddce9
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|4022899009|10070799003|4143699003|11063799006|56012099006|38070700021|22082099003|18002099003|261022105027099003|261021123027099003|261022075727099003|261022115727099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: PkciHj8pAMOJzzWlhiKwaDHgcpbHMe++LXvxnO+HC0KCGnUnsJbECjXNV59u8OqGwL9efWjr58qU1vdemetJomf9VKwx1LRzIxrAXeGvAZfQ0KM0g1tjWguOuOQvuM9/9zI4CIsanuEwTWzzcORF4aG7TfKj5pnwpB8Hpv3wvcyIUdYpSF/onizBtmzTRehA5IvcBs94PFXi339tyeO/F7Ue03zGauzVYi1hfFS4ocGMtsidfWpp6nj0mP58PlznfiHLQB14j1JWukkQE7h1CXfGH1hGatTQeStc0UQjDI0kU2tde4CLt66Jq8pwrIf/daMcv3Z3lEqcAhrhe67totNm7SO4wgUp8peYxWudag6XLVCHqA+Q8HjdIp9G+B/7RX6OMeVAyBtM+jRNKUORgQ1bijV7pL2TtK5pYSpHNOZoc1gxziojB4L0oLS0hbMfVgTCFv5AyeiO/IsQlGl1D2/D1PUo+ThQorae7BufBiqY0h32Cqh8eOkGgX807+tzU3HaB4NgPVKLjibF0VsTfLY7A+rRvrI+r0VilAV1oYue7V2bIX3mo/NiAiZILiFOCyv3lrkjyKDl8VgY9jklPzY1ZrAm6BMe6XU2obiJQ+6lWo//Vpqe7T1IrtLwxYbpojJlJI0Lwd5SZBEpodeqmo6SyPc8mNSGQmUb/5zKDU4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB6518.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(4022899009)(10070799003)(4143699003)(11063799006)(56012099006)(38070700021)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?K7OHKdWNuASfOxZlCmkxoablUmsnQ1sq9j1dZW4Rex8kq6r46f+I9/VTan?=
 =?iso-8859-1?Q?UCgbxRcZS2r1f3ybRJeK9CkrnPP7KNfJJPy9nQ9ylcCwKIsZLvnJQ9KZeT?=
 =?iso-8859-1?Q?OEcerCkppuvjP+NHonA689BHHhF/Em8dUFX79mkSnTxBbqrXO2gJMbSwho?=
 =?iso-8859-1?Q?11SLF37X9hx4FB1Bfm9Zsy40c5PRU1/YRKZfnLkbADMaztMwB3msCWZFTu?=
 =?iso-8859-1?Q?QuvMAMFWknboKRD6vMho9pZ+dmhrhiKOJN5CgoTsHqI/7qCAFiz36opocO?=
 =?iso-8859-1?Q?2RHtW9iNaCgO4rul189E5hHuDrxFHTTmgHeFc/cCWbHDwe3T020gnbf7bs?=
 =?iso-8859-1?Q?QtSjpvccNdEdJUkQsoCcv4m7vm8BnfMUMB25k3tB0rbm1zNz+PyxUpbBlQ?=
 =?iso-8859-1?Q?f4jLIzV1q2g1Eqo8ioSZqmTJhpbcvnjTs6wvOtbWiHdo19nXOMCsjHIHlL?=
 =?iso-8859-1?Q?zNbZc4UhKdDBLEH1hZKGKF2Vy4D8x7CNqR/j3SnI0PekRYtEhXDuwvRLFu?=
 =?iso-8859-1?Q?uJf2JnFVfYHLHHHVusLuZpIeMxfGIAuSvSf2Rhlsm2lac/w2H1bia9STY1?=
 =?iso-8859-1?Q?ud6EYSO241ksYiKSnU0QFuPsh+YfH469yeEc1JWaejmy7GuarSlRahqc3q?=
 =?iso-8859-1?Q?B36sJORh47qj1zTFOLa8oeO60CdSi64i+FBUwMm1bVsEveRNs1HDdx3PGe?=
 =?iso-8859-1?Q?Q6fdYdEjOjEBDMohR6TbwVAuKKv0Tr6gtTGbI7ALENK5ywE4fNvORQnLkq?=
 =?iso-8859-1?Q?iJSzFugbBorqr+TwUQsbaQ0JNhBnXYMRCqKpg/nkshJ8ITBjPWfJpnmv/d?=
 =?iso-8859-1?Q?w1QP3JBG2VbDJtv0enKZOC9UhjYnMmyAVH5iyiBPGQCkpsLSMLA1NDlJAj?=
 =?iso-8859-1?Q?0eiWJvPV0H5XyJph6K3xtAw/HweVqMU1Zw6dWn/60rrLllpQ6zhenEM3aJ?=
 =?iso-8859-1?Q?7K01AT5JWvkAer3K6sr2DGiqAoZcHp8o1PXao+G/EGR/VxWpvDvH4yMOXH?=
 =?iso-8859-1?Q?GMjE3Kp6mA4IGqxdrTHspZSv503N2JT2jO+vUvNk61biX9h77gsULNRAu4?=
 =?iso-8859-1?Q?FnOHvXM1yvUZEMoqFUM7+geDsKL3KuChaTOxRLGfP+FzzsboQ2bu00LCna?=
 =?iso-8859-1?Q?g0ohAQS98SCvR1Z2dSY1X+I+gb9Uwx0rXY0GxhfQYon/UdbZcVtkbbLcyq?=
 =?iso-8859-1?Q?K2vZebN66n5mJp8cQVIkwxnSd3oBtUslfyNHA536havEB9kgVuq6aRYZlP?=
 =?iso-8859-1?Q?9b66YDU9cK3JPdFEFe0YHZkG392j42cx5T+RatbngD5V4KdkfLEF/8oYSO?=
 =?iso-8859-1?Q?dk/3d39Wfm/EL16f7lqm83xNye+LeEsl/u7+GWl5X61g2JjvJgBve8oBUd?=
 =?iso-8859-1?Q?tv9tlsNZC/b8aIVljw7zEZECsvXOuNIVqvJP2GTwlcv3WPipGpcejcKkUG?=
 =?iso-8859-1?Q?vY5QeCkErAx/iNYS/psSXAynzivLo6RBtQVbV54oyyB3D2qwhYfGpbzeGM?=
 =?iso-8859-1?Q?Jdp1L225z9LUJ2V2CUxhkuxCkdY6qTw1nObg2MbbYHzlBGFqYFKSDlBYh/?=
 =?iso-8859-1?Q?xLymuAaNRaQCIVKsYktFeTaCNx82Kjg37JHEBEb87mMLOTghycRoGmccMG?=
 =?iso-8859-1?Q?vJ2fS1I924StcDj/EcjVFqjYY3++uEDaEgmSOyCwULOl8F8lKztfdaU+1M?=
 =?iso-8859-1?Q?vIYpRy3y8UHeMljNuKXDVIaORYoOu86z65S/8rEFpQ9M58ISZl/SzqlJSl?=
 =?iso-8859-1?Q?Izu3D7Rmen0n3MrSneNLcScs50djR6RUGEoBFodqEK/rUo2AGbPAvhoOkR?=
 =?iso-8859-1?Q?HH3q0suW1pqW8s6nkT5SseoElk760+hNKBAg/ci6RvoEiMo4SqtvbXpK88?=
 =?iso-8859-1?Q?dR?=
x-ms-exchange-antispam-messagedata-1: YrilPYkGALWX3w==
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iD/yvOfhALDAEoF4NFnPXksSPKEsCdOlD/HGB6LJlTrN1uWEEAf+eFSK7RrbKMavUv7naZujYnUndBzXLWfdf8c1IxVnmCvRRifnTdIwOIvFViMN6IALiPlv6MJYQbit/Eo+U2RiAHqih3B5VOs127ouH1vVRnErAtnUI8e5iCKhMfi5BwcjMSrM1oWrrPCrXTJkM7Os4oc6TaI/kU7KrXdFrgBQi9SERLLKgnMPzZgZN6t3iHYHhjYBxtUl9Qb4E8FS5XFUatL0b1bB2qaRKCXd4G70RPWj0tp7inwhSUCfdvYB3N66jpXDlDcnwcNt/0mLPEl2E+Fa1Nb96R+emA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB6518.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b601477b-3df7-4a33-aaae-08df666ddce9
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 12:10:15.3648
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ghZFETMjBnXEI3I1eT6RtctOl2Z2yGFAuN76ghI+fxCxVUyM3bNsPSmvU9rRP5lggTuMHTSAaUn9mnatDRVgbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF5AD378C3B
Return-Path: chee.yang.lee@intel.com
X-OriginatorOrg: intel.com
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 12:10:27 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5855

Thank you for your patch.=0A=
I merged only this patch from this patchset since there is another earlier =
patchset for layer config updates[1]. =0A=
=0A=
[1] https://lists.yoctoproject.org/g/yocto-patches/message/5815=0A=
=0A=
________________________________________=0A=
From: Vince Chang via yocto-patches <vince_chang=3Daspeedtech.com@lists.yoc=
toproject.org>=0A=
Sent: Monday, 28 December 2026 1:34 pm=0A=
To: yocto-patches@lists.yoctoproject.org=0A=
Cc: Lee, Chee Yang; sandeep.gundlupet-raju@amd.com; jamin_lin@aspeedtech.co=
m; Lee, Troy=0A=
Subject: [yocto-patches] [meta-zephyr][master][PATCH 4/4] zephyr-kernel: Dr=
op unused IMAGE_NO_MANIFEST=0A=
=0A=
oe-core no longer uses this variable since commit dfbaae97f7=0A=
("oeqa/oetest.py: Remove").=0A=
=0A=
AI-Generated: Claude Code, Claude Opus 5.6=0A=
Signed-off-by: Vince Chang <vince_chang@aspeedtech.com>=0A=
---=0A=
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-common.inc     | 4 ----=0A=
 .../recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb         | 1 -=0A=
 2 files changed, 5 deletions(-)=0A=
=0A=
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-co=
mmon.inc b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-comm=
on.inc=0A=
index eb8f224..b0c9939 100644=0A=
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.in=
c=0A=
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-common.in=
c=0A=
@@ -3,10 +3,6 @@=0A=
 ZEPHYR_INHERIT_CLASSES +=3D "zephyr cmake"=0A=
 inherit ${ZEPHYR_INHERIT_CLASSES}=0A=
=0A=
-# There shouldn't be a manifest for zephyr kernels since there is no root=
=0A=
-# filesystem.=0A=
-IMAGE_NO_MANIFEST =3D "1"=0A=
-=0A=
 ZEPHYR_TOOLCHAIN_VARIANT ?=3D "cross-compile"=0A=
 require recipes-kernel/zephyr-kernel/zephyr-toolchain-${ZEPHYR_TOOLCHAIN_V=
ARIANT}.inc=0A=
=0A=
diff --git a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-sr=
c.bb b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb=
=0A=
index bafa6e3..e02dbe5 100644=0A=
--- a/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb=0A=
+++ b/meta-zephyr-core/recipes-kernel/zephyr-kernel/zephyr-kernel-src.bb=0A=
@@ -2,7 +2,6 @@ include zephyr-kernel-src.inc=0A=
=0A=
 ZEPHYR_TEST_SRCDIR =3D "tests/legacy/kernel/"=0A=
=0A=
-IMAGE_NO_MANIFEST =3D "1"=0A=
 INHIBIT_DEFAULT_DEPS =3D True=0A=
=0A=
 do_configure[noexec] =3D True=0A=
--=0A=
2.43.0=0A=
=0A=
=0A=
=0A=
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=0A=
Links: You receive all messages sent to this group.=0A=
View/Reply Online (#5827): https://lists.yoctoproject.org/g/yocto-patches/m=
essage/5827=0A=
Mute This Topic: https://lists.yoctoproject.org/mt/122963087/1648606=0A=
Group Owner: yocto-patches+owner@lists.yoctoproject.org=0A=
Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13233161/=
1648606/629479993/xyzzy [chee.yang.lee@intel.com]=0A=
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=0A=
=0A=
=0A=
