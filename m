Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27394.1796021029338416772
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=fAY7KJ38;
 spf=pass (domain: konsulko.com, ip: 209.85.221.54, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8460625f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021027; x=1796625827; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C7xeUvCE1ZjXOOS9u4bRR+pHl6HwRfCeoe8q3Pl6a7c=;
        b=fAY7KJ381aWwBuI4t666st0cLqBUvfZ/FhjZNTuAczGdnfFCfr9OdSOplF8Yb/nbb7
         QVn4Mk52Z0/69U5btmFayPQwPgEgv2JggH+UXiK5xZuM7iKO6eY3tXvAwjJ5hG2OK+BS
         XF+vGzT6b3cCL8zgvJSEEaNWoQCI9MMKxuznM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021027; x=1796625827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C7xeUvCE1ZjXOOS9u4bRR+pHl6HwRfCeoe8q3Pl6a7c=;
        b=r8RIuogvwpwJjO/3kdnl0+D5+UjWxtQrZJ7qnRDBmXIZot5ZuFLfcstzaWJ3BSTcLN
         9hun3ixu0JOwibZGayX/bqdrQrEOdu3vFYbtU3c2qJSuEcnl6JdOc71KAELeryMIZzLI
         YHMcvMGmrxospswgeayYE1mgIlFfZRjefm9NUCdiiDlts4wNYrJDG7R620z6dT6ZYBQ6
         lkG5369ZYabmPNCduMWVA/p/GqLHvF6nERAtPTil3v8EDBc6Q5LPLroIdfkvJ7Ex0bZB
         Q7N7+lWjqIwwPNQkNU44C6xpXoDqVrAIlw/exfW/08UcgNKH9BOvqpeEK7hmtYuO7Ums
         Dmgg==
X-Gm-Message-State: APuU4Z/q+e5QofUgLSSkixY+jZyRDaA/EFixUU9UBKfBhMxl+mimwFox
	+16Ufjd6v2K/mdsIevvVa5ASNX7K9F6cIuC7h666sBZtyMWGsHitUW1aDlanD8SO0TRVENwqolv
	nUhifLkA=
X-Gm-Gg: AZFdTZdezppaF5QbyK8g6jddpzUdyy0cu7EG9gyxnMcmv929QoD6CPqDDDTJuTrtxOs
	KmXIAOdFNj28So+4v4bUXeMcrXxdGfs+vEvNH12az/BMkXdnULKhSO9BGNJoDT+grtbN98TVK2T
	cDUXEOQ40UOCr7x2QfVVl2fGvPLLx/+oML41ugHFRpPQFXNV2pAhXNideI6u9wHnrCZF3tyxFu+
	OF13NOhA1f9mYguJlLbZDzfRgsyaXRpcXJbjMnd6qbGsAWUTPnrdlaXD4aNN3LibI/395plTx81
	179jLG9M+j5X/QK4r9GngjS8i43+YYk7wOLOfneH5aqPH73ZzBK8g+1wPfJMA+r5tI489eUr0GR
	uix+V1p3gdbzZAurwHx2GdIeEM4Bm2W5i/hKOWTrUAuTT0feSUGzTxnyLVWASA1cRwU9ZweIxYX
	rFBo/bd/+yQfYNU/u7ceumiVeD8Yo5CewS8nPzPKG4RJ7ymLkXCGyBzrY/CDwc/NRtl4+IKbHJe
	CQdMyayG+v7xLjxP5rq5aShaM4pVCbRFq1cfeNerVIgRVhGQg3VUVpGhKBltugJDGcS2WNqJOMl
	GWblNmh7mQprk0tXmtJgAe90ptRqdTrwBxHE4l0Pf/deNO9bRC0kPTIBoIuCaJ5b/6iGo4EBNtu
	JyvgCYiktv4NoPmieO3sGTj4lDyLSYQ==
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr60246652f8f.16.1796021027480;
        Sun, 29 Nov 2026 22:43:47 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.46
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:47 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 23/27] aide: update to latest stable.
Date: Mon, 30 Nov 2026 08:43:08 +0200
Message-ID: <e6b20fa1519f2a5d326ac8b0caddc0b7cb73ba07.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5623
Content-Type: text/plain; charset="utf-8"

From: Armin Kuster <akuster808@gmail.com>

address new configure error.
Enable pthread always
mhash is being dropped in the next release so switch to gcrypt for now.

Signed-off-by: Armin Kuster <akuster808@gmail.com>
---
 recipes-ids/aide/aide/m4_allow.patch          | 40 +++++++++++++++++++
 .../aide/{aide_0.17.4.bb => aide_0.18.8.bb}   | 12 +++---
 2 files changed, 47 insertions(+), 5 deletions(-)
 create mode 100644 recipes-ids/aide/aide/m4_allow.patch
 rename recipes-ids/aide/{aide_0.17.4.bb => aide_0.18.8.bb} (88%)

