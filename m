Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.101747.1797346809775558072
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:00:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F24l1gRt;
 spf=pass (domain: gmail.com, ip: 209.85.221.45, mailfrom: martin.jansa@gmail.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so685050f8f.2
        for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 07:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346808; x=1797951608; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn+Ur38aELouRbzzUgHyWMKHCS5EzQiI1SyxGBHljZ8=;
        b=F24l1gRtXqjhMjaPE4cCsS/te3jqwYusNL+nbhasMFNsY6tvZusDD/64b7hGhP1mbN
         lCHSMbjGKsePtCHV8iYXeAhGaDxax2a5f01O9IuoFr89aTj6HRLV/YCLjnYmtQqN/Oz5
         qSUSZJ/Tp7acBt5avhP1UzBgeMo0s+Nz77yfynMxkF96ICG0onCc3/fG+CNlBdk6bRJx
         LeS4x2xVQPJ3yofTFTpTU9dFm+34/Yf3AgiTSL//MStUuaMyk7VvqNIvFSjNoJdZG1vV
         nrnrY7xWe+wv4rhlXxLRidWHUZ3L7QCm2PKDGuN9TJ5Rc0RQxqslyAbTZFOgSa8HVp2l
         jbCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346808; x=1797951608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn+Ur38aELouRbzzUgHyWMKHCS5EzQiI1SyxGBHljZ8=;
        b=Ac5iPUintYEXwk7zlZ1KW7ILhqwcfO0tYXeN1W6P6k5bip8qyMPLG4sQCLsY+CfeU3
         tEmfpdykMVuMx8glEaXFsN5kYIUcfhUXKt6+AXfh/XzTjc17IkNoTNPY8ZpYSWK3ls49
         VhPB+Ca3WjwBg7+NHoYcrNaQEYqxvXc0goyWffeVqK0G6laakTb7eQGgBgEc6Xx+NV9Q
         YdsK0Vw4F9W2hOtMEFWx2f2l7eKjeMN78QQVwaqZUPp0KwocErNzsB12xiFMYoYkdSQd
         mynr/ioH7fA44DPgIk3KxR39V+k2c6+6kN4CbCA5As3HlwkndN6g6f6rQ6SQuNZeEtLU
         VoTA==
X-Gm-Message-State: AB4q+uHq5wW+03yUMMXFylFEA6w0dQn1BMk+mCnMmo/I3/Lv+Bp9uns8
	xighf6Ne8uN6OpdnAquOhAzDc66thKoMQ1MkWWxLy2Fv7jXyT0/s9eDRq8jL21eg
X-Gm-Gg: AZFdTZdxIL+2e+aMliEbPbkMmJ8Ajv4CxkZVHGiMFZuIkUzl+gl48LREn4wS9hJWe59
	lZCC0q+f76L9IbuTWZ5jLl9/C4lMliCmJHW805Qdo9uLcv184aUSrofWvUdaNlXrNNySUnBO03V
	Q34UyCuB4rIHCsw5TgyVs5qhDqbJfpTKEL102iM3RYW3sELJO+EJXluEaTvXVF9TApboVdGDyiI
	vJodE/C5hJxid5pH10EJ/tpS16q+aMMfj5UTVlXNuBw8XM9oKujcXLFhqBi0yLmfyrITEjMhSoD
	x1zllfRcoqyiSjHDYV4weGo4VItw0PTJUcSo+gJhvLKS92HdsQeljeHrg6KeXqPv1rQPKD7EfrQ
	+4JFTPPi5oqLhe+Kjj83+pvqlFArs+RdkyWLIIS23XqPg6APMO03EqCzzEMMDb5uJ0Ip39Dq7BO
	WNPz1wW8UCzLgiTTteWauiowzS+LNKRPE89MW+AqzoWZ3R1OuXIS52anVxmKJ1iq54LcXDCVLj/
	KKTY7uFTyl2rNtxFYSOe4oOEh4zmNUxKSd1j3bM3MojRY7fDwJP//4HBCVcNU8SslER7wJnqWva
	2qk7OOU+odshnL+rzhWFJ7Ps7QQqJOqkv4E+sRzlt2BYIg83ghXV4mWWN7eJqY5itkr8PtL6fPo
	DP68cB0v282ubG3XsFg==
X-Received: by 2002:a5d:5d01:0:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4e55a7d97bdmr19900268f8f.40.1797346808108;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm4075668f8f.44.2026.12.15.07.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:00:07 -0800 (PST)
From: martin.jansa@gmail.com
To: yocto-patches@lists.yoctoproject.org
Cc: hongxu.jia@windriver.com,
	jiahongxujia@163.com,
	hongxujia83@gmail.com,
	Martin Jansa <martin.jansa@gmail.com>
Subject: [meta-tensorflow][PATCH] bazel-native, openjdk-21-native: Use booleans for INHIBIT_SYSROOT_STRIP variable
Date: Tue, 15 Dec 2026 16:00:01 +0100
Message-ID: <20261215150001.932170-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:00:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5758
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin.jansa@gmail.com>

Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
 recipes-devtools/bazel/bazel-native_7.7.0.bb         | 2 +-
 recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-devtools/bazel/bazel-native_7.7.0.bb b/recipes-devtools/bazel/bazel-native_7.7.0.bb
index 630a4c9..5c72d0b 100644
--- a/recipes-devtools/bazel/bazel-native_7.7.0.bb
+++ b/recipes-devtools/bazel/bazel-native_7.7.0.bb
@@ -16,7 +16,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/v?(?P<pver>\d+(\.\d+)+)$"
 
 inherit python3native
 
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
 CCACHE_DISABLE = True
 
diff --git a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
index 46e27a2..d5603fb 100644
--- a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
+++ b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
@@ -20,7 +20,7 @@ do_install () {
 }
 
 inherit native
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
 python __anonymous() {
     if d.getVar("BUILD_ARCH") != "x86_64":
