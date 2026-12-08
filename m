Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.66])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12337.1796737723967656798
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 05:48:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=G4RT85N6;
 spf=pass (domain: est.tech, ip: 52.101.83.66, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XMnHUO7pjAdEgP5GOB2MyHwU93mjSju06s+736lJLedgWX1uxi3vMnFnhyq4NBMcdDpLZituIJPpYUH7sMndANB7NvJTJlE3VtNHfLpEZuW6pw3Hqw3siDV0/nQjR7X6aqOL66QIcmaiyrgy+PlhmtGOVdA4i3F17XThFFNiTfbcyLGesuushnj31NX1HtApIerBZP08yWNhQmJIWGEcGKdHOcDP2jUwPMuR4rnssiFWkI6HbBUOjIUa5CGxua7zJyP3qP/ItimA75VVYzwJTkf7GpC390BvmmwL3zC+xi8aIp2RQzez4lMqUUmHzhTa2IRwX+eLvcF0WLIvhfPfKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JT+xZRYDFSj98zayjJ1ogWzUH1QafhftkL1dpKUFF2Y=;
 b=p/fMpHsht2muXjoVBNpeHdDHdA+NMQCm2+VQTEVtS0znKEKfji8VQRltsMdzQQdOdZrtu0kbd3Zzv5FWl6wEYCMxJp76TcupryBBRldYkgsuJkQ4a6FrEGGuDVhPmUuAlipnpQRoIIKlu2P2fuvCuyAj1GU1g1tvTrvLgABXeA9NThHyvKp4WANY8UT9E5NZ5mBA94SJYzs05bs01qmw9kX46Pc/38jgyS6+1r8bFzQorXmi0KzBdz8xDEyXrqPzxCBoU63/PsBJSW+EBF58+a3hngId/RgeUWKFEO3Me8D+ICvzXIqgBSZSgPNDSit6ahyod2XIurNY+cUFPFknYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JT+xZRYDFSj98zayjJ1ogWzUH1QafhftkL1dpKUFF2Y=;
 b=G4RT85N6PeuZRCl1golr9AvIynJ7KD01X3E3ROB5OrUOIryEg9vHwBnSjMbaIAJLafWr9m0DkWvIBVeSHMMjb5id0tGBrearGtkRQQbd72VBtJNXjX2qwBDdnrmQHZU6e7jlCFnayfb/Xn/C8fev1xbFVGvgcbyOIjsWO31u3+a/CtQ+14TkwmrjIu/YfQDGdAm7VNe+HvTOY8QelKSxH8xuSRWB2rFS7QF7foE2/W2JvrdGcxpmoUnUMG/ZZasrmAVW9oITqVR7c5g+OtKAkguQk0aRrVEj6v96tA0hxW9aJnj4P2/BK0Eo0GXoypRITdxYn3ntZpTFBGGpk4EOGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM8P189MB1282.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 13:48:39 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:48:39 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Tue, 08 Dec 2026 14:47:47 +0100
Subject: [pseudo PATCH 4/7] test-open_tree-syscall: Skip when the syscall
 is unavailable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261208-multi_env-v1-4-02b925c18a38@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
To: yocto-patches@lists.yoctoproject.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737699; l=2679;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=TiijALmDVd8qnK90cyZ1FIwqw+YJXrO1nTLmgmRt2CE=;
 b=dNeODf3QODI8OEmyV6EW3ZXB3IgPBkIon0Ll+YawTAqevjlqpn4c5BPdSUnvYDtGSlA+bTuWS
 ePfZDPpGgDMDNz6CIc2/fLT40Vq/blMg+je0FO0XLCXwTUzwdaXGVIg
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DU2PR04CA0344.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::17) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM8P189MB1282:EE_
X-MS-PublicTrafficType: Email
client-request-id: 74dc7cb7-0cff-4aec-bccf-6f5836ec7470
request-id: f04fb51c-c794-4fde-5012-08df5531f6ff
X-MS-Office365-Filtering-Correlation-Id: f04fb51c-c794-4fde-5012-08df5531f6ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: o09o3UvoeF0gzhndLTji3SP8cZCiVoGvYz3/0/sVQWOxDrLocXR+ba74LYHe6apZMfpqjV3I7s5FgRK7FQ2ODZ4ud9BJLAoQ8N1WIAv07tBUGLk5XnO2wSQQNLS8m+TwbOXoBfDOdaHdHIFeETB/XoAj5tdoJqccngx+MLkP0c9qpyR0txrFcJvMdzgpQrye+dE5Su28R1De9gtXEPM8JKawjpr6khQI3e1v4K2JE0B4QEIoTWmoZ+gnXwV99LZ16BLsoLtO82hprN4vC+j5MRsBI9FJIEFeDRG/EgV2VQq5fChWEO/LguZ9lEQvgsCqG7KzLctmstA6mF+7u63mhnsfof9HVlPtnwVEQajaCjevZ+V3KISgXtDVUKqPkcX+ZGFIQwKpqvyGy6gfiNSyE0pVEDts+q/Ifh80iG0T1DnzlgtagPJkjhzJll4QPYWHC4vkVdxE5mA0L/+IAxVY18U/lxK1oDSNP9dYVFiHoudNyRo2crHA+ajD2KPb6PjoaOasdo/z9+3qmyJGR4vTCl9Yt1Uh1WrmOlQJZcWsTQIVJQx3w0mIxslsAoA19znpGRmRkQDIYl3n3o5ES4MlxPzWkY5MVFlDy8/AdpBp3qK3Y4VQYMn1YOi5hNCKmuni7JLaDB6IWg99x/RElbRzT07ZH0xQUPf9aUE7GSLc4DU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3AYRrOMevbOjCZL9otFryJqa8uXd3OzML8DlDCCYYRHJPffWmWbf+NlGvlNr?=
 =?us-ascii?Q?3B++EfCJVOEpyY9dYtgoBW303Bam3FqRwzutx01XgHsdIARHnn5kLp89Dqkn?=
 =?us-ascii?Q?kRW39n1ZH+i/6n6CLLcCchywHs66MZbGP2S5eMdRpks3gg78/XZH3mHrzvLh?=
 =?us-ascii?Q?43hP+1ZKTzuN22+PtOlbrmaMsvsx4jbeuTKBmwxQopo4BDfK2rz6g87OabQc?=
 =?us-ascii?Q?PWkdX5C3vdOzUcPZfgvS7T6qrZm4GgRCTs0/Un4iQ2ja0GjbULI/SI2Iae8J?=
 =?us-ascii?Q?WTdJha/FcaVo9+RDIgBikzc97krgYoGfbsdsfA/Z5CPkG0iUwA7xo9xrx6tf?=
 =?us-ascii?Q?CMeL/xhLY7dU1IkUBHlNlQF/YUSz/OHz2CuJmezci4L3yOmjn52jhply+u34?=
 =?us-ascii?Q?nqJnVGEoFHgUAtjlq8Ee3Z8qGRaG1X4MQn4zLUbKIcLT8Q30goFZ36zxDJMF?=
 =?us-ascii?Q?dfOOQvXDZ82/z0CAVGVnqBLpCuDwt219HSUf9qutlep0kcQwhvtFqBKWSAGH?=
 =?us-ascii?Q?ZvoNPhZzJIgYGUOsMLpxF15DhVl3hMzkLd89rJcLx9+XBbr/nNmkKNtNMMz8?=
 =?us-ascii?Q?SHzpeH9Kam2KARZqceAeH49mL0KkYbVC9486+UYup5iRCpLZoE2Nj9FdItKT?=
 =?us-ascii?Q?PoeP/JEI6eKQecFn5b17n95MqQNMUz1iD7n5MmB8f6Mbn4tuysw13rr6S4yI?=
 =?us-ascii?Q?KLzhIF6dg+k8uR6KijUWmGrEMlNyasNpiGX2XRoo9iwDISawi2FyPyc+DR6N?=
 =?us-ascii?Q?DIbzvI0w3M6DvZLMGYdZAN61VZjme3D9kghrGRJ2zC/BM67CJeJsI/2X21yM?=
 =?us-ascii?Q?yaDEdY96SnfaXk636WtPGAiPZV3VcDMV1HkcgYEsCaEF/onlNYbG4OzRmKgi?=
 =?us-ascii?Q?+D5yebk1noeNDKH17rPTBx6GAeX2lq+w8DBZcOWtb0hBaiZG7DbtMXhO1fJq?=
 =?us-ascii?Q?36i5U38ZXh9lu6Yk3xmHtIpuhJV7NQKhMbA1wHuf8DlUwLVyCL3uAoZ07F/k?=
 =?us-ascii?Q?n0sLjE0JxJPK3cCBfnKTJjFhJV+z0TtTbNVVPFtDRSrgtGhJwFqU/CUSVF1L?=
 =?us-ascii?Q?Y1xhcMHBdUCiY6nfnDrAd71FVlXQ1FieXZ0tMoVkpgeeVA7fc64y7hTy0L64?=
 =?us-ascii?Q?wAvp+Te3F2tFbnUPII+a90VscM0wcoM5qaVi87cKtsqKsBSWbljh+wUPv1CQ?=
 =?us-ascii?Q?YKMWgmE5zVMfuUKImrJeEE7YHhcvnsH87llvnW5Lh+w/L6Rfit3cy4Qyu5wx?=
 =?us-ascii?Q?vH0ejvoFgU7PLxecbBjVeVRU0jXDMVEyX7RwE7j2M7kr8o/J6+hGqV2NsA4W?=
 =?us-ascii?Q?dCNYA4muooeOD2nYZlLjOwCqIhci3A0GQtZqMjSssOiaVQz6A1QkZB9sGCIM?=
 =?us-ascii?Q?T5vyr3C5EoLBZuI4DxWPIENsvZ8Jbu8VOK4XuRr9lS3T3Wh6g7qETzDlZxIK?=
 =?us-ascii?Q?adE/Gn56y+qJv2nyyFtM533h3G5+888rzth4N+hxFsqRac3bIU7e2r5rIE5f?=
 =?us-ascii?Q?0Pbe5uBP+laPC/JAJXU1Ast6JzqXTJuCibThqyx53jSVR2LLeDe45tffvyXz?=
 =?us-ascii?Q?BUoxaLWgkcNMMEZJsfBgeMINg+Gr2YnsN+efzeYj6/md/4pDCvd0myRnNkzy?=
 =?us-ascii?Q?qc2h7F4+bqHGoh00nZ6dPxOcdfHi3JiAAIMCJF2+I5cTU5QvqEZ4mcmRKih2?=
 =?us-ascii?Q?uHMhA0+RKinawst8ULkMai8mRy+OSrJTIoA7fGs5N3bGYD2iKiA90NMUmAhj?=
 =?us-ascii?Q?x0F1RziWhQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f04fb51c-c794-4fde-5012-08df5531f6ff
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:39.6595
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ywC7+Wwgmb09lUNHdCqeUxn+10HFSwTli/DxIZyJuOIK5zxa7A0cOAkEY86ueSaCGQdZXpp7MPFL2PRnCnYHdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1282
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 13:48:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5699

