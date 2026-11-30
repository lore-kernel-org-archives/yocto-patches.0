Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32743.1796047547279429574
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 06:05:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ybJ0Z+Sd;
 spf=pass (domain: gmail.com, ip: 209.85.208.181, mailfrom: mateuszmar2@gmail.com)
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so83988681fa.1
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047545; x=1796652345; darn=lists.yoctoproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/tOpF4tZWpM94Ni6RXJNOU2bjCJ8IzYDxbfIK0Uaqmc=;
        b=ybJ0Z+SdFL4ijixaDkPW2mvrQuUg4HeiBP8K1DMuCDzSiwKCk7t3L9j1t554vLpIDE
         cMagWfX7O69rgH1euFP34Uz166TXYUh26zs0GO7fG8qN1/OavUzcGsNT8u3ThGv7rBgZ
         ia9a4tp7GN+JTxFIgpmsGVho4EO8IpTh0j7NmkAtsBZqAWaKi8CzGqZkSFOIvJ9h+Zpa
         oirirSwLQWsB21ELHioG2YQu1hj6FWo92+pZuCsXSMWoRCsYDhctrFK7qQYH/3XrbqXK
         SQULV+IxCpSWRKpIyCqDQV3iSoi49beNzU/+Vv+b+9IfZ8bRGzauAwo/cBWS4GUAMgON
         InDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047545; x=1796652345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/tOpF4tZWpM94Ni6RXJNOU2bjCJ8IzYDxbfIK0Uaqmc=;
        b=vIpbyLKN6ChF19RbAwhvmUTUX38Wk6d9qqS8apS1PppjFvHbXGzvj3qgXVVRpvsUVD
         Gry38cRHwBKYT59bN2mZcxgcAoL4iNCe2ER8g6Qh9CEyhm7qaTb7SYyEydIgyW7UvFTf
         uOwPUgB99+/YVh9ZZTXjx0Q0t4J3uSECWtmVTKNXgYzUQWD5jNuRBOanPicr9I+Tw1lC
         xI9Nw6cNfIVWrXOyaMcMMhTt89A0Euwy2xctn1xAQWfcNWHum2BQcdXcl9T4+eoc25aw
         PjUBiMrk7Jf9eDMIKCW+MOs8qq+/6E4QMUDt3VOW+RPXwP95O622DvZcfYtLBq6FQ0LD
         7ULA==
X-Gm-Message-State: APuU4Z+3T8Ad6KFWoQ2hxTQW6iGhhkqhDGhCKJgIqS1R7X0Pj+lXzsVG
	fceuZLUTAXfZ4iClzmkAtuhC4+y0MygQYk8FOUMFDeG/LPGLg/N/7sSX
X-Gm-Gg: AZFdTZf7orTF6bjCMuX9hpGTawcprSa5YVsuPJTRfW+AWocTkdm83lKcnWvpRu4fE4i
	GrueC+yCQfj+XBsWIO17gyvyaLzpeOD3/CCWkCzd4aj8uOZHSa8dcK0cleLD8YKn2BMJZRyqgOh
	5a2Qm+4Y+7BuVAJNVkczFtlfIfbqjUdSrtZBgl+wLkH9nBxcIhhxlQmyNFIiKnIVjDcJEP3sie+
	P9dP7IFJnU1GpORYk7r3Q2rXOaVsMRVFqbNtDx34N5UjIgu6V9Nmy8raPqN7lF2wrIbCAnyWZtY
	GUCnhFVcIqzRHDxTPjG/al9s+7UfgAIaP44jEvziirb6Q8Ne4RjPIyq0wbEmFUHgNC+Lw6dqZDA
	yLlKpcCd5OTO7C2wmWHa26HOJFo+idtHdolQ5rnB/VuS/6UboqLvdMfJDLqYi/sF2bL9Uu5s46b
	kZe8TKgFBGIB4E6FONfX0XWRvbuf0vSXDeztYD2WsOkCa29Qs754XjO0KAu6x8+9WTkVE8rlCto
	7M1z4l39KU69Rpf5p2KliZHZTX/JgeJNJ4mH0hKd2SgMUIxA5zaj74eXxxEJ4DjPEw180We6Z8M
	57vixUh0NgPXjlWJk+UtlQSJY5OOyEutNBOiID6CP/8xP9JkaWNFWhWhWXfDKSqYJoR8WF6ZqA/
	tWxoDxUTWFBeddhMBJ+4EBuHyRMl8RkkBDNKcvZH1Gkgad4g97DDPeppyge7BnklOxJU=
