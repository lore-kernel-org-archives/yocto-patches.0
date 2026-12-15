Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.93998.1797313151882454338
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 21:39:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=cmMbYrfA;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: sasikuma@qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G7F84125741
	for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 05:39:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=i1MXphC/cyf2IJu3Uc/o9g1Gu9bMgw96Icw
	kz9q2/34=; b=cmMbYrfAnJHaigSu57v6vipwqn2J8Ctbg/3bUnAztoKzIgw2jAT
	EJe9GB8DA8LnM00XLsP4UMy7eZnSlRERro/UdNeGTRvyqov8b+YFMS1lC66FdjSr
	WP1ZtekRFuDs6Xj5/tw3+D+nRUiyc7cqVAOmE+cgKzeLURQP4r6pzuGDxpXTO5Ow
	i2YCiqWQJk91qXzwFRawWO36k9LymfAP8ydcAD+rGCurO2brNEegqhNUldyYNz8P
	WIMYQCsT8jf9ZYd6UUSGMbKM3+M71SI/OnYtOkyt4V5R1toe0qKnAKZVjC+qEI3D
	TL2jm/xQoVrjhaILCfU0xdLYnGWLJrPszUA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf0yj4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 05:39:10 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5d7222633069;
	Tue, 15 Dec 2026 05:39:07 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com ([10.213.102.143])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BF5d7Mo2633063
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 05:39:07 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4060212)
	id 92D5A22C32; Tue, 15 Dec 2026 11:09:07 +0530 (+0530)
From: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
Subject: [meta-security][PATCH/V2] dm-verity-image-initramfs: split verity support into reusable
Date: Tue, 15 Dec 2026 11:09:05 +0530
Message-ID: <20261215053906.3146258-1-sasikuma@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20d27f cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=yTk2vlwI7VMJEB9mlwIA:9
X-Proofpoint-GUID: zxa_ovMHdS0JIA0Z6FBPvQOQpnsWri0i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX+NydQTs2Yn4z
 MYJh0my6r+Dp4H0qus+YdVnkHpSp8dtN23Vlmce9yHI+cnmzV4G2HonEyImqQ1h1UmmX8D12Pv0
 tnHoN4lvPBD9c5HLb5i45ZAtxpZImXRsgJo2YXXFJxpdXZbdkQAay791/+2GdgzZYMJgmb0ec2j
 NRXVxNuwUEm+OmnR5WfDDTvmuRVsdFlqoIX7yYUMFrpwcsAL3BmirmDgQxxkxvvTzYA5WLLwMdX
 D9BbLBLVbZmPobea64GBstu/rG5iSMIS7m1lVj2Mz5OtLhodelu2iaObzS/B3XL0GQZ2rLkUtnu
 ChtdtvYcf4k3g4Z4h4fxi9vbtE6sUWWxXwQhi2lG5rOZLpD0r+Ay2ooFGsAyUXQcoSfq8/2np7i
 GpOmkTmiWjXM9xcwNumlS2iF6kSwLXvlbZmCmnCn5SodTVrK5JoeA5FIoR5LR0YaSQGBKGq5Pxz
 DO6nqKaBKeIhabrXEVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfXxT5wn5JYzJ2h
 /gcea3bwx8n7XKaAkx47TMqXDfR8UW6lDcIv9yuz3yPTK1EiODhoKdcPIQ2n7QiSm9WVsc7XkcX
 zBF+ZYnj0tECj+iOB2Xh9zTLhCEIC5c=
X-Proofpoint-ORIG-GUID: zxa_ovMHdS0JIA0Z6FBPvQOQpnsWri0i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150022
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 05:39:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5752
Content-Type: text/plain; charset="utf-8"

Move the dm-verity runtime packages, roothash deployment and
verity-image rebuild dependency out of dm-verity-image-initramfs.bb into
a new reusable include, dm-verity-initramfs-deploy.inc. The image recipe
now simply requires it, so the produced image is unchanged. This lets
distros that ship their own initramfs recipe (e.g. meta-qcom) enable
dm-verity by requiring the include instead of using this image.

