Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37591.1796059867960033467
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 09:31:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=e4XwRm9W;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=bphiUY5h;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvq81406645
	for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 17:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=f1fyUSNr70p8hunkwzPFnUR1YyocQQz6OpZ
	hN46V8J0=; b=e4XwRm9WwUEw7BBYlTkFsjXsx6SAZ6aopYawzM1lksARJn/zA9V
	Gh+BSzv/pF2ovwccn3acKIFpiElZpZG9wajx9BDb3FtUzDBRAZiapSFyv/Wd3OEi
	pz0YNZAOeFWZNTOvN1XymDv1BRXPJDwlvtmvPs/SgVSNQEHVYJ16TNjgB+taljwv
	1XAg9niHXrsmB58b+ZNNBOOF9OEtA6zoxjW1UqshFmRzRpcUrijPVVhnRnZus9oM
	Dwt7LHXq++bo31yGAC+2n3dqzhn2xRj4HnjvT43qR+ShW4zJQFzggWbPP6H7s+gw
	3xpBBlOec94yhyXXyHIwGZxK6gzD7eI6WXw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjfn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 17:31:07 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-492f39f29c4so10535766fac.1
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 09:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796059867; x=1796664667; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1fyUSNr70p8hunkwzPFnUR1YyocQQz6OpZhN46V8J0=;
        b=bphiUY5hU01AKNMFaYBZf/OG92XhTZ5IwUcOCxmG+EBnNPZmeszYdw+1kMhnfE8yDi
         IQag5xT8ojC5RO7PdW54rQeZvK3eldPziHBvUqQvZetldOtiwsPmHOp94bRlruQl+iFc
         ckpJ4xBPTfHV10bbminUi9qGrWCybgbpNaO7/9nNZLBXbSYGz+otBRIXTYZMv9Zh544j
         GJ8AlN1sH5Y/N3qRfWnxf0SWUQzGoMFvwv77Z2UQfKSQRQ+OIEvL2PIFOdqFeAdN3GNn
         iSTK+bklBP8NQMEvEhjQXfnTPtxZOJPqfbdkPaBpy1L9y8tMqhPM+EWeZIeyALGhYSba
         kxCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059867; x=1796664667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1fyUSNr70p8hunkwzPFnUR1YyocQQz6OpZhN46V8J0=;
        b=p/x796Kc2vLYFXlctuPxlXTSdGZu0tFhHM83fnNjwXpqH77cXB2q9465ctH4PgiScd
         FPi9QuTU2Ex+a+6NM1r+/e9euVvGTbfOHqKwI8Rc6j3OFBe95BgK/OarSLsIvUbTpijr
         EojIdp0u3y+jkF5eHLruDzQWJpR49Dq0zXWOgYQDiwXueiO/NBj5I14TYa28n2SIHBIA
         AybuEjG9sJ8r/m0la92eUfQt+oT0exjzilD/yNGI5NYMqc6lQVMDYQPEDGn4Qqn451yo
         3A8iSfe6cH7821cHF36cl0sypu2SZYWbaS2xrj047nIRV4IH5JKl2RHTmboM4GC9weQB
         T6Aw==
X-Gm-Message-State: APuU4Z972eSNJ6Av1QR50MZ+WVHqJa5Y79ExY52LU3CDKEMMRh+hQnC3
	F7HRGddGWCkVGT7XfxOF+cc3fh7TckCu5zDHZX/VWDs0haHqQhuV/ASTyUBPs3GMDgmjAeSMB9a
	dgqH5jiF0m2ttkRsxTyX1GHPxvrl9wFUBWKMvTUwPidfWCzPHejFGkbU0giRePxH0gAc+8yItfw
	iJbTo/kvEIBA==
X-Gm-Gg: AZFdTZeR3WzTTkqS7LU9+qD7HNBUMjK7FUxrh4x9pWylJtADdoADv3FuZSrWIfZo285
	0QF/ix7TIXm76qkBYXzAffnzPb4ywcUFjtnAlaNr9XVhR1gSLzSX6U5TG4tLRHNt14Pb4V0khQG
	cK7mDcgHMG59LeLbwxgNS8uRE1IBvB1rMih9/Ye7lKeZ5nxFRCSsOklYf+mqpNeyMQeJsO5iTO7
	mCbvDuUw7/i8urx7VrIFE1IyfOmXtc2f63dJHbNObb6cngw/GDwT/kXqm72KPd/Qgjo4i3HNk4i
	lvkjHhvNhdwrkZRHyngLx+oRYBjKna2DjtehI2BOyy7JHfSTI6ymmUGuRO1XqduC5uCjfJ/1deC
	vDuUEhQYilOppcMSX31iBJnii8gLvuN3BzBylRmLvK6vjqZo=
X-Received: by 2002:a05:6122:21a5:b0:5c6:81c2:5496 with SMTP id 71dfb90a1353d-5ee8aeaa81amr21330013e0c.4.1796059856442;
        Mon, 30 Nov 2026 09:30:56 -0800 (PST)
X-Received: by 2002:a05:6122:21a5:b0:5c6:81c2:5496 with SMTP id 71dfb90a1353d-5ee8aeaa81amr21329710e0c.4.1796059855182;
        Mon, 30 Nov 2026 09:30:55 -0800 (PST)
