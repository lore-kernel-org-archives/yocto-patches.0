Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13324.1796873340434272169
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 19:29:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=MS0huTtz;
 spf=pass (domain: konsulko.com, ip: 209.85.221.179, mailfrom: scott.murray@konsulko.com)
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so61955e0c.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 19:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796873339; x=1797478139; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e/7LcxHUaP9eHrRf8hnh+6quMSK3jEsPFe1UlxS99Y=;
        b=MS0huTtzMXFKbZO2zpxJZhV/P5K8gpI1mNMunjm/f8BAQHNMyxX9txTAkZwRdsueyX
         8txgIn8l+G/Z5HZtz466a8s12Y+yAyglKi4wYwr4UYjL+dP7YhtJJZIhkfkuG41KMFxQ
         YrFfKEyI4c8BJYGxyCsk5GsYZJHxIJgp+X0o8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873339; x=1797478139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e/7LcxHUaP9eHrRf8hnh+6quMSK3jEsPFe1UlxS99Y=;
        b=J9MdkHJu8AVbxz0zx6+D+5wsvlLnQtlaoBl03h24U4YqtSUPc3G5TH4GhYxD1YFOdv
         NbMt4+avbGBAkyYhTxsMl3rwjfUorY99dhuaNov/uQXNazJaFCNJN5AjAlx70WxnQVSC
         8KapuYKb3xxX1RI+4Ne14hUxAf8EFsM85oiQTJ8y/82DmuQrwHb9UTiPOxOuGzRT3X7a
         JjlcpXy30SoivgS63uCQDNrR1GBlQe7cUw6A6SWOsIMSlNvv9R/0a8D5FoMdVzWhLaiZ
         W/PHdxuvwAwrw3FndARqh/CqUCJVQ77f9eOxnChxAfxfvOmSko82bRwUna3zttfu+Tmb
         v/BQ==
X-Gm-Message-State: AB4q+uEiI8Vc9eBRUlnABEx2kF5GEP5elUU+qZAqR5lXGPJx/FQe3UcW
	S/7tS4H6an/zNiiNjj8hvrqgNYGTd96qgEMkZtRyoSG6YS744WqCUPzs8u9rLdg7ry8qOh9UovC
	MjeDE
X-Gm-Gg: AZFdTZcQWUpnWfB+fY+MwejwTJ6o4neX2PGTQ0d4TZ6XCIbj/1cBYB+VGZkDg0CNsia
	MEjJy4tsQySySLVJAGJbccWPtc/s+B3NPqcrE1nf6Dsq0Xv3CkK1M2pquvXNC6KcKkw8+KnbpMj
	VkKTtAd3civU+oDNlxMWCsi+CPG3W3UrFOK8ntFE7snT35ocJyM7LLLdVjkVVO1RkKD/VW5fxE5
	5aYsQnBnNjuTVRT+JRZnawg9QIj0xNWY5wmyb7txhqJGxRxkoAhHoJzUnaTrumWPyylQ19FBJG9
	MBigJaVM06kz9hCHmwdD9SKAz/9Ee3LBd5bYu39qs/JBh5TGAwKwlCH8/tBWlSFJl+xuz86+bx/
	0WEBN+LTYqOKp498eqbn05DctqA5z2CyB2D+WVdI8W1ImaH4ne6Yxj6Z4q9+M6KzpoR99iSB2a4
	cCAMPevkcLrnJntuKLUlVysIisRJT+6b7MtOZ9rpoftolfYEXgoFv840dPd92vrDEOSMWxQZvTW
	mXE7lFTnNwoywe5HdR3NsLxe3qxi16u/i4CWtkpng+xnoWGA0+G6qOVwaNEgz95nJ6c8jwVMIBe
	Jqw6cGrrSntRe6hdnTYMEmcJcpZO0qhKaUrGuR2EBzq4jtHqE9Q54cEW9HazhDruM2GYeHL93Jt
	nCo3Hf2MZxxOeT9lxulJxvUonZ3/90xj1bHjskmd8xjPeJp3pZjJDouHP
X-Received: by 2002:a05:6122:489b:b0:5f0:4f22:b3d3 with SMTP id 71dfb90a1353d-5f0533289femr2209386e0c.18.1796873339280;
        Wed, 09 Dec 2026 19:28:59 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053047748sm1525933e0c.9.2026.12.09.19.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:28:59 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>,
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][PATCH 1/4] README.md: update links
Date: Wed,  9 Dec 2026 22:28:37 -0500
Message-ID: <34af8fb3efe139e6436e01061e24b4f82d27f191.1796870940.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796870940.git.scott.murray@konsulko.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 03:29:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5722
Content-Type: text/plain; charset="utf-8"

From: Marta Rybczynska <marta.rybczynska@ygreky.com>

git: links are no longer supported, we should use https: now.

Signed-off-by: Marta Rybczynska <marta.rybczynska@ygreky.com>
---
 README.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/README.md b/README.md
index c92d3f2..cacc4fd 100644
--- a/README.md
+++ b/README.md
@@ -30,10 +30,10 @@ Dependencies
 
 This layer depends on:
 
-  URI: git://git.openembedded.org/openembedded-core
+  URI: https://git.openembedded.org/openembedded-core
   branch: [same one as checked out for this layer]
 
-  URI: git://git.openembedded.org/meta-openembedded/meta-oe
+  URI: https://git.openembedded.org/meta-openembedded
   branch: [same one as checked out for this layer]
 
 Adding the security layer to your build
@@ -55,11 +55,11 @@ other layers needed. e.g.:
 Optional Dynamic layer dependancy
 ======================================
 
-  URI: git://git.openembedded.org/meta-openembedded/meta-oe
+  URI: https://git.openembedded.org/meta-openembedded/meta-oe
 
-  URI: git://git.openembedded.org/meta-openembedded/meta-perl
+  URI: https://git.openembedded.org/meta-openembedded/meta-perl
 
-  URI: git://git.openembedded.org/meta-openembedded/meta-python
+  URI: https://git.openembedded.org/meta-openembedded/meta-python
 
   BBLAYERS += "/path/to/layer/meta-openembedded/meta-oe"
   BBLAYERS += "/path/to/layer/meta-openembedded/meta-perl"
-- 
2.56.1

