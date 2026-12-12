Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36858.1797088686308716119
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 12 Dec 2026 07:18:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jN+Lgx7b;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: felixpirlog@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so17966945e9.2
        for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 07:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088685; x=1797693485; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pA+a0/4M4hw2EaNJ8Q9kAlSNCxlB+5l64fokzgSPCJY=;
        b=jN+Lgx7biKmG8wFNLTdWzkk4BO5Zi5EAjXy1Ca5OL+xE+1eiMR7ehGWUYEloIioaQg
         2RbgZkxiK+oVAGgUPaMPvAJlBn9N+89xRAGFt+WFQepe69dsLY6Ppon8B7esQa/Sfy3M
         msSonnROD0/HrI7lLyCgSdGC4yxJRnB/Ld86PU2ndz5UTbp8x+zGN1lBJLrlFzMMfXXL
         seQf6C2wkAujUm3ZZ+axZj1SF9X0LZA7gKpZzih1iB8op7XnXBYnhBS7kDJ+gM6tCbJr
         Q+Nw3fLLb6KZeIpaHTM1jNta3Yef1fbjgNjIawC2hZjBWaHrusmoarhcMv43Wgk+s+Th
         RmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088685; x=1797693485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA+a0/4M4hw2EaNJ8Q9kAlSNCxlB+5l64fokzgSPCJY=;
        b=hC7fAAnZrvjSW8vMw8uO03V9YkORooWnFbM+Nr4X3GEvYqJjbWI5qtvCf28YnVj7S7
         RoIde+3QE6tzt6+HS3heUMJn40o+mzua6zGcpE3btKba5i/Kg28GPlbO3PhXyvJaLwkg
         40aGYXkwoJjJaobVm9uiLHC8BsfcWonFp6ytdGUTlO4kLp4hSCD+slwEuiyO435sGdtQ
         r0Xpd4/dlXeL/ES02CxVdfjI3L0UKzKH4ze8G/kQGPfHUCJ2vzIPy3RjHOw5MSmkdlGG
         /2F6oNOKgeCv/nVo/xcC3fIN9gIEoMfnPYdsaKCuYeZWg66OmUzO2Olm69tFvEvUAZ7S
         Ijlg==
X-Gm-Message-State: APuU4Z/Od8IgYqtDcv82qLz8Dz1laV8RyfdYcrd5+WS9KVIktpCHp+ED
	uoQOz4+P7SuBeukcKfEHziXT9DU574M8VGGd0y5wp8+uRQY7Z4651YXUz9t5wsb/
X-Gm-Gg: AZFdTZeNgSI6PCvMD8vojSnZygE7Psu0bw1iDYbSGnim/IRD0PbW2RGyYdPm/BlUffK
	RjNoTKVEGwOky/kO7SIY/4TSqLV4nVdAbewRjvvTm01RS1ld7jpubKNLvcu/oiPrM9zcqti0qPS
	MkLMa0s4fdTpSFtZE2yKfk5w1WJfBdSDHzD5ttoQtS/YvqVmid0tYVFCl0pcc8jOm5zRb9+UuET
	jYmXNQ5o72sarGyouf8ps9M/sN57qj9E8aquTQGs4bjfoENIoxkMDVKVKOM9Edno9Ssk7rlImZQ
	lvo1Oi2MBSmlFUB8FakNxNgZF74EOHVLLynI2fmHr7JINwRZcLYdZeRp4HdX2cEjnck0dvlxe1K
	m6rmMRYAS1lUTS6r4e3qIrz3wcT8Loy5Z6iUR2nz5mCu3svD7RV5XR2cPjFEHbzNeIUozfcoJaM
	r1VK6qWBjCRQgx3jCa4FUCs0qSjscZremKCMB2hkbk8cO1uL3WIFJOjpfzzM3+H2Oz0CnMIQ+rd
	YI9dNCuh/O3Q4yVTuPUXLSxfiaErv716BvlmmbXCv2cSn4QD+ZkE64TlbIdUNNMKmQd0eESu7hA
	oR8jh5hj/OkjMZY5FCjGmdjwZ4JGGKyb
X-Received: by 2002:a05:600c:6287:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc368be6cfmr27241485e9.30.1797088684632;
        Sat, 12 Dec 2026 07:18:04 -0800 (PST)
Return-Path: <felixpirlog@gmail.com>
Received: from tartarus.. ([109.166.132.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm128169345e9.4.2026.12.12.07.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:18:04 -0800 (PST)
From: Felix Pirlog <felixpirlog@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: vaduva.jan.alexandru@gmail.com,
	Adrian.Dudau@enea.com,
	Felix Pirlog <felixpirlog@gmail.com>
Subject: [meta-cgl][PATCH] cluster-glue: remove unused uclibc patch
Date: Sat, 12 Dec 2026 17:17:45 +0200
Message-ID: <20261212151745.12389-1-felixpirlog@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 15:18:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5747
Content-Type: text/plain; charset="utf-8"

uclibc is no longer supported in OE-Core and the override still uses the
old '_' syntax anyway. Remove the SRC_URI append and
kill-stack-protector.patch, which is also missing Upstream-Status.

Signed-off-by: Felix Pirlog <felixpirlog@gmail.com>
---
 .../cluster-glue/kill-stack-protector.patch          | 12 ------------
 .../recipes-cgl/cluster-glue/cluster-glue_1.0.12.bb  |  1 -
 2 files changed, 13 deletions(-)
 delete mode 100644 meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue/kill-stack-protector.patch

diff --git a/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue/kill-stack-protector.patch b/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue/kill-stack-protector.patch
deleted file mode 100644
index 25a21f4..0000000
--- a/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue/kill-stack-protector.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-Index: Reusable-Cluster-Components-glue-1.0.3/configure.ac
-===================================================================
---- Reusable-Cluster-Components-glue-1.0.3.orig/configure.ac	2010-04-23 12:35:52.000000000 +0400
-+++ Reusable-Cluster-Components-glue-1.0.3/configure.ac	2010-04-23 12:36:00.000000000 +0400
-@@ -1135,7 +1135,6 @@
- 
- 	# We had to eliminate -Wnested-externs because of libtool changes
-         EXTRA_FLAGS="-fgnu89-inline
--		-fstack-protector-all
- 		-Wall
- 		-Waggregate-return
- 		-Wbad-function-cast 
diff --git a/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue_1.0.12.bb b/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue_1.0.12.bb
index 6ca7556..7c3aed8 100644
--- a/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue_1.0.12.bb
+++ b/meta-cgl-common/recipes-cgl/cluster-glue/cluster-glue_1.0.12.bb
@@ -18,7 +18,6 @@ SRC_URI = " \
     file://volatiles \
     file://tmpfiles \
 "
-SRC_URI:append_libc-uclibc = " file://kill-stack-protector.patch"
 
 SRCREV = "fd5a3befacd23d056a72cacd2b8ad6bba498e56b"
 
-- 
2.43.0

