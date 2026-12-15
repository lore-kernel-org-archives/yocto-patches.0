Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.97966.1797333548693238917
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 03:19:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DiSsLP9L;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: martin.jansa@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so4103275e9.1
        for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 03:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333547; x=1797938347; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RWuu+wPBrvyLOJhxPrca19gfv5CXoml7cvVGBEfOJII=;
        b=DiSsLP9Le5jrprPCwBi0YBJrE/0ry8sGAGkllT/FOxMJQmYJVj63MjIHTU47Pmg2pV
         //2v70KMSfGdNmoeyt+UDAGHKstd8PhBoGXySW+4M9hDasOjtQAGtHPrMb5owiuYD7WO
         KnjF2bdc7TxZfKCN/OmRqyHyL7HaPwjAyF9Wzd8bx82orvMEp+gwAua5b1QDukiwZh7P
         AjRIdeg64JZ/ULTBqRfdaxHFAhdZKzdFyS9nn9RZ82dRidMOM4TS9WD9EF4qljwbb6Se
         FaRd5KqwXmJLSyuScIgACWjPAVLAfxqzfw2/I9RwslmKlvcgLBIDTvqbxBpK2JHehkB0
         yBXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333547; x=1797938347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWuu+wPBrvyLOJhxPrca19gfv5CXoml7cvVGBEfOJII=;
        b=uKWbaiAIXO0xu1Pmmk9WnA02IggxaCoe9mklR+Kg3xBNxV2SHIkv7IOvA2ElCT95eG
         GxqpHo508AnHGgCMmzwed8EAbC97pMAk4xR/cKoNHsjj9wdyROw5PA+5g/h1w3lcwS3Q
         r1gkOfuzz9I6tYRubzAsdWI/0tbr+jO2S/+HZeD7EtKq/lTusH5hsOS/cnLz7WOdJnBq
         rz9VDtxhZAL8+K+cL/13raXvg1GTWTS5X/plaL8BBJOf8FJEBTi3M2Yzunv1smZoFUfa
         EWMpubcPfBFc7UFzqdOm6aq4sCr3BVkj7Rpr7H8e7lkatrmCb1xkAgh4nf5Fs37Wxpn+
         +zJQ==
X-Gm-Message-State: AB4q+uEZn/l00gm/rm7A9AJhWx6kcts4kDgJheC5kMldMqQBUNm5kzNL
	bQz12YEneDLV+PYXe/GPyQTUNsPSyJpFY/Mad00G0lkeJPyDdzBs9SRSyMOIahCr
X-Gm-Gg: AZFdTZe71MmPor2nmMCWBPF1LGPWeZVUnM7N7xMy3IkCTAlmtBrprYu35AFavEF6g2r
	VWzT8mci9JgXkrR3+vXT3G6zr6SumuxLCs6/EquxOEf51Lnt5UXYEKwT/1QyxS3x5IR/wn3wiZ6
	y6hsfxGSrFJpHZc6Qedo2vTNnSLKVq7tmeFjcyYYnyjJVxZK27ZTkYbLjztkiBmXaIJQMldFl2T
	hoUbBzDP9ncyWwcUkIUMYC64iVGJDDNLApCx12hB2T1qoEQM2wchXpC3cwBvesPCddFC1OG4O5R
	5yIENVkpXyLI9p82b0j/Q4bHlK2sa4vaYrEEaF+ErvA9diSgMatNmPajUJAWwSWLidMf4hfMolZ
	+u2xJy8fKO18lkfB23fRxDSxhWMjz9zetxsrqj7wbPiQuatFuCsRo0ZixaFbb4ccnfN0Qs++Ajm
	U5aouPgqrUffDS6PzfHJeygsRnUOEbV//nVoSFLoywN3BbhPy1QGCKTGETnl8UXMUjDY+Y3muz+
	qqiPRPsrJZeHsrVig0UCXUKWGOn7Kpu9t4XRyQQh0WNU6BEQp0UFSmvuYMyVzBj3IDBDtZlEdF7
	a0MyqUyB3g90FEr1T9m/PYDfFofq4BC3kzyFxi/VnfFF7w+jaB5mXY/Soyu2X8te0nRG2Bi0TX2
	vQ94r4qffhMh9LHiv9Kt/M9+PGgwxe5Y=
X-Received: by 2002:a05:600c:4e16:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bd8c2d9e81mr28833045e9.6.1797333547002;
        Tue, 15 Dec 2026 03:19:07 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm39259455e9.10.2026.12.15.03.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:19:06 -0800 (PST)
From: martin.jansa@gmail.com
To: yocto-patches@lists.yoctoproject.org
Cc: Martin Jansa <martin.jansa@gmail.com>
Subject: [meta-security][PATCH] Use booleans for varflags which need them
Date: Tue, 15 Dec 2026 12:19:00 +0100
Message-ID: <20261215111900.2979360-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 11:19:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5756
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin.jansa@gmail.com>

nostamp, noexec varflags

Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
 meta-security/recipes-compliance/lynis/lynis_3.1.7.bb         | 4 ++--
 .../recipes-core/images/dm-verity-image-initramfs.bb          | 2 +-
 meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb           | 2 +-
 .../recipes-scanners/buck-security/buck-security_0.7.bb       | 4 ++--
 meta-tpm/recipes-tpm1/pcr-extend/pcr-extend_git.bb            | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)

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
index 2ec7174..fd0e385 100644
--- a/meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb
+++ b/meta-security/recipes-ids/ossec/ossec-hids_4.3.0.bb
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
