Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7114.1796115641450089128
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 01:00:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=km6j+0JQ;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F20771A188F
	for <yocto-patches@lists.yoctoproject.org>; Tue,  1 Dec 2026 09:00:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BEDBE603CB
	for <yocto-patches@lists.yoctoproject.org>; Tue,  1 Dec 2026 09:00:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D415A11EA08CA;
	Tue, 01 Dec 2026 10:00:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796115638; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=/DrcRWyjXstS2CsF3uh4d0sfQX18LXFvttr8QwkxZNc=;
	b=km6j+0JQ0dgPj6pyZBPnmb1t/k8UFffhe3dPOvs+7rC/oH2N5Va8hsyYsQMm8G6riyLMSf
	OqEiZxElU/JGWZSM+fkkWuOlS2rT+OQH8KUR7Jaob2ZRJ+qtVaT1dyjNTTVu9GdzpRW/e2
	BnuHFbD1IBSTz5Z6azUQ9eN53evqpz7QidgHyyY3bu8TKrE6lU2vAB+xUgk7XN/1Ppm4V0
	WldbTgkFz/AciDVMmaUHNEm1gLXyvLmJ/ov0z/xAIJoC/vB7E+2uckL9CaLr9MJgtiivwf
	lKG2300YKM8oeiwqGUeI885ffLINlt+FI7Hq/UyFCi9HrpAPd3Rhqkmt5B1VZA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 01 Dec 2026 10:00:29 +0100
Subject: [yocto-autobuilder2][PATCH] schedulers.py: add missing oecore repo
 to docs AnyBranchScheduler
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-fix-docs-scheduler-v1-1-f5a3f5c29fe9@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBCF4auQWTsJrUTFqxAWpR1lDGFMpyUSw
 t2puvyS9/4NlCKTwr3aINLCyjIXmFMFfnTzk5BDMdjaXoytDT74g0G8ovqRQp4oYnNur9TeGue
 sgXJ8RyqrX7Tr/9Y8vMinb6lbxSdBl5MMmadA0faw7weLIuGRigAAAA==
X-Change-ID: 20261201-fix-docs-scheduler-4397e984aa21
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1979;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=3Kl9dCx5fGq6REYHsOzaodwFcA1uJaIozYNtbkgO1Fg=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrDoyuD07DcLXgNOp0ciXLqTNlYgR+hhZgH+RYF
 7y9YIsk3oqJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaw6MrgAKCRDRgEFAKaOo
 Nv8OEACNCYYT4t7XqGjqaV4q4kCqXtW+mTI9a+yXtGPT3s8EsZhMGW/byi5mutuVDe83U5qjB6I
 UDY5k6vYsbt9ty3My4Ha77yd6kGMlr3MQuRNGvqbwmKFgmzCvHh8Ox0DKEICPCAf4B25/8wSKKS
 jTBLICAozvYsEp63qEmhlzTgx6vORQQmiok3sgQrcxlIpVL2U0nm14tsv0KQkHecZFqBCwYdplO
 2nTsqZ/HmDUopMR8fF74BvSSJt3usAHjwBloJBP9aGeMNwTzEz1eFCH6GnRsU02qVC5nn0HhQZS
 vczPXK/inf+dMM712OQA04hPH8b5fMEfax2I0cdo3kmHzPxfbSR/AX351uvLPlvDGi3hJGCgz+3
 Hg+koqFtldLhhcjQmZrQWZ8Q7qoo3n/cFqB6WWLn6dHFXWTKv9obKs3cnUmXBS0+WXeAUti/uq2
 5e/o/B8jD447rV+n5VNr95/dpPrQZGwvBuECDtz610qa84IG2tLHPwrdC3QpXhAaFzi/OZxRT/j
 WCFcHZ2byM5QSCfToOq5N7J06m76h9yNtNlT/aC29Q2wheZMvCzilIAWvfOzCbkJy/Yq1W29uon
 6G9aLj7dyuzFkkCN9Ob2eCjpc1A1foPqgywv4Ba3o4EJdsacbBOztKWG8gtkSdt5GWN4iuZ2KX7
 HIXiCejPUcRqiVA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 01 Dec 2026 09:00:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5641

The docs build was currently working when forced to start, but not when
the build was triggered from the AnyBranchSchedulers, which prompted the
following error:

 No sourcestamp found in build for codebase 'oecore'

Add the oecore codebase to these schedulers too.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 schedulers.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/schedulers.py b/schedulers.py
index 0022393..e16c74d 100644
--- a/schedulers.py
+++ b/schedulers.py
@@ -763,7 +763,7 @@ schedulers.append(sched.Nightly(name='sschduler-indexing', branch='master', prop
 # If any of our sphinx docs branches change, trigger a build
 schedulers.append(sched.AnyBranchScheduler(name="yocto-docs-changed",
             change_filter=util.ChangeFilter(project=["yocto-docs"], branch=[None, "master", "master-next", "blacksail", "wrynose", "whinlatter", "walnascar", "styhead", "scarthgap", "mickledore", "langdale", "kirkstone", "honister", "hardknott", "gatesgarth", "dunfell", "transition"]),
-            codebases = ['yab-helper', 'yocto-docs', 'bitbake'],
+            codebases = ['yab-helper', 'yocto-docs', 'bitbake', 'oecore'],
             treeStableTimer=60,
             properties=repos_dict_for_scheduler("docs"),
             builderNames=["docs"]))
@@ -776,7 +776,7 @@ def isbitbakeDocFile(change):
     return False
 schedulers.append(sched.AnyBranchScheduler(name="bitbake-docs-changed",
             change_filter=util.ChangeFilter(project=["bitbake"], branch=["master", "2.18", "2.16", "2.10", "2.8", "2.0"]),
-            codebases = ['yab-helper', 'yocto-docs', 'bitbake'],
+            codebases = ['yab-helper', 'yocto-docs', 'bitbake', 'oecore'],
             fileIsImportant=isbitbakeDocFile,
             onlyImportant=True,
             treeStableTimer=60,

---
base-commit: d12c1310649124e81c383ca641bce88608e8ab46
change-id: 20261201-fix-docs-scheduler-4397e984aa21

