Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3428.1798536357058435205
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 29 Dec 2026 01:25:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TA5nVL3f;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1d46385cc95so3238012c88.0
        for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 01:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798536356; x=1799141156; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLs4fnJ9UEIZcZRLNvRWhluQW/L2WaxzNj0+8HCDNM4=;
        b=TA5nVL3f+GS6MwT8Ima2yWSgeX1GQJLgcF27Wuj6dy7S/V7GCOgIwaLZJ5NubR/DIF
         TpAN765XYx5InQqSN6+z7cLI+2d1vfOAoiuutwnmSwrsp8eFfkNwPYlMR9HtUqSzJsyq
         OvqxNkMNV5aLzLYxxzzh6r5AiSQq/Lfp2AicftDhEDLumHMmHYRr2w4P/V6wNVzUsDAI
         xIZohd/q5w0KoS839wd8wPId4Ct38dat/CLFh8BDROTWa8oh60u6bjxAAd0AUgH2nLHu
         vzR6icTvg/9LMYaijWuMc5yf9KCZqPiADI7EahG1zh4EftyGnCPblSaMzvAqW+qLJJOG
         cUdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536356; x=1799141156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qLs4fnJ9UEIZcZRLNvRWhluQW/L2WaxzNj0+8HCDNM4=;
        b=ODcggFvvt0UmkkLULjIztxI/yBcT7K/uguOo9ykMnuXADvHV2oHNQHMQYasxzebLb+
         abxfmTuhQSgb+AYZHHwq6I4XsXsSzv8IDyPGgzVn06wULGfoumynwanHP/0ndxBbrzSx
         CD75tvTrG/S7jIKhzs1QvY791RMKpPgI7si6QESd2lqepWwdl8dRTOWVa+/ty6nOOR/w
         AqHQ1hQgjw3sXaquV68X28PZQLdMRPOkfQ2PomPgOieQc8UJgNKjprfDGeglV3vNvOc7
         DjyiSjNEECAi4rFD1yhKFPX53OKzgiybdUVUjr698arDNty7zo5bUuY5cPaHNaS4fCWp
         0/Hg==
X-Gm-Message-State: AB4q+uHi7io6N4vrqpTtlYcVlkKqxcsUHsWqSNyVlYGk88Ig88f68IHu
	uzl3ol75nZo9EKfjPRquqak1mMmxHAE9WxVKKNYrzK9GOa3yQ6n7N2/XtEoAHLHHiJ0=
X-Gm-Gg: AZFdTZdL2/OhQ0jFPXBQXFDjGNHbju2QluqVzj+JtaiR+RWrUNsiKpCOYCbtUgJqLXG
	59Sc4PnN+D2jzY4mwtw3oQ/D+YeSdJtwaQopZ5g2eEENJsImlLyqpxyOyzAl5kfgM4+e1yLlb8u
	q9d4MDbt/SYtjIesl1L77QHC8Qim/49HeTnWBX4HLOpYn+1eXkuTTIIXO1nixXFfA97xe3wAF47
	Gj8Jpn6bz3VOTvzNUWcgLfuMuo46Khhwn8eJzPbSJ7RL/758CxHnfoMoCWP20W7Zb1roAA0nRy2
	Ka7MhM+QvMeihG46XoXvUZ8nIPeVrx9HJ0yhRM0O2frnkdOXH58kABpa6HiWuTk6GgfXllFngLb
	/q/9jweq1wv3oSHtAsxdRfmBZgOPdkRES0HxXfmT27am6hvjnBzCH8jALUo/b9x6/dUoT7mbCCi
	K/1Mb5Gcm2i7q41KV/FLNfUzg0AVt4FhKVZEo/H2ZtLe32AItXqrZYzIxBM0t5uyy1CRu0LgdZ4
	J4ZcKn0RuP/OrpvSxJbHmlv0ppekxb50ZtamK01qYGk0Rp0vGFey+TvG3Nh2ffurOjpCJTPGbcR
	DMgVAQriZE3Aiury8qn7/mnpIGryJF/qiVFHZpmKatQ/HWbCgNsU9JgGjSnsYUDpxf+uXMSHN54
	0mfXiRmd/1vEObH+fKHNm6LE2dO/7sM0HWJIccQZYx7tbsF6HMDCdSUvt0CbVorjWwCbfqJ08dn
	KkFrWa89AO/bKESXLHqLEV7xz6sdW0oXAacvz7iK/n7K1WzEfS5ZvPMTj2boJJJAW6r1NdH+J1F
	KHHkv8M94aEkhq25m1JiDHsQ4nx1n05IFxFmDTD2RSLm87ScJqrGbQHtjwBv0t+XP3+h9fspuq2
	BEVTxm0Ncp0hbcoXZlCgX2lUfLYnaxbWQOCmq8c=
