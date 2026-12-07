Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13164.1796637315495363243
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 01:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=PMBMaYoq;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5AE764E418EA
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 30722602E2
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D12711EA1C5A;
	Mon, 07 Dec 2026 10:55:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796637312; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=bic7lnjX0KfzzsysMCPYsR4Z2FJZOrGH+g9IzoC14gI=;
	b=PMBMaYoqWdkKyp7I3RpuWHZYFXsazs4NuVCSvw9F/rDSMFZYiGMnDUoQpnG0w1GtEZ4cPb
	7yuSnD6Bn5P2knGij6xC+Dk8Pjz+auUbAjy63h2eBuvp+AzWItGYXRy8FPX7ahCgNGl/uD
	SJpXkeZVct7bmugvjlY9D0P0iH+w4oJWHkNWBCnCnlVzGexueNhQ7Fa8yiSXjC5/GxGciG
	5dT40QUIiri7bWNZBZYi14Vo3brPg1dQrUuGonOVlbb9lnfX5xCfmn8sr9c+cUAKZFDhJE
	XMQFgtgBsXkWtrQyUHfc6MGI1SJ32q26dZLhxMCtUGWw5V2PVRBa75fmQpQIMA==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Subject: [PATCH yocto-autobuilder2 0/3] releaseselector: Add logs and
 potential fix
Date: Mon, 07 Dec 2026 10:55:01 +0100
Message-Id: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHaCFmsC/x2M0QrCMAwAf2Xk2cCaB0V/RXyobbYF6iJJO5Sxf
 7f4dBwct4OzCTvchh2MN3HRtUs4DZCWuM6MkrsDjXQONF7wFesi3NC4cHRG70xVDYvOjpmuIRO
 lMIUM/fE2nuTz/9/hqz3E2Ko+m5TMRvA4jh/4kFWagwAAAA==
X-Change-ID: 20261207-mathieu-release-selector-logs-d291d22c1f1d
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637311; l=1111;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=hyIli5mk5BywfFi+rjywDny1anXmoA+K22w1/DgqIrE=;
 b=lyJH7hF5FznpF10Ac+t/JPNS9KpR6EUctzq6v5m6sZOLnybvbl0BVuJIly5OgjPSLA6XyUt1k
 DClCgVAEBkGAlZQxcEMcyVrJZGAc0tnMkMUdjWehIs6O3TGlGMRKTx0
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 07 Dec 2026 09:55:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5685

After my previous fixes, we are still seeing the release selector
sometimes not applying correctly. This has been particularly the case in
the last few days, while the autobuilder controller interface was a bit
slow: I suspect the selector data was not fully fetched before an entry
was selected.

- Add some log to help further debug.
- Wait until the selector data is present before trying to apply
  anything.
- Fetch a smaller JSON file with when retrieving the selectors.

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
Mathieu Dubois-Briand (3):
      releaseselector: Add diagnostic logs
      releaseselector: Wait for the shortcuts to load before applying
      releaseselector: Fetch only the current force scheduler

 yocto_console_view/src/releaseselectorfield.ts | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)
---
base-commit: 27ef489e2aa78ba6cb748e480beb99e389cf6461
change-id: 20261207-mathieu-release-selector-logs-d291d22c1f1d

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

