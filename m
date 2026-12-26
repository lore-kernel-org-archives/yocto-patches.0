Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38571.1798269157513373594
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 25 Dec 2026 23:12:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PO8NSLg1;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so4234380c88.0
        for <yocto-patches@lists.yoctoproject.org>; Fri, 25 Dec 2026 23:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269157; x=1798873957; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xOepZ72LTdqb2QGOWrK2kXHS8m4omut5MOr8Zq3Mbc=;
        b=PO8NSLg1XZ1Dt8nCwkunpB3EqbMlKWDkAsgoSgu8mPwgGeWprcmAybwgq06DXt3mFF
         1TX+k6d+OYdj6VJTYD61GHDkbvyBJtKbFYCZzduwtchaCuYnxoT2N8NsND3/r7GPM4cU
         mpHFrHS+6I4HkAExntW2At+2zcAGD6mSpRktRDSHqCHhLX8qjAW88J8msgEQT6Eo6yb4
         iz2OdI49NFrToTmv9oNIeStwAf1lMJh6ELSXQJ9uCsYXqfKYevlrFCqx0WluPYf0ZaA9
         ZMKlFv57iEwVHWaTkBBMr7OJULBw1ItL70w/2pGQpWu575GZjphPu3eJJwAazD7fnjHL
         ecIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269157; x=1798873957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xOepZ72LTdqb2QGOWrK2kXHS8m4omut5MOr8Zq3Mbc=;
        b=i/vwT0iJ5QvKfUxhfDd5ulv05d+n98DRirHItDbmWy4eWtiklE1+BC5jBFvV+qaJ0T
         d3S5I0394NQGwt47/AxSMyEfT6wd9DSS5dbVUyw9V6Y9VW30wOXh/N4pHmcPSlpYInfd
         ZvA2FZHlbHvAISuCwk5MFHwRpXH4Y7PAmu9RmhiX5EjAlP+S3sU5Rijeuc9K+e+MCZr2
         qXTFI1QiWD9CZxIcZE36Lpp2upwvkayXv0PVeSmOwJJqJ2Pe2/lk0Uixr6qs4ZQ/gcpt
         CZAdGUkXQWJf098w75e5m5Y+vtog1Jrzb/D1liLZdzCf5kwsRlf4P8ieYXC/xXBdNP1X
         YhOg==
X-Gm-Message-State: AB4q+uF+tKkof0urkEnZ4k9a5rWOEIleONY4pCbTFQIHZaQcBVMrXU9m
	tZvIN9v7s57wm1YeCfS3R5exnRZjyS3P3U/PyY0xMn5/iWOY2OZuaV5M/ZUzS+bKQqU=
X-Gm-Gg: AZFdTZe6oBDUBtpfWdLKXVegkegjWp4fxaOFUPhFIUkLxfb2SVlym5HchVTfNJeeKv0
	zX86xvZsEbHU0KigjFqE0JQQVuG/Md3A9u+xuuCnNT8GVJEvTaDRTHit1pzjHQyDCh0BqoTwgmN
	zvJJ95/TwiHN3h2dluituhTGKP9CTcs4n2PhuBt53jWoaln+f1IS57OFLijfYRwmJKn6MYsj9RT
	e/PoKckbw3d/EIat3kLiZW1KGWlObNmfpqZNthXBjViL4FNmr+iuOendiDNdYDyd1ggcceIysBP
	RC/bIuRGzF89X/Tq34uGUO5gQKiZeTEMZVB4Q8Lrl8gU4lFHVCZs7TJaMmZjNYIp2q3ZhXaKuxS
	gqmGmFKXEva9zeaJFDyZIwpnBd9FAUlfy4yh/dsnVxSpUoc4bEoqLN9x99mSEIw3iAfGLqLvx//
	HevokRULAYMNBY5lAeuu5df99X8J/UWFbVXa3klKvypgFAUGPBciK+VqNpRZbOgecIerLFhq+HO
	JjIAvMbeha6DEUjWjdY5J1W4ChlWCfgxv1b4DabxjH34hc81yk6DhB1Si9KhcDIMWnLr4G36BK6
	1CordDn52XWQZCjyF4klh+NjdNNll/DNxM0hM265liZU6XGhic55iI2gTbO1NHJtl9hbLhtNFBJ
	sMGQvA1C6t8yyYbly+5M3MA7rKcQmT5KdWJUpVZZavTIHWTLD0UsAduQNvl2z9rXfVBtr0IkF0+
	68zVYhJd8Kvf27vARm+v0RUGptouEUpgBuzZBVLFvXiQ8PySaku2Iq/rJM5Qa2YePyjQQWgcMDa
	KeNfyggzRsKbpj77GH+LUwLAT6Wl6nr5aQvj0tiJLgcRnF1MGU+gi9D3+AyCBBhTL6d8Fuo8gOZ
	J0O8tFCcEeVEtF2h3RJ2qSEMWzA5jARq6fVihonPY6jHapY=