Signed-off-by: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
---
 .../images/dm-verity-image-initramfs.bb       | 30 ++++---------------
 .../images/dm-verity-initramfs-deploy.inc     | 30 +++++++++++++++++++
 2 files changed, 35 insertions(+), 25 deletions(-)
 create mode 100644 meta-security/recipes-core/images/dm-verity-initramfs-deploy.inc

diff --git a/meta-security/recipes-core/images/dm-verity-image-initramfs.bb b/meta-security/recipes-core/images/dm-verity-image-initramfs.bb
index 294c234..3847d3b 100644
--- a/meta-security/recipes-core/images/dm-verity-image-initramfs.bb
+++ b/meta-security/recipes-core/images/dm-verity-image-initramfs.bb
@@ -2,16 +2,13 @@ DESCRIPTION = "Simple initramfs image for mounting the rootfs over the verity de
 
 inherit core-image
 
+# Generic initramfs base. The dm-verity runtime packages (cryptsetup,
+# initramfs-module-dmverity, initramfs-module-udev, lvm2, udev,
+# util-linux-mount) are appended by dm-verity-initramfs-deploy.inc.
 PACKAGE_INSTALL = " \
     base-files \
     base-passwd \
     busybox \
-    cryptsetup \
-    initramfs-module-dmverity \
-    initramfs-module-udev \
-    lvm2 \
-    udev \
-    util-linux-mount \
 "
 
 # We want a clean, minimal image.
@@ -20,24 +17,7 @@ IMAGE_LINGUAS = ""
 
 IMAGE_NAME_SUFFIX ?= ""
 
-# Can we somehow inspect reverse dependencies to avoid these variables?
-python __anonymous() {
-    verity_image = d.getVar('DM_VERITY_IMAGE')
-    verity_type = d.getVar('DM_VERITY_IMAGE_TYPE')
-
-    if verity_image and verity_type:
-        dep = ' %s:do_image_%s' % (verity_image, verity_type.replace('-', '_'))
-        d.appendVarFlag('do_image', 'depends', dep)
-}
-
-# Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE
-do_image[nostamp] = "1"
-
 IMAGE_FSTYPES = "${INITRAMFS_FSTYPES}"
 
-deploy_verity_hash() {
-    install -D -m 0644 \
-        ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_VERITY_IMAGE_TYPE}.verity.env \
-        ${IMAGE_ROOTFS}${datadir}/misc/dm-verity.env
-}
-IMAGE_PREPROCESS_COMMAND += "deploy_verity_hash "
+# dm-verity runtime packages + roothash deploy + verity-image rebuild dep.
+require dm-verity-initramfs-deploy.inc
diff --git a/meta-security/recipes-core/images/dm-verity-initramfs-deploy.inc b/meta-security/recipes-core/images/dm-verity-initramfs-deploy.inc
new file mode 100644
index 0000000..cb96181
--- /dev/null
+++ b/meta-security/recipes-core/images/dm-verity-initramfs-deploy.inc
@@ -0,0 +1,30 @@
+# SPDX-License-Identifier: MIT
+#
+PACKAGE_INSTALL:append = " \
+    cryptsetup \
+    initramfs-module-dmverity \
+    initramfs-module-udev \
+    lvm2 \
+    udev \
+    util-linux-mount \
+"
+
+# Rebuild this initramfs whenever the verity rootfs image is (re)built.
+python __anonymous() {
+    verity_image = d.getVar('DM_VERITY_IMAGE')
+    verity_type = d.getVar('DM_VERITY_IMAGE_TYPE')
+
+    if verity_image and verity_type:
+        dep = ' %s:do_image_%s' % (verity_image, verity_type.replace('-', '_'))
+        d.appendVarFlag('do_image', 'depends', dep)
+}
+
+# Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE.
+do_image[nostamp] = "1"
+
+deploy_verity_hash() {
+    install -D -m 0644 \
+        ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_VERITY_IMAGE_TYPE}.verity.env \
+        ${IMAGE_ROOTFS}${datadir}/misc/dm-verity.env
+}
+IMAGE_PREPROCESS_COMMAND += "deploy_verity_hash "
-- 
2.43.0

