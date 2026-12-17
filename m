Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21508.1797516837286040471
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 06:13:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=GNnk4oLp;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3BBCF4E419FE
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 14:13:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0884F604ED
	for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 14:13:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 91169103C1167;
	Thu, 17 Dec 2026 15:13:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797516834; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=qWeOv1vybBDHnOTe0qCnl0tnQ66GvEN0JR7Pg7PSiWE=;
	b=GNnk4oLpa9FB/1XVs4MsvPC59zJreH+0khjdqwswpzoESWjcjGvwsa+V2bCugR8YLqG5sQ
	YH1og524wGYewfJZSUoDIIT71HaCfwDN8srcA4xhOfmefcrXmlnA8w3jIc/+27G+wThsHV
	RVSKRdXIPDk0NXd7SKjjwIyJYU3S/C/xkqWnDKdNN/tM1mqrL4yD6yGg/RLYND6fRMIj5N
	eaN/P+CT6hJBGaCnnv+lDTOq8epH8Jq6iZHz+GoEycVbGbyVyjH5xICki5ScfaKysAGN+d
	ft/8zEDJotT3YcmOccLJbWnEnC5McRPp5w2Z9cwLdx3brf8WhcUce5iE2qa8pw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 17 Dec 2026 15:13:46 +0100
Subject: [yocto-autobuilder-helper][PATCH] scripts/run-docs-build: update
 buildtools tarball to 6.1.1
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-update-buildtools-docs-v1-1-13ebdbd69a15@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQrCMBBA4auUWTtgglbrVUoX+RltJHRCJhGl9
 O7GuvwW760glAMJ3LoVMr2CBF4a1KEDN5vlQRh8M+ij7pVWF6zJm0Joa4i+MEdBz07w5L1Vg77
 25jxAi1Ome3jv43H6W6p9kiu/2/hhVxhNLbyPKONMMVGeYNu+PuXLwJQAAAA=
X-Change-ID: 20261217-update-buildtools-docs-4ddb19286a59
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1495;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=41P05KBTLjX8lvh6Vhg6vgWYxpVUtIPwV8NlwnK12Ao=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI+4c/5Fbs/gZgmLnmaF7+yX/qs+LyiXF5Hygo
 sAVBl7SPFOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayPuHAAKCRDRgEFAKaOo
 NqCDD/4/Ck1Vc4NVwbrh9Txr2iwAtz+vvESueqnAVUFs6zXQcvhmxETnYaPy/rZYFQy7pe2+8eE
 c1HWtRgTV5uAj754784tRyhYS/9B/sgv5OxCCiXGDH1pnmX9BTxBp0Vm/ICMrqXNQ36r1rzOFz0
 5wHA8dHRaPJeVvR3wBzzH+VYAjZor1qG1vnjDyqekgmnObmwZJLuuGAsbQvEHEofsduKmC0lN4p
 zMNzU0hBGQLrj3mdrOi2khPGg/B0aJxbioxmk6nQV/9t/3eEPnqwZ2K7QCpekBcbJNV/ITzz1aj
 LWZC/IfVLsmZA855GY2UxLDuHFIUhPzayYB34w4BjpIcMnDTIfsDhpykK/CKcfxYRHg3EH1AdNU
 yDFqOoWE7jb0hT9QqRNCbQ/ILZpo88Q0L53SvjcEGtvXAVraPEkX2rSXhzBid3+/7LAyb3epllW
 Y0hpWUcPZh4JCFSNIArQU128gEbGcLUVSsUmCPwwKvoLVXgZiQptrBHR0lJJvdtLOGQsq7cT6Vm
 k28/GVM/9U/UegVQGHv3iGIZgmPaw3nuH8KnkV+4B6BEAMkBGeKqtqKzuEz6qamnIgQDz42Vpff
 dYGS5e8rZ29h/2JQBtMYQHZMmx8TXR+kllVC/OdqjuQOqtVLgIFD5GJRTuRwpLBQ2c5JXLycN8M
 SbZXZD3Ff12ZMuA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 14:14:08 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5774

This includes a newer version of Pygments which is needed to highlight
BitBake code blocks.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 scripts/run-docs-build | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/scripts/run-docs-build b/scripts/run-docs-build
index 4a7e5be..0fc20bf 100755
--- a/scripts/run-docs-build
+++ b/scripts/run-docs-build
@@ -35,8 +35,7 @@ outputdir=$builddir/output
 scriptdir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
 PUBLISH=${PUBLISH:-1}
 sharedir="$(jq -r '.["BASE_SHAREDDIR"]' < "$HOME"/config-local.json)"
-# Modified 5.1 tools image to include rsvg, switch to next released version
-buildtools_url=${buildtools_url:-https://downloads.yoctoproject.org/releases/yocto/milestones/yocto-6.0_M2/buildtools/x86_64-buildtools-docs-nativesdk-standalone-5.3.99%2Bsnapshot-be8cdcf13a658e9e81ff2f7b71d1c8c37a920ce7.sh}
+buildtools_url=${buildtools_url:-https://downloads.yoctoproject.org/releases/yocto/yocto-6.1.1/buildtools/x86_64-buildtools-docs-nativesdk-standalone-6.1.1.sh}
 buildtools_url_old=${buildtools_url_old:-https://downloads.yoctoproject.org/releases/yocto/yocto-4.1.2/buildtools/x86_64-buildtools-docs-nativesdk-standalone-4.1.2.sh}
 docbookarchive_url=${docbookarchive_url:-https://downloads.yoctoproject.org/mirror/docbook-mirror/docbook-archives-20201105.tar.xz}
 

---
base-commit: 074fc92b527391ea9bdea4eefb384a945551f4fc
change-id: 20261217-update-buildtools-docs-4ddb19286a59