X-Received: by 2002:a05:7022:b151:20b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1c9b5de405fmr13601436c88.8.1798269156644;
        Fri, 25 Dec 2026 23:12:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm64620470c88.6.2026.12.25.23.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:12:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-security][PATCH] Use booleans for variables and task flags read with getBool()
Date: Fri, 25 Dec 2026 23:12:26 -0800
Message-ID: <20261226071226.635255-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 07:12:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5807
Content-Type: text/plain; charset="utf-8"

BitBake and OE-Core now read these variables and task flags with getBool()
and getBoolFlag(), which accept only True or False, so "1" and "0" fail to
parse with a BoolValueError.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 kas/kas-security-dm.yml                                       | 2 +-
 meta-integrity/classes/kernel-modsign.bbclass                 | 2 +-
 meta-security/recipes-compliance/lynis/lynis_3.1.7.bb         | 4 ++--
 .../recipes-core/images/dm-verity-image-initramfs.bb          | 2 +-
 meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb           | 4 ++--
 .../recipes-scanners/buck-security/buck-security_0.7.bb       | 4 ++--
 meta-security/recipes-scanners/clamav/clamav_1.5.4.bb         | 2 +-
 meta-tpm/recipes-tpm1/pcr-extend/pcr-extend_git.bb            | 2 +-
 8 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/kas/kas-security-dm.yml b/kas/kas-security-dm.yml
index fe74d25..b31752e 100644
--- a/kas/kas-security-dm.yml
+++ b/kas/kas-security-dm.yml
@@ -9,6 +9,6 @@ local_conf_header:
         DM_VERITY_IMAGE = "core-image-minimal"
         DM_VERITY_IMAGE_TYPE = "ext4"
         IMAGE_CLASSES += "dm-verity-img"
-        INITRAMFS_IMAGE_BUNDLE = "1"
+        INITRAMFS_IMAGE_BUNDLE = True
         INITRAMFS_IMAGE = "dm-verity-image-initramfs"

