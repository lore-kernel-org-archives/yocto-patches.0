Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102121.1797347694589528285
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:14:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Tlt1KrQU;
 spf=pass (domain: gmail.com, ip: 209.85.221.46, mailfrom: martin.jansa@gmail.com)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so615420f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 07:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347693; x=1797952493; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSQURuDha3L2jRegSaSiQ0Q6uX86px5xpkFAvdBrjyg=;
        b=Tlt1KrQUUE469dpiceWoNEsOtESuITP6cT9IPSZpn/Gyvntp4rkuCpUkwPSUeZDCU3
         BYLhpbgwd1WGRTyRwjGUoaRc4pkppql3n2ONhGccti1sNRB9FVJ5bUa5d3VhJuSyfRDi
         SKqWvf9d8U/gcp80OsLQ6IGPJkTIrbm7eINF6aWTD/LGi+aQw6szYvkl5nnDLec9VaO8
         1M5ubWzZFXOorLkWmVlloY4q+Tpg5Zz2insVPSpntEhDQaBQ/2KMjMJHrOBqem/KSRiv
         S/0l+ubTVEgAjZ0rd0Qut3s2AFh39OBWjDMRsjSyf9MBHaF8gVWMIuSvDgZyuQyupHAO
         Gg7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347693; x=1797952493;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSQURuDha3L2jRegSaSiQ0Q6uX86px5xpkFAvdBrjyg=;
        b=P2BFyOyQtiB0Vefn2UWEjvd/ocYKI40DU7Rfj7aT4H+8vwDCRCnRhjh6GJSamGmaac
         DWakRzxv85JP1zmlzMRlqMAxgkhrvKeI4L127KAozhIJpHRX8WWJL2a451snPfcJHdW9
         DRDgUpI0nKWoSiS1DWltjCDN9Ygs3W0io8LAEka/PT1R2lDVxKINMxmZmcQwPaecy7vM
         7lc/oPdIQ+fp+oSPtdg2A60qCIoRpuOI/k/tRS7Qz3iTcsxsHUNvYmLLgBgQjS/2OUNS
         MPsOFBhl10kkhmWscHg96VbkjoPKketUBAdq5BakZ3cFYoXOvu3tUFGGZKoDJ4hhS4bK
         J9DA==
X-Gm-Message-State: AB4q+uHNgtr8TSQNLZS3LZLZsRr+2eVYmNxhUTTAhQ1Ua3zw/qFKNP3J
	x5IZ6W5C8BIeYRoVuO9ppMfJoV4zqPjps8ARGnHey94Wfxfc7IFOaVYayU9GMsNg
X-Gm-Gg: AZFdTZeeMXK5yAuOtNC30WjsnZw6u7L+4AQB3Qm53tPLCTDtAC/vj60b7tbMZ+3taMW
	aeHKt0G7Lm2cKGSxV5eIxHDAsYale3wAGy6OWTRf+Bramz2fZ7Pv6Vgc3NjdGLmrMOzKlPtZ05e
	HloP0hixeA/jytpviyjp0Jy17tYEB8v06MFDcehcc880fhXMHaUOx4grWGMKnstUdEYk17KNUu0
	74adSm3oei32gFheQpd9XTndtRiD+gAvc9Hlr0XhCQuu0Th5IBh4tVO0/x1/6zyxJJe4IAIEDAC
	jADIBLZodfia/Yi6gkCa0G+NarM+dGa1d6oVaNwROAYilQoOi2VS4Ay5SyjxumzANh7UdLNLi7W
	1wmMkNTGgxo3ijVtxaeTY6/K2DPj2t3g/JXIS11VpDzDN3WV3NdWLFTw3wSJbwVBVN7mXlqF4TZ
	esoWQv2RwY0cM1/4rtjc67le2axWJcBb4MMODPWVeaP+eLtrDNmWaVtTobDo6I5+uY59TZIO8kU
	tpkPjFpGKf5z9urB3e5e4swPRpDuaXZbddPQNzYKLkIASnd+nQV0tEgSplJHGxN7HI+AMqiEbiQ
	IV4kRQRexEVfImH5wC6AjD0D1F78XWplmm1Tllro/wDnjnMCUDlwJBbtapwUrYqvGG02+UmfGFI
	TeOpaclWOrOVmTi9mWVnLC5RYA95aqLA=
X-Received: by 2002:a05:6000:268a:b0:4a6:8012:19a with SMTP id ffacd0b85a97d-4e90bf9e8e7mr4466239f8f.22.1797347692898;
        Tue, 15 Dec 2026 07:14:52 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm5140517f8f.58.2026.12.15.07.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:52 -0800 (PST)
From: martin.jansa@gmail.com
To: yocto-patches@lists.yoctoproject.org
Cc: hongxu.jia@windriver.com,
	jiahongxujia@163.com,
	hongxujia83@gmail.com,
	Martin Jansa <martin.jansa@gmail.com>
Subject: [meta-tensorflow][PATCH v2] Use booleans for variables and varflags which need them
Date: Tue, 15 Dec 2026 16:08:26 +0100
Message-ID: <20261215150826.969503-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:15:00 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5759
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin.jansa@gmail.com>

