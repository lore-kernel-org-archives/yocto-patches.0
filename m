Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17328.1796895240064763517
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 01:34:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=gbUWZcSF;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 82FEF4E41949
	for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:33:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 59312604ED;
	Thu, 10 Dec 2026 09:33:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 919B011ED0698;
	Thu, 10 Dec 2026 10:33:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895237; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7loitbdp3HccaaReTtxx/4IN37pq519e+oT8Y3Pgo6A=;
	b=gbUWZcSFFj+VNeo1HgaStA6n/BZi+zlNKMRnpB1KDjI7yNRLxgbs/f1ZyZ8q1AndBmbQz5
	b0ZDCNPfUA566zayoSp9ZE8D6GFDmKXyQKwUBemroxFwu2ygracxY+8M3kSX+XYu+rJN3H
	tWrRg2g7YQBulKhglhU1zXQJehZKwnylOD9P42jpfcl3nw5nFraVm415wkmTkLtIEA4wPv
	trFbKDw7hWk/kjdVaUcK0OH7yNDudwIxxNdjvW6gWjXmDRm3ivn7/U6v9ST/zkit3fu62d
	NFSjmvzCtESmvZprHielVhzPsA9elTiVyy5++U1j3k7/rwFuCsOiQd+0ZIWSEw==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Thu, 10 Dec 2026 10:33:42 +0100
Subject: [PATCH yocto-autobuilder-helper 2/3] setup-config: Honor all
 fragments
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-contrib-mathieu-meta-virt-fragment-v1-2-e825ef6ba725@bootlin.com>
References: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
In-Reply-To: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895234; l=1246;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=oDytDyBJgT2fztkNPCOEERK5xg5XHXHMKMD0FtBZLPg=;
 b=s+gcfQOamRtr6ncrX50TeEEFKKvvgxQrVky69dytvxCHO+zvPVq8Fno4Zcs2rIwe8qHmfQfuW
 sgxF004VYpSB6TVX0cEAQy2Nk0/Y02CgERw76oUvlCXrvnJJMJO9IRN
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:34:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5727

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 scripts/setup-config | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/scripts/setup-config b/scripts/setup-config
index 06bd5952ffc8..7bd9df90ae6b 100755
--- a/scripts/setup-config
+++ b/scripts/setup-config
@@ -61,9 +61,15 @@ for v in ["SDKMACHINE", "PACKAGE_CLASSES"]:
     if value and value != "None":
         variables.append(v + ' = "%s"' % value)
 
+fragments = utils.getconfiglist("BBSETUP_FRAGMENTS", ourconfig, args.target, stepnum)
 machine = utils.getconfigvar("MACHINE", ourconfig, args.target, stepnum) 
 distro = utils.getconfigvar("DISTRO", ourconfig, args.target, stepnum)
 
+if machine:
+    fragments.append("machine/" + machine)
+if distro:
+    fragments.append("distro/" + distro)
+
 def runcmd(cmd):
     cmdpath = args.builddir
     print("Running '%s' in %s\n" % (cmd, cmdpath))
@@ -149,8 +155,5 @@ with open(sdkextraconf, "w") as f:
         f.write(v + "\n")
 
 disable_all_fragments()
-if machine:
-    enable_fragment("machine/" + machine)
-if distro:
-    enable_fragment("distro/" + distro)
-
+for fragment in fragments:
+    enable_fragment(fragment)

-- 
2.47.3

