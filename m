Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26548.1796016090880282471
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 21:21:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=iDT7LpQy;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild14.wrs.com, ip: 205.220.166.238, mailfrom: prvs=67947575ab=sshivaji@oak-lpgbuild14.wrs.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HHav3200274;
	Sun, 29 Nov 2026 21:21:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=D1vlGV5KNgt7vGs1a+cJRU/zNGvK1S2U9VnHwphPfHc=; b=
	iDT7LpQy/CY7GRl744/fyLSZuxxNcOmgwASjs458OOcJSZwBtmSpZ+Kn/V2R5+9l
	F8pPyImLfTCegC51EgjkZZ3HjTAv6Zbyx51z7WQ/bRR62VDOnw2cvMeE3XZ0Udrv
	HpfCQWU555IicQuqQlDtZMjF1wfjeuNUt8rreuRmltnVwT2UxQaLEpTeIfaD7Y+7
	8v2kf/RuMSFS0Pj67t80YnsZuGNvlxvqEru1yjjBPKUqgKa/+MFpem2mcpVLanXg
	kfuyLxC4GjKYjBz9bYB2tcoHHoQ0QN6hGu7uYWhtQwM9HqDXLGJa6knDhU7dn8Wr
	Z6J546Qzw0JM4gu8dbfw0w==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u451pp3-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 21:21:18 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Sun, 29 Nov 2026 21:21:17 -0800
Received: from oak-lpgbuild14.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Sun, 29 Nov 2026 21:21:17 -0800
Received: by oak-lpgbuild14.wrs.com (Postfix, from userid 1762445472)
	id 206FF6D00284; Mon, 30 Nov 2026 05:21:17 +0000 (UTC)
From: Swati Koli <Swati.ShivajiKoli@windriver.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: Hongxu Jia <jiahongxujia@163.com>
Subject: [meta-tensorflow][PATCH 1/1] openjdk-21-native: use non-deprecated SPDX license ID
Date: Mon, 30 Nov 2026 05:21:16 +0000
Message-ID: <20261130052117.386296-2-Swati.ShivajiKoli@windriver.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130052117.386296-1-Swati.ShivajiKoli@windriver.com>
References: <20261130052117.386296-1-Swati.ShivajiKoli@windriver.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Z6GETUsiLUJqO9Qfd8j_wwnUNknqgIBo
X-Proofpoint-ORIG-GUID: Z6GETUsiLUJqO9Qfd8j_wwnUNknqgIBo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMSBTYWx0ZWRfX003ZO+9QBqow
 rWer1ii9oQoA0ApETi9uS/SuT2t13ZPtv4q8wt6dLBxQx/vP37dv5RRNobl5L9nZOk/VORYUWzY
 trmcgxYH00yySrtOyoYpyw6EcC8yX2emodBXrYBi3mPMqKvBHvbU
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0d07ce cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8 a=DKvmJS61jLQhsivfRmgA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMSBTYWx0ZWRfXx+pEZnJiRPrZ
 3vILH5+Xtarpj47p6FcufNwj+9LW/YLnfZMefVBymtn4ZjOMjbO/QGLR4DY+erFFpkuZNKrq2SY
 t7mfaFhuml6TcGj2YQFMdm9PWzfaNA4hQhRh/M1smYIagTWY3zspFUNaPf+Eq/18bpfj0lgq6JZ
 zPT61NG5ceJLmSqG8VsD8BWRs3W1yoEAS01eRI20xnrnZCnLNSbTrzTmOs6DB5WvPwSVCEheJn+
 lUsyWCxvvBd7v/BgEprcJ9OjnZCN/9lr7ngYodCGQOEyw61+m+JvRZ2C1kE9q1VJQORce3Ap5rv
 lWiXv/caz8qulaDUQqOTN9kqH86tr0cANAf8aWSwyumjgTwLOjC1VuT0jIOk3+QUZLTooKmPxSO
 Dl+yRubRdzCEtaqRdX/RhQAc3i9ojT+MbYqEddddHfWcRRnEsl4nWfk0SlCBSiRe1cQ9vRbxs/V
 Ld9lJa10isihD/O6/AA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300021
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 05:21:36 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5599
Content-Type: text/plain; charset="utf-8"

Current oe-core warns while parsing this recipe:

  openjdk-21-native: LICENSE contains deprecated licenses
  GPL-2.0-with-classpath-exception

Replace it with the SPDX expression
"GPL-2.0-only WITH Classpath-exception-2.0".
LIC_FILES_CHKSUM is unchanged.

Signed-off-by: Swati Koli <Swati.ShivajiKoli@windriver.com>
---
 recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
index 9b4949e..5c2b6ba 100644
--- a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
+++ b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
@@ -1,6 +1,6 @@
 DESCRIPTION = "Java runtime based upon the OpenJDK Project, the community \
 builds using source code from OpenJDK project"
-LICENSE = "GPL-2.0-with-classpath-exception"
+LICENSE = "GPL-2.0-only WITH Classpath-exception-2.0"
 LIC_FILES_CHKSUM = "file://legal/java.base/LICENSE;md5=3e0b59f8fac05c3c03d4a26bbda13f8f"
 
 SRC_URI[sha256sum] = "a2def047a73941e01a73739f92755f86b895811afb1f91243db214cff5bdac3f"
-- 
2.43.0

