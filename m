Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5907.1797407405359061990
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 23:50:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=j9RwytWk;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.180.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2U0SX1861654
	for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:50:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Fu1992XMJJpYUvkr+1FZnAOOoiqjv+cIVHw
	xEY6B8fI=; b=j9RwytWkcLlavgMh/8sgiUav0u6DzoN5rFk6JUrXNGunYOS0lFP
	qsryIrd6DJ4EVYiLfSLCvt4d1gVFFUKOLg67uZP8trpgql1fmR+zdeSmTL21403e
	iA7TV2bmo6EzU7niEzf697oe/eNyCyBVNY6odcTfZq0ojjfMDx12RFl/WmSssknO
	R9FlcvUW7tGgbFpbdvMSPZL767r4D6NMuiq9/U3JYolRbGXihCXrX+Wc6bpOP/20
	xc7n/tQdTzOVmsHYUhAvs170AKC4w0kJr+Je1Z00tuLJhvwtpHYCv+ZH6TePxURU
	u7jV3avSC1FnUe21aOJMZ+wab5VqSqijtKQ==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftkg0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:50:03 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7o1Sn3745797;
	Wed, 16 Dec 2026 07:50:01 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BG7o0MX3745783
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:50:01 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id B94CA3F2; Wed, 16 Dec 2026 15:50:00 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [meta-selinux][PATCH] refpolicy: quote CUSTOM_BUILDOPT on the make command line
Date: Wed, 16 Dec 2026 15:49:58 +0800
Message-ID: <20261216074958.3718069-1-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2242ac cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=hmarl2bx2q7suD7KgDIA:9
X-Proofpoint-GUID: AM0-G3dMNYAlT3igxRcFHDv9WM76yCJf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX5G5ep7IsFfAz
 td6KIRzHp2+m+4bVbAvkwH24QzLhn+QareRDwMTffI45QriNHjQdJIcLg79SRsPKnuY/3Vngh+w
 lObsl8Uq6fLL3oLIGO1r8v4s1pIkKbimyg5ROLPJHWaTrbTnv2b1gr0+ShNbD31sKDwwPEfqYKX
 2BHwqehuH0W2itM0QXzhK9uQx7SqqCAJxSFslo0/FVYaaZnBtSMHqPcZ94a6hZv++kGoq6V4aP4
 MeDKbwFQm/iTGFp2xlesybT9PHxKeUqGekaAUX0kvrSSyfFiGKA7U39zuVX9Dct+9neGVtxVqW+
 hU7Jxf5L2agd5dQ+paSzZi/oPlE0OMTzCUymc8nzvmndxqu577QRxVExcheYtC8MxhBqFF7YBs5
 oV75Mpb73XUsqsm0sZVK0R6HHQQD/on6pW9GksNTuGv5mV8cKy5uJS3MGF/FU3CgrdPOhKmD+Pi
 K3BHAmb0BLuWFqDJF5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX7iuv7KMJfHqi
 Gyb8OZftjQ9fcnfI0hD5ubg1Qmxy6AwB4ZdperG855JAgHJlMxNNDsKaKKhh+NdIjAR/u0oAX+A
 kX6fuRfjpFCUkkhaGhwFzkj36gSL0oc=
X-Proofpoint-ORIG-GUID: AM0-G3dMNYAlT3igxRcFHDv9WM76yCJf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:50:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5762
Content-Type: text/plain; charset="utf-8"

POLICY_CUSTOM_BUILDOPT takes a space-separated list of refpolicy build
options, but EXTRA_OEMAKE passes it to make unquoted. With more than one
option the shell splits the value: make receives only the first option
in CUSTOM_BUILDOPT, treats the rest as goals and stops with
"No rule to make target".

Quote the value so that every option reaches the refpolicy Makefile.

Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
 recipes-security/refpolicy/refpolicy_common.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
index c9d752b..7eeaa6f 100644
--- a/recipes-security/refpolicy/refpolicy_common.inc
+++ b/recipes-security/refpolicy/refpolicy_common.inc
@@ -133,7 +133,7 @@ EXTRA_OEMAKE = "NAME=${POLICY_NAME} \
     DIRECT_INITRC=${POLICY_DIRECT_INITRC} \
     SYSTEMD=${POLICY_SYSTEMD} \
     MONOLITHIC=${POLICY_MONOLITHIC} \
-    CUSTOM_BUILDOPT=${@d.getVar('POLICY_CUSTOM_BUILDOPT').strip()} \
+    CUSTOM_BUILDOPT='${@d.getVar('POLICY_CUSTOM_BUILDOPT').strip()}' \
     QUIET=${POLICY_QUIET} \
     MLS_SENS=${POLICY_MLS_SENS} \
     MLS_CATS=${POLICY_MLS_CATS} \
-- 
2.43.0

