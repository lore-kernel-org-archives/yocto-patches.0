Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27171.1796021014144889958
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=VqiY9Ay5;
 spf=pass (domain: konsulko.com, ip: 209.85.128.49, mailfrom: scott.murray@konsulko.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so69240315e9.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021012; x=1796625812; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w8XmOerdlmtlchxm/0tFcSME8HbbwXn8rttf843ojcc=;
        b=VqiY9Ay5Nc4WR0/6v8td8mkQIYZ2ChnCnhiVA1q9rdJr5dsVZ4B2TzrRp3fiPoV2Bl
         ORPtQMGBi2SCmpCmdkI4UZXCER4v9zL3cf9Wa24cDGXd6rrVKWSkR5GM9bm6uCROCqTi
         mtB0e19Sc2EU5NHOJFOBM/pqhjHP9MFY92/hQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021012; x=1796625812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w8XmOerdlmtlchxm/0tFcSME8HbbwXn8rttf843ojcc=;
        b=UCMjaA7hM2LWyAQ2n+EnE8SUin25ltX9/kp+WyZ7JKJdBLdFJnFwYgpfP1h0m3ncbA
         a4h5M1+VuQT8rrIVnlikh18lcyqOHGnL8mCy9Q6GCP/AHAeMG7CctMMW03YLOr/Knoyv
         q5QckQUidJwJ8jOXq7DKLVSXwRfywYl72oRDfZQGlncrf7nhyIl6G23MvvAwCDKjEfxR
         TU5png63UZf1nBBkc42QYiXzhbK4KNhmG1XC3PtFUz3HT852b5JUBWwgi1P/OH0i9kwn
         nIoZRNzfkIl+hE+Wt1wt3+RO3LzpFYvCan0JHHNpdJVCjvsvW/sePfBf8ar8DT8e+JYZ
         HIUw==
X-Gm-Message-State: APuU4Z8vGWaxQhuw1jvVXRf4T/khus9ByPZkSNn6eUTSmG6c0Cs0sF+k
	gIyiTlNIAawvZ1M+biJrVmPKI+lrAQyOmkLGN8CI8N+yGcLXJTfs1PqNA4zQwqi5ThWeVPccNqc
	oiUd4a6w=
X-Gm-Gg: AZFdTZcUjtYSsWkkYzEEw+JQgIT9WnvDvw4Iu2xyt94YelbmGk922v/gJ3YerpX5xx0
	jPL0S/PNi62+GyACqhGMaO+boXmBuWk/ZGKhHwkeFOfYxGGRKS547w/Djq4p0gWGuOQ5QAa0AJo
	C8Ip0ECP7oEFeyvWHyzpHEshAOFkMrBSv6oIjbk9ASVgXV+1FOzSTKLEG9+zqv3tKU6FNTAmYwp
	RW4zoPJs/O75hu9XFmMF8PBcciLh3sg1QLkW64hZUBbpHUY7b3hmVUVD8Wv5G8Y81HlSwqgZVkB
	SUvl0pTeigwv2Kf0hv2rDMSYwzVV/Ne7MbXVUdFB724W2SQaqSLLyw0X0P5zhrznRrIbL7rFWfi
	qgVuApl2uUruvpOhV9lRiOd9f9ZL3l0unmwb3lRJ1TkHUrsSwVUBKBuyAteNpx5Am6dV2f2YHRj
	3St9VMEmXyRbQWIdq720Vyr81LAb4V/80Q37wqEuv5WIUlpchSPVOj5pnpPdYO8T4QmxngAW9Hn
	yab3TItDzMLpDdmxy09l92jIF+j4OiWiAP8rtcc2Wmes80ukaKnM7STFKFaIzXy1/YksEwf7d2c
	7UQZ/jFXrOPcHG7i5/RX1db/O6hYyC+G0ZM0aVHgBykafqeMUfwLHj9/u4Fp3FxZo8XHMYiQFmb
	kX0xGQiF2jLx8uoQA7xIKCvfBSXS3pQ==
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr690064415e9.16.1796021011976;
        Sun, 29 Nov 2026 22:43:31 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.31
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:31 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 03/27] swtpm: upgrade 0.8.1 -> 0.8.2
Date: Mon, 30 Nov 2026 08:42:48 +0200
Message-ID: <09a6383a1ebc36171fde09c03dcca69601fc2e7b.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5603
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

version 0.8.2:
  - swtpm:
    - cuse: Lock file_ops_lock before reading tpm_running
  - build-sys:
    - Add support for --disable-tests to disable tests

https://github.com/stefanberger/swtpm/compare/v0.8.1...v0.8.2

Signed-off-by: Tim Orling <tim.orling@konsulko.com>
Signed-off-by: Armin Kuster <akuster808@gmail.com>
---
 meta-tpm/recipes-tpm/swtpm/{swtpm_0.8.1.bb => swtpm_0.8.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-tpm/recipes-tpm/swtpm/{swtpm_0.8.1.bb => swtpm_0.8.2.bb} (97%)

diff --git a/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb b/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.2.bb
similarity index 97%
rename from meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb
rename to meta-tpm/recipes-tpm/swtpm/swtpm_0.8.2.bb
index b67913b..1c48eae 100644
--- a/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb
+++ b/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.2.bb
@@ -6,7 +6,7 @@ SECTION = "apps"
 # expect-native, socat-native, coreutils-native and net-tools-native are reportedly only required for the tests
 DEPENDS = "libtasn1 coreutils-native expect-native socat-native glib-2.0 net-tools-native libtpm json-glib"
 
-SRCREV = "d2849a9f5ced70438d67036693438344b47b4161"
+SRCREV = "507d14219dde88eb3eb2d10d15872d4044aa9d3e"
 SRC_URI = "git://github.com/stefanberger/swtpm.git;branch=stable-0.8;protocol=https"
 PE = "1"
 
-- 
2.47.3

