Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27181.1796021031469583468
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=eJ+eZP4s;
 spf=pass (domain: konsulko.com, ip: 209.85.221.45, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6206158f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021030; x=1796625830; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u5oPDRjSHUMc6uauUdn80BKSo20P1LcueFd9943Wqcw=;
        b=eJ+eZP4s2j1qswsTCv06Pj7PDuFwMetVglCJwL6tb8rj662DQyii97+fHDF5v1kGhJ
         +Qcn5cUUFMtAnYbQ3Av1ZLJPVkKPi21dX19/SDiX3xohLVnHlAqOGR5ezLv8URctDe1V
         BGvSu2GoetrPMhPmHEVBnSutZM5i2xx8vooME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021030; x=1796625830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u5oPDRjSHUMc6uauUdn80BKSo20P1LcueFd9943Wqcw=;
        b=rnjBl4PbNHeh55FBqMpzirsnEXjBwyZPxua9sJTh217C6eBhZe06vCIN6gHlvdDlok
         TgU9iNWreV1zaWDSZdY9gJQjUuwyX3+fMQioPqjm+WJpfIUpI8QKa5IjHd9aGXkTym6A
         LMBuxyRKaKnsk7c8x8cYTkRvZnDy9o5KwKdTH8Kf8BIaqzZgak3D7xxR9ZKs1GlsGetp
         8jjTwCeXtf0j4rMVrT/g+kZyqKHd7NtPVcGeTs6yFKzTHTNK56T6bhDDkjaBjh3mz3JD
         8+f++IUo17l8qWvrPPnWT8mydRqiBtTlJxLVdDR1QRnvvoi1zzP0deWyGPnZ7PFnRGnu
         B7Dw==
X-Gm-Message-State: APuU4Z8V90hQOJY5k/eTkUn+ST4Utz9SOxX8O+rQb3bl36uE8TGBCBHP
	YUBdhX5d/8dGoqnloHOolNOmQ5RNX9TkzOu0pH2zEa6BTvCdQ4cEOCsCrW++MBS2JDSEFKXLw51
	B9g194GE=
X-Gm-Gg: AZFdTZfBSmhCM+Orpw11oOpj0jo3gKE7qoVw+VxEoKisbnXPK+kCz28DsAfxqV79Wlx
	XH+bM5ioLzubKuhTG1NWaUw2I9P3Y7jliouF/itnprapC6ldX0hmNuZKH45HIp1+m3IZY7FJrcL
	EVod3upiJsI/sScZYd2R8SMxf3vA/91rJ5BWnCNzvigmynuk2kTIAEmFviu3h7Z+jLh2GC4l4U+
	+xfqOEQtu6Rvj+SBBjUk2SnnfE5ONHQcPk1IENvEU+lKkwQ5scZuotHkFeMBTHvChGr7wUM2t4D
	vLWK9diqxiNMJCnOcHoiXvIVmlEP8KBkgFaN5NyulWabGBpZrUCrkmlGKc2bK8gC8zHv1sosGLE
	SzyZSgRIih8Ie7PlgIDHn0cmDtDDU5Po7fv4jCuOpvd9Gh3RtV+lXo9dZH4UTKjmk4d/F4H7Yoa
	TNlAdgO7wW3gfeeLhXh3GmxV95Tg3USBTNyp7ioqRcVSGV3ZpsxsFtaouU/+RAWMT/e8DNxGrWq
	xgFinFlZLanaHB+IvUaG6ywAb2HjD5anEufDcVK7j5t/OcCXb8kwep7E1iNznXXn4n3P/vvSdFd
	T3ViyXO5uByi2KxVG57ysCAbBaodcItGFBrDw4w484243kNaIaJgaUA38sW9ZrU70QlVLpYIzRO
	xRvetjTUdpeGR2dtRNFX5ZMoc6qLb0g==
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id ffacd0b85a97d-4aa4e01e2e6mr77813318f8f.2.1796021029628;
        Sun, 29 Nov 2026 22:43:49 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.49
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:49 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 26/27] aide: Fix unstable install task hash
Date: Mon, 30 Nov 2026 08:43:11 +0200
Message-ID: <725d7f80dddaed2a987299df34d3577177ec7786.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:44:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5626
Content-Type: text/plain; charset="utf-8"

From: Esa Jaaskela <esa.jaaskela@suomi24.fi>

The installation task hash for the aide is marked as nostamp. This is
done because the native task installs files outside the sysroot, to the
Aide staging directory. Those files are not captured by
do_populate_sysroot, so they are missing whenever the task is skipped or
restored from sstate.

Install the required native contents to the sysroot, and then customise
and deploy the configuration file in the aide_init_db rootfs postprocess
function that utilizes the files. The configuration file needs to be
reset every time the function is run to avoid using stale
configurations.