X-Received: by 2002:a05:6512:234a:b0:5c0:3996:4cea with SMTP id 2adb3069b0e04-5c1bc806e6cmr8990644e87.21.1796047543342;
        Mon, 30 Nov 2026 06:05:43 -0800 (PST)
Return-Path: <mateuszmar2@gmail.com>
Received: from [127.0.1.1] (93-159-55-135.cgnat.inetia.pl. [93.159.55.135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1130172866b.50.2026.11.30.06.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:05:42 -0800 (PST)
From: mateuszmar2@gmail.com
Date: Mon, 30 Nov 2026 15:05:33 +0100
Subject: [PATCH meta-tensorflow] bazel-native: keep bootstrap state under
 BAZEL_DIR
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-bootstrap-state-bazel_dir-v1-1-41b971c904fe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBBFr1Jm7UASQxZeRUSSdqqRmpSZqYqld
 zfq8sF//60gxJkEDt0KTI8suZYGdtdBf43lQpiHxuCMC9buDaZaVZTjjKJRCVN803QeMqMJhoK
 z3ntH0PyZacyv3/cR7qQRlYpUHqf6hNN/IEu6Ua/fAmzbB1h09jeOAAAA
X-Change-ID: 20261130-bootstrap-state-bazel_dir-060e6214442e
To: yocto-patches@lists.yoctoproject.org
Cc: Mateusz Marciniec <mateusz.marciniec@nokia.com>, 
 Mateusz Marciniec <mateuszmar2@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047542; l=4140;
 i=mateuszmar2@gmail.com; s=20261130; h=from:subject:message-id;
 bh=dOqlyUEMdmX7ZDAzqaHKRm7BU1jslzLs4s1Ob9iUd7o=;
 b=qek648ywrMasNribCXkT8lRk6tYVHAGwyTGUpxWGk/1+JMcpOwMw2OMQI4sfUa+eoBV82kEx5
 cLCqCZK8u3nDHM5FgtlY+XPkRfbsub5qY60FJ6qGqXaF1w9sNFWGKtD
X-Developer-Key: i=mateuszmar2@gmail.com; a=ed25519;
 pk=QYCVT382Ab6lC4F3hm8JDIaBGSAsUL8Et9twnzvyRUc=
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 14:05:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5635

From: Mateusz Marciniec <mateusz.marciniec@nokia.com>

Bootstrap used TMPDIR="${TMPDIR}/bazel", so output_user_root and
bazel-{bin,out,testlogs} links lived outside the recipe workdir. Bazel
marks outputs read-only, which breaks manual removal. Additionally these
artifacts are not needed anywhere else, so there is no point in keeping
them in $TMPDIR.

Point bootstrap at $BAZEL_DIR, set $BAZEL_WRKDIR and $TMPDIR to
$BAZEL_DIR in do_compile. Move $BAZEL_DIR, clean_bazel(), and the
post-compile chmod from bazel.bbclass into bazel-base
so bazel-native gets the same cleanup as Bazel-based recipes.

Signed-off-by: Mateusz Marciniec <mateusz.marciniec@nokia.com>
---
Signed-off-by: Mateusz Marciniec <mateuszmar2@gmail.com>
---
 classes/bazel-base.bbclass                   | 26 ++++++++++++++++++++++++++
 classes/bazel.bbclass                        | 25 -------------------------
 recipes-devtools/bazel/bazel-native_7.7.0.bb |  3 ++-
 3 files changed, 28 insertions(+), 26 deletions(-)

diff --git a/classes/bazel-base.bbclass b/classes/bazel-base.bbclass
index 6a5c7a5..dd24d3c 100644
--- a/classes/bazel-base.bbclass
+++ b/classes/bazel-base.bbclass
@@ -11,3 +11,29 @@ TS_DL_DIR ??= "${DL_DIR}"
 CCACHE_DISABLE = "1"
 
 export HOSTTOOLS_DIR
+
+BAZEL_DIR ?= "${WORKDIR}/bazel"
+BAZEL_OUTPUTBASE_DIR ?= "${BAZEL_DIR}/output_base"
+BAZEL ?= "${BAZEL_DIR}/bazel"
+
+do_rm_work[prefuncs] += "clean_bazel"
+do_clean[prefuncs] += "clean_bazel"
+clean_bazel() {
+    #  Assure to run `rm -rf ${BAZEL_DIR}' could work
+    if [ -d ${BAZEL_DIR} ]; then
+        chmod -R +w ${BAZEL_DIR}
+    fi
+
+    if [ -d ${S} ]; then
+        cd ${S}
+        if [ -e ${BAZEL} ] && [ -e ${S}/bazelrc ]; then
+            ${BAZEL} clean
+        fi
+    fi
+    rm ${BAZEL_DIR} -rf
+}
+
+do_compile:append() {
+    #  Assure to run `rm -rf ${BAZEL_DIR}' could work
+    chmod -R +w ${BAZEL_DIR}
+}
diff --git a/classes/bazel.bbclass b/classes/bazel.bbclass
index 085eff1..ac38771 100644
--- a/classes/bazel.bbclass
+++ b/classes/bazel.bbclass
@@ -5,8 +5,6 @@ DEPENDS:append:class-target = " python3"
 
 inherit bazel-base
 
-BAZEL_DIR ?= "${WORKDIR}/bazel"
-BAZEL_OUTPUTBASE_DIR ?= "${BAZEL_DIR}/output_base"
 export USER = "unused-bazel-user"
 export BAZEL_STARTUP_OPTIONS = "--output_user_root=${BAZEL_DIR}/user_root \
                    --output_base=${BAZEL_OUTPUTBASE_DIR} \
@@ -14,8 +12,6 @@ export BAZEL_STARTUP_OPTIONS = "--output_user_root=${BAZEL_DIR}/user_root \
                    --batch  \
                   "
 
-BAZEL ?= "${BAZEL_DIR}/bazel"
-
 do_prepare_recipe_sysroot[postfuncs] += "do_install_bazel"
 do_install_bazel() {
     mkdir -p ${BAZEL_DIR}
@@ -152,25 +148,4 @@ inherit unsupportarch
 
 export YOCTO_NATIVE_SYSROOT = "${BAZEL_OUTPUTBASE_DIR}/external/yocto_compiler/recipe-sysroot-native"
 
-do_rm_work[prefuncs] += "clean_bazel"
-do_clean[prefuncs] += "clean_bazel"
-clean_bazel() {
-    #  Assure to run `rm -rf ${BAZEL_DIR}' could work
-    if [ -d ${BAZEL_DIR} ]; then
-        chmod -R +w ${BAZEL_DIR}
-    fi
-
-    if [ -d ${S} ]; then
-        cd ${S}
-        if [ -e ${BAZEL} ] && [ -e ${S}/bazelrc ]; then
-            ${BAZEL} clean
-        fi
-    fi
-    rm ${BAZEL_DIR} -rf
-}
-
-do_compile:append() {
-    #  Assure to run `rm -rf ${BAZEL_DIR}' could work
-    chmod -R +w ${BAZEL_DIR}
-}
 do_compile[network] = "1"
diff --git a/recipes-devtools/bazel/bazel-native_7.7.0.bb b/recipes-devtools/bazel/bazel-native_7.7.0.bb
index 3b81be5..28f2aca 100644
--- a/recipes-devtools/bazel/bazel-native_7.7.0.bb
+++ b/recipes-devtools/bazel/bazel-native_7.7.0.bb
@@ -42,7 +42,8 @@ EXTRA_BAZEL_ARGS = " \
 do_compile[network] = "1"
 do_compile () {
     BAZEL_DEV_VERSION_OVERRIDE="7.7.0" \
-    TMPDIR="${TMPDIR}/bazel" \
+    BAZEL_WRKDIR="${BAZEL_DIR}" \
+    TMPDIR="${BAZEL_DIR}" \
     VERBOSE=yes \
     EXTRA_BAZEL_ARGS="${EXTRA_BAZEL_ARGS}" \
     ./compile.sh

---
base-commit: 5a8e3e631d8147911de36ea264489a1950cef7b0
change-id: 20261130-bootstrap-state-bazel_dir-060e6214442e

Best regards,
--  
Mateusz Marciniec <mateuszmar2@gmail.com>

