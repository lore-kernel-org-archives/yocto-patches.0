Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17260.1796895240121830575
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 01:34:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=B2345zMf;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F27A64E41939
	for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:33:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C8E81604ED;
	Thu, 10 Dec 2026 09:33:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EAA3F11ED18CA;
	Thu, 10 Dec 2026 10:33:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895237; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=f9myyyCyDJzxhtK3L8CbxCwP1OGTyX7F6NuadixXmH8=;
	b=B2345zMfm0unI+6Dn/52KCjwVOrPSKOXEBmN6D61yKkGO+iFWXKIJMcvuNDQ5C7psCpKJ0
	m9w5ObR35UeWakZVTXVXiCgXf/MXj2Jpv9ovrU+xg0S32EUOe9+rQw3IvMxO+waiVobc0C
	m7QMIRdKK+demUf5jL+3a7N1m5RprOg2W7q1+ZeBfVA74KmLj8FpaMNA0sCiZlBlblUIwC
	3Cx7BSTM7AtzEIPhnPzZM5725X2XSgfpB5tVPNQ66rW+Ejq5xQoh49G9o0zTCHhZgJwQfF
	rmCcqh3yjiMJHPBaMCHn5WOvCkdo2HmXy9GCqPnX0B1CpI87eZeo65PFP6JNKg==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Thu, 10 Dec 2026 10:33:41 +0100
Subject: [PATCH yocto-autobuilder-helper 1/3] config: meta-virt: Add
 meta-virtualization/xen-host fragment
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-contrib-mathieu-meta-virt-fragment-v1-1-e825ef6ba725@bootlin.com>
References: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
In-Reply-To: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895234; l=772;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=UifWunnHFTpWIIQ0yN5vKXjnbpPVylWo5vB4LqijwAA=;
 b=PdMrH+7pRcxe1589DSEoi6ydKf4PbLdu1EYXUNF5IA/rya9G1ORyy8oSDUi77n+oCOmPCGyXl
 N8LhmtyXM0KBrxbHHErw4die2aJbWZx9viHS7gPCVYSA1w66dJaaxGw
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:34:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5729

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 config.json | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/config.json b/config.json
index 2cc20a7c4f34..df1408376016 100644
--- a/config.json
+++ b/config.json
@@ -1451,8 +1451,9 @@
                 "${BUILDDIR}/../meta-openembedded/meta-filesystems",
                 "${BUILDDIR}/../meta-virtualization"
             ],
+            "BBSETUP_FRAGMENTS" : ["meta-virtualization/xen-host"],
             "extravars" : [
-                "DISTRO_FEATURES:append = ' virtualization xen'",
+                "DISTRO_FEATURES:append = ' virtualization'",
                 "INIT_MANAGER = 'systemd'"
             ],
             "step1" : {

-- 
2.47.3

