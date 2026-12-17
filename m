Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11403.1797472017874094792
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:46:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=XXw7tG43;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=JqBrzgYw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNulrG2547362
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:46:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=QMhY8CGjSIsIg5XGwIHeT6b0+JZwxU2wAP3
	b+KBTuSo=; b=XXw7tG43PbT/eu72GYTy5DqXwaY2A07SOhKdl5E7KUxYPn0keMT
	3ewAx+XLmaKB7iPBQW26mEVi00fFfCNLefuFtxdVB1Ed+0kv0EEDgr/pjDsAcYNm
	1xVKCBWZCc2sgtK7w7K30LMbjxwjpp+Go3jI3K/CXVrkm0P/+1nAuS+xGcpJT3B8
	d3iYBaDVxScyoj0mPXF5ATu4iR3/5waYHg/aFZ8isNXeKccsd/AII0j8SMTk0tCo
	8CPVXCDqsem6IVu25GDdC7lAUnu/L1r233Gx0A5sqQfzxj6bECaMM12ArXMwq3+R
	uJgoN9ojAN4qglrKgw4ZHVwA8344oBGvN8g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9g9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:46:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso2670545ad.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 17:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797472015; x=1798076815; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMhY8CGjSIsIg5XGwIHeT6b0+JZwxU2wAP3b+KBTuSo=;
        b=JqBrzgYwBSd1LMG7btmaA3DKjJTaWqogWnz8lPuSp8UQgj+b2vu724K4o+QIYUuIh6
         GXnjoadYGGNZRw3WJyuO1ee3uD0Bl0Jon9/hjvh0RoO4uXfIFoumgiuGngprY2mr5vPn
         cIujh6dZGWBMO/NytpEI7l65DxTo5UNhDeceJ6szBYgSAglX92zK4c4+GQNEUgcj9YW2
         pujzI4cjzrFt3kmUbUVNcDxEZmoA7pg+5otok/mGGNIFM2fbn6b2M6g7+9wQ8Mxq5FgS
         qMCGpet2g6+MNeI/q6pHfMGzcTnNRmpLUwI8KHxrsnMSLZsAx/IXNpjOp14Krm6S2eZG
         WQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472015; x=1798076815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMhY8CGjSIsIg5XGwIHeT6b0+JZwxU2wAP3b+KBTuSo=;
        b=CLowKKebjOc2SPNqF65qx6kPmOT1XNryyGJMdEZpAvfaqQiraIVAaT5ipv7O84z1GU
         7mETZ8m6S9Ok0FPR1Q1axKLsUi/ce/tMXl4aMwv7/hWsSZDHYRgY8HpFNaFKc8GAXtph
         zcgd9HQccfTRoTilLBI9tqicF/grFM/u4uPkE93OkTRFLGdvAwlzkUNBggX0OhDWXAcU
         H8sVUfhUg3XshEi3Ycp27yAqu6A1S2XVRlFnTMeYvLvj6xOU4mX504eUKcmoarb3J7xU
         3SSGa4OnXa9GvXuPpwdFN8jkcyonhvHBSpMrbqTqeo6pqluZ4C/r1zEWdaP1zTAVP2WH
         coMQ==
X-Gm-Message-State: AB4q+uF9r4QBNjQLjppQP71nnQOVXdHSAxZKgljPDKiykDFJCmVLqrVi
	y/XrsacG1EItS0NGChmoHj/GzuguRXdhhGz0ZfCHKU8uvOoRyslL6SL2d05DMeweDqd+JnqIYS3
	ynHZJb0k9NvYDDxQhUZCfgbhL+haJySYaBKWkaJvKQ2eVH7IcFXPlsFCup34DTkObnITu+BP7Ry
	CSvJS3gxUMkQ==
X-Gm-Gg: AZFdTZfLJSz3iewrhKhuYoZtX3sGhjO1A804F8LO74mynLzfBSVQx8wbCHfkUlv33Qv
	7uCNu+U6Ut/h++f1p+B54XJLCYgMdPUs8JWkotJvUEHqB6xWpYzCRB6I/TESH7X5+YSpBpvjbd9
	ySjZflRi9w98i+e2U90UUIPI4wjWSE0vU6B+ru13b71O4mQnpT9GlMST8rS+2msKRRHletVp1g7
	wQIOjfSLyXbdzWTcocvxA2b++RxObTLGPWY6IAZ1nq4oGy9kmAFrpeMfLc060lNfQYufRDajwWk
	FocknFyrA/Oab6aD/O8nmveBK5NZpaWn4sb4SK9Zx5JmMR7VuFxWj/q7AP/kibrjYSCX01i1Ljx
	geCVUI6ySojb4i8UKgStMX13UmaP/EdHWjQg29C/7kiJRuXBhcqflO8zzvoHB06J+pOimqiIRv2
	iS9vZsv7jk7I8ui0CJKna9h4gzvmPAYSal4zoWw0H/K2gGzKBz+Z8N8LluKos6V/W/XPi4+j54Y
	vWNbvmSE0JG1XjgDUYsPnKVCg==