CCACHE_DISABLE, INHIBIT_SYSROOT_STRIP variables
noexec, network varflags

Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
v2: squashed with the other patch for INHIBIT_SYSROOT_STRIP which
    was initially missed because it doesn't cause parsing failure
    but fails much later when building it. Also add few more missed
    network varflags which also didn't trigger fatal parsing error.

 classes/bazel-base.bbclass                           | 2 +-
 classes/bazel.bbclass                                | 2 +-
 recipes-devtools/bazel/bazel-native_7.7.0.bb         | 6 +++---
 recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb | 8 ++++----
 recipes-devtools/python/python3-keras_3.13.2.bb      | 2 +-
 recipes-devtools/python/python3-mldtypes_0.5.4.bb    | 2 +-
 recipes-framework/tensorflow/tensorflow.inc          | 2 +-
 7 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/classes/bazel-base.bbclass b/classes/bazel-base.bbclass
index dd24d3c..4637fdf 100644
--- a/classes/bazel-base.bbclass
+++ b/classes/bazel-base.bbclass
@@ -8,7 +8,7 @@ BAZEL_MEM ??= "HOST_RAM*.25"
 
 TS_DL_DIR ??= "${DL_DIR}"
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 export HOSTTOOLS_DIR
 
diff --git a/classes/bazel.bbclass b/classes/bazel.bbclass
index 9438a34..fcb3598 100644
--- a/classes/bazel.bbclass
+++ b/classes/bazel.bbclass
@@ -164,4 +164,4 @@ inherit unsupportarch
 
 export YOCTO_NATIVE_SYSROOT = "${BAZEL_OUTPUTBASE_DIR}/external/yocto_compiler/recipe-sysroot-native"
 
-do_compile[network] = "1"
+do_compile[network] = True
diff --git a/recipes-devtools/bazel/bazel-native_7.7.0.bb b/recipes-devtools/bazel/bazel-native_7.7.0.bb
index 77d9b43..5c72d0b 100644
--- a/recipes-devtools/bazel/bazel-native_7.7.0.bb
+++ b/recipes-devtools/bazel/bazel-native_7.7.0.bb
@@ -16,9 +16,9 @@ UPSTREAM_CHECK_REGEX = "releases/tag/v?(?P<pver>\d+(\.\d+)+)$"
 
 inherit python3native
 
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 DEPENDS = "coreutils-native \
            zip-native \
@@ -40,7 +40,7 @@ EXTRA_BAZEL_ARGS = " \
     ${@oe.utils.conditional("BAZEL_MEM", "", "", "--local_resources=memory=${BAZEL_MEM}", d )} \
 "
 
-do_compile[network] = "1"
+do_compile[network] = True
 do_compile () {
     BAZEL_DEV_VERSION_OVERRIDE="7.7.0" \
     BAZEL_WRKDIR="${BAZEL_DIR}" \
diff --git a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
index 5c2b6ba..d5603fb 100644
--- a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
+++ b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
@@ -10,9 +10,9 @@ SRC_URI = " \
 
 S = "${UNPACKDIR}/jdk-21.0.2"
 
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_patch[noexec] = True
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install () {
 	install -d ${D}${libdir}/jvm/openjdk-21-native
@@ -20,7 +20,7 @@ do_install () {
 }
 
 inherit native
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
 python __anonymous() {
     if d.getVar("BUILD_ARCH") != "x86_64":
diff --git a/recipes-devtools/python/python3-keras_3.13.2.bb b/recipes-devtools/python/python3-keras_3.13.2.bb
index 6bc8adb..b88a5fc 100644
--- a/recipes-devtools/python/python3-keras_3.13.2.bb
+++ b/recipes-devtools/python/python3-keras_3.13.2.bb
@@ -33,6 +33,6 @@ RDEPENDS:${PN} = " \
     python3-numpy \
 "
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 BBCLASSEXTEND = "native"
diff --git a/recipes-devtools/python/python3-mldtypes_0.5.4.bb b/recipes-devtools/python/python3-mldtypes_0.5.4.bb
index b7dcd2a..acabf69 100644
--- a/recipes-devtools/python/python3-mldtypes_0.5.4.bb
+++ b/recipes-devtools/python/python3-mldtypes_0.5.4.bb
@@ -26,6 +26,6 @@ RDEPENDS:${PN} = " \
     python3-numpy \
 "
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 BBCLASSEXTEND = "native"
diff --git a/recipes-framework/tensorflow/tensorflow.inc b/recipes-framework/tensorflow/tensorflow.inc
index 69bfefc..c73d5fa 100644
--- a/recipes-framework/tensorflow/tensorflow.inc
+++ b/recipes-framework/tensorflow/tensorflow.inc
@@ -64,7 +64,7 @@ export TS_DL_DIR
 
 export PIP_CACHE_DIR = "${S}/.cache"
 
-do_compile[network] = "1"
+do_compile[network] = True
 
 REMOVE_NVIDIA_FILE ?= "1"
 remove_nvidia_files() {
