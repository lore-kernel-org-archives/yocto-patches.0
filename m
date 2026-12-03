Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8145.1796277843331972912
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 22:04:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=mOt7u2l4;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: scott.murray@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so142254375e9.3
        for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 22:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796277842; x=1796882642; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yB8t7nQZAgityB7Va+ySKsBaRicmbK//9mUgyuOfTuo=;
        b=mOt7u2l49b7Hm7Ly290j2A8Uv0K44xOkio3xnLJQuhM3pLM/VqfRVMPp+tLmpsRTEW
         OTBTfKm5n1AfAJ5fQLKvKL8vmz40bkWRsJslf/LVYAGg45EOLsVf57LMojmIOH0gZWTM
         J8v/tu6DCf/AWpFw6NCNxf0BEmuqiLXjy1tRU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277842; x=1796882642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yB8t7nQZAgityB7Va+ySKsBaRicmbK//9mUgyuOfTuo=;
        b=pFxtpUyWThvJuteAzOevclIS7ptyv7iWDF9Fuicluwktu8whQ9oeiysljzqEVeyaK6
         kBEEukBp87GeElU7BPipCNMpscZtd1dkzsIH7yPE9aHlvoscCOlsKn2z9Xuhj+A6QS5P
         sdf7u6bzP008ijCYqVJgZkCItak3aIDVavrxo1/ntoqiQteTdEfnZ+74AVCH4SCVpMeF
         NJMqnEdea/s3UIG7HIZV2l1VObSGnV8nlaxohXVEfy61gV3/BjJ6YYL9wQP1j1YOI4FK
         BVqK5U2O9JGzbj6szgSupp3dT4pyTNnmx4LNUSzuskVnIf1FryVCZoECg2IkUyNzVDmO
         uNjw==
X-Gm-Message-State: APuU4Z9UVysFpge6HBSRWejYGMEFOXC6zyYi29s5TvWcaBYoAimaY2ox
	bTiWwUiczgrfAPdEt9Or3kRy2G/ZNbJciWEdmS2I2NpfiwghmFD3B9NsvlYxJTJ5Zx1xesNWTUE
	L457j
X-Gm-Gg: AZFdTZdOeKmpcBe9DbTUpXXf+HJzYk2NijublBbpdS21SwFGezpi1hDLrMR9HvqJDPd
	7mx6IoVVmAF8t51achRFhFOEwRIsuJyiRpOeT8cMTFy9G3PHNQ+xhQ4K6yL5xOC+zo8AMN8EFsP
	VAxiJYa0XZH0q02TRvKD7V+5ajIcLYaaZmIfxGqCbKDOVnn7lPAikAUFSDH8ohU6LApzcVBUswh
	5r/Pwp3CNgr5i08HUNBSQkH3i4yoC///6fxv4GCRNrqOoEUsaM1dqUYBweUZ9LinlZmhRkiSpxZ
	re9SHSSProuhsejHpfEYov+EbvihHLeEE0S9N//OzlBJOwh0DHCXWxZx/2nxdlkmoXs/A1+WbyX
	rxm98w3jzP9oQV7Zx8Q4J3QnJG6SJKiXoWPdHlLAW7T9WRAahHz40PzLWUSA9xH+ZUBjSzOoMAs
	29ggVOabjmfS51Pyw2CP3erQIQKj51w3YCEsrUVprYZuDPckKlqDsF97LQ83BkRlDPW0u/SksjX
	55qKRTgH4EUoeYvKU4KDKy5AY5eDpVhq7QuEzD/1Iip5nmFljdS0fkH9Rf1YnwUOe4M0X+c4/d4
	AsbnLRJLt2OmTgAVH2L8z9HulXex/2bfq3KUgHA4/FrG0c549MudM4ej4G6gQgEkJFeFY//Qo8F
	NcCjz/jnw0mMrYaig9qK+hWIs1CMqHw==
X-Received: by 2002:a05:600d:6510:10b0:4a1:811c:8078 with SMTP id 5b1f17b1804b1-4bb8881de57mr600572385e9.26.1796277841712;
        Wed, 02 Dec 2026 22:04:01 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm36481365e9.11.2026.12.02.22.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:04:01 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>,
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][RFC][PATCH 1/3] README.md: update links
Date: Thu,  3 Dec 2026 08:03:41 +0200
Message-ID: <34af8fb3efe139e6436e01061e24b4f82d27f191.1796276284.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796276284.git.scott.murray@konsulko.com>
References: <cover.1796276284.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 06:04:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5648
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
2.47.3

