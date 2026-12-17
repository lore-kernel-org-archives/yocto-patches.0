Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13392.1797480532148005281
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 20:08:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Z73A9hF8;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=L12aS7l1;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bgSx3585372
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:08:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=k59/Qm69P0izhJQFj/M9NDQm3hsZShVL2zD
	6JhonB/I=; b=Z73A9hF8dGpawlnQyTiobgtUrlD0rnxIOie9htnsG2TtPCawQRl
	EkpM/Y1Y5JhO3fziw3twAqCZfi2CPwCsFCRsn+tYsgQ99cPg+3uUFUbUvkO5Y3GB
	3OTdrM20Im5X3kyWn/RrcwEJtO3gQNuQY4iu08ZmZ52wwX0wo8fLsxeHzRZMDhdp
	hVtj7b9UGTLyXXFbkC50p8+Vr7GUVOc6Ubh20eIIm3RQn+fJBksbLxO6TgaG9Pfq
	Xb6IbdggJB8yqzHFz6JPC5umtkEAoqYL2bXiAnb4lqsKhsmtlqAw3dmoUS9XPTG8
	azFPXaYaXCy3qstAxegyD0Dgh1eoECmz7Kw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73trn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:08:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so274612a91.3
        for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 20:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797480530; x=1798085330; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k59/Qm69P0izhJQFj/M9NDQm3hsZShVL2zD6JhonB/I=;
        b=L12aS7l1DTSxHu0mmWxK0Qvk/XN/tM6HDltuj66plFlLjIDGB6JezVPn+Rat/Qn9k0
         C7gvKuFWHOe6btMFysl6FRgXVOdp8k7BB5O/Sdqb6qJN+WUA5uwwyR8y7CHuhDHvkYRt
         wwxbR7Pl6SWSATGEPDtVVk7qwbKFOA9JS9vDzAwiTVacvbqr//H4p/j+7uCgT4F3a4HJ
         nqX5BLT7tmELlEPZoSTGsKA1u/Lw7r1cCAOhRjf6JpXb89+94b4Q5LVPusOoPbKX68Ge
         tiPFJwqpnldTJN9o+vxGYPRKaEe/+JRzLyo129/NEttdc3f+LDHkmofanOQiN6rkFUt/
         JbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480530; x=1798085330;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k59/Qm69P0izhJQFj/M9NDQm3hsZShVL2zD6JhonB/I=;
        b=Koqvp6aJhazmV2OYQkAM8cWcarcA3BoZbSmTlJAldB+MII4ZD4Pv5i/2RBbe45pq1v
         c8mIWRmn7xV+5kVAPfYkt55+LPiyWp5JADtFlG8lnngLfg8rYINe8wv4pEKjpGR5fm5y
         3QVUiiirlI89PHGsWpgjLbicCtMBJrN5Tr8Hp2Gtxt6DXVpX6X85JzB1Gc0OZatpaL61
         xwYQbCH8aX4zGxzlr8FhIUHoaGpYyDYlski52J2ejw2FfUkil70ZlFpDcX8CvjaRIvYY
         I0kJ5tj10qXVzsdAE1utaPLKX/luLhm+kKpRwQhKwWvVMxQ2Zxp7oYsDSsa+KJ3vafyE
         lG3w==
X-Gm-Message-State: AB4q+uECXC9OfI7TbQDH2dQ9Q1paAiLnlYSodYLD1XSA3bmpdHyBfTBx
	hharxiq/PaLD1qazo+DuIjXefSv6sW1bYrodBe9wDIuO3eNLtwBDIH0M9xk3ALZB8aCAc1Bw/Fq
	UpMhsJM9XCqhZTvQE6GVB+JygVIymUpb4EyeNYqL0id1FhNjLvL3s5pvn3nHipWQLVhnK5Gx34W
	hBMKqL7K1dwpUen+o=
