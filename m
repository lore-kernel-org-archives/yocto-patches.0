Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17327.1796895239818356433
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 01:34:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ziZImEk2;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A6F29C08CB7;
	Thu, 10 Dec 2026 09:34:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3582E604ED;
	Thu, 10 Dec 2026 09:33:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 180DF11ED0615;
	Thu, 10 Dec 2026 10:33:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895236; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=P3iWGcdyfqlbJi7vyJhwotxCTnNtncnB5ls/NYGQz7g=;
	b=ziZImEk2gcU83+2c1bR+WwSGr9+IBGtoeK/2Zkl9RT1EmmDDxsznpW8gTjg4tp7Nz7I3BA
	TLxUdwcIwgf/gr5wJ1EXm464b12lfd6sSqVhsbViCZ7u4aH9p1y1u2ehs7P2/VqYM0jMSc
	/4+v9aUQznnV8dkCVs59sjhP1yafcWlN0Aq9ufqHdlZcqpM0kVxy1LeOWPP1l+jdxMPLn6
	Qi9hwLTDZCGX9KXWM2Pac7vYEO93D36Wz5xSNBr3bAjvvDdEOBJxxlxXGAy2+X/r4PXveU
	NsbnMFO8yJxITXwrY+GJ8zFerSye+w87+C2cKflQXz/+MaS9eit996a8WV4vCQ==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Subject: [PATCH yocto-autobuilder-helper 0/3] config: meta-virt: Add
 meta-virtualization/xen-host fragment
Date: Thu, 10 Dec 2026 10:33:40 +0100
Message-Id: <20261210-contrib-mathieu-meta-virt-fragment-v1-0-e825ef6ba725@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPRxGmsC/x3NTQqDMBBA4avIrDtgQgm2Vyld5GfUAZPIZJQW8
 e6VLr/Newc0EqYGz+4AoZ0b13LB3DqIsy8TIafLYHvrjO0HjLWocMDsdWbaMJN63FkUR/FTpqI
 4uPGRokvmHhxcoVVo5M9/8oJvjVrRb1rDxksiwZmWlQTe5/kDG17+bI4AAAA=
X-Change-ID: 20261208-contrib-mathieu-meta-virt-fragment-86f9dc6d14b6
To: yocto-patches@lists.yoctoproject.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895234; l=984;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=b85z3dgJgiEO1mgklXyh5uAMZD0I95f33LqGoS+ich0=;
 b=PmocG37cFXhLsscXLDfutSxoftMuF7KclrPUF040pG4i2eWf8j0H38PtgAmv6ogQ6wTBI/+Fn
 +WNbdm7yzvTC2213/Q57EYAzcKGtqxMKMSwPYlN7t4gUn+CJ4oQ/3sd
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:34:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5726

This series tries to fix the build warnings shown during meta-virt
builds, as meta-virt now recommends fragments, thanks to
LAYER_FRAGMENT_RECOMMENDS_ANY.

I believe the changes to be conceptually correct, but this will not get
rid of the warnings, because of an open issue:
https://bugzilla.yoctoproject.org/show_bug.cgi?id=16549

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
Mathieu Dubois-Briand (3):
      config: meta-virt: Add meta-virtualization/xen-host fragment
      setup-config: Honor all fragments
      run-config: Remove fragments before removing layers

 config.json          |  3 ++-
 scripts/run-config   |  2 ++
 scripts/setup-config | 13 ++++++++-----
 3 files changed, 12 insertions(+), 6 deletions(-)
---
base-commit: a47ab69a90b264b2a9b40bb0f528566b3ab10633
change-id: 20261208-contrib-mathieu-meta-virt-fragment-86f9dc6d14b6

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