Received: from toster.lan ([185.228.163.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm913258815e9.1.2026.11.30.09.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:30:54 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Vlad Banea <montrealtango@gmail.com>,
        Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [meta-lts-mixins][wrynose/linux-firmware][PATCH 1/3] linux-firmware: split out rtl8125 firmware
Date: Mon, 30 Nov 2026 17:30:34 +0000
Message-ID: <20261130173035.4148-2-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfXxv7GY8w5KdFX
 ZrusO1mYrwG2YxTkcRGAGcDzkxvOc6xzWFgU0hjCtBaW0Us23xouVTNPdQPcBOV+DKDbK4dMLP5
 01yTcI9B/XU6HNt4kD3rvilIwI7v+Vbz9T0RrZvbUERcGese0kte/B1Vd3u1u9qmgjvVk6OACNu
 /UCZAjFFmXoVTWZ0evpcSK4+MVbYx8c/dZUM4fTJx2AhenFt/hbTNpJEpR17hYLN7gbnFjyeq8j
 6LbyM/JdOuq5YuZd6JvgVBV/yJdQ3egZcYegcEkdSDfOpLnfpaJ5BipHmfCZWapv67UM2YdDtI3
 HenJkhyTv9dZLT3QN0/4T7VKtHn+BSHx5ADN6yzQZeTtfYuvJtbG/EI66q2IH2wtoLjbxAclHmo
 Y/pTL3W1eo5AloXcEAuw66O8/Vhq+HUOxHZkasvPAva9Qy7EuaCydTk6GYPYadqrE7setmhFBbZ
 YggxbbfdoElFGUgT7iA==
X-Proofpoint-ORIG-GUID: 9xrIUaaursHhiMEmSaLWHZ49hRTK32ji
X-Proofpoint-GUID: 9xrIUaaursHhiMEmSaLWHZ49hRTK32ji
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0db2db cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=jqhcsrRnTsrzGZA1itRe0w==:17
 a=Ii1caJqkCqkA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8
 a=F8pzxemgs8UXF4Ybla8A:9 a=1zu1i0D7hVQfj8NKfPKu:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX0FRzBcnb8iDa
 Ah/QK3ifFTfyUwke6Elf3oj11+NXiX8Btp0yabcAuhkEoeIBoGIQJk3IQWs+4cyU/O5sUqlQ1G7
 xeDNvuj1NdylCd+QYTqNaiEGxxGDQ9w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300069
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 17:31:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5640
Content-Type: text/plain; charset="utf-8"

From: Vlad Banea <montrealtango@gmail.com>

Add a dedicated rtl8125 package, as already done for rtl8168, so that
images for boards with RTL8125 2.5G NICs can install just this firmware
instead of the whole rtl-nic catch-all:

linux-firmware: PACKAGES: added "linux-firmware-rtl8125"
linux-firmware/linux-firmware-rtl-nic: PKGSIZE changed from 132820 to 81364 (-39%)

Signed-off-by: Vlad Banea <montrealtango@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
Signed-off-by: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
---
 recipes-kernel/linux-firmware/linux-firmware_20261019.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/recipes-kernel/linux-firmware/linux-firmware_20261019.bb b/recipes-kernel/linux-firmware/linux-firmware_20261019.bb
index d9c8d68..ff3f316 100644
--- a/recipes-kernel/linux-firmware/linux-firmware_20261019.bb
+++ b/recipes-kernel/linux-firmware/linux-firmware_20261019.bb
@@ -538,6 +538,7 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-rtl-license ${PN}-rtl8188 ${PN}-rtl8192cu ${PN}-rtl8192ce ${PN}-rtl8192su \
              ${PN}-rtl8261c ${PN}-rtl8261d ${PN}-rtl8723 ${PN}-rtl8821 \
              ${PN}-rtl8761 \
+             ${PN}-rtl8125 \
              ${PN}-rtl8168 \
              ${PN}-rtl8822 \
              ${PN}-rtl8192 ${PN}-rtl8710 ${PN}-rtl8812 \
@@ -1689,6 +1690,7 @@ LICENSE:${PN}-rtl8703 = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8814 = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl-license = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl-nic = "LicenseRef-Firmware-WHENCE"
+LICENSE:${PN}-rtl8125 = "LicenseRef-Firmware-WHENCE"
 LICENSE:${PN}-rtl8168 = "LicenseRef-Firmware-WHENCE"
 
 FILES:${PN}-rtl-license = " \
@@ -1726,6 +1728,9 @@ FILES:${PN}-rtl8821 = " \
 FILES:${PN}-rtl8761 = " \
   ${firmwaredir}/rtl_bt/rtl8761*.bin* \
 "
+FILES:${PN}-rtl8125 = " \
+  ${firmwaredir}/rtl_nic/rtl8125*.fw* \
+"
 FILES:${PN}-rtl8168 = " \
   ${firmwaredir}/rtl_nic/rtl8168*.fw* \
 "
@@ -1781,6 +1786,7 @@ RDEPENDS:${PN}-rtl8852 += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8922 += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8703 += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8814 += "${PN}-rtl-license"
+RDEPENDS:${PN}-rtl8125 += "${PN}-whence-license"
 RDEPENDS:${PN}-rtl8168 += "${PN}-whence-license"
 RDEPENDS:${PN}-rtl-nic += "${PN}-whence-license"
 
-- 
2.56.1

