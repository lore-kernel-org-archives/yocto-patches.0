Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28658.1796028841543362181
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 00:54:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qQd7lU2a;
 spf=pass (domain: gmail.com, ip: 209.85.221.49, mailfrom: rybczynska@gmail.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9873826f8f.2
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 00:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028840; x=1796633640; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJZK/1HS5kXTzoqwImCL5ZTAuuiULqbJiQJoCGXrDfo=;
        b=qQd7lU2aC6yvx5uSpmd9EfkPeVFBw3PXyITDP/roytj9ZgOMy9OgEe9tn8ZWXKsILG
         5tnZPEccP+iQpTJDEdIZHDHWm5rmfLWt18XT1QGIcfeFZr4VG88JCN055949dO5XWSfd
         Bb+dqiw8WWwzKUXqPLxQpgmuuDQv2WbkvgXlYFAK4QYRBZXAfd8CC6bQrQlOimOf9jf6
         wF4eMLxmoY0ADrAOQz5mPuyoFY7WtZzI+HDxV2iZss78bgPHjfQO4E5Q/qz+jZ0+vJtx
         H0xIX9YeTAW+myddgMNz3U4EByBcOpUYE8QtNwY1xYYpfousDz7xgMMQ2wI81W9MJj39
         MiOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028840; x=1796633640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJZK/1HS5kXTzoqwImCL5ZTAuuiULqbJiQJoCGXrDfo=;
        b=krW8n8bH/vYPdMRuoRJLsn5lXFlR7XQsC/FY9BRGirSO8alsBvNDIHsmARn8bF4G0Z
         c9nWxUG0J2oUi6APEfK28RzJB/Pip8sx249q3hEdiHvd4mPi9qeJ3QxNnyEBJPHYAwqE
         WAOGEIStl5tNMmmqLIHJgKKdTCukO8dVVMx29codtbiCDK14eDknO3Ku1R5rpPxOyW1W
         NlYmllsniyaiUiZkZOEz7r6AnCZdUjBNrXT+Gxu3CCbFdNE6g7BHtwoI9j4r8GJRDjon
         ZaIupiHG2HLcunN7jx4+eraNSpHOqaWUAkP8MAdcS6+l7Mt8O7WiOAdnlvgTtduKH4EI
         86NA==
X-Gm-Message-State: APuU4Z/YwK0iDDIGY5BXKccbRnOqR6tDMrZAqOMIXFB59JhYQEHkwm+X
	JYGwWci+pfzCvRfhjyIeHbnXEzhLD4YxMjOF8ygfMyI6RUu7Wl3ixPw7ohsRKw==
X-Gm-Gg: AZFdTZcrA4w/xWPqhrOp/6z6XPjLP+39Z+VUcrogPUW2Ff+Yr1FGC8LiI+rkhte9yz0
	D8cjWuVNZECGIsXrHzzbyN5Bnt3c868OlqW/KV8RjxZz5JIilwUDkF9s3+z81jkJ7GnRfailNHG
	NOqzQ7MT92R1ytxqTCKNAiOT2JRNgaDD+7VdEyL8oa/VMeF0uLVWiAhSBHq5DK6I+Jt1sXQJwj/
	bzOGRF3GwzVbSfEMoVfVa+futhx6OE83WwGcAkE8RnOiiJ4M2cVc1F4tWUMqVJb1ecpwXox4MCV
	jFHumERg067CEl4fCPKifTrVkidGIrOKbD6FzhImngXzilVYfbi0i8ewJ7JPCE6NCAKBnaUQSFj
	kHGWNicFaw4K2mvdIcS2n9JU4vT3KXmYFllBLwYUhLGYTmCfKv59mGnM921KeYKUnD4IOR079u5
	I2Davocx96Fn7Z3yWy6WNLyugfpeTgOchfn66yJoqzUzMBQWZpV1HLar/OaqfxnZ/fI4nAcjoHE
	V9uyf0TeMCjjQwgrxjVUIvlzdUJWOF+ic/VWaNYmVwpDYPdzoGdbLGSZ04ASc6CKb4LK/n5QTfb
	im/O0qGwn6u97oAasF7cnuffaTglVdSm74KhOOurbZ5Sel0ZgayPKQAY4xqk+dxJnWEdVFvPBcg
	qVRjGfs0O9PqJCjF8MU16u2eYGzrZPyW8mMidFCpegIlBEVlOE7X/c2KUcDzeHiHam1fombT5zT
	KBDUGTuhDNBA==
X-Received: by 2002:a05:6000:4a15:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4abb2168f46mr63689469f8f.9.1796028839523;
        Mon, 30 Nov 2026 00:53:59 -0800 (PST)
Return-Path: <rybczynska@gmail.com>
Received: from host2.home (88-170-249-143.subs.proxad.net. [88.170.249.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm62236592f8f.37.2026.11.30.00.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:53:59 -0800 (PST)
From: Marta Rybczynska <rybczynska@gmail.com>
X-Google-Original-From: Marta Rybczynska <marta.rybczynska@ygreky.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][PATCH 1/2] README.md: update links
Date: Mon, 30 Nov 2026 09:53:49 +0100
Message-ID: <20261130085350.20519-1-marta.rybczynska@ygreky.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 08:54:05 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5628
Content-Type: text/plain; charset="utf-8"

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
2.53.0

