Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26549.1796016090883583744
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 21:21:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=WIDMOmpE;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild14.wrs.com, ip: 205.220.166.238, mailfrom: prvs=67947575ab=sshivaji@oak-lpgbuild14.wrs.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HHau3200274;
	Sun, 29 Nov 2026 21:21:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=8DX0Tzk/W
	0hO7AJIU4UL1jkzLnh1AyllKv2S/iOj1co=; b=WIDMOmpEbASSGOhZVckvwcBTW
	rgqArqXHZPvaYI8Z/VC//yV7EwnCqdeQoujEOZiS4APuVGuWbGzt6hoy6+33VafK
	uyFNmN0acqsktCMtgITXOdY0AZmZwV4gSkMDAT8RWXDi2nx/qQDBqckx66564/GS
	ZecP6DTEYUBZbG3TIA6UpfoVefcNMh1DK1KGwugX4HZLAvsq3Ge6uMM4aV5F9Ust
	/Rymj05crMCaWCmICF+YqKwUd0NK/ifgwgf7tj5FFwdi1TogfWFQgAz2AXKOnXmc
	k+sx7Jys/9m54KBhEoUIw1ykjW7VV1q4hjkDVo8YJxKkfxwgwKrXJzsS5x/8A==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u451pp3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 21:21:17 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Sun, 29 Nov 2026 21:21:17 -0800
Received: from oak-lpgbuild14.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Sun, 29 Nov 2026 21:21:17 -0800
Received: by oak-lpgbuild14.wrs.com (Postfix, from userid 1762445472)
	id 1758C6D003C6; Mon, 30 Nov 2026 05:21:17 +0000 (UTC)
From: Swati Koli <Swati.ShivajiKoli@windriver.com>
To: <yocto-patches@lists.yoctoproject.org>
CC: Hongxu Jia <jiahongxujia@163.com>
Subject: [meta-tensorflow][PATCH 0/1] openjdk-21-native: use non-deprecated SPDX license ID
Date: Mon, 30 Nov 2026 05:21:15 +0000
Message-ID: <20261130052117.386296-1-Swati.ShivajiKoli@windriver.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: h6ZlZOzcATUKbeMbppAnu6oheQFq2c6A
X-Proofpoint-ORIG-GUID: h6ZlZOzcATUKbeMbppAnu6oheQFq2c6A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMSBTYWx0ZWRfX6nNX+ickr34q
 LSm0zEXKZBTgTSjS9F7Nl4qo1CxoJyIqlLK7t1Ze3/SUkymk0QgyTqEKPk3FjqPP00Ymh/AIlgN
 CN9woS+tH9fXUfXXY6jBbabiDgM+3OCgrNNpt47X8uCnu7tW5+2c
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0d07cd cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=HK-ge7EqtdluswH-FwHe:22 a=ZvJWs6UaV-09EtvSDtUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMSBTYWx0ZWRfX53bQ9zfWSTRp
 xQpsVUKMxMfVTz8B5sfCLdmx3xHUVVzN4AkRoiOU06z2ehzgSNGphn1QWc3e/VA+DCklrpP73Ih
 nme0TMA9CGptgmM4PcXd8tVi0xvSnzV7+WIvfAK75vK1DVzLBv1TFgBdtJFiOXWdEgdW2u3FGwi
 ccBGq5ONhWzClBfzBtZBTgYkcnNHooBh5V+Jtu9OyGE0io3A7D/odCnhP67EykR4SwTnlNTRyQx
 4e+//+TRcePwxzQ9W8ZRgatw/D0BnoZJc7yj9vG11SB//OmytFUfjOvvhe+rrCG41KHuex6qXil
 I7TY0R2nbs9M1kt2GpDxQn3CWO7mDHM31AihD1U/oKUsvW5jZTp+fgEumaYJQ1H+kw2mLopMGBy
 ohX4MiGoBvGqoejHUeGtUaBFcPB7LsdL6McITi1ePWKUnjCYYBp0a1l6jVukrDK3rkwnPefKjiS
 op3uXbDxS0BuSUwQshQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300021
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 05:21:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5598
Content-Type: text/plain; charset="utf-8"

Current oe-core warns while parsing openjdk-21-native:

  openjdk-21-native: LICENSE contains deprecated licenses
  GPL-2.0-with-classpath-exception

This patch replaces the deprecated ID with the SPDX expression
"GPL-2.0-only WITH Classpath-exception-2.0". LIC_FILES_CHKSUM is
unchanged.

Tested with current oe-core (DISTRO=wrlinux, MACHINE=qemux86-64):
- bitbake -p: no license warnings
- bitbake openjdk-21-native: builds

Swati Koli (1):
  openjdk-21-native: use non-deprecated SPDX license ID

 recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
2.43.0

