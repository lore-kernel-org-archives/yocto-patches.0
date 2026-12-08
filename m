Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.17])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12342.1796737737030976392
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:57 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=H+iwoZx7;
 spf=pass (domain: est.tech, ip: 52.101.72.17, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ke2Rl/F0tA0+pVUbuBhFS/H4Xwzlb+0+xyZr3Q1efGXoIXy5dFU5xO3RvQR7wNAoh/SxC9q3h/NM1JQv4kHub8g9Y2FAKIYD7md7m39tDKpq7dhlXKf127kreHUsjGXKp27KHi+u4XDzP6HIwCZCkrAAyT25SRvb+yoN3mp9p7KXiebhstIHnbyOWcPuUQHm2h0VARkNn5HSSYPGxjpvXojZ5gJAdw7GsM7xAaCcZgy/uah0eNBD0iVIA4zyC0lFdHndv6T8viY55zmtuMQoWyZBLs8vxrI7KjBZ90BRyccVNcFyPsUVvrMMNeTBU01pxTYij4ed3U5g68L2BTW64g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rh8bn7ZqcGPloBZ6+hwepnwp12Ejrv8VglG3uBI0dcQ=;
 b=XnWxfbB0BO3bVmgubms8jp/Z2C5Iho7VFWFD/qwxPaO+WfOYn2wqcbSQtx1VwzzOSj/E7CZr5Bww9FsQ3q2EIUzthQiA1zEOYa20nWkJzx7yNi3+qWVfEwDFQejDem/AxJmx1j7yQoaw0U97j1dwn3ceGZxRL8Nb6kTzOHTkwH2tLDAbIRIzjHSe5TMGX7j6TeIJr4fOwnvOQWZhbKlG8icE/RzNuhUSJiPSF8HZLF4qVRyMof/8cg520yPNFtnkjsJQBlyuBpZGqT/UwGGpwyIQoWZu0xF8z/L/lnQKCfjv9G03yvBiIhEsNHiuDJBOhDgyOcD6fzDcxsMmnIQ3nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rh8bn7ZqcGPloBZ6+hwepnwp12Ejrv8VglG3uBI0dcQ=;
 b=H+iwoZx7cXrVy2/H+++6zLfYLlYjDGDR7VXKiHlJDi2vq8tIT5daAvm1ZZSkIY0D6VKbZlNYwCcvJhmZ2leiqrtqWsBZzSIaUj+peOTx8IJCCjT70FQJ0kNZzktqPglFX3lyhJqwr5/vqRRM5IbzeZFcbP10TkGt+SkjJkploVIWvIC6ZyqCYW3+y076RJJxks+UmfH+TwEeJKbMoujt26BfYSa/MbAoeXl4dClKU1ltvMlPB5XISuWygiR6wQn0e3Rc6iJmZ7LSvoOS7qK6Bvcezk/yeQXA+0B68mZc/H7jWndBmJAczOXXMx85zmN6HMb9YCWCD+W6hVIk6qcMPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DB8P189MB0811.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:52 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:52 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:50 +0100
Subject: [pseudo PATCH 7/7] pseudo.1: Document issues with unshared
 descriptor tables
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-7-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=1639;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=hfYtCFQGms2FLw38hXZSpeLe/nQumX0moyX13HoaD4k=;
 b=eZJv9fuDGLHFQrqi/Oi5MxewFuWtl9HlHX4h5x8cHEemqjY3qTr+PQZgimO6g3+mf67uk4QWf
 pQfvbzE3B3bCUmgZTyNjaNVldY2U5ZXGTy21ZEEFdnkwvppyFcRo5fS
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DUZPR01CA0277.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::21) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DB8P189MB0811:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5b35e423-acd1-45db-b6d8-9dd94f50065e
request-id: 5b367d5f-cf13-4c05-d178-08df5531febd
X-MS-Office365-Filtering-Correlation-Id: 5b367d5f-cf13-4c05-d178-08df5531febd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|261022105027099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Y25h9dvWNtpekZrvSHoiNa7GF4n5D5cn/n/eUkV4zWvh8cTE9QFbClHKi9A5rL0XV8fGOq8yiN+MB7MwHi4z5QVCEY6t2XuiFORyG1LBNGrSBmtvUoaqlGpYiy03NM+iLOUwve0wACuGr1Qe2/yxFiCuG8yNkceKJHJWG7MvJzVDiVodo7SgI3ocwzfzuvsQyErQwpKFCQNbNqS93rtdgMsBSW71D2qMNuZ5oqcsEXlEK6imMH2X/KxTlu5Uez6+lNTorDch9+YE8n0CDZqjjO76/HoAZcK+cm0/zWqSg3s3FlBDJMaPJVsPRpyvshdEEf6/xc/GqWWS4Hbq7HJrQJRWxLDuCk9n7ziw7X1WgDvyiE/d7IZyPSpPDnGsHjzMuewd+1GCqJW/4CfGgwGjJPuPRQch6fSqxFfW3pAj4qf+SeD9YGYYPMbUc7nIWzKEHjCIzjz3EdudUVnXn/VBhrlFAJnWfxtOQVKuXjOaphApHwi2PuPGYIqWj8ZjImU00Q3FFnCfbK5jP98B/bYpy7BTH8PjkVu5csFeTcaxXqqmX36mn/vcZhaNfOc+y0xwsIQ2B0a5mnE9+tO7jFibev2Ac4DVy70C5Miw4ZAkEbDgGKS5AaX9khFC/iKJyplTci/RIuTUJQtejiAjPnfiFRc77lSa5jxE2HLe5/BfyNs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kU9bvpJwNS2AGfvobCtY02X85fwyNsm47zsBR1ceV0xa/NfMf3kU5wSA6C3G?=
 =?us-ascii?Q?PLM636QSvwhW8ERsgymJNeDQp85iCHfMjJKqowzrxtQSTc/HbQvRNKlB+5Gt?=
 =?us-ascii?Q?8wFfnFCYCrwq5QkrsRvQ3aXoM69p+Y4QZ/CI4YePO4a8u777hDSzwF1vENXf?=
 =?us-ascii?Q?XDMXR0Xc9J6XbPOW5Rz4wdJ7n7JqXXwi/Pd31vZIhUXhToSYZxfpiXWJ/GFs?=
 =?us-ascii?Q?99E9VaNPtQRGT1uJk00k9lmLxCLniwN1kINnbxpM/KXnC+En2Kj0vfm1AylK?=
 =?us-ascii?Q?/Lk0QM6HWy/FqeSXQUeIriYht3PcJ9xD8g6bWqBtkI4j1EVO2jx/gavU2/ya?=
 =?us-ascii?Q?LXwCJS/AHpLkJG1o01rZTBUO8uMcm0M21BT+ssvubSm5eVuwsqyNn3UStRJ8?=
 =?us-ascii?Q?IN6zvkM9G90YepY4f9liVxmh0LJBe3l65Y7d0P30eTBcBCBilHln7lXzW4b3?=
 =?us-ascii?Q?Q04xA4TL+RWLSS3BzUf/c7Fc8n5lzi+ZLhotRrpuYnNA+uPxEI1e+XeB/1iz?=
 =?us-ascii?Q?SiHh0Hp8iDSzAEy7PTTSZCSGg9VLvlHnYIK7bBBgmzkPVqBU2gvXCOTdsrF1?=
 =?us-ascii?Q?2jUyEcV7kykYnRxhbaPLqPB2iv/gx8hpuCJTAhHS3/iwTCd3y5TC6DlXEgot?=
 =?us-ascii?Q?J+PTWG/fAAYDOTroxrBRsQU0Lj9XqVR62Zy0ffkrx5XautrK0kUvz2qXznzm?=
 =?us-ascii?Q?ve0NsE5vM+9CbhhNmKAQocX/MtFma5SXzz292y+iZhr87QVBXCJuOWRTEgiH?=
 =?us-ascii?Q?7XYzIKIbtGwv8xJG2OZPp4MXt3UJn81Yft0stsCJMh0mYQ0uWxSibyp6Ckga?=
 =?us-ascii?Q?ToxMVTxh8ofjvhJ5I4O2Zxxt0XX+0GIUApT4bA3dSEeR4qsun032dywow5RM?=
 =?us-ascii?Q?T0GXn+NeMZKc2oQ4QJnTmMXCIuPDbBMz+sgqQVMOqu+hxyMOBJSFq7dWKrDr?=
 =?us-ascii?Q?9HTSVd0Di8ydQe36wT450qdh0GO9VOfmgJlbvALSbs2SU4OdYc8ARldld+U/?=
 =?us-ascii?Q?fg8ZTX5wDZc+94w8FN7+6UULLx5y/ySszmedtAS9yX7rieYm4PRDksDpHgKc?=
 =?us-ascii?Q?ll0Ox5nh9RjAuS/CdG1GsYmXN0pCZdKf1q0EuxW95KpRl/KvFMDaDlhrwsWW?=
 =?us-ascii?Q?i0zKglTE13AxD8lPmQApQFTCc10k0RDGIhIzWzTTNUy1Rntndg0trvebv8+2?=
 =?us-ascii?Q?RBeFQK18Y1A1e3WSvyfMsDnZ0dWPZxBs8Q5ODFuSg1OfA6o6KiaSZ196Npe3?=
 =?us-ascii?Q?0yrN4mNWkKnv3l/DG+tVlTeVTnq3cyCKnI0FGZa1sxO3F9NkmUEzhXAnWOo8?=
 =?us-ascii?Q?zqJEDTica334+7nhAns7Co65KdqizgYlm8nJxMX1OcZyZwet7oGuR+nfYXGu?=
 =?us-ascii?Q?iiSOW3RGwVwKqefbipP0t8l3wU7RY7R2hitb6UWBA2uYfO7ThECGk4mrJzTj?=
 =?us-ascii?Q?77r7C50j+3gcq7AhbOxdvtdj0z+vHLI2hZII8b4jYJKQK1dn9yRvXAqyZzRk?=
 =?us-ascii?Q?JtgpLxIotUgsP8aPXkx+SDQ+y5aKvs9xkdGqS42xPsJyNx2osnSYBTWwogla?=
 =?us-ascii?Q?2IEHqlnWARydppM6S28WAAoUz8uNkNKIWmttJJV1h0JVxwjhIzscBiS2ag9f?=
 =?us-ascii?Q?PYMbnmK2/HS7d4r6SJQ8lfRYXRg9cqa+fGqLuYNhVnkf0v76WBDqO3BkD9J5?=
 =?us-ascii?Q?IabA8pqzp0ngfp/BW1C2uNXJW6/ja9UlbF+/jlW8v77W8XGyJ3xv67Qnnqdd?=
 =?us-ascii?Q?9cbwBMIClQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b367d5f-cf13-4c05-d178-08df5531febd
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:52.6199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sgADWvV9Zh0aE0LO7hnP4n/8Vv4aLH7r9oOrWiLm59PB9MpDgpNt6gEVySzkeNSOInVEpTD8kIT61SJCgjTYPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0811
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:49:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5702

