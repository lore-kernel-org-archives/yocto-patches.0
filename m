Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27175.1796021022797676785
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nZYQ+eJR;
 spf=pass (domain: konsulko.com, ip: 209.85.221.48, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-497614c95f0so5594008f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021021; x=1796625821; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dUHL93PWLS1fD0a3o9HpzyFrtBqc6eP71RMz7DZ2D9g=;
        b=nZYQ+eJRR0xrjEwSstYaORF9uFVVMLW1y05BUXtNJmuNvEcdSpnlOETmYwNCztsxHU
         m0oyrc+Pwg2vXaAFLkKjQvn+V9rHkWvS3C2LC5jHpcW2Gig0z9qcNSWouVU3FXyZGOMm
         IVknZxG7Oj5IS1TDn6yVUSkhUIImDV5ZABUd0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021021; x=1796625821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dUHL93PWLS1fD0a3o9HpzyFrtBqc6eP71RMz7DZ2D9g=;
        b=Zr0QIpaTtLs7NiwXzlAQWk637LDQ15rjaeMtS9eUTK4+JL5EvzTSXu+HxDJrlIjiVu
         JNFKUCT25Atly4nukSD+lTUE1j0CAxe8OGNOcSYIO6c9au+8Q6BT6oXZc76pR/BfMv47
         j7QuKDeXjvNWxnOmySAQI7sCBtUWDr0r09DO6nrrxfWntrStkQ/DUM9pTCrewRepMXKP
         4KZNyPySI2lUd1udwBhMYG0Clqdb53JiKdjrWlsGKOClmoQQyNzJjND90DaY8F80ESF0
         PNppjc6xnxYdSC1ZUL45/Hzg1H8rWleJyBK4ePXT+IrZZzOeGB5yxQni/C1NmQW9wyHR
         M2Rg==
X-Gm-Message-State: APuU4Z/Wh2n8i8TFjmHT5waVSAjl8ZqfRPMKvdBxpqUEvpYRZVm58hWc
	9usHOQCZbWIYWGhtwhzAHsmo/08zNsKbvQu/gM5PqOuiG/DpesMlcF/w/SEoJJXj/YArFC1Xqnb
	FVZe0qdE=
X-Gm-Gg: AZFdTZe2yPkAL4CiWm68IUXjrz3pDudu2cyn/KJxcFVdIGefkeF0WTHOhin7uBio1Hu
	bLFrS1DW1Ohhwafvj12K2QjjlSp9QMsnp3cFe8xTHjnif39yKML+jJaNbHSlgm3FNWnybChlSz0
	UGKamAMM/qcSZ+4cBvep2DEu8uH/d3tKgwXk+MZVOId5Hba5pnYOa24BEaL/1Sf0JcFMEtF0oTq
	oeczltJJXLH1fPb/dETVRwJ+wGkeSB/qIbB6ba78rJgFqRmvZJQBdrO7EoE+W/S/h0o7a6R/h9u
	0UVOB5Kp3eJ3XZxOYR4QFFk4KLfuNGvM9t9M4hVdJex9uubzLQEpcvc3j0GixcvGnJBrTxjGOm8
	W5js2X6w4J39km9z/GzYwZ+kOrqys6HnKrHn8Ug8qywrsCfhukmJxOJrHjSQHHGD8HDurvxG/tP
	Vl7czeTBRLwIm12NfT3jqAkENvNuXmCuwMPHtcrRSKjmsVo+bVJw/kQUrmPxa53We30wp89BDnd
	hMvp/VqKUy5oQP2nFZIeyKcfgy2uXt23Nkov/eQe/wfdqhXzN67P46nM6DF9dZl27ovJiMQcqO2
	wqa1BTSGMR55EepFzwaT9ib0Ll6ofgXepB2kjI0RcQx89Yo9KmE3SeF9tuOXj8XhWAmbQUPV69m
	GqEGRmH+AAeZtgdvUp43KIRtQ253oig==
X-Received: by 2002:a05:6000:4a03:b0:4ae:f6b2:9fa4 with SMTP id ffacd0b85a97d-4aef6b2a3b1mr51460811f8f.47.1796021020949;
        Sun, 29 Nov 2026 22:43:40 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.40
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:40 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 14/27] suricata: drop oe_cargo_build usage
Date: Mon, 30 Nov 2026 08:42:59 +0200
Message-ID: <cbe190f4ee379d4b4622d791209051a3f83b65bb.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5612
Content-Type: text/plain; charset="utf-8"

Accommodate removal of oe_cargo_build function in oe-core commit
a64ac03a61 by renaming our local override to cargo_do_compile to get
the same effect.  This allows building with the wrynose/rust mixin
layer.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-ids/suricata/suricata_8.0.8.bb | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/recipes-ids/suricata/suricata_8.0.8.bb b/recipes-ids/suricata/suricata_8.0.8.bb
index 0206e14..749cf2b 100644
--- a/recipes-ids/suricata/suricata_8.0.8.bb
+++ b/recipes-ids/suricata/suricata_8.0.8.bb
@@ -86,12 +86,17 @@ CFLAGS += "-Wno-error=incompatible-pointer-types \
 # breaks building this recipe. Providing a copy of the original function
 # Armin 2025/04/01
 #
-oe_cargo_build () {
+# 08/2026 note - oe_cargo_build function inlined into cargo_do_compile
+# upstream in openembedded-core commit a64ac03a61, handle by renaming
+# our forked function to cargo_do_compile to override it directly.
+# This still works since before a64ac03a61 cargo_do_compile did nothing
+# but call oe_cargo_build.
+cargo_do_compile () {
     export RUSTFLAGS="${RUSTFLAGS}"
     bbnote "Using rust targets from ${RUST_TARGET_PATH}"
     bbnote "cargo = $(which ${CARGO})"
-    bbnote "${CARGO} build ${CARGO_BUILD_FLAGS}$@"
-    "${CARGO}" build ${CARGO_BUILD_FLAGS}"$@"
+    bbnote "${CARGO} build ${CARGO_BUILD_FLAGS} $@"
+    "${CARGO}" build ${CARGO_BUILD_FLAGS} "$@"
 }
 
 do_compile () {
-- 
2.47.3

