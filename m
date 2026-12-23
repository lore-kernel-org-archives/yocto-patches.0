Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9558.1798029344539672528
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 04:35:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=TyNpaM7y;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 25761C0D605
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:35:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D44536088F
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:35:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 11B1A103C0F75;
	Wed, 23 Dec 2026 13:35:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798029341; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=EdVjhpRfbqE10y3PVDeZa/Flb0R6oytYbJLf52lMnT8=;
	b=TyNpaM7y576SljClS2PHS7ldgOLarPS5L+qAQGrMz3Umctr0iR/r0N8bY0DQkpv/ve8UvO
	fcs9s6SwOHm3X0ZBmW1zDCm/duvtCGsQE6E37sNYCIa+paev9XjPBHgVaQNrpUafJyif6C
	DFMt58MJy6ah0A3TanQ7gtP+Z6zlNDKT/TJsztXeNmrspdcgB+4v84h2b0uCdJqnhtAOwp
	zsYm9yJdzfrImH4nqSMyX2UHxUXGQ2bJDCuR03Irpwy5t111sTdXPW3AZ0U0Kghl0zckbP
	RDQlgD+tyX8GEoJDOsWoJmDnFxKzgEyRafgK33X7lc8LFrGaYPKaoywMRN0eog==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 23 Dec 2026 13:35:29 +0100
Subject: [PATCH] upgrade-helper: recommend boolean value for
 BUILDHISTORY_COMMIT
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mathieu-build-history-bool-v1-1-e254178ed883@bootlin.com>
X-B4-Tracking: v=1; b=H4sIABDAK2sC/x3MSw5AMBAA0KvIrE2igwZXEQufoZOg0iJE3F1j+
 TbvAc9O2EMVPeD4FC92DVBxBL1p14lRhmCghLQiSnFpdyN8YHfIPKARv1t3Y2ftjKR0ViidJ2V
 fQAg2x6Ncf1437/sBktq/62wAAAA=
X-Change-ID: 20261223-mathieu-build-history-bool-2164816509c8
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798029339; l=1366;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=UOcEkYEwwdWVRGZY1F5pEzmB7imDC+dFpCAygwOjfXs=;
 b=Hm4tb1Zr9VZINfviKGZwW8VFTkEhf46xbUh/8jx/v1JPgqLjOmwP4LQxZiacRLzgdivB+Q3QJ
 u2+i9YwYInPAFEaxnfhoUVVYQEy5/LVvHZidripFBcD/LZJQFRZ41HB
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:35:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5796

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 upgrade-helper.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/upgrade-helper.py b/upgrade-helper.py
index 6997e899d8fa..61f2de3b12c4 100755
--- a/upgrade-helper.py
+++ b/upgrade-helper.py
@@ -259,12 +259,12 @@ class Updater(object):
             if 'buildhistory' in self.base_env['INHERIT']:
                 if 'BUILDHISTORY_COMMIT' not in self.base_env:
                     E(" Buildhistory was INHERIT in conf/local.conf"\
-                      " but need BUILDHISTORY_COMMIT=1 please set.")
+                      " but need BUILDHISTORY_COMMIT=True please set.")
                     exit(1)
 
-                if not self.base_env['BUILDHISTORY_COMMIT'] == '1':
+                if not self.base_env['BUILDHISTORY_COMMIT']:
                     E(" Buildhistory was INHERIT in conf/local.conf"\
-                      " but need BUILDHISTORY_COMMIT=1 please set.")
+                      " but need BUILDHISTORY_COMMIT=True please set.")
                     exit(1)
 
                 if self.opts['skip_compilation']:

---
base-commit: b758bdcbc8a64aae070f4ac317891a269d00724e
change-id: 20261223-mathieu-build-history-bool-2164816509c8

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

