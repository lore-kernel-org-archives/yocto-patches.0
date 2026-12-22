Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72132.1797936191456226945
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:43:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=nuKBGVff;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 070901A1BA8
	for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:43:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C919A602E5
	for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:43:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88DB7103C1A89;
	Tue, 22 Dec 2026 11:43:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797936189; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ggz1KkmPNjvlq9PXx56+5GPK442ojWPgtRH35oWipCY=;
	b=nuKBGVffIC0AW3cFYNp9fFdqBJHWtq1+Crqxe9BtgOIHFl+TWtklSQdyYiwTylaFjkyVD1
	3k3Tf0FtkqEjj2Rwo9ZN5jPdNBwgT9yz0eD5xXsnPVM3WZqaGVFZiaxGHaszJa+SU1TF1H
	Xu+NkX2fNzTtaVHdBck4X60GiElYqx6cCKJ3zo1JpD/L4b/D7N5EO1v3nyMzuQBiiLsb1N
	GzyEBalD8wugwYrSbdkhf195mShV4UfAWHpCv5FW2Ac7Gxoq1ENmgYJ29yQ+ofQKohC7nu
	9YygFVysyIvDP9r54lQY+M4BEbxIjjRIrwXzwispLCwvCsZmDZFfiONQitUO4Q==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 11:43:02 +0100
Subject: [yocto-autobuilder-helper][PATCH] scripts/run-docs-build: update
 buildtools docs tarball to 6.2_M1
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-update-buildtools-docs-v1-1-0dcaf2954d42@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBCF4Vchs3YSqVqJr0JYlHaQMQ3T9EI0h
 He34uYk3+L8GySKTAkezQaRVk4sS0V7asDOZnkSsqsGdVa6VUphCc5kwrGwd1nEJ3Ri61yu+q6
 7yXX6BvUcIk38PsL98Hcq44ts/tX6j9gsaEqWI0QRZ/KB4gD7/gVBPIwvlAAAAA==
X-Change-ID: 20261222-update-buildtools-docs-d346768fd865
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1600;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=oKpQKIIiE/J76TcyBG3iJeYvda68gq1Y/TpkYRarzlA=;
 b=kA0DAAoB0YBBQCmjqDYByyZiAGsqVDjIquX7buvqJ0/HoL69Axlzk5v1yx37jB4vBBVYm4jLQ
 YkCMwQAAQoAHRYhBIZIclGI3UAbuaDT/9GAQUApo6g2BQJrKlQ4AAoJENGAQUApo6g2U4kP+wYE
 /dfy/BWQPhO+LhSkBrOkI+QOpGLpeFD84ZQ2/PCBq2tESnUHViriYtIwjsGOEDJNx1wWxEXJUGp
 XF3ZnQUeIuVxmhc5yGRPq6k1l91nBl9tmpXYRMhF704/2NZk2k97IfEgJ59LL0XmFw0plwJMeSs
 pHGwo43VEi2Wz8xDI11FTNCCf7GHPwDWp4B5VFc0zRV3TQw07noyMUTliMIVGRa+L5hBqBgr/M5
 gvIukQJO9d64iQVtgE0qO3AABzXIP/aREaMnLAwvOPh0bX0Qq2aS8S5eU1JW5xB8W5lJjCYwGNx
 1yANLBpj+2dF9NEtas1/h4wBt98hzjPckJG99efXeUYmKXniyVGGptgDhlx4qTV2ksOuIY+aUox
 eLelu7G32McVl8pMzH1OzPH9vErGsN9io0FCcKOSAWxPFg4d3N4Mhj/1brMaznMKA72ZrQNXyPN
 eKNBiwqSBMEzh8ro8LKYwEI0yTpE/zbtC6vBNh1Gcu4etOurQKHzuP/2RVcmFlIXWKMGe9MWZk4
 nSt/MzXu1c86ik7U8GipSC7GG99d1CBTUz1T1V2eeKeqlzMJN3HvlIpMjph+AaWJCzpdDO7TSft
 jtR+B6lF+MBrWj2jxXcXShmecNfFG/eFfJ/WweAjG1u6IGyaYngVvnj/s/8mqOER0cbgVvrg4pM
 xK8/R
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:43:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5792

This includes the sphinx-tags python module which will allow tagging the
documentation, see [1]. Use the milestone tarball so it can allow
spotting mistakes/fixing typos early in the release cycle.

[1]: https://lore.kernel.org/r/20261222-tags-v2-0-b3ed6dc62604@bootlin.com

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 scripts/run-docs-build | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/run-docs-build b/scripts/run-docs-build
index 0fc20bf..cc74597 100755
--- a/scripts/run-docs-build
+++ b/scripts/run-docs-build
@@ -35,7 +35,7 @@ outputdir=$builddir/output
 scriptdir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
 PUBLISH=${PUBLISH:-1}
 sharedir="$(jq -r '.["BASE_SHAREDDIR"]' < "$HOME"/config-local.json)"
-buildtools_url=${buildtools_url:-https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/buildtools/x86_64-buildtools-docs-nativesdk-standalone-6.1.1.sh}
+buildtools_url=${buildtools_url:-https://downloads.yoctoproject.org/releases/yocto/milestones/yocto-6.2_M1/buildtools/x86_64-buildtools-docs-nativesdk-standalone-6.1.99%2Bsnapshot-da52530003a2467399bf7e15951692d2cf2c1206.sh}
 buildtools_url_old=${buildtools_url_old:-https://downloads.yoctoproject.org/releases/yocto/yocto-4.1.2/buildtools/x86_64-buildtools-docs-nativesdk-standalone-4.1.2.sh}
 docbookarchive_url=${docbookarchive_url:-https://downloads.yoctoproject.org/mirror/docbook-mirror/docbook-archives-20201105.tar.xz}
 

---
base-commit: e8616bfe9b139700e2901ff678b81d6b45bd9988
change-id: 20261222-update-buildtools-docs-d346768fd865

