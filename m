Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15198.1798638063310034518
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 05:41:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=va0PRz8R;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BB0BC4E41B4A;
	Wed, 30 Dec 2026 13:41:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F38B604C9;
	Wed, 30 Dec 2026 13:41:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7306511550051;
	Wed, 30 Dec 2026 14:40:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798638056; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=rAO2faO5JKszDSxhdfWAwRVO8ogISNO198TpPYgNU3E=;
	b=va0PRz8RPX5STvaTsEA3vhpPFoD3LyhZRRg4IVIEpbPfH8I5lcpRryosVJggl1xKT+6lal
	q16GkAulNnC7BE4IAJAwyIB9Fp0TMFjL5b9xvZcrLMS42Iy9PVxAbpa/Nz9wpBZKPhJigX
	tXy4lfrc5cB8RZ+I5zT7YCJqjZolFYQLqUHPfNbcgiTdKHaiqfbvudKHqvynniJ/n9fwF1
	KVMZ5xv1aNAkzSpk+Jd2/1TkRdkXd7sF8ny9Q1PpFYfqRF/bQHeXNh/AGBawdAF3wIUzwW
	clBFAvRMijv06miEHCsFqiO3BY5SFHVY5v4I3wl00u2Jbt/1mjnWeIpdpTsQMA==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 30 Dec 2026 14:40:07 +0100
Subject: [PATCH meta-mingw 2/3] layer.conf: Update to new garburn
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mathieu-layer-migration-v1-2-e73ae9aae3e9@bootlin.com>
References: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
In-Reply-To: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, jpewhacker@gmail.com, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798638045; l=487;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=r6AhAGuGu8loY4/NoC97Eh20xg8zC0nG3AqHsfp/JBM=;
 b=RRag7Jk3Hiara9ovrjrpkxkG+kDVNDq0qXnJG1ho0DO8qryVEVj312vsOCu0OvqEwo49eV7qj
 OTK3T5EHOpVDx2IFqo8+tfp8/9pr3UOPHHDR4h49t3rzFw10Hwd7gdS
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 13:41:08 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5858

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 conf/layer.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/conf/layer.conf b/conf/layer.conf
index c7f616243ad5..0bc828e84b18 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -16,5 +16,5 @@ addpylib ${LAYERDIR}/lib oeqa
 
 LAYERDEPENDS_meta-mingw = "core"
 
-LAYERSERIES_COMPAT_meta-mingw = "blacksail"
+LAYERSERIES_COMPAT_meta-mingw = "garburn"
 

-- 
2.47.3

