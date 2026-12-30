Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15200.1798638068597050790
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 05:41:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ylgrs0oA;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1A3661A1CB9
	for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 13:41:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DD0B0604C9;
	Wed, 30 Dec 2026 13:41:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6BB271155007C;
	Wed, 30 Dec 2026 14:41:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798638062; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NsOF9yoRnkx07qEvI3tYLOJtQi+oVbVv3XX4MPDikmw=;
	b=ylgrs0oA3qHmKUnmsTcsDRVG1fBI05huJboQ4tp85Q87HNxJtAE9SKy2o4E/dpm/bRngCH
	hJN9I8WZuXXnQxxF8cDqZO2FJOkl4N+2T4eY8o8KIEMNa0e59UqNayLqF15OHTOQ2pSc/q
	ss7HmlU2tZar5Z/WWQO0CeS3RpHZf52G4Nlrc9cur3uku1kqZS6wyT3Ds0tNmFpH7wH1I5
	r4eYbKXvJzlVYda6XHRv0H5ZVW4KD+s3arRdc5D/OmiVZ61tRIZPlh5kmOUoxeApMJ2aDt
	BaeWAsQnyICLZYIIbV57XDUpoChrJH7J17Ovihww085XYCoLBI0WrIqK2I+exw==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 30 Dec 2026 14:40:08 +0100
Subject: [PATCH meta-mingw 3/3] layer: Migrate to the new layer format
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mathieu-layer-migration-v1-3-e73ae9aae3e9@bootlin.com>
References: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
In-Reply-To: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, jpewhacker@gmail.com, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798638045; l=1110;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=svI0WixCDnkI6wG5CZk8EcoGx3lt8PLZCc/j9WeC33U=;
 b=OxARpsl0PgIoxYrKTt6WAUes/EzWrrUPScVGbMQapw92/TltaJ+ZwlGgXaIXMV4z4MYoc1TMj
 Go/Mg5OQm9YD4K5wXi8Bve5gEaJdgdQ0l/Djic6XzY9jOE8i0qzfoHM
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 13:41:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5859

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 conf/layer.conf | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/conf/layer.conf b/conf/layer.conf
index 0bc828e84b18..f3408c9befdd 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -1,20 +1,7 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH := "${BBPATH}:${LAYERDIR}"
-
-# We have a packages directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes*/*/*.bb ${LAYERDIR}/recipes*/*/*.bbappend"
-BBFILES_DYNAMIC += "\
-    openembedded-layer:${LAYERDIR}/dynamic-layers/openembedded-layer/recipes-*/*/*.bb \
-    openembedded-layer:${LAYERDIR}/dynamic-layers/openembedded-layer/recipes-*/*/*.bbappend \
-"
-
-BBFILE_COLLECTIONS += "meta-mingw"
-BBFILE_PATTERN_meta-mingw := "^${LAYERDIR}/"
-BBFILE_PRIORITY_meta-mingw = "8"
+LAYERNAME = "meta-mingw"
 
 addpylib ${LAYERDIR}/lib oeqa
 
-LAYERDEPENDS_meta-mingw = "core"
-
-LAYERSERIES_COMPAT_meta-mingw = "garburn"
+LAYERDEPENDS = "oe-core"
+LAYERSERIES_COMPAT = "garburn"
 

-- 
2.47.3