diff --git a/recipes-ids/aide/aide/m4_allow.patch b/recipes-ids/aide/aide/m4_allow.patch
new file mode 100644
index 0000000..6f0b97b
--- /dev/null
+++ b/recipes-ids/aide/aide/m4_allow.patch
@@ -0,0 +1,40 @@
+Fixes build issues
+
+Upstream-Status: Inappropriate [next version has many changes to configure.ac]
+Signed-off-by: Armin Kuster <akuster@mvista.com>
+
+Index: aide-0.18.8/configure.ac
+===================================================================
+--- aide-0.18.8.orig/configure.ac
++++ aide-0.18.8/configure.ac
+@@ -14,6 +14,7 @@ dnl The name of the configure h-file.
+ AC_CONFIG_HEADERS(include/config.h)
+ 
+ dnl Checks for programs.
++m4_pattern_allow([AC_MSG_ERROR])
+ AC_PROG_CC
+ if test "x$ac_cv_prog_cc_c99" = xno; then
+     AC_MSG_ERROR([AIDE needs a C99 compatible compiler])
+@@ -246,6 +247,7 @@ if test "$aide_static_choice" != "yes";
+ fi
+ 
+ dnl This macro is new in autoconf-2.13
++m4_pattern_allow([AC_DEFINE])
+ AC_SEARCH_LIBS(syslog, bsd socket inet, [AC_DEFINE(HAVE_SYSLOG,1,[syslog available?])])
+ AC_CHECK_FUNCS(vsyslog)
+ 
+@@ -320,14 +322,10 @@ fi
+ AC_CHECK_HEADERS(syslog.h inttypes.h fcntl.h ctype.h)
+ 
+ AIDE_PKG_CHECK_MANDATORY(pcre2, PCRE2, libpcre2-8)
+-
+ AC_MSG_CHECKING(for pthread for multithreading)
+ AC_ARG_WITH([pthread], AS_HELP_STRING([--with-pthread], [use pthread for multithreading (default: yes)]), [with_pthread=$withval], [with_pthread=yes])
+ AC_MSG_RESULT([$with_pthread])
+ compoptionstring="${compoptionstring}use pthread: $with_pthread\\n"
+-AS_IF([test x"$with_pthread" = xyes], [
+-    AX_PTHREAD([AC_DEFINE(WITH_PTHREAD,1,[use pthread])], [AC_MSG_ERROR([AIDE requires pthread])])
+-])
+ 
+ AIDE_PKG_CHECK(zlib, zlib compression, yes, ZLIB, zlib)
+ 
diff --git a/recipes-ids/aide/aide_0.17.4.bb b/recipes-ids/aide/aide_0.18.8.bb
similarity index 88%
rename from recipes-ids/aide/aide_0.17.4.bb
rename to recipes-ids/aide/aide_0.18.8.bb
index 52ddc43..a420955 100644
--- a/recipes-ids/aide/aide_0.17.4.bb
+++ b/recipes-ids/aide/aide_0.18.8.bb
@@ -3,18 +3,20 @@ HOMEPAGE = "https://aide.github.io"
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 LICENSE = "GPL-2.0-only"
 
-DEPENDS = "bison-native libpcre"
+DEPENDS = "bison-native libpcre2"
 
 SRC_URI = "https://github.com/aide/aide/releases/download/v${PV}/${BPN}-${PV}.tar.gz \
-           file://aide.conf"
+           file://aide.conf \
+           file://m4_allow.patch \
+           "
 
-SRC_URI[sha256sum] = "c81505246f3ffc2e76036d43a77212ae82895b5881d9b9e25c1361b1a9b7a846"
+SRC_URI[sha256sum] = "16662dc632d17e2c5630b801752f97912a8e22697c065ebde175f1cc37b83a60"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 
 inherit autotools pkgconfig aide-base
 
-PACKAGECONFIG ??=" mhash zlib e2fsattrs posix capabilities curl \
+PACKAGECONFIG ??=" gcrypt zlib e2fsattrs posix capabilities curl pthread \
                  ${@bb.utils.contains('DISTRO_FEATURES', 'selinux', 'selinux audit', '', d)} \
                  ${@bb.utils.contains('DISTRO_FEATURES', 'xattr', 'xattr', '', d)} \
                  "
@@ -28,7 +30,7 @@ PACKAGECONFIG[mhash] = "--with-mhash, --without-mhash, libmhash, libmhash"
 PACKAGECONFIG[e2fsattrs] = "--with-e2fsattrs, --without-e2fsattrs, e2fsprogs, e2fsprogs"
 PACKAGECONFIG[capabilities] = "--with-capabilities, --without-capabilities, libcap, libcap"
 PACKAGECONFIG[posix] = "--with-posix-acl, --without-posix-acl, acl, acl"
-
+PACKAGECONFIG[pthread] = "--with-pthread,"
 
 do_install[nostamp] = "1"
 
-- 
2.47.3