X-Received: by 2002:a05:7023:e46:10b0:1c4:2ae0:8f0d with SMTP id a92af1059eb24-1c9b94df539mr22363690c88.26.1798536355975;
        Tue, 29 Dec 2026 01:25:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm86866090c88.3.2026.12.29.01.25.54
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:25:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][PATCH] openscap: Link libopenscap with popt
Date: Tue, 29 Dec 2026 01:25:53 -0800
Message-ID: <20261229092553.1772117-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 09:26:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5851
Content-Type: text/plain; charset="utf-8"

libopenscap uses popt in its rpmverifypackage probe but does not link
it, so building the oscap tool fails with lld:

  ld.lld: error: undefined reference: poptGetArgs
  >>> referenced by src/libopenscap.so.33.1.3 (disallowed by --no-allow-shlib-undefined)

Add popt to the rpm PACKAGECONFIG dependencies as well. It was only in
the sysroot because rpm depends on it.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../0003-Link-libopenscap-with-popt.patch     | 37 +++++++++++++++++++
 .../openscap/openscap_1.4.4.bb                |  3 +-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 meta-security/recipes-compliance/openscap/files/0003-Link-libopenscap-with-popt.patch

diff --git a/meta-security/recipes-compliance/openscap/files/0003-Link-libopenscap-with-popt.patch b/meta-security/recipes-compliance/openscap/files/0003-Link-libopenscap-with-popt.patch
new file mode 100644
index 0000000..32549a0
--- /dev/null
+++ b/meta-security/recipes-compliance/openscap/files/0003-Link-libopenscap-with-popt.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 29 Dec 2026 00:53:42 -0800
+Subject: [PATCH] Link libopenscap with popt
+
+The rpmverifypackage probe calls poptGetArgs() and uses the popt option
+tables, but libopenscap only links the RPM libraries. Linking the oscap
+tool against it then fails with lld:
+
+  ld.lld: error: undefined reference: poptGetArgs
+  >>> referenced by src/libopenscap.so.33.1.3 (disallowed by --no-allow-shlib-undefined)
+
+popt is already searched for by the top-level CMakeLists.txt, so link it
+when it is found.
+
+Upstream-Status: Pending
+
+AI-Generated: Claude Code, Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ src/CMakeLists.txt | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 5d59bf3f..7f337ce7 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -82,6 +82,9 @@ endif()
+ if(RPM_FOUND)
+ 	target_link_libraries(openscap ${RPM_LIBRARIES})
+ endif()
++if(POPT_FOUND)
++	target_link_libraries(openscap ${POPT_LIBRARIES})
++endif()
+ if(WIN32)
+ 	target_link_libraries(openscap wsock32 ws2_32 iphlpapi netapi32 wbemuuid)
+ endif()
diff --git a/meta-security/recipes-compliance/openscap/openscap_1.4.4.bb b/meta-security/recipes-compliance/openscap/openscap_1.4.4.bb
index 8f498df..f141f70 100644
--- a/meta-security/recipes-compliance/openscap/openscap_1.4.4.bb
+++ b/meta-security/recipes-compliance/openscap/openscap_1.4.4.bb
@@ -12,6 +12,7 @@ DEPENDS:class-native = "pkgconfig-native swig-native curl-native libxml2-native
 SRC_URI = "git://github.com/OpenSCAP/openscap.git;branch=main;protocol=https \
            file://0001-CMakeLists.txt-fix-installation-directory-for-system.patch \
            file://0002-Replace-removed-Python-2-C-API-macros-for-SWIG-4.5.0.patch \
+           file://0003-Link-libopenscap-with-popt.patch \
 "
 
 SRCREV = "4ac56ce0e6dfdea7215b5ad202b3db20855d2507"
@@ -23,7 +24,7 @@ inherit cmake pkgconfig python3native python3targetconfig perlnative systemd
 PACKAGECONFIG ?= "python3 rpm perl gcrypt ${@bb.utils.contains('DISTRO_FEATURES', 'selinux', 'selinux', '', d)}"
 PACKAGECONFIG[python3] = "-DENABLE_PYTHON3=ON, ,python3, python3"
 PACKAGECONFIG[perl] = "-DENABLE_PERL=ON, ,perl, perl"
-PACKAGECONFIG[rpm] = "-DENABLE_OSCAP_UTIL_AS_RPM=ON, ,rpm, rpm"
+PACKAGECONFIG[rpm] = "-DENABLE_OSCAP_UTIL_AS_RPM=ON, ,rpm popt, rpm"
 PACKAGECONFIG[gcrypt] = "-DWITH_CRYPTO=gcrypt, ,libgcrypt"
 PACKAGECONFIG[nss3] = "-DWITH_CRYPTO=nss3, ,nss"
 PACKAGECONFIG[selinux] = ", ,libselinux"
