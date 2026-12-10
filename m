Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17331.1796895240512954561
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 01:34:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=k/DuX2ud;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1B1811A1A0A
	for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:33:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DD0DB604ED;
	Thu, 10 Dec 2026 09:33:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 21C9A11ED1C96;
	Thu, 10 Dec 2026 10:33:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895238; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UUJRp+lbWjAEiXGsajssWt0bapSrw1dmpiUpKqOD8Os=;
	b=k/DuX2ud5AWS6dUwHUZqJdzEIN7tA2BWe3lEoIiR5FDjFVd9Wm+J6wiHvNlK8ALGgc/rsw
	iPPTnzHSbYhCLEA759rdIDlx/wQF0V24EQJ0NxxEWxfY1V8q9hpDn7GwFBi+1XFwCQny3B
	Xht51k0K9wq8PPoqQ5mcyf6HjBJM6NcieLTlrBLgCE/UXwKF/pG2NKk4k6dxuHPddu5ujr
	hblFoWR0sM4JPi8BohecOA/PmEMkN2Q5r9c3/eJys6/ZAPFyeat0iMjmb55K0J/bNjLC55
	6xZkyg55UMqkXUBuYKelniF6xNIqQ8A9lp50mAZN06kZU4Uza1Pwwsp1em+oKw==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Thu, 10 Dec 2026 10:33:43 +0100
Subject: [PATCH yocto-autobuilder-helper 3/3] run-config: Remove fragments
 before removing layers
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-contrib-mathieu-meta-virt-fragment-v1-3-e825ef6ba725@bootlin.com>
References: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
In-Reply-To: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895234; l=941;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=1IfgsJXNt3PBQ8b2KJAjWSKgUy9ZrYrcU91N7Ez6umY=;
 b=YNdGariS10DocsnUTkYMPiojrnIP3/civN/86p5P0gxNaxiYGmtyA2unpX8G7DTSLdCVgfVeL
 Gs1EoMBjmhxA8ZZxOIgOPzK06n82oNYH0x0XAe20eqP1vdObxn0vBbP
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:34:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5728

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 scripts/run-config | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/run-config b/scripts/run-config
index 391db3e16f0f..a19c8a595e72 100755
--- a/scripts/run-config
+++ b/scripts/run-config
@@ -347,6 +347,8 @@ def handle_stepnum(stepnum):
         if layers:
             addstepentry("remove-layers", "Remove layers", shortdesc, desc, str(layers), str(stepnum))
     elif args.stepname == "remove-layers":
+        # We might be using fragments from the layer we remove: disable all fragments
+        bitbakecmd(args.builddir, "bitbake-config-build disable-all-fragments", report, stepnum, args.stepname)
         # Remove any layers we added in a reverse order
         for layer in reversed(layers):
             bitbakecmd(args.builddir, "bitbake-layers remove-layer %s" % layer, report, stepnum, args.stepname)

-- 
2.47.3

