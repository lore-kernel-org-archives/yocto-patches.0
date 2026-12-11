Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6558.1796970864944517684
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 22:34:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=WKq7isus;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: sasikuma@qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6KCmZ1135189
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 06:34:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rc/cCZcBrGcj7mKKkf0uevcFX7Bisn5PTIL
	nNVJY/rM=; b=WKq7isusFyCL1q17GBLpf8s3HDmhG+LXS9tVh/9YUg+ZjMOCkES
	PpCbIWHMpe7MBkV43qnGBAOkJbclXO9y7Q4v9+JolwDlrcZKZtq2+cVsXbSgRxoq
	IbX9xHlpZSm1rj4O348qvn5APyVt11HkSnIrMBZHzS3VsutH61dyZXgKamks+He/
	LftYmawj0mcyz8pDGynkZNsU0oU5Mud+K4jY8IJ9YwTYoJsy3Cg0K5Ft923MonTP
	xExS60WDYJGx3NnR9bVioB77ArBCdMAhajFiVG9X8K1WAppfaZ3PJZQeFXSMKoKe
	O5FUxlMIfvkE1L1ByEXL4Vs8Iu9Ba6uvV9A==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf01m9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 06:34:23 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6YL1P3657293;
	Fri, 11 Dec 2026 06:34:21 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com ([10.213.102.143])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BB6YKxl3657287
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 06:34:21 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4060212)
	id 8027622C32; Fri, 11 Dec 2026 11:58:17 +0530 (+0530)
From: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
Subject: [meta-security][PATCH] dm-verity-image-initramfs: split verity support into reusable include
Date: Fri, 11 Dec 2026 11:58:12 +0530
Message-ID: <20261211062812.3309493-1-sasikuma@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX8A8QHK1Tuzzt
 xYVAlHxORj4ltSqKlbLfM1X2X5Wt1ya9tK7V/Ne4mJxzeBcVc/vQI9k1PK440y2wRmpKLk8oiVS
 eMUVUWQEiHRu1eOW9wZK7lv5UeoMLqg=
X-Proofpoint-ORIG-GUID: n-C13mdMnEBnvg9K5jPYsxyZ9Ppdwjb5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX/43TPKMawehj
 uioU5o4ZXr379ZOmsHFiIvIBGt138f+drBFcEVVzA5hgLUElptVU/H0Zw/Uu8WkpsBniDX0mufe
 vqwk6RBGROvY1c+Y7TxMz7NPiI2aNLPuie3HYchb4zsvXIeBFao8ZFb8ET0faltNp/iSdT1dBPO
 c1/M1212XGlEb0rW9HWDewUSOfmiqbqBCZpimdTRIzzAopzS6bVAatLW81C+ms6OmHii30wNa2P
 yuYdy7KefazQlbpL+DbKCwztmBkQQJQdq4vDUanhpNspFdnk7oRa/O4ChjdXOOlalGCgxIZwiCv
 sOHzLfPLsaqX/Cv1R/ymeeB1m9rJnaCeHmTQZssFaMrgyo/uhvk8YUA5+wHkGszOJLAX6Z7jRSS
 HJa1O8dZt7jDuMYGO2IAOhExZL1M3DUWeJVkOQxvuSXrI1kJDkhOxaoAL72C78WIlF7cDL+E8n7
 pb2e2bwUuRAp1nsT8xg==
X-Proofpoint-GUID: n-C13mdMnEBnvg9K5jPYsxyZ9Ppdwjb5
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1b996f cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=zJdDGsJtMFeq-JHiMeAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 06:34:29 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5739
Content-Type: text/plain; charset="utf-8"

The dm-verity runtime packages, roothash deployment and verity-image
rebuild dependency were embedded in dm-verity-image-initramfs.bb, so
they
could only be used via meta-security's own initramfs image. Distros that
ship their own initramfs recipe (e.g. Qualcomm Linux / meta-qcom) could
not reuse this logic.

Move it into a reusable include, dm-verity-initramfs-deploy.inc, which
appends the required verity packages (cryptsetup, dmverity/udev modules,
lvm2, util-linux-mount), deploys the roothash env and adds the rebuild
dependency. dm-verity-image-initramfs.bb now just requires it, so the
produced image is unchanged. Any initramfs image recipe can now enable
dm-verity by requiring this include.

Signed-off-by: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
---
 .../recipes-core/dm-verity-image-initramfs.bb | 23 ++++++++
 .../dm-verity-initramfs-deploy.inc            | 54 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 meta-security/recipes-core/dm-verity-image-initramfs.bb
 create mode 100644 meta-security/recipes-core/dm-verity-initramfs-deploy.inc

diff --git a/meta-security/recipes-core/dm-verity-image-initramfs.bb b/meta-security/recipes-core/dm-verity-image-initramfs.bb
new file mode 100644
index 0000000..3847d3b
--- /dev/null
+++ b/meta-security/recipes-core/dm-verity-image-initramfs.bb
@@ -0,0 +1,23 @@
+DESCRIPTION = "Simple initramfs image for mounting the rootfs over the verity device mapper."
+
+inherit core-image
+
+# Generic initramfs base. The dm-verity runtime packages (cryptsetup,
+# initramfs-module-dmverity, initramfs-module-udev, lvm2, udev,
+# util-linux-mount) are appended by dm-verity-initramfs-deploy.inc.
+PACKAGE_INSTALL = " \
+    base-files \
+    base-passwd \
+    busybox \
+"
+
+# We want a clean, minimal image.
+IMAGE_FEATURES = ""
+IMAGE_LINGUAS = ""
+
+IMAGE_NAME_SUFFIX ?= ""
+
+IMAGE_FSTYPES = "${INITRAMFS_FSTYPES}"
+
+# dm-verity runtime packages + roothash deploy + verity-image rebuild dep.
+require dm-verity-initramfs-deploy.inc
diff --git a/meta-security/recipes-core/dm-verity-initramfs-deploy.inc b/meta-security/recipes-core/dm-verity-initramfs-deploy.inc
new file mode 100644
index 0000000..a26d09a
--- /dev/null
+++ b/meta-security/recipes-core/dm-verity-initramfs-deploy.inc
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: MIT
+#
+# Reusable include for initramfs IMAGE recipes that need dm-verity rootfs
+# support. Extracted from dm-verity-image-initramfs.bb so that distros which
+# ship their OWN initramfs image recipe (e.g. Qualcomm Linux / meta-qcom) can
+# gain full dm-verity support by simply requiring this file.
+#
+# It appends the verity runtime packages the dm-verity initramfs path needs
+# (so a reusing distro does not have to enumerate them), deploys the generated
+# roothash into the initramfs, and ties the initramfs rebuild to the verity
+# rootfs image:
+#
+#   cryptsetup                - provides veritysetup
+#   initramfs-module-dmverity - the init.d/80-dmverity hook
+#   initramfs-module-udev,udev- start udev so /dev/disk/by-* and /dev/mapper
+#                               nodes/symlinks are populated
+#   lvm2                      - libdevmapper + device-mapper udev rules needed
+#                               to create and expose the verity mapper device
+#   util-linux-mount          - mount(8) for the verity rootfs
+#
+# The consuming image must set DM_VERITY_IMAGE / DM_VERITY_IMAGE_TYPE and
+# inherit an image class (e.g. core-image). The 80-dmverity hook reads the
+# deployed roothash from ${datadir}/misc/dm-verity.env at boot.
+
+# Verity runtime packages (appended so this composes with the image's own
+# PACKAGE_INSTALL instead of overwriting it).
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

