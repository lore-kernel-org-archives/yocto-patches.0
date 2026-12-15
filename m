Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.97713.1797333486380900531
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 03:18:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Rir4qr/g;
 spf=pass (domain: gmail.com, ip: 209.85.221.49, mailfrom: martin.jansa@gmail.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so516233f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 03:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333485; x=1797938285; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BZOcpdT294suXG7a8HsX/1YXIZjzc74Hj+yaZ/kZ26Q=;
        b=Rir4qr/gIgYm1rS+zCB1nV84HTsVmQMNhaTDunDlg5nAKeSR9TYG3LGiSqsZbsI5oH
         cbP0Iat6mXkNll2kERSG0ZbGuB9pLOPBO3T44qoiKRBcwRiGGuPJG0/Xcjw5i0pTxWRi
         dENqZBcVYMBV1BXZOIZNqGqwnxuBmF49CwdJbSi1O1jkLHJob1aERsifzysx6faTzskF
         GoXSnuPEBbuK9RSdICKb1EJsTdECaTvmv8AqDS1F8seTF1yK+nSYWZ3VNI0Qw7Fj+hJT
         WEuiXpLmrE9mVFJnoD8YzDPCfJ7MwVebtf8rh2FL88s/IZvyIpw4vjNlxFJx0Ul8e5nR
         yh7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333485; x=1797938285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZOcpdT294suXG7a8HsX/1YXIZjzc74Hj+yaZ/kZ26Q=;
        b=aRwXfTkRR0GvqUXQhYPQOs8k0rlQeTzGJYc7WyatnfUrvIKitaHAEDt7BViWY659I0
         vI5pCaNco1BUE9e4yhM/htLxr+AYnEC956OCpw/ocY3BW7hqcveS56+880RjSaZMjUnP
         xNn6GLRE9ZmuVCyARL1qNxDbRZQ5gJ8c1joGhC08gdDF23I4GBaRx6IZrbgCbhoKKK8a
         jW8rLfCXmhC4A9TfJKmCYLcj3Rma+bH4z9M9q9DMoaG8FNsrIzQuANPVcKGmpJQjMl53
         2DzVnVG9ky2NIJXD4YAMK7hqUObltzPLJkwKrONG7evjjyzmWFSEiCkG7AWpTB84YmNn
         2dwQ==
X-Gm-Message-State: AB4q+uEgtBC+5C1vhna6hbWvKrd8sXJo6wWItPCv4L401jxRHmF3k5iR
	kkEKdRgXygV+ooYJ8Y0bg5oeo6dDbRm/SCqX1R78zsmd3Z/Jjq002SfDZrLbARty
X-Gm-Gg: AZFdTZda+Ey7ZgnNNxAS7MA2Tajo3CqfZV/0bwX5rqg58glwbZZgfdriHGmbZyzyy+b
	ZbDcRlC+roQVnhbMJsm/XQNcp6JsaemMdpc9EDIhlpAMdXDlLJL3StkAXgE3XqvwueSG5JjjJ+A
	Y0gI/ObMIj0hvRxmrpMKdAoGdU0LASO1utUTVk60PDbHqXDEwE5xo6Kl/wBvDDNPisdThuFvYuR
	bZIiu/5DUTKePV0cqcs5UZrW1H4IDSZED7RI/tNx/rTMEeYhe0EnqVgUiEzbtaH4C5+zuivUc75
	4333ZpnYtnB7iozR7sJ0B178O6+VoO91TdOXaCAuL61qCVJs8bPiIYibFiRysEqYAmRigxWRRw1
	uM4vP18S8I5Ks/ASVB/5YRFx4d6weRknb69aWuIOCKewKioYNmFVtTb7cG3sA4aABUQ0mKDE5eN
	NrZyORSDShVZ3O6Bp5PUf4I0URkDkaI4ozZiPZ0VRr4pCQoo3w6jD6h1YBNgSanzkomUIZfkWmy
	n1w9utPraFrwldalNEmVOD+w9Xl+cOh4gd2aJFWyRYOv8T17zeih1P8mU6oWVtUaPEgsB4UIOSA
	qOI8Z1M1mLcPQ2tJDi7ecpGZLhQhAeRRSrDVwZhBcaJ7fMp1SSD53wjolUDXXXLRmD2tIo79uf6
	DD7/Yj8IAm4zDik1PdCuWl+X0cTpOqIo=
X-Received: by 2002:a5d:5f09:0:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4e9243aa7eamr3316108f8f.14.1797333484609;
        Tue, 15 Dec 2026 03:18:04 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm2893565f8f.24.2026.12.15.03.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:18:04 -0800 (PST)
From: martin.jansa@gmail.com
To: yocto-patches@lists.yoctoproject.org
Cc: hongxu.jia@windriver.com,
	jiahongxujia@163.com,
	hongxujia83@gmail.com,
	Martin Jansa <martin.jansa@gmail.com>
Subject: [meta-tensorflow][PATCH] Use booleans for variables and varflags which need them
Date: Tue, 15 Dec 2026 12:18:01 +0100
Message-ID: <20261215111801.2979248-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 11:18:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5755
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin.jansa@gmail.com>

CCACHE_DISABLE variable
noexec, network varflags

Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
 classes/bazel-base.bbclass                           | 2 +-
 recipes-devtools/bazel/bazel-native_7.7.0.bb         | 4 ++--
 recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb | 6 +++---
 recipes-devtools/python/python3-keras_3.13.2.bb      | 2 +-
 recipes-devtools/python/python3-mldtypes_0.5.4.bb    | 2 +-
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/classes/bazel-base.bbclass b/classes/bazel-base.bbclass
index dd24d3c..4637fdf 100644
--- a/classes/bazel-base.bbclass
+++ b/classes/bazel-base.bbclass
@@ -8,7 +8,7 @@ BAZEL_MEM ??= "HOST_RAM*.25"
 
 TS_DL_DIR ??= "${DL_DIR}"
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 export HOSTTOOLS_DIR
 
diff --git a/recipes-devtools/bazel/bazel-native_7.7.0.bb b/recipes-devtools/bazel/bazel-native_7.7.0.bb
index 77d9b43..630a4c9 100644
--- a/recipes-devtools/bazel/bazel-native_7.7.0.bb
+++ b/recipes-devtools/bazel/bazel-native_7.7.0.bb
@@ -18,7 +18,7 @@ inherit python3native
 
 INHIBIT_SYSROOT_STRIP = "1"
 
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
index 5c2b6ba..46e27a2 100644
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
