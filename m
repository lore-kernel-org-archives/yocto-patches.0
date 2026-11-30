Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23232.1795999964325147682
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 16:52:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Wn52hoMj;
 spf=pass (domain: konsulko.com, ip: 209.85.160.171, mailfrom: scott.murray@konsulko.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d6deecef6so101210341cf.2
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 16:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795999963; x=1796604763; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l/C2o+p4JGt0cE5yqEQz86s5h0RPf+BNDVP1Etnn+WQ=;
        b=Wn52hoMjzRQLYaLpNCEXJeT46GsWKs8ofFigg8T4EQBqGlY54zrPseMxrBcXFVYObY
         tBPXCQ/Mhl323+zbZ3YMnzvR9zJ1niSDv/y04LJFkle3J0hFpV/E9MMobupAlmw5I3G+
         SD1e8bx0Ony+R0udirfps1ZUUTkWGsPle6dK8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999963; x=1796604763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l/C2o+p4JGt0cE5yqEQz86s5h0RPf+BNDVP1Etnn+WQ=;
        b=d2Pl+copaQz1PEoFJWtIPTPTDyCHUCPB0WnvCwCWz/YfQtfFJPME6LLksyNr4DkaY7
         Ps1QiTgtWfzWF52vl6jBM/l9u72BvAE2r4izAdcv0eZYBEUHAm/RaFF2TkgSiRgFE91F
         QytAsA9hARf9VSxxbj8Btr+rrobYnpqEfRSGMbyxgq8Cn7t+rZeRsX+dBUjcZX7QLWO7
         YJzorBYBmMQ7jNBGggZlYOCddBpn4PfJxr9gsXuyEJrGbgCiCdtMjdMDlSjaY3y39t2z
         yxq1/GnRg5es/gBkN3tB/WzBR7K9JFMX9KBV7M+7W07ER5hu6wL09hXd4Zrba1Q3nvLX
         hkEg==
X-Gm-Message-State: APuU4Z9YubK7uQqIY4VPmmO4pbyeu9WTBUKF2ANtmf/gekwdb+V6LykS
	WH5bqHIWFt95pPDC68jAmOwfx59nVowDQw54Y8E55qUX44DvQbk70ps3qLORzPciM/TH8+mt4zL
	p1Hvc
X-Gm-Gg: AZFdTZdfVEDaW8OO+q9TL5n6hnzDk9voXwHAhX4+cFo0boySxSU/ZGwT2LZmCE+B/Sb
	8N6M8bKcFhA1BQy3ziY+CBxxEmO/C4s4BzKU4VTcz5O/hoBVa+YVhToVtRmAoyjOpa2bIrk0rI5
	ro7aAX/xeewwOmoDn1t4YVwPXXfYmIk6cyV1i57rFFn7kCUDZsu+WSLoW5Q40wCrtba4qXHGjT6
	c2W09SrNrMs9xM6qL/TejkEx2PorKGWaE1N1iIldAgfBxTP8aq5cOv7qQTGTftQwkXFWNbFsiMC
	J9ZF5jjalVf1NlBfjr4RsAd5lsGCY8SuNoQ/3sqfKb36VzcU86998dcEJ0vnywT4HENuHk9Y4kw
	qXJlqkCEKkNydSyW1Yx2YcS0Xx8D1gpDw2fgBbtX/4rlffkhbrEJL5VlUmw9Y4vh96JnpyjK2Lz
	uhL3fmKc0Una1HXS4a4nHvH0oAQ37XBp4O72qM8Wmw/2piPC9/ZgnVHiDTe+XQY/Yt6Tm+J5Fxl
	eRFiMR1EL7j6vIdKyketZpT27ji7XqeD4RROIOt+tN4b6OBM0MguT5lMDBSjSy6G8ChEYWiEwf6
	VytWQ22OKA9YO09dbDDA/NELHZwfLRwOZxjxFDWQJ6SqVVsiclv+9pdtl4Nkn/tifmysJLydDMA
	vZudRTInAXjw2b6IVGJa1xlu0qzdn5Yo8WhyBJ5tiLtTbsY0vIq3JJkLfVks45xK4YQ==
X-Received: by 2002:a05:620a:199b:b0:949:7502:69c with SMTP id af79cd13be357-949bab7ee59mr5898092185a.73.1795999963071;
        Sun, 29 Nov 2026 16:52:43 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921787fd72asm141946796d6.12.2026.11.29.16.52.42
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:52:42 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-lts-mixins][wrynose/rust][PATCH 01/10]  rust-target-config.bbclass: Add i128:128 to mips64 data layouts
Date: Sun, 29 Nov 2026 19:52:19 -0500
Message-ID: <cbc92e943b10031b7392a737941b73bc9f9f65e6.1795997683.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795997683.git.scott.murray@konsulko.com>
References: <cover.1795997683.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 00:52:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5588
Content-Type: text/plain; charset="utf-8"

From: Michal Sieron <michalwsieron@gmail.com>

LLVM 22 added i128:128 to the default MIPS64 data layout. rustc rejects
a target spec whose data-layout differs from the one LLVM reports, so
building libstd for mips64 fails:

  error: data-layout for target `mips64-octeon2-linux-gnu`,
  `E-m:e-i8:8:32-i16:16:32-i64:64-n32:64-S128`, differs from LLVM
  target's `mips64-octeon2-linux-gnu` default layout,
  `E-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128`

Add i128:128 to the mips64 and mips64el entries to match, as already
done for the other 64-bit architectures. mips64-n32 is left alone.

AI-Generated: Uses Cursor

Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(adapted from oe-core commit 781e3a54a8cf13c092fd68c46cd87d80ca8679f0)
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 classes-recipe/rust-target-config.bbclass | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/classes-recipe/rust-target-config.bbclass b/classes-recipe/rust-target-config.bbclass
index fee19a1..1faaaef 100644
--- a/classes-recipe/rust-target-config.bbclass
+++ b/classes-recipe/rust-target-config.bbclass
@@ -225,7 +225,7 @@ TARGET_C_INT_WIDTH[mipsel] = "32"
 MAX_ATOMIC_WIDTH[mipsel] = "32"
 
 ## mips64-unknown-linux-{gnu, musl}
-DATA_LAYOUT[mips64] = "E-m:e-i8:8:32-i16:16:32-i64:64-n32:64-S128"
+DATA_LAYOUT[mips64] = "E-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
 TARGET_ENDIAN[mips64] = "big"
 TARGET_POINTER_WIDTH[mips64] = "64"
 TARGET_C_INT_WIDTH[mips64] = "32"
@@ -239,7 +239,7 @@ TARGET_C_INT_WIDTH[mips64-n32] = "32"
 MAX_ATOMIC_WIDTH[mips64-n32] = "64"
 
 ## mips64el-unknown-linux-{gnu, musl}
-DATA_LAYOUT[mips64el] = "e-m:e-i8:8:32-i16:16:32-i64:64-n32:64-S128"
+DATA_LAYOUT[mips64el] = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
 TARGET_ENDIAN[mips64el] = "little"
 TARGET_POINTER_WIDTH[mips64el] = "64"
 TARGET_C_INT_WIDTH[mips64el] = "32"
-- 
2.56.1

