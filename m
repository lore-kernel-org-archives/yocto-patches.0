Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9533.1798029277664644938
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 04:34:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=bRttes5R;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7F90D1A1BC5
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:34:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45F426088F
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:34:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 738AC103C1278;
	Wed, 23 Dec 2026 13:34:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798029274; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=WMue3w+/iBkhdb63yUmOySzcyCJK5dsbwTyQl/JCzPs=;
	b=bRttes5R7sDsaYsi7ceCSqhqUqzcphJmQ8nMVPZ/Iv2cTLAekG2+aUJqVEaM287Hn8OG9/
	pF3uf/FwuwngPspdw9/4UvN9RVfK9zC31X/RpiA6rWl0q7ymBHZ+n3nCUnPt+IInkax19g
	hOb0nVtmRi9GGkWkGKG1LhwIVgMdxZYYbr+XpLMaiaqWnWCbk2d3k2VHFPCOApavHpiyKe
	XcuiORooHNxmuFaqaPXQD7nZBUT+dHfa29KImZYhSwWfq0bX3JbbAPQ9cOvsfB9aRbG4Jz
	yXhMjDFjIw+bFgoyecCoC3qQq4SLL5PeC5oXYQlDYwQ+/3bDfKsQvgYvoCEyEg==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 23 Dec 2026 13:34:19 +0100
Subject: [PATCH yocto-autobuilder-helper] setup-config: Use boolean value
 for BUILDHISTORY_COMMIT
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mathieu-build-history-bool-v1-1-d6fc0f02dfc9@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAMq/K2sC/x3MQQrDIBBA0auEWXegWgikVyldGB3jgM2EUUtDy
 N0rWb7F/wcUUqYCz+EApS8XlrXD3Abwya0LIYdusHc7Gmsf+HE1MTWcG+eAiUsV3XEWyRgoRhO
 8n6ZgoA82pci/a/6CXXwVdK3KVZJioryRwvs8/7wzJ7SGAAAA
X-Change-ID: 20261223-mathieu-build-history-bool-deff1dcc99d1
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798029272; l=970;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=KfF4XO8c95FFN2Ou9b0qHxuB9/5HXmRaIcTfQFMU5vk=;
 b=6KefymWAzVmxftEbINccNGsx53mIsO8G3loV7YOzilJBxdKmMT8qUzbpFiLoJ0EDZx3HR7WIF
 6m4ril6KcZjB05pCPLgTF2fASqanrFQhnWfEiZfjvBG3y6oC8Kc7vFm
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:34:40 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5795

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 scripts/setup-config | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/setup-config b/scripts/setup-config
index 7bd9df90ae6b..12dd9638ab63 100755
--- a/scripts/setup-config
+++ b/scripts/setup-config
@@ -135,7 +135,7 @@ if bh_path:
     if remotebranch != baseremotebranch:
         force = "-f "
     variables.append('BUILDHISTORY_PUSH_REPO = "%s%s %s:%s"' % (force, remoterepo, remotebranch, remotebranch))
-    variables.append("BUILDHISTORY_COMMIT = '1'")
+    variables.append("BUILDHISTORY_COMMIT = True")
     variables.append('ERROR_QA:remove = "version-going-backwards"')
 
 utils.printheader("Writing %s with contents:" % autoconf)

---
base-commit: e8616bfe9b139700e2901ff678b81d6b45bd9988
change-id: 20261223-mathieu-build-history-bool-deff1dcc99d1

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

