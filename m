Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27382.1796021016077921923
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PhjCsvYu;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9135973f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021014; x=1796625814; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LZYq2G6jk+mLS6U1CmhS6Bx0pR8d8cYKJmzFGzz6A+M=;
        b=PhjCsvYuXm4jNqXwWfBe4ZjViEwWvcIlRoPGm3UvBp31RSbk/053FyLyByhsUXn1zU
         EQ3umsNyaif7GL2G9u2BCkRdj3iO7WZWi0DabUDKggOutWxWPD65mCzWgX3xhGSQQVYy
         QooEP/vqKR7nRUpK5y3Nyz+71UOtk+6UVG150=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021014; x=1796625814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LZYq2G6jk+mLS6U1CmhS6Bx0pR8d8cYKJmzFGzz6A+M=;
        b=wPZBW87p/P4hLWRZx71yDOkxfdG1LBrPn64f/1Fw/JXzgXlDLX+UwtEGAPuKgPo06p
         QyO02ha0RBfUwVIaIREDtrjiS69x0XX5HrN6EFXeoiDcUYdTYJGBMDsIfL9qfhzF90us
         1N2GrM3iUzXY/+RCeL4OxysbVoNdRqm/Pp8rvXCy1ntGJ1MGYErGl2YorO7XehmRjGlV
         +C6+Yd3yQ9tITr4QYYZOZ9660j9ptMjcNwUsle5pYxQTDaqZ6KiPu2tlKhI7Lza4SC9e
         e3qLyu/3W6bWtUak7cy993XegzSmCKSYSd4U1LPMXSaR3rJUUtXe91o9ylHK3c+UDMNL
         n+ow==
X-Gm-Message-State: APuU4Z9mkFiEhqP7UZqExqK7ZgY/nzL1bHz0I8876t07KttZR2BMUH7R
	fOKZVup/JloWegKKg5v1D8B/bRWdmGNhAR4MSjF7uBj+X5KCeWRWUVeUkpXzW0FO/p3V8XQYygq
	DOHP2sPc=
X-Gm-Gg: AZFdTZfF6LqDF8DZThWQuSyvCJd7UL9KS0WURo+Wz86vBEAMRzqVrvTxq8Nqp3dLVCP
	b1dd+NvqBL+hsdoIpZ+5uIhLR1MwIDUBugtNP47iK3/vom8guX6SCejPPLv6LbsK3HqYzpyTN90
	MtXvbpyO6Q4Vf3BVpdAPH3rXN23L2xuBRMM5X+cNrWh4VU/4P8X3z30xrUbh4gZcXQ8bzBVVIKw
	TPSDWh7iwBQkY3OinAkVy8E9ZxuWSqp6jOt02MMT7ujVuKv9J6cxohHk6YvxqIieop3gkNfZ7hE
	imvlOUAGQAWEYicewT8OBlPV73A0CV/f0YtK8+goCpFw6RFKpe2gGGYMmoYYyGt1B0tTnnp+gk0
	gqT54bzr7BKrCk1EQAyWvrqLSXdZ6UGBBNmBmghTeFJQcXUiovS/tE4moZNp8EjpG2CpO09y8tT
	7JWMczNpw4Y3pkO5EeplnetW3nISJ+na4FDHAxgu+5n5MTHOgHH2wW9IWvCFYEpesQ/LIbyAtew
	BXYZDcO30P7TGy5cQVjZrHBwoYGAeaFF88CvpRTxAiFz+en9rrC6ORp+kurZ0Psu7fl02P+XPq/
	76UW4ImdXY0QtN1pRbxS1SY8uc6HzqDUCdhCA2xGf3sE+1TaDwtZMvOYFvs1sU9Pa7UCspM1iOj
	P1SV+YN1biwC69Q1ucPyhhdQmo6T0gA==
X-Received: by 2002:a05:6000:22c2:b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4ad5e918ff5mr72710591f8f.25.1796021014092;
        Sun, 29 Nov 2026 22:43:34 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.33
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:33 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 06/27] parsec-tool: Fix building with Rust 1.100
Date: Mon, 30 Nov 2026 08:42:51 +0200
Message-ID: <a214aed45334bc7dd567104d3c70fff5879150a9.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5606
Content-Type: text/plain; charset="utf-8"

Add a patch to bump the picky-asn1-x509 crate version to pick up a
fix for building with Rust 1.100.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 .../0001-Update-picky-asn1-x509-version.patch | 47 +++++++++++++++++++
 .../parsec-tool/parsec-tool-crates.inc        |  4 +-
 .../parsec-tool/parsec-tool_0.7.0.bb          |  1 +
 3 files changed, 50 insertions(+), 2 deletions(-)
 create mode 100644 meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch

diff --git a/meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch b/meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch
new file mode 100644
index 0000000..9ec5da1
--- /dev/null
+++ b/meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch
@@ -0,0 +1,47 @@
+From 95cd36a79846d55a74b8ab6f23c15aad52dcd115 Mon Sep 17 00:00:00 2001
+From: Scott Murray <scott.murray@konsulko.com>
+Date: Thu, 26 Nov 2026 23:28:16 +0200
+Subject: [PATCH] Update picky-asn1-x509 version
+
+Update picky-asn1-x509 from 0.12.0 to 0.12.1 to pick up its fix
+for Rust 1.100.
+
+Upstream-Status: Pending
+Signed-off-by: Scott Murray <scott.murray@konsulko.com>
+---
+ Cargo.lock | 4 ++--
+ Cargo.toml | 2 +-
+ 2 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index 89af22d..6a6185d 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -881,9 +881,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "picky-asn1-x509"
+-version = "0.12.0"
++version = "0.12.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2c5f20f71a68499ff32310f418a6fad8816eac1a2859ed3f0c5c741389dd6208"
++checksum = "afc9118855ef6387a31b86ceb6e7871cd0149309531df64efc41857b9915b3f5"
+ dependencies = [
+  "base64 0.21.4",
+  "oid",
+diff --git a/Cargo.toml b/Cargo.toml
+index 2237b3a..b6079d3 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -63,7 +63,7 @@ version = "0.8.0"
+ version = "0.4.1"
+ 
+ [dependencies.picky-asn1-x509]
+-version = "0.12.0"
++version = "0.12.1"
+ 
+ [dependencies.rcgen]
+ version = "0.9.2"
+-- 
+2.47.3
+
diff --git a/meta-parsec/recipes-parsec/parsec-tool/parsec-tool-crates.inc b/meta-parsec/recipes-parsec/parsec-tool/parsec-tool-crates.inc
index 6cfd123..b040cc3 100644
--- a/meta-parsec/recipes-parsec/parsec-tool/parsec-tool-crates.inc
+++ b/meta-parsec/recipes-parsec/parsec-tool/parsec-tool-crates.inc
@@ -92,7 +92,7 @@ SRC_URI += " \
     crate://crates.io/percent-encoding/2.3.0 \
     crate://crates.io/picky-asn1/0.8.0 \
     crate://crates.io/picky-asn1-der/0.4.1 \
-    crate://crates.io/picky-asn1-x509/0.12.0 \
+    crate://crates.io/picky-asn1-x509/0.12.1 \
     crate://crates.io/pin-project-lite/0.2.13 \
     crate://crates.io/pin-utils/0.1.0 \
     crate://crates.io/pkcs8/0.8.0 \
@@ -274,7 +274,7 @@ SRC_URI[pem-1.1.1.sha256sum] = "a8835c273a76a90455d7344889b0964598e3316e2a79ede8
 SRC_URI[percent-encoding-2.3.0.sha256sum] = "9b2a4787296e9989611394c33f193f676704af1686e70b8f8033ab5ba9a35a94"
 SRC_URI[picky-asn1-0.8.0.sha256sum] = "295eea0f33c16be21e2a98b908fdd4d73c04dd48c8480991b76dbcf0cb58b212"
 SRC_URI[picky-asn1-der-0.4.1.sha256sum] = "5df7873a9e36d42dadb393bea5e211fe83d793c172afad5fb4ec846ec582793f"
-SRC_URI[picky-asn1-x509-0.12.0.sha256sum] = "2c5f20f71a68499ff32310f418a6fad8816eac1a2859ed3f0c5c741389dd6208"
+SRC_URI[picky-asn1-x509-0.12.1.sha256sum] = "afc9118855ef6387a31b86ceb6e7871cd0149309531df64efc41857b9915b3f5"
 SRC_URI[pin-project-lite-0.2.13.sha256sum] = "8afb450f006bf6385ca15ef45d71d2288452bc3683ce2e2cacc0d18e4be60b58"
 SRC_URI[pin-utils-0.1.0.sha256sum] = "8b870d8c151b6f2fb93e84a13146138f05d02ed11c7e7c54f8826aaaf7c9f184"
 SRC_URI[pkcs8-0.8.0.sha256sum] = "7cabda3fb821068a9a4fab19a683eac3af12edf0f34b94a8be53c4972b8149d0"
diff --git a/meta-parsec/recipes-parsec/parsec-tool/parsec-tool_0.7.0.bb b/meta-parsec/recipes-parsec/parsec-tool/parsec-tool_0.7.0.bb
index af0d362..432b5c0 100644
--- a/meta-parsec/recipes-parsec/parsec-tool/parsec-tool_0.7.0.bb
+++ b/meta-parsec/recipes-parsec/parsec-tool/parsec-tool_0.7.0.bb
@@ -7,6 +7,7 @@ inherit cargo cargo-update-recipe-crates
 
 SRC_URI += "\
   crate://crates.io/parsec-tool/${PV} \
+  file://0001-Update-picky-asn1-x509-version.patch \
   file://0001-parsec-cli-tests.sh-adapt-to-new-serialNumber-output.patch \
 "
 SRC_URI[parsec-tool-0.7.0.sha256sum] = "76afb4416d04c5af9f81285dfff390b09c6926aabd6b4ee20dc07470a9698732"
-- 
2.47.3

