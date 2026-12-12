Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36838.1797088615666576358
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 12 Dec 2026 07:16:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OXKJXWzR;
 spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: felixpirlog@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so10329415e9.3
        for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 07:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088614; x=1797693414; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vzzMyGpvGF/GOGogk5edvM6tSv/s87lpVAyHFb07Hlo=;
        b=OXKJXWzR1e9F2AAuk9FCFh4qgKO0hcqC3vDnQTMWmee4eBnu4dsBK3a/0DnpWiGz8y
         iPHE89KyoHBHaXWVvUUFP9QYxYxVyQ5onZuW1NT++tHsfsUJhQBYvc4EK/A79dsUJ/Up
         E5M4AsGpOTmvCvEIO/4e21vNqP3zqjvoDZmI7xhjVGIw3CBnUZIVWEL+2javUCpWrN+o
         RnjdAgtsJXEt3zBoPVjBDcTXe9MoaJhP8mUNL2WJ7hC/4RlG2IENs/mz0tHO7HUVFKvY
         gXOS71mFTWAsJUe6OAPiUGqoAZlhKFA/cfrqjpI0r/Q5QOX1G338bJmTJEpKWuqI0sE9
         hpYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088614; x=1797693414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vzzMyGpvGF/GOGogk5edvM6tSv/s87lpVAyHFb07Hlo=;
        b=SbdGRk/WLP8+nMmBZoK/sMh01P9dVz7Mo02oMpmPJBIiFZiSBKi1rwtoC+Eu21Ahxi
         N3ZJhhVosFHg43x95khDfJVbFcGvjoi/7Bf5E728gI8qwFVmEg2sxjrbpYQdl4TXWasS
         8BBVkO5n0kx33dI3GBzUCtpVapuKgTNTFZ8BX3w6MRxQQY+nNT1kdNXA4K5oaCIu10ud
         o27efmM2v6EoObLch8k+wYpWiWkGIb5fK8l7PxZ1DWpeLTljHRcGDOkUNwnnoEXogtlf
         8naf8WvcPiR+ppJtReQUfm2HnhA/u9XiR64wF9iuBNE6XkrLucTdAgm+ZIsK+wRWhYok
         0bKg==
X-Gm-Message-State: APuU4Z8aLiw9ayWPCyFqsM2763m5+E7TVSq1ffG/0AG35ZdL1zleTUW4
	N+9KwyR8fh4LHobTKxim+w65YBlzQR7u5Lc5mLZas5S1N68swyJaTcTHqsh7B75S
X-Gm-Gg: AZFdTZc6Py2JdaXsu3q337jqhJU99tVKPa3u9ONlMskZiIV+AfSEjwM69pcHUu6xtEn
	hWaE7umBf/q0CegTjE7hObb88wJaoJ/7lGaVe6L1pBuFHdN3hWsm9fuzIyTrTC+IJX9sN6NdgCb
	AxweU22sTfcZfp42adE54ai5RtzyFTodwZkVvGRTcLSXKSmRDD70PWEnTQ2xGDRQ76ZyHVvJhAC
	Rc0mLJcjZy8ZQRBIRjMuOTr9jvJDztZsc6SXepk3+Ihn+KJSW3gSaO5HYcH4xN52GdF7KqwvUc2
	68273uYZ7KC/2uaePYBSjIqeeKdUfn7Xuw704PvHApTRYOgXt91esEyjDnDJ/7yro0ajxZWFsYe
	flwkM9uobOlG/G0zw9LUm4nbcHH3PjkdzaJNavFv0ujBBaOjjIRLtRKb4W89Bg6HAiNJzx9Wvpb
	G6UYpr3rMnw56guzSptNab3hyGaUHlpiDIvZyPVPnroJLnQC2j45hKXRygU6qWrzfv2dCm/+mo1
	k7Ygy4Rizz6QZ67fakLjZUYAlzNAaxwBJUL6pvy75rC0PaGnExpe1KiwShfWJRedWZZSzFTsNiQ
	ibBvnXzYjYaXytb5wUZ0vNB9crgpxV562w==
X-Received: by 2002:a05:600c:8b72:b0:4bc:21ce:1668 with SMTP id 5b1f17b1804b1-4bc368f50c5mr23583155e9.35.1797088614063;
        Sat, 12 Dec 2026 07:16:54 -0800 (PST)
Return-Path: <felixpirlog@gmail.com>
Received: from tartarus.. ([109.166.132.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee123sm12766342f8f.4.2026.12.12.07.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:16:53 -0800 (PST)
From: Felix Pirlog <felixpirlog@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: vaduva.jan.alexandru@gmail.com,
	Adrian.Dudau@enea.com,
	Ryosuke Saito <ryosuke.saito@linaro.org>,
	"Jeremy A . Puhlman" <jpuhlman@mvista.com>,
	Felix Pirlog <felixpirlog@gmail.com>
Subject: [meta-cgl][scarthgap][PATCH] ocfs2-tools: Add missing readline dependency
Date: Sat, 12 Dec 2026 17:15:54 +0200
Message-ID: <20261212151555.12040-1-felixpirlog@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 15:16:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5746
Content-Type: text/plain; charset="utf-8"

From: Ryosuke Saito <ryosuke.saito@linaro.org>

This patch fixes a build error during the ./configure phase:

| checking for readline in -lreadline... no
| configure: error: Unable to find readline library

Adds readline to DEPENDS to resolve the issue, enabling proper linking
during the build process.

Signed-off-by: Ryosuke Saito <ryosuke.saito@linaro.org>
Signed-off-by: Jeremy A. Puhlman <jpuhlman@mvista.com>
(cherry picked from commit b54fe3c885f2f4e9b8dd8e5b392a6733b50eacec)
Signed-off-by: Felix Pirlog <felixpirlog@gmail.com>
---
 meta-cgl-common/recipes-cgl/ocfs2-tools/ocfs2-tools_1.8.6.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-cgl-common/recipes-cgl/ocfs2-tools/ocfs2-tools_1.8.6.bb b/meta-cgl-common/recipes-cgl/ocfs2-tools/ocfs2-tools_1.8.6.bb
index 03a1333..cbab4cf 100644
--- a/meta-cgl-common/recipes-cgl/ocfs2-tools/ocfs2-tools_1.8.6.bb
+++ b/meta-cgl-common/recipes-cgl/ocfs2-tools/ocfs2-tools_1.8.6.bb
@@ -31,7 +31,7 @@ inherit autotools-brokensep pkgconfig systemd
 
 DEPENDS = "corosync pacemaker \
     libxml2 linux-libc-headers libaio \
-    e2fsprogs e2fsprogs-native \
+    e2fsprogs e2fsprogs-native readline \
 "
 
 
-- 
2.43.0