Staging the native files through the sysroot makes the nostamp
unnecessary, so remove it along with the unstable task hash it caused.

Signed-off-by: Esa Jaaskela <esa.jaaskela@suomi24.fi>
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 classes/aide-db-init.bbclass    | 11 +++++++++--
 recipes-ids/aide/aide_0.19.3.bb | 13 ++++---------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/classes/aide-db-init.bbclass b/classes/aide-db-init.bbclass
index 800006f..3fe2c27 100644
--- a/classes/aide-db-init.bbclass
+++ b/classes/aide-db-init.bbclass
@@ -31,6 +31,13 @@
 inherit aide-base 
 
 aide_init_db() {
+    install -d ${STAGING_AIDE_DIR}/lib/logs
+    rm -f ${STAGING_AIDE_DIR}/aide.conf ${STAGING_AIDE_DIR}/lib/aide.db ${STAGING_AIDE_DIR}/lib/aide.db.gz ${STAGING_AIDE_DIR}/lib/logs/aide.log
+    install ${STAGING_DATADIR_NATIVE}/aide/aide.conf ${STAGING_AIDE_DIR}/
+
+    sed -i -s "s:\@\@define DBDIR.*:\@\@define DBDIR ${STAGING_AIDE_DIR}/lib:" ${STAGING_AIDE_DIR}/aide.conf
+    sed -i -e "s:\@\@define LOGDIR.*:\@\@define LOGDIR ${STAGING_AIDE_DIR}/lib/logs:" ${STAGING_AIDE_DIR}/aide.conf
+
     for dir in ${AIDE_INCLUDE_DIRS}; do
         echo "${IMAGE_ROOTFS}${dir} NORMAL" >> ${STAGING_AIDE_DIR}/aide.conf
     done
@@ -39,7 +46,7 @@ aide_init_db() {
     done
 
 
-    ${STAGING_AIDE_DIR}/bin/aide -c ${STAGING_AIDE_DIR}/aide.conf --init
+    ${STAGING_BINDIR_NATIVE}/aide -c ${STAGING_AIDE_DIR}/aide.conf --init
     gunzip ${STAGING_AIDE_DIR}/lib/aide.db.gz 
     # strip out native path
     sed -i -e 's:${IMAGE_ROOTFS}::' ${STAGING_AIDE_DIR}/lib/aide.db
@@ -47,6 +54,6 @@ aide_init_db() {
     cp -f ${STAGING_AIDE_DIR}/lib/aide.db.gz ${IMAGE_ROOTFS}${libdir}/aide
 }
 
-EXTRA_IMAGEDEPENDS:append = " aide-native"
+do_rootfs[depends] += "aide-native:do_populate_sysroot"
 
 ROOTFS_POSTPROCESS_COMMAND:append = " aide_init_db;"
diff --git a/recipes-ids/aide/aide_0.19.3.bb b/recipes-ids/aide/aide_0.19.3.bb
index b99c859..58aae58 100644
--- a/recipes-ids/aide/aide_0.19.3.bb
+++ b/recipes-ids/aide/aide_0.19.3.bb
@@ -31,8 +31,6 @@ PACKAGECONFIG[e2fsattrs] = "--with-e2fsattrs, --without-e2fsattrs, e2fsprogs, e2
 PACKAGECONFIG[capabilities] = "--with-capabilities, --without-capabilities, libcap, libcap"
 PACKAGECONFIG[posix-acl] = "--with-posix-acl, --without-posix-acl, acl, acl"
 
-do_install[nostamp] = "1"
-
 do_install:append () {
     install -d ${D}${libdir}/${PN}/logs   
     install -d ${D}${sysconfdir}   
@@ -47,14 +45,11 @@ do_install:append () {
 }
 
 do_install:class-native () {
-    install -d ${STAGING_AIDE_DIR}/bin
-    install -d ${STAGING_AIDE_DIR}/lib/logs
-
-    install ${B}/aide ${STAGING_AIDE_DIR}/bin
-    install ${WORKDIR}/aide.conf ${STAGING_AIDE_DIR}/
+    install -d ${D}${bindir}
+    install -d ${D}${datadir}/${BPN}
 
-    sed -i -s "s:\@\@define DBDIR.*:\@\@define DBDIR ${STAGING_AIDE_DIR}/lib:" ${STAGING_AIDE_DIR}/aide.conf
-    sed -i -e "s:\@\@define LOGDIR.*:\@\@define LOGDIR ${STAGING_AIDE_DIR}/lib/logs:" ${STAGING_AIDE_DIR}/aide.conf
+    install ${B}/aide ${D}${bindir}
+    install ${WORKDIR}/aide.conf ${D}${datadir}/${BPN}/
 }
 
 CONF_FILE = "${sysconfdir}/aide.conf"
-- 
2.47.3