diff --git a/meta-integrity/classes/kernel-modsign.bbclass b/meta-integrity/classes/kernel-modsign.bbclass
index f542ec1..8153052 100644
--- a/meta-integrity/classes/kernel-modsign.bbclass
+++ b/meta-integrity/classes/kernel-modsign.bbclass
@@ -15,7 +15,7 @@ MODSIGN_X509 ?= "${MODSIGN_KEY_DIR}/x509_modsign.crt"
 # If this class is enabled, disable stripping signatures from modules
 # as well disable the debug symbols split
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True

 kernel_do_configure:prepend() {
     if [ -f "${MODSIGN_PRIVKEY}" -a -f "${MODSIGN_X509}" ]; then
diff --git a/meta-security/recipes-compliance/lynis/lynis_3.1.7.bb b/meta-security/recipes-compliance/lynis/lynis_3.1.7.bb
index be37f15..b65d47e 100644
--- a/meta-security/recipes-compliance/lynis/lynis_3.1.7.bb
+++ b/meta-security/recipes-compliance/lynis/lynis_3.1.7.bb
@@ -14,8 +14,8 @@ SRCREV = "2e99f92265760b73fd6b139868eb8d4116624030"

 inherit autotools-brokensep

-do_compile[noexec] = "1"
-do_configure[noexec] = "1"
+do_compile[noexec] = True
+do_configure[noexec] = True

 do_install () {
 	install -d ${D}/${bindir}
diff --git a/meta-security/recipes-core/images/dm-verity-image-initramfs.bb b/meta-security/recipes-core/images/dm-verity-image-initramfs.bb
index 294c234..583a5a2 100644
--- a/meta-security/recipes-core/images/dm-verity-image-initramfs.bb
+++ b/meta-security/recipes-core/images/dm-verity-image-initramfs.bb
@@ -31,7 +31,7 @@ python __anonymous() {
 }

 # Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE
-do_image[nostamp] = "1"
+do_image[nostamp] = True

 IMAGE_FSTYPES = "${INITRAMFS_FSTYPES}"

diff --git a/meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb b/meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb
index 2ec7174..869ea4f 100644
--- a/meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb
+++ b/meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/ossec/ossec-hids;branch=master;protocol=https \

 SRCREV = "bf797c759994015274f3bc31fe2bed278cce67ee"

-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True

 inherit autotools-brokensep  useradd

@@ -28,7 +28,7 @@ USERADD_PARAM:${PN} = "--system -g ${OSSEC_GID} --home-dir  \
                        ${OSSEC_DIR} --no-create-home  \
                        --shell /sbin/nologin ${BPN}"

-do_configure[noexec] = "1"
+do_configure[noexec] = True

 do_compile() {
   cd ${S}/src
diff --git a/meta-security/recipes-scanners/buck-security/buck-security_0.7.bb b/meta-security/recipes-scanners/buck-security/buck-security_0.7.bb
index 5d4de10..5c7f3af 100644
--- a/meta-security/recipes-scanners/buck-security/buck-security_0.7.bb
+++ b/meta-security/recipes-scanners/buck-security/buck-security_0.7.bb
@@ -12,8 +12,8 @@ SRC_URI[sha256sum] = "c533c6631ec3554dd8d39d2d1c3ed44badbbf50810ebb75469c74639fa

 S = "${UNPACKDIR}/${BPN}_${PV}"

-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True

 do_install() {
     install -d ${D}${bindir}/buck
diff --git a/meta-security/recipes-scanners/clamav/clamav_1.5.4.bb b/meta-security/recipes-scanners/clamav/clamav_1.5.4.bb
index 41ed704..186bf98 100644
--- a/meta-security/recipes-scanners/clamav/clamav_1.5.4.bb
+++ b/meta-security/recipes-scanners/clamav/clamav_1.5.4.bb
@@ -48,7 +48,7 @@ CARGO_LOCK_PATH = "${S}/Cargo.lock"
 require ${BPN}-crates.inc
 require ${BPN}-git-crates.inc

-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True

 CLAMAV_USER ?= "clamav"
 CLAMAV_GROUP ?= "clamav"
diff --git a/meta-tpm/recipes-tpm1/pcr-extend/pcr-extend_git.bb b/meta-tpm/recipes-tpm1/pcr-extend/pcr-extend_git.bb
index efd8181..507f1d0 100644
--- a/meta-tpm/recipes-tpm1/pcr-extend/pcr-extend_git.bb
+++ b/meta-tpm/recipes-tpm1/pcr-extend/pcr-extend_git.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://github.com/flihp/pcr-extend.git;branch=master;protocol=https \

 inherit autotools

-do_configure[noexec] = "1"
+do_configure[noexec] = True

 do_compile() {
     oe_runmake -C ${S}/src
