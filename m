Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13393.1797480533647713696
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 20:08:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=jLOrCcmL;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=CL5Wcwli;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b83o2229455
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6dWfbeBr6gt
	/u6aRa4jvQrZinq1VwEK7fl1smKIQ6WM=; b=jLOrCcmLlOxWyXInmxVt8I38Hwg
	PKgbvln3PaUVSRulijzNlBPzgvt/Es57JUNP7rQb6A1XPjIwj0Y9jp76kYAYZrEV
	iUd+JZNlJn+6O2mqUw819FfrDnxJfui+IKhZVzx+bTCXpYDRQqt6PDWOXZa9ocre
	kIdPvvtbKjSU186dc+UcjZK/2a/llIraW9/pbVqUW5OV8Oi3uoz65aIP5EYljVdI
	95QLf4PFzuZmk68yCZc41Zv1hlJnj2AYBIeCgQQuAkTtc18QqPaYaHpqMyLk1zEO
	+AT7OKprjjv2PVLqqB4DI7kxfWNi9Lk77jsadltr/BuanxVP+lMqR+mwVjg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1ytu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:08:52 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so404750a91.2
        for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 20:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797480532; x=1798085332; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6dWfbeBr6gt/u6aRa4jvQrZinq1VwEK7fl1smKIQ6WM=;
        b=CL5WcwlieyoxXGK6/gVzIdqMvPionk0hjlVeUHMwNGP7IfbcEEhx8hDyImUiTkBUPR
         PMsJARhd0gd1GW9Fq9MJuR/tJXGrUUl0e5pXnqgfuXJc31ofzPQJ7n2vfd9jg/Yp09Q6
         AZ9Zf6xLwSEHFfTeuhkuIBhteUG+PnfrqcXc0JFR1QN5E74o0pMg8QqGvKKsm1K/f1vu
         zY9e8r58n3DQLohiXByK/HS33hzKXN3nkRRNYRz+impm/KZpUS+DzOzZO6LVNQUH2GGP
         IT8z2QNGu+XphIGv3UDYmqSYTUgF4W0x44Er4Y3ituEYUzwqmU/kU7wy34KRgNkwjr8O
         6v8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480532; x=1798085332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6dWfbeBr6gt/u6aRa4jvQrZinq1VwEK7fl1smKIQ6WM=;
        b=kdfgifzLsciK5EMihZHfOFdCZwI75emp7cVzJMsLjS1m9fhMoXDa2J2C2BHKPmNi+Z
         VfN6hw2OFpJfgkLTekhQk/WkNy+P6Im1+YlQd1ZU5bxJ4gG5IxNMo14BXeij/S4d6m2Z
         nbDOAyNuteSd1sc14WwRYK/2HCkgEwUZKHPTzSMulBG5vW5FArDKH5p9s+Fv+RKktyrw
         4DTsQ2nBRFTTPvSwR+sw7E5eF0HM8O96cy4A0pTlwpEVOkJjmNLTlMOcX7dwqzYQULe6
         ff032vepNhzxkbf7vZQKtpNJuCpGM1pQJsfACue8qhX+lmxKdSAGrRUduv/HPIPgpUoD
         uVcA==
X-Gm-Message-State: AB4q+uF7DXK2xvFd/SYPWcssXT7wh1odzohReYxSS5faZqBOAXOX56zZ
	qt8e+xnWZhg7tRNs5+COAyRFcgJHwguchNfVovXZuJcAHW++lNTUOYii+Cs8ku9HoOdCyBwptb0
	VgDcY5vxpvKYtQJrMF6hlUUFxg9m7YuQLfNpgKZN55VQJfX+pZWACEFe2cFkcDe6+zTSGiDl7IO
	uIe4svYHh6HAJreW0=
X-Gm-Gg: AZFdTZcg14P6wMoP6VSXwZHUkLel0ZQdHpEzeYwtfLonXd7V0T51yfn5++YEJSRqZNw
	z2cxUv2rIlbBjurJ/0uT89njjUHWLBbd8sGP1Vp0DVFqlUCc0ae6p6jBegJuln48ou5BAcggj67
	gK9kELoi7c1vNxDCllMn6mM1kxyBdry4De8es2B9yqCQ7P5ZLKKOVXpuRrLQxgOQFkdWASc9cq6
	KDQlirB2q4VlBITZ8HuxK7zr3TVMjTNWFCJzLArXFoEY0YGwce9qi0vCwzvOY98RBURqCFUxhrW
	X0RvA+HbNcrJPkYUdLCVD2jXQONoKOpH51BkpqoLYMOMIyWHVJFEPGPANCGsQB1lOgSZpkSkEQ3
	j4L/Al7iGnK1EWk/l277ViHRzPRF14Yik2PIw5PpjwiLa5PTBmdNaNh6Cm+pe+BHqcHujvQNfVF
	E+8tGFUAcnRFLCMLk=
