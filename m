Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15189.1798638054574978514
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 05:40:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=sDuEUxW/;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id ED525C18145;
	Wed, 30 Dec 2026 13:40:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9B1C4604C9;
	Wed, 30 Dec 2026 13:40:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 98D1F11550051;
	Wed, 30 Dec 2026 14:40:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798638047; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=uzUU70kFRgOaVIs1BZZ1khx4vH5aPvpXrOR7ib5po70=;
	b=sDuEUxW/yHfI/T33j0Ewj8M1Vf+EIaRhs/318Wk+BzRRKBJ5ZDTq8+VFhST0oJJz8J3Erv
	Ju6Ry7dWEIXCndoMCIzV0cwcN6dnQ91J4lIhJBMBYL17JbJOmmbesrhNPvNh+4nXmTXg3y
	3RAvAhg+tcE3sFfLp3LwHN4jSOGgvzXUimncIBHVUBxYONyrNO7dL9Yq6X5mkvlNx5KS1U
	pEgACuox0od3HegFa8fn55tvYiD+iSspBsMKA1M41E1xQWhf7tqv+JGrihllTt0ozdweCA
	Pp5JN1C2lnkpbeXv6pkxAUKo9ug3PxoNkhRICz6U5pRf6zcRDEaz++1VycoTXw==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Subject: [PATCH meta-mingw 0/3] Migrate to the new layer format
Date: Wed, 30 Dec 2026 14:40:05 +0100
Message-Id: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALUJNWsC/x2MywrCQAwAf6XkbKDNihZ/RTyEbroNuKtk10cp/
 XeDx4GZ2aCKqVS4dBuYvLXqozgMhw6mhUsS1OgM1NNpoNBj5raovPDOqxhmTcbNG5zjOdB45JF
 iAK+fJrN+/+crZGnsbkkfuO37DzmYp3d1AAAA
X-Change-ID: 20261230-mathieu-layer-migration-fd73284a82d3
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, jpewhacker@gmail.com, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798638045; l=554;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=gzxYeoODo/d261P0IVdMN8WUPZYC6Or37od9I/vagr8=;
 b=vL4loTcwqV36rjvwpbNQrURMW2I1M2k/KOj0eheFsD9COcH5A70Cu3nL6eOjgxxmFRdLLcKyO
 xmcrsEib4o+CV6b8IucHWzvizmy4l/cvDewWlirv0tX6U7q/4G3AmbG
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 13:40:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5856

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
Mathieu Dubois-Briand (3):
      b4: Add configuration file
      layer.conf: Update to new garburn
      layer: Migrate to the new layer format

 .b4-config      |  5 +++++
 conf/layer.conf | 19 +++----------------
 2 files changed, 8 insertions(+), 16 deletions(-)
---
base-commit: 651bfd3b3cfb9c51d3953ca9971834acc6f4ef14
change-id: 20261230-mathieu-layer-migration-fd73284a82d3

Best regards,
--  
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

