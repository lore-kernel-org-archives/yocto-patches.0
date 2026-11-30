Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23233.1795999964790338755
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 16:52:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=MTobgHbi;
 spf=pass (domain: konsulko.com, ip: 209.85.219.53, mailfrom: scott.murray@konsulko.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213922de73so81296756d6.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 16:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795999964; x=1796604764; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WG7v3+Z5MqSzAcv4v0+T7AXYeIRRvvlJEH//7+zsA5o=;
        b=MTobgHbi8wZNrank5qndq61vi6QfWvWA922P7Xi6T2ljQGzt+3VpJqbkaCRNyQxdfM
         ICfC+FrPbKYGNPkiu0FFHqqQttEIMo/l5c1lc/wbdePg3cElsbiUAcTl39V8DXYsRBB3
         updylGHVEFRaTIdCANQcLu0ZMMfrrrPWf4wzU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999964; x=1796604764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WG7v3+Z5MqSzAcv4v0+T7AXYeIRRvvlJEH//7+zsA5o=;
        b=rs2kstUUtvufFjjrU7DysDzJaxwbODGg1WTpqUku8uqn5BCvla4+iQNRgljB11yAKS
         7WnfmXyhtpFdLNp5/+wBZByrSlbkQtI5n99+yi8QJUmRDRAE0KrFpqLLVhyJ5ip5XpPZ
         kxJEy6YSoq/gnQagPJtkesX4zVM/2jD/jIEWpbyJiDUuqdzgAJnvekK+pdr6NshS4K00
         DMDz+FDcUQnA9x6oh2zE9dZAVnufqq39AC+nBJhMqaytfCVeZ/FBVFBdL27J7XlYUyNU
         53m9yZocR+7/AzZIwZDlbrJG2RumfbUUTVw9mXkypHiv6rxbS5STikuNoT0zoH2Xk1n7
         CAwA==
X-Gm-Message-State: APuU4Z/z+QDGes2vNTNg5gzoC3bkVR8XPpfmwFkqHOBLnj8I0FLhNNNR
	KExBIgvE1+jw0pdoas5+4OqVF5fyFRqZGPP6E4JUUuwPqAHLI2SVDX+MwAgp4gkRnFn8K6PoTPP
	TwY7r
X-Gm-Gg: AZFdTZd3z4NtPZNjJH0crbKGgtx8+Y6sdhr6C/uIpieHoj47d32h2ivgCZvyjIQrHKZ
	H633zl3zizmdi3aanx3hradOx8lUsHfaGeVhz7mRaiXKwKS/zcsUxt+56VMVTyNJHDn8qt6uNqJ
	WsMa+jsK2wIHoauEkeRpa/sJ/zpww1AnK2IlHVDGsaSsjR/S2ZSVNPa/T3qoGt9TgfBfkkyltrE
	2OVlVoT4ODB0IMjKbzHcG7uPcfxjxK5wyJcCBC0tY2mmd0WEITROIzDmKM6lDIZED8kFLe9PDIa
	18Q3aeHvPL2/xWCLyOOS6HyFo7lsy1J5xxvsgS/Z+GDGoT60TY5f2kFsZFVu755n5sbligiXKmf
	ArPcAYFIaW+YaIXEmdyVgVaqQy9uzjR1y+nGzlaimDbd1Cl1oZIjXHejqTH9cfpH6WlfHWSBu6T
	mOswSqGlBtYHv/FETxjbP4v0P/9bRNXhC4ZoF1nwH702hSusNoxLX26LBnrao2zu5sf2UrzLc53
	9jIuzs1k7yY41X3zXTigDLtSJKpWr7N0L/0Ytrpo0NrNLssDiD9y4dIgqRKPboEE4F67RnVoC4v
	5D9MdhOKEsmEG7vJ81HasWdGv/4Au0KeVoJWwBV594DShYS+DUTlvTyR/wIpuOOv9DG9kaDRA16
	+cQe6lQu1bI2LiD47IqO7BLaG9JgbNMSh8GksXwQRx18Y642yt5Glpcjc2APOUfuYag==
X-Received: by 2002:a05:6214:2389:b0:921:57c6:57d4 with SMTP id 6a1803df08f44-92157c65bb2mr427138516d6.26.1795999963612;
        Sun, 29 Nov 2026 16:52:43 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921787fd72asm141946796d6.12.2026.11.29.16.52.43
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:52:43 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-lts-mixins][wrynose/rust][PATCH 02/10]  rust-target-config.bbclass: Set llvm-abiname for mips64 targets
Date: Sun, 29 Nov 2026 19:52:20 -0500
Message-ID: <c9f446574aeeeaa741cd74ce1c8b890e3936a89e.1795997683.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795997683.git.scott.murray@konsulko.com>
References: <cover.1795997683.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 00:52:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5589
Content-Type: text/plain; charset="utf-8"

From: Michal Sieron <michalwsieron@gmail.com>

Recent rustc requires 64-bit MIPS target specs to name the LLVM ABI and
fails the build of libstd otherwise:

  error: LLVM ABI must be specified for 64-bit MIPS targets

Set llvm-abiname to n64 for mips64 and mips64el, and to n32 for the
mips64-n32 variant, matching the ABIs the data layouts already describe.

AI-Generated: Uses Cursor

Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(adapted from oe-core commit 9518ce9aa2a6cbce678895ef9a95cd27939dae2a)
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 classes-recipe/rust-target-config.bbclass | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/classes-recipe/rust-target-config.bbclass b/classes-recipe/rust-target-config.bbclass
index 1faaaef..2faecd5 100644
--- a/classes-recipe/rust-target-config.bbclass
+++ b/classes-recipe/rust-target-config.bbclass
@@ -418,6 +418,10 @@ def rust_gen_target(d, thing, wd, arch):
         tspec['llvm-abiname'] = d.getVar('TUNE_RISCV_ABI')
     if "loongarch64" in tspec['llvm-target']:
         tspec['llvm-abiname'] = "lp64d"
+    if arch_abi == "mips64-n32":
+        tspec['llvm-abiname'] = "n32"
+    elif rust_arch in ("mips64", "mips64el"):
+        tspec['llvm-abiname'] = "n64"
     if "powerpc64le" in tspec['llvm-target']:
         tspec['llvm-abiname'] = "elfv2"
     elif "powerpc64" in tspec['llvm-target']:
-- 
2.56.1

