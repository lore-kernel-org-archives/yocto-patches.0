Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3033.1796534178899579282
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 21:16:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=SmUusXFg;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: nirameka@qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B63PnqG2682636;
	Sun, 6 Dec 2026 05:16:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=F7tWlGumQqC6DlkbzdTvONfOu0fQ2tGNlXU
	Kcm2n2i4=; b=SmUusXFgbSO2rRaK7NtHkf89i1SD1oHd2/hyJD1iWDJNxdcsdg5
	uTYTsUM+Umt3GsxvnUsaX9UP/w76k45dGGxiExbakJF0jprEwqZ5oDJasYBTm2mW
	WmGk3WeuygTflWGAT1vZ4P/i1bMjKxlLo68+A91VZlhmCNYEmOFKb2LX0BNLnZ9B
	w1CD2bc/E54pI9J6uBSU7WKRlC8DWlZUY4VVQrcYPwCT8WgEOzEMI6N8H6aYsJac
	SuCGXtb4d+Nfb0QAGUIV2j5ZZQcVJ6lz12gkJZVHQM5z2bHCB0B0WK9AmPryr4+9
	QINhQoAm70yVQ21DYs8ML0oYp32xW484llw==
Received: from nalasppmta03.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8avbr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 05:16:16 +0000 (GMT)
Received: from pps.filterd (nalasppmta03.qualcomm.com [127.0.0.1])
	by NALASPPMTA03.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B65GGjV2200689;
	Sun, 6 Dec 2026 05:16:16 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-nirameka-lv.qualcomm.com [10.81.87.106])
	by NALASPPMTA03.qualcomm.com (PPS) with ESMTPS id 6B65GFk22200683
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 05:16:15 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4849491)
	id D3E112503D; Sat,  5 Dec 2026 21:16:15 -0800 (PST)
From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: scott.murray@konsulko.com,
        Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
Subject: [meta-security][PATCH] swtpm: do not enable bundled SELinux policy by default
Date: Sat,  5 Dec 2026 21:15:25 -0800
Message-ID: <20261206051525.304963-1-nirameka@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAxOCBTYWx0ZWRfX2IiFJnz+vV4L
 YaZz39DmWEBI39xkR0nqmzDEjioMK+19dclUCWJLNFSxLArLsoD7SGVp2Pgqg0f9Ce27K38EKgu
 LjOR8aQQ4K6KxjwtfacR0TpgUUHCmhI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAxOCBTYWx0ZWRfX0oPt35KJlIzn
 palg3m+vGMizDvuRS2cst3V51VulawrvTLadbzcqwMBMPn8o/+N3AeuB299AiUQ7ftF2DmhZih8
 hmNnA9MLjpushCLRpbH8TucrZoPrWDrsHHyOIi26eMBXwAh8vG9xupmxQzuKvRcwOM0eJhcHty4
 StLd7IVUYYRADECv4UynUXiB1+3dnVM/NOvQI+Ogy3oiS7sSQAttSzsBddwECM50PfckgEi+dlO
 qOx+jQ+Kjb4Nd6FMaukYLksX96BgE+nrs1GcK2fQaIPv3CxVAzGxjUxN6diBMc7mdaGMTgFsuUV
 PQraC/mmQz2p5X91zhLjAmBM5NjBdmaJ+Rsd839F+PKM7VLyx5yUVHqElQZF9TfCwYgHttDssMv
 uPtPnR1PUFd4CX1K3jv7Wz4Q3IJ5MxA2nly54JHpr2r2E10ncpm78qin1XQkkVBtQA98wdO8PJD
 znMKIFooA7x14ul642w==
X-Proofpoint-GUID: p91dFUrzEjtu0ZOMzLuqQjeAJR5iNzNy
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b14efa0 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=huiouksWoQtmtvI6sSsA:9
X-Proofpoint-ORIG-GUID: p91dFUrzEjtu0ZOMzLuqQjeAJR5iNzNy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060018
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 06 Dec 2026 05:16:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5679
Content-Type: text/plain; charset="utf-8"

swtpm's --with-selinux option builds and installs the SELinux policy
modules bundled with swtpm. It does not enable SELinux functionality
in the swtpm binaries themselves.

The recipe currently enables this option automatically whenever
"selinux" is present in DISTRO_FEATURES. This implicitly selects
swtpm's bundled policy implementation even when the distribution
provides swtpm policy through its selected virtual/refpolicy provider.

The current recipe also does not provide the policy development
environment required by this option. swtpm invokes
/usr/share/selinux/devel/Makefile, while Yocto policy development files
and native tools are supplied through recipe sysroots. After staging
the equivalent virtual/refpolicy and native policy build tools, the
bundled swtpm policy additionally fails against the selected upstream
refpolicy because it uses fs_mmap_nfs_files(), which that policy does
not provide.

Do not select swtpm's bundled policy automatically from
DISTRO_FEATURES. Keep PACKAGECONFIG[selinux] available so distributions
that intentionally use the bundled policy can continue to enable it
explicitly.

This allows distributions using virtual/refpolicy to keep swtpm policy
ownership in the selected system policy provider.

Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
---
 meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb b/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb
index 50d2cfc..d5153bc 100644
--- a/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb
+++ b/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb
@@ -21,7 +21,6 @@ TSS_USER = "tss"
 TSS_GROUP = "tss"
 
 PACKAGECONFIG ?= "openssl gnutls"
-PACKAGECONFIG += "${@bb.utils.contains('DISTRO_FEATURES', 'selinux', 'selinux', '', d)}"
 PACKAGECONFIG += "${@bb.utils.contains('DISTRO_FEATURES', 'seccomp', 'seccomp', '', d)}"
 PACKAGECONFIG += "${@bb.utils.contains('BBFILE_COLLECTIONS', 'filesystems-layer', 'cuse', '', d)}"
 PACKAGECONFIG[openssl] = "--with-openssl, --without-openssl, openssl"
-- 
2.43.0

