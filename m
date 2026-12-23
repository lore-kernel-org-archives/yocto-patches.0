Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11323.1798035805543603259
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 06:23:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wnrxjy9M;
 spf=pass (domain: gmail.com, ip: 209.85.128.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so15518655e9.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 06:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798035804; x=1798640604; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwNEFLWz6MPNxk+tfcgV+qVZlAtSQf52xX45SNkDlW4=;
        b=wnrxjy9McrxwzZWHaIvEsEVtmeKzqDnDETTaIxh2hm6IHxmly5y9VRQNbQHyiPQWmQ
         OniLRpwss5oFWkBI8zv3fwMARxNLnPnQgwGUmEr0xN90tUvfoLwPBCCYWxTf0bJcNUf3
         aBwc5+Dk2KJOYvkrKHGtOPBKIl/fC4IUPIVwJ9OLdZjbn6w7zmqNeYqz+oA0xta1gQwX
         brG68ORsThwlU47C8c6sKp9XgL6+wkvN1bvMbrmJzuCz9DnU46bWejv6kCl5cMG8EPLF
         ueiCtlcix9yHbro8a0H8X/IaN9hsobTK8CDXHv+0cSrUN5XURN25rPJWy+0GuAZrCbEA
         q6hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035804; x=1798640604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwNEFLWz6MPNxk+tfcgV+qVZlAtSQf52xX45SNkDlW4=;
        b=Woq+L+sKxNMNVX28q4qgJrdDKsVRUckP0gGz7UUMR0szlH1Ls3AI5UTBeznbUsP6eg
         aoE2Yf9gTMYorAuJj6b/+o2fOnLP5fcqDKbi9bKW8I35tAudGFwR+hFUIMtAT5hGw9DC
         mPAsLkCowYfZVKYkeELcP8J9FcAn4CSXdqnk/j/Ez6kByw0Yory7bCgRZnMB9Fh/kuOv
         0PVxUJEaTU4C4arhwjb60hmSAKkZVALG4tdkIS2OCz4zWJyltlZqrWMv2V0GQkhym8hj
         CitCck3TT2KK87OzAFxa1GJhty0fwUKeU8YYZiA5gxwPgSnPr6DMjxkpClzEI1fYjwnX
         CSuQ==
X-Gm-Message-State: AB4q+uG0LExedPkKd1BLXupAzT6PyQ9YLnSUvaHWg7GItloep8midz9t
	UUJ8yBr7uqTFFp0eGZ3f1YgPgfHZ0I6ft54Abmi3q6L9nyryiFcr1RttmXynbXKF
X-Gm-Gg: AZFdTZflG+0oykDYrEsMs7kn4/BDHP002qyCEVMtqe74VrcAQ49/hdFuAtOvjOFqbs5
	qoFUYbVUG8LwZDSm55ZCbD+7BcvAPCFIfQ2Xzn+Bk3m4Wswn2o01wEocvR0TFwclYR5kgFIGPjG
	Dt2AlkxHI10JU+kEt0ECxCs69nwgB92enSHV/PvD7/rVKVXnFPEQCILECJq1pugMj+i+vFys8BZ
	J8f47YiUx57Gz67ZlN2xMXIZHXUxsRjzJz7hl/bWLUa2NjdY8d/UcA1ZyQA5297b+VoXW+PC7d9
	Il+HHAGANjPDhg6+G2QGCgzIss5XW4GkI8GiX2x/+UDea/YLysZBT/GDq0+yRNJHyqcTT1nbDSF
	T9OqDha/iAW328U0soUiBapQBxEXbHYFhedGaSYibU4l1mkTlVkCIcJEW4Tl3h6LaLjoo48Yjk5
	LEf1ETqEI2ZFisbfrjdByR+gD/FwQt/LSvB1SgSX/NzSwl/lVt5Pd4hvNU6Sem2s9MVsFbsFxWH
	wOCdqkXVikdGmNvp1mISzpZzuOwmw88RtY2b3gVx+EGySlXaB0pgnjAlP67P7A+CmEovsSf9Rdi
	Jiln43F15oZqoWnUW8a640NmwTf9YZrNQXPv0THCl9KOjpq0RYydrgS0ks2aDHd4dRQWtZOFGeA
	uLnTCcUEhOukL26G3DpRJt9lLMK/lUjrH
X-Received: by 2002:a05:600c:1993:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdcf8beba1mr113326635e9.6.1798035803852;
        Wed, 23 Dec 2026 06:23:23 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm270245565e9.4.2026.12.23.06.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:23:23 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
X-Google-Original-From: Alexander Kanavin <alex@linutronix.de>
To: yocto-patches@lists.yoctoproject.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [auh][PATCH] upgrade-helper.py: use boolean values for BUILDHISTORY_COMMIT
Date: Wed, 23 Dec 2026 15:23:17 +0100
Message-ID: <20261223142317.1383076-1-alex@linutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 14:23:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5800
Content-Type: text/plain; charset="utf-8"

Also drop check for its presence, as the buildhistory class always sets it.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 README            |  1 -
 upgrade-helper.py | 11 ++++-------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/README b/README
index c2a2554..d5fcb37 100644
--- a/README
+++ b/README
@@ -44,7 +44,6 @@ file:
 
 --------------- snip ---------------
 INHERIT =+ "buildhistory"
-BUILDHISTORY_COMMIT = "1"
 --------------- snip ---------------
 
 If upgrade is succesful buildhistory diff's are generated into
diff --git a/upgrade-helper.py b/upgrade-helper.py
index 6997e89..a93a31c 100755
--- a/upgrade-helper.py
+++ b/upgrade-helper.py
@@ -257,14 +257,11 @@ class Updater(object):
 
         if settings.get("buildhistory", "no") == "yes":
             if 'buildhistory' in self.base_env['INHERIT']:
-                if 'BUILDHISTORY_COMMIT' not in self.base_env:
-                    E(" Buildhistory was INHERIT in conf/local.conf"\
-                      " but need BUILDHISTORY_COMMIT=1 please set.")
-                    exit(1)
 
-                if not self.base_env['BUILDHISTORY_COMMIT'] == '1':
-                    E(" Buildhistory was INHERIT in conf/local.conf"\
-                      " but need BUILDHISTORY_COMMIT=1 please set.")
+                buildhistory_commit = self.base_env['BUILDHISTORY_COMMIT']
+                if not buildhistory_commit == 'True':
+                    E(" Buildhistory is enabled via INHERIT in conf/local.conf"\
+                      " but BUILDHISTORY_COMMIT is set to {} (needs to be True).".format(buildhistory_commit))
                     exit(1)
 
                 if self.opts['skip_compilation']:
-- 
2.47.3