X-Gm-Gg: AZFdTZeKrG9iQAyVPLpkuyPsSGtwiKRHKt2qwnfh/XfbLtZFV9pywKDgHnN7Nx54hsB
	oAQESO/2wISWuCtHxDBI/kCR+hUwq5CxGlbzE+MDwhTtPOXEUL++u5zXUE+P2I0ME2r6ljfLr9X
	2ZcrGSmdatED8/BhPZlsD/VIOnqsGJnrjH45y2T5NH8Gg0+M7TT1H/7ReHZIBVZ24dfpu+gW2LF
	N7UAmtVMjA5ag9askd/yu5hXoUnOzcq+cVW8MrPwiXtFhrhfVVVEckgsoqcOLFxqh6lakKdTqlv
	n4LD99zRrNhFbn5yI9S/fRdpJZS0Cgo8SUDaj15R5c1q3gt9hLVY6PfRB5kLGO4g/D6Bg4wlpIg
	O150n8OAaqAkQpHZz6R/zW+RSthDLqna/wbHKMjef0AfC31SbUmtsdZuVP8vd39mEFsMWilFJP7
	L5nu4DdutAPj4g07s=
X-Received: by 2002:a17:90b:264e:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3b97029997emr374180a91.42.1797480529842;
        Wed, 16 Dec 2026 20:08:49 -0800 (PST)
X-Received: by 2002:a17:90b:264e:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3b97029997emr374160a91.42.1797480529097;
        Wed, 16 Dec 2026 20:08:49 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm12739513a91.0.2026.12.16.20.08.47
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:08:48 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-dpdk][PATCH 1/2] dpdk/23.11: upgrade 23.11.6 -> 23.11.8
Date: Thu, 17 Dec 2026 09:38:42 +0530
Message-ID: <20261217040843.556041-1-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNiBTYWx0ZWRfX6TAarecNt/e9
 OwyvtHAfac7yX/9qj6v7JNU70NfQlYRP8jtz01VzH3H90dDk0mqzFJezrgueQVkZc44kRnOAHqG
 kk8t2dbUbi3s2AAm6fIaTxWX5idGgK4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNiBTYWx0ZWRfX3aDi0L5oUmkR
 wn9OiK+mT+BZsO9/XdZn9ALx3ab+TUdy/vr+4Xruag6bI1C4OFjE7cHdh2zz+zN/DIeBO/TmdKY
 KZQ73qon62AhBKGOfltmbkCw0rtseID4zHd3AWIIEhpA0pCbK1hJTq05GLvy//q+C+8hDnTfmQ1
 ZTkcSwLuuUl+0LWuEtGMNK12IBZoaPjsLMLrtGa/aLjU78mC+lcfGFvdZBR/RPnU8hbBkLDAyHz
 RPQ/y2onNav26QhPFM3d/P1bKOs1aMXRPtrmI2sEyzLV6R0niQHWXVo5y7UIZuNfe8IboRY+Fjj
 4/fY4UUPGlvzbQSHjwMYiv6oyPOLN0q7q5sB7GhALZoauJwB4BITUbVP5TzmwTZdym+gyI0z8vL
 KRoSXHkiU8uDUVWhH/tyn3h0701Z/0M5qrY6qykUjBV4yK3mOhRhLpuWAwsIMuLm4W1BkNOpOK8
 IM7TIYAS1wXgdrZC3Ig==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b236052 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Nv7X1xpV2TZ8rV6eFIAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Omvoh9xadvxK2uu-lWDL07Jb7PpMwYCJ
X-Proofpoint-GUID: Omvoh9xadvxK2uu-lWDL07Jb7PpMwYCJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1011 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170016
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:08:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5767
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 recipes-extended/dpdk/{dpdk_23.11.6.bb => dpdk_23.11.8.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename recipes-extended/dpdk/{dpdk_23.11.6.bb => dpdk_23.11.8.bb} (92%)

diff --git a/recipes-extended/dpdk/dpdk_23.11.6.bb b/recipes-extended/dpdk/dpdk_23.11.8.bb
similarity index 92%
rename from recipes-extended/dpdk/dpdk_23.11.6.bb
rename to recipes-extended/dpdk/dpdk_23.11.8.bb
index 617ad42..2dd27c7 100644
--- a/recipes-extended/dpdk/dpdk_23.11.6.bb
+++ b/recipes-extended/dpdk/dpdk_23.11.8.bb
@@ -5,7 +5,7 @@ SRC_URI += " file://0001-config-meson-get-cpu_instruction_set-from-meson-opti.pa
 
 STABLE = "-stable"
 BRANCH = "23.11"
-SRCREV = "484dba4a7efba97a9ce044f87e59c82f0f5aba0b"
+SRCREV = "c2f9aa4c7f421c4a21d6e70b275b22544a259128"
 
 PACKAGES =+ "${PN}-examples ${PN}-tools"
 
-- 
2.55.0