X-Received: by 2002:a17:90b:3841:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b97000fcddmr352410a91.53.1797480531628;
        Wed, 16 Dec 2026 20:08:51 -0800 (PST)
X-Received: by 2002:a17:90b:3841:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b97000fcddmr352397a91.53.1797480531090;
        Wed, 16 Dec 2026 20:08:51 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm12739513a91.0.2026.12.16.20.08.49
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:08:50 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-dpdk][PATCH 2/2] dpdk/25.11: upgrade 25.11.3 -> 25.11.4
Date: Thu, 17 Dec 2026 09:38:43 +0530
Message-ID: <20261217040843.556041-2-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217040843.556041-1-anuj.mittal@oss.qualcomm.com>
References: <20261217040843.556041-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b236054 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=zV9lledvViaN2cppI9sA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: R64wljkw4vIn3mGqr0DBRWXxp9dF4LfS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNiBTYWx0ZWRfXykeoHMsPUjF0
 oWhryPzTuNTMFkyBd2EEPwxFjCxxxCTp69zFQhcm+gK2c5D4YgbRiHcDMS2FXeBMLunxUh65+J2
 kt97LI8h7eMzAXaKctSRK7pCwzrTCTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNiBTYWx0ZWRfX0bMU1wKqfJMd
 PYj9eFUpVpScFqWZqPv/AP7jNsUMo0KwKzRbi2dlATqkgbD32l6ripVW1pivvvGDKxXx63VRgeA
 4L0v9DleJ3suBuZOJJeBTkmIUsZuC/T1ot9qxLiKSrL9apXAgGdDJEfwplWm9+R4Ze8q3ym+kJJ
 wqKqmjvGJjEKcELeNUv8UyXsL/QtGfbJ6VY22BsTaIdS4VV4FaGR/63e7N5vMwLtWrmYSlOxIcR
 JMg7oncnZRPnkuzHKUgUlQGFdIXOLI/BH0Q+uTA9gg6mcE2kd+dt3aIvxL4YMjQ+85p5tk/2IWL
 xhU4AkFMneZgMV1P3xXi/5FDEBjxnHVQipnyx84F6m3UJ+KULql/51J9haZ3XtPKD5JRUckBhwT
 qByzp6ocFSIMORWV3RQrHQrMSKrZTC5vLZTYM4gAx/5rHP6urv9TUOZeOqaFu7zOuqp08EmMfpN
 4L/4UZy+Qdz8U+13LRg==
X-Proofpoint-ORIG-GUID: R64wljkw4vIn3mGqr0DBRWXxp9dF4LfS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1011 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170016
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 04:09:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5768
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 recipes-extended/dpdk/{dpdk_25.11.3.bb => dpdk_25.11.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename recipes-extended/dpdk/{dpdk_25.11.3.bb => dpdk_25.11.4.bb} (91%)

diff --git a/recipes-extended/dpdk/dpdk_25.11.3.bb b/recipes-extended/dpdk/dpdk_25.11.4.bb
similarity index 91%
rename from recipes-extended/dpdk/dpdk_25.11.3.bb
rename to recipes-extended/dpdk/dpdk_25.11.4.bb
index 5531468..c292dac 100644
--- a/recipes-extended/dpdk/dpdk_25.11.3.bb
+++ b/recipes-extended/dpdk/dpdk_25.11.4.bb
@@ -4,7 +4,7 @@ SRC_URI += " file://0001-config-meson-get-cpu_instruction_set-from-meson-opti.pa
 
 STABLE = "-stable"
 BRANCH = "25.11"
-SRCREV = "4f6640ffddd528599c3cb8a62a701a1e4637f046"
+SRCREV = "6953b6da139a83b62c92093aab8e88a5c1e0c042"
 
 PACKAGES =+ "${PN}-examples ${PN}-tools"
 
-- 
2.55.0