X-Received: by 2002:a17:903:94c:b0:2f5:2b17:7354 with SMTP id d9443c01a7336-2f548c9d35bmr3132185ad.43.1797472015211;
        Wed, 16 Dec 2026 17:46:55 -0800 (PST)
X-Received: by 2002:a17:903:94c:b0:2f5:2b17:7354 with SMTP id d9443c01a7336-2f548c9d35bmr3131945ad.43.1797472014669;
        Wed, 16 Dec 2026 17:46:54 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm58391815ad.62.2026.12.16.17.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:46:54 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: anuj.mittal@oss.qualcomm.com
Subject: [meta-dpdk][PATCH] layer.conf: migrate to the new layer format
Date: Thu, 17 Dec 2026 01:46:52 +0000
Message-ID: <20261217014652.2023153-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: pUYWnUYlB1pifj2CVk_lGJVznZMrc262
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b233f10 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=OFRhrbLnT6POm7Fa7XcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfX6OeZWJF5wi20
 dyCh/Sd51tYiryG7Vz64uaSKNCI7+tWTVSH7YtH6AN1GPY6pp5a6cBgCc9C8uBJZSEemDFHJNrv
 +ZlY33QCesTpNx2+e8DdC99vpXnALng=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfX6w75EWBKs0nl
 aQ6CL2kt5I0n4uGdDlVyoKLceHPKRLpkbUG/gKWasG74rD1emBpYPBI8rLYHiZooXvORa9Bgkba
 zEyxBc2SUd5u5szNNDcrig3Tu4PBpB05buMS5wMNXBzCmCMh/7mMELZomNjqHbeaaV/hpnmEYYb
 k5n/lveA4/6VZVlapZXAFsys9OIp5p+fYhQFZtaXrj/ztGo9lK3LRzcc5aQedfCn82umwrY3wjY
 3vVra8rmoYecA6/IZiAzp/aOze1H6AlTOHUI/tcwEhC7Gol9/5muWTPtCYrwnP/3mXIA9ZfyZny
 vnhhNAPQQ5ofCPH9+SWvVwLo6/rGz35HSdxNqf1HdDLqKBTDTLdAyebD+d34GFDC0QEru/Oub+R
 xAzdPCYuqULN+craZwWteE5WrafB6j0NvWimMizRl5xcKuWmBf5JD+uj8myp3CT5/X96k/W9cJA
 mzzj/lZ8G+Rj/loP8RA==
X-Proofpoint-ORIG-GUID: pUYWnUYlB1pifj2CVk_lGJVznZMrc262
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170006
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:47:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5766
Content-Type: text/plain; charset="utf-8"

bitbake and OE-Core moved to a new layer format (OE-Core
b45a643af881 "core: Migrate to new layer format"): layer.conf is
parsed on its own and only a few variables leave it, collections and
priorities are gone, layers are identified by LAYERNAME, and recipes
for optional layers are found under dynamic-recipes/<layername>/.

Name the layer meta-dpdk and depend on oe-core under its new name.

Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 conf/layer.conf | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/conf/layer.conf b/conf/layer.conf
index 3f5edfc..fc11a3e 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -1,17 +1,8 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-dpdk"
 
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "dpdk"
-BBFILE_PATTERN_dpdk := "^${LAYERDIR}/"
-BBFILE_PRIORITY_dpdk = "5"
-
-LAYERDEPENDS_dpdk = "core"
+LAYERDEPENDS = "oe-core"
 
 # This should only be incremented on significant changes that will
 # cause compatibility issues with other layers
-LAYERVERSION_dpdk = "1"
-LAYERSERIES_COMPAT_dpdk = "blacksail"
+LAYERVERSION = "1"
+LAYERSERIES_COMPAT = "garburn"
-- 
2.43.0

