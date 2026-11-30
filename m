Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27178.1796021026465411986
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kJjWA4gN;
 spf=pass (domain: konsulko.com, ip: 209.85.221.44, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4579924f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021025; x=1796625825; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NR134f3RrmrQKNFekUlQo4+jnyycuP//SFyn+ZVM0H4=;
        b=kJjWA4gNYCNnIxYoSw2eJrN2tLvYj6j0tglbAbnFVy++gYCi3B1G2E6uzk9ptPy9QD
         qIUpfFJ++rAq7RFbZjMtgwTfMMD9OS0/5YyrVwMA8rI1Khej5Hc/tHtRMyhci8yHX7RJ
         DoRt5lSeyse19JEbOoO5l/ez1lsFyNT+axkug=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021025; x=1796625825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NR134f3RrmrQKNFekUlQo4+jnyycuP//SFyn+ZVM0H4=;
        b=xmT4WQc9esc0AD3fo47L5hz1UxBzRoXd+gNYEpoJ1QF1wvjTHXqlz5LFOV2zKePQ8b
         YF9CCqAH4uhYHgHJipOrc7I/aPxRoH6ezT1qocjGnE3ds34+kQdwNXh9Z5zH6xQyTZu8
         hkUO6C7H9mZc074Jm14zute+mOQ7muXDjnee5aezG+ErJaQ4QjS2Eiyn/JMNbSc4AvXj
         AuNvQQzD3hSrm+3nNpybaG2ydNXSTjQOl7jyLRFnFhVwdvE3FokaT/uli7RlVdpmJMSf
         oOyo5Od0mDm5f2U3gYhj5pitmoVbGeJziS7CU4vMrjMeHxllbqrosQmV4ducuPkh2F8v
         MCTA==
X-Gm-Message-State: APuU4Z8Xk6kFfKOk1fy/xrGSdaxZNbbMkXnFlfpx7N0Yu1qjyjddcQVB
	Tz5hxPckesHooc7vXvgSA2YbGq898kI+1qXAxdOajr7Rd0VywxgXhWfWLJDHBu0PHRrFM0T4klN
	KhDBPIuM=
X-Gm-Gg: AZFdTZfAgRCYDeP0VR2Ayv5/hPYHe5rsqKBpfIU8xTozWGrVlSHvRlE7lUzyE5C96Jw
	kUWISf49BDpQSkB4HtB6QK5MoEaNLud0ZxQ1zKf5LXLAdQ4yVER7y/nA+uEwdHK0i/RWt61+mit
	emaaCd4wmjsZLCZZFpuGI1KLAFR8qhaPRZfG31xF1RjUmbNbE3/AxqeqioiKuMKVRqKQP8f8qCx
	Azr4xjFtNS9AVq488CwM2onao6S76X1pcHzWpczf0YHew1YEv/wlQ4R6uQ2ul/GJMjCPdmJJDwM
	VghczYf7SXmRZ+qpR6ByEXDMTnGNb4r6s+T0wmHqOKWkNZIQV7gIKjaoAOta8GejjXulvzNbFWg
	9GYCPsGh313+H24vIGqzp1eHqtBaavzXYA83k7XbUDL3XKAjG/HgeQtpjVOrGvlOp0tzbXs7V0Y
	Nczc0ccHZwBlALk0SpKQy2PShJ6bSqBT7afU8F1rzSeIKFnEGBhnFjmH8pLOO6M4H2nvpULkIn5
	ZC6ZFH7a71FHaV+fdc+L9LcUVX+jE1I4xWQzojSuIO5BiNtDFAQDiOHKk9D4gdBHOMsr93xRaXw
	HvXlEFa+z61GYa9ye0ZN3m8f62XAAkFBFxM8aRbrFrcVhl7t8kzlRA3xBXpD2FfJ6Wwr7lKPCLo
	1CSg5B6v/TjDCF8WtbLAN67qUEuKWNQ==
X-Received: by 2002:a05:6000:2283:b0:4af:e519:cccc with SMTP id ffacd0b85a97d-4b546663d5bmr45345532f8f.12.1796021024614;
        Sun, 29 Nov 2026 22:43:44 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.43
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:44 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 19/27] openscap: fix PACKAGECONFIG[remediate_service]
Date: Mon, 30 Nov 2026 08:43:04 +0200
Message-ID: <5e4169459239b2fd7ffa79d79d8c572c936756b1.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5619
Content-Type: text/plain; charset="utf-8"

From: Yi Zhao <yi.zhao@eng.windriver.com>

* Fix typo: remdediate_service -> remediate_service
* No need to manually install oscap-remediate.service, as it is already
  installed when ENABLE_OSCAP_REMEDIATE_SERVICE=ON is set.
* Add a patch to fix installation directory for systemd service file.

Signed-off-by: Yi Zhao <yi.zhao@windriver.com>
Signed-off-by: Armin Kuster <akuster808@gmail.com>
---
 ...ix-installation-directory-for-system.patch | 29 +++++++++++++++++++
 .../openscap/openscap_1.3.10.bb               | 16 ++++------
 2 files changed, 34 insertions(+), 11 deletions(-)
 create mode 100644 recipes-compliance/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch

diff --git a/recipes-compliance/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch b/recipes-compliance/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch
new file mode 100644
index 0000000..87dd00b
--- /dev/null
+++ b/recipes-compliance/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch
@@ -0,0 +1,29 @@
+From 887bd1b60720f02e937c57568d7ef4d3df4b00e8 Mon Sep 17 00:00:00 2001
+From: Yi Zhao <yi.zhao@windriver.com>
+Date: Mon, 24 Jun 2024 11:27:30 +0800
+Subject: [PATCH] CMakeLists.txt: fix installation directory for systemd unit
+ file
+
+Upstream-Status: Inappropriate [oe specific]
+
+Signed-off-by: Yi Zhao <yi.zhao@windriver.com>
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index fdeda6eb4..77645ecd4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -637,7 +637,7 @@ if(NOT WIN32)
+ 			configure_file("oscap-remediate.service.in" "oscap-remediate.service" @ONLY)
+ 			install(FILES
+ 				${CMAKE_CURRENT_BINARY_DIR}/oscap-remediate.service
+-				DESTINATION ${CMAKE_INSTALL_PREFIX}/${SYSTEMD_UNITDIR}
++				DESTINATION ${SYSTEMD_UNITDIR}
+ 			)
+ 		endif()
+ 	endif()
+-- 
+2.25.1
+
diff --git a/recipes-compliance/openscap/openscap_1.3.10.bb b/recipes-compliance/openscap/openscap_1.3.10.bb
index d3e44a8..c439d71 100644
--- a/recipes-compliance/openscap/openscap_1.3.10.bb
+++ b/recipes-compliance/openscap/openscap_1.3.10.bb
@@ -11,7 +11,9 @@ DEPENDS:class-native = "pkgconfig-native swig-native curl-native libxml2-native
 
 #March 18th, 2024
 SRCREV = "6d008616978306ce5e68997dce554a1683064f8f"
-SRC_URI = "git://github.com/OpenSCAP/openscap.git;branch=maint-1.3;protocol=https "
+SRC_URI = "git://github.com/OpenSCAP/openscap.git;branch=maint-1.3;protocol=https \
+           file://0001-CMakeLists.txt-fix-installation-directory-for-system.patch \
+          "
 
 S = "${WORKDIR}/git"
 
@@ -24,7 +26,7 @@ PACKAGECONFIG[rpm] = "-DENABLE_OSCAP_UTIL_AS_RPM=ON, ,rpm, rpm"
 PACKAGECONFIG[gcrypt] = "-DWITH_CRYPTO=gcrypt, ,libgcrypt"
 PACKAGECONFIG[nss3] = "-DWITH_CRYPTO=nss3, ,nss"
 PACKAGECONFIG[selinux] = ", ,libselinux"
-PACKAGECONFIG[remdediate_service] = "-DENABLE_OSCAP_REMEDIATE_SERVICE=ON,-DENABLE_OSCAP_REMEDIATE_SERVICE=NO,"
+PACKAGECONFIG[remediate_service] = "-DENABLE_OSCAP_REMEDIATE_SERVICE=ON,-DENABLE_OSCAP_REMEDIATE_SERVICE=OFF,"
 
 EXTRA_OECMAKE += "-DENABLE_PROBES_LINUX=ON -DENABLE_PROBES_UNIX=ON \
                   -DENABLE_PROBES_SOLARIS=OFF -DENABLE_PROBES_INDEPENDENT=ON \
@@ -47,14 +49,6 @@ do_configure:append:class-native () {
     sed -i 's:OSCAP_DEFAULT_XSLT_PATH.*$:OSCAP_DEFAULT_XSLT_PATH "${STAGING_OSCAP_BUILDDIR}${datadir_native}/openscap/xsl":' ${B}/config.h
 }
 
-do_install:append () {
-    if ${@bb.utils.contains('DISTRO_FEATURES','systemd','true','false',d)}; then
-        if ${@bb.utils.contains('PACKAGECONFIG','remdediate_service','true','false',d)}; then
-            install -D -m 0644 ${B}/oscap-remediate.service ${D}${systemd_system_unitdir}/oscap-remediate.service
-        fi
-    fi
-}
-
 do_install:class-native[cleandirs] += " ${STAGING_OSCAP_BUILDDIR}"
 do_install:append:class-native () {
     oscapdir=${STAGING_OSCAP_BUILDDIR}/${datadir_native}
@@ -64,7 +58,7 @@ do_install:append:class-native () {
 
 
 SYSTEMD_PACKAGES = "${PN}"
-SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG','remdediate_service', 'oscap-remediate.service', '',d)}"
+SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG','remediate_service', 'oscap-remediate.service', '',d)}"
 SYSTEMD_AUTO_ENABLE = "disable"
 
 
-- 
2.47.3