pseudo keeps the path of each open descriptor per process, so a thread
that gives itself a descriptor table of its own leaves that record wrong
for its siblings: CLOSE_RANGE_UNSHARE drops the paths for the whole range
while closing only the caller's descriptors, and an *at() call on one that
is still open elsewhere then fails.  Record it in BUGS, next to the other
thread caveat.

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 pseudo.1 | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pseudo.1 b/pseudo.1
index c00dc64..60154c6 100644
--- a/pseudo.1
+++ b/pseudo.1
@@ -949,6 +949,26 @@ The
 client library is probably thread-safe, but has not been adequately tested
 or debugged in that context.
=20
+.I pseudo
+keeps the path of each open descriptor per process, not per descriptor
+table, so a thread that gives itself a table of its own leaves that record
+wrong for the others.  Closing a range of descriptors with
+.B CLOSE_RANGE_UNSHARE
+affects only the calling thread's table, but drops the recorded paths for
+the whole range, so a descriptor still open in another thread loses its
+path, and a call that uses it as a directory, such as
+.IR openat(2) ,
+fails.  The same mismatch arises after
+.I unshare(2)
+with
+.BR CLONE_FILES ,
+or when
+.I clone(2)
+shares memory with
+.B CLONE_VM
+but does not share the descriptor table with
+.BR CLONE_FILES .
+
 Filesystem performance is noticably worse under
 .I pseudo
 than it is otherwise.  This is probably because nearly every operation

--=20
2.53.0