The test failed in a default Docker container: open_tree() returned
EPERM, because the default seccomp profile only allows the system call
with CAP_SYS_ADMIN.  The kernel itself asks for no privilege when flags
is 0 (only OPEN_TREE_CLONE and OPEN_TREE_NAMESPACE are gated), so EPERM
says the call is unavailable, not that pseudo got it wrong.  Add the
probe the other open_tree tests have, skipping on EPERM and on the
ENOSYS of a pre-5.2 kernel, and the wrapper's 77-to-255 translation
that goes with it.

AI-Generated: Uses Kiro CLI (claude-opus-5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 test/test-open_tree-syscall.c  | 18 ++++++++++++++++++
 test/test-open_tree-syscall.sh | 16 ++++++++++++++--
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/test/test-open_tree-syscall.c b/test/test-open_tree-syscall.c
index 42eeb37..d7e7407 100644
--- a/test/test-open_tree-syscall.c
+++ b/test/test-open_tree-syscall.c
@@ -3,6 +3,7 @@
 #include <errno.h>
 #include <fcntl.h>
 #include <stdio.h>
+#include <string.h>
 #include <unistd.h>
 #include <sys/syscall.h>
 #include <sys/stat.h>
@@ -137,6 +138,23 @@ static void cleanup(void) {
 }
=20
 int main(void) {
+    int probefd;
+
+    /* ENOSYS means the kernel has no open_tree(), EPERM that a sandbox
+     * refuses it: Docker's default seccomp profile only allows the system
+     * call with CAP_SYS_ADMIN, while the kernel asks for no privilege at
+     * all for flags =3D=3D 0.  Either way the call is unavailable.
+     */
+    probefd =3D do_open_tree_syscall(AT_FDCWD, ".", 0);
+    if (probefd =3D=3D -1 && (errno =3D=3D ENOSYS || errno =3D=3D EPERM)) =
{
+        fprintf(stderr, "open_tree syscall unavailable (%s), skipping.\n",
+                strerror(errno));
+        return 77;
+    }
+    if (probefd !=3D -1) {
+        close(probefd);
+    }
+
     cleanup();
=20
     if (mkdir(TEST_DIR, 0777) =3D=3D -1) {
diff --git a/test/test-open_tree-syscall.sh b/test/test-open_tree-syscall.s=
h
index b3cd550..dc648e2 100755
--- a/test/test-open_tree-syscall.sh
+++ b/test/test-open_tree-syscall.sh
@@ -1,9 +1,21 @@
 #!/bin/sh
=20
-./test/test-open_tree-syscall
+# rc 77 indicates the open_tree syscall is not available, so report skippe=
d
+# (255).  Either the kernel is older than 5.2, or a sandbox refuses the
+# system call.
+run_test() {
+	"$@"
+	rc=3D$?
+	if [ "$rc" -eq 77 ]; then
+		exit 255
+	fi
+	return "$rc"
+}
+
+run_test ./test/test-open_tree-syscall
 rc1=3D$?
=20
-PSEUDO_IGNORE_PATHS=3D/ ./test/test-open_tree-syscall
+run_test env PSEUDO_IGNORE_PATHS=3D/ ./test/test-open_tree-syscall
 rc2=3D$?
=20
 exit $((rc1 | rc2))

--=20
2.53.0

