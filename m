Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27392.1796021027870549468
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=CtEqDPVS;
 spf=pass (domain: konsulko.com, ip: 209.85.221.48, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5954416f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021026; x=1796625826; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i0sF4xUb1UNcRrWNMcOOUMKrCithifVUo7wgqMqYVB0=;
        b=CtEqDPVSMazvFXzAexF+YI6fXYx2S1UQjPI8nafPNmjsMRQHVgZNVs8bRXNKC9wY4A
         Rzch/Kf/xCKlrpxfEuPdwgU9TQXPMFOm0jPqTONZinjhE4TWkpD2JTZjQR6wnOQreszY
         WbNZBosw5Xyo9odX/fUs64xo6LFPN1zg7ouUo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021026; x=1796625826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i0sF4xUb1UNcRrWNMcOOUMKrCithifVUo7wgqMqYVB0=;
        b=YxVoiZjkSTDlNi35i+8NKRiwd7j/BVSoZS+KqFM4VfbMAP8Sljo6Ja02rHcuSUtVYX
         Y41UTxwTksmW5zMWDlTwZnXAftbeTFtG7dnGWdwp1s9+/JPbNJPjD9iK1U6YEqk39UCW
         H0W8ZM2O6SrOvimX09qpbJIZZ2U1qOarN4kf9HyHbhJs3JKh7J6U4UfdUY9NDguSyVr6
         0nEmegqPvIMuDsBnEcrNZAD+LsWUQI2XAjOXxnzR8MaZqZNhigwYYMn6cNehdaYmBX1L
         31shks+DDZ/FG/hbkm/vRHfWJmLbxIaW7mP9knwWaCx3xKQMcVHOOEUgK63Xzgrq1Z+p
         7WSw==
X-Gm-Message-State: APuU4Z95CUNpkEInmGZi8zSo114nmRBwenOCPqgKQLZW//6Z7n4sRTy/
	BJyec825Pp8Qrij8yDla1jwdxqahapnhbP245X19NOTC4FDgRaWKbL4A5XwrqShDx2XpSROEKbx
	MKdFCozg=
X-Gm-Gg: AZFdTZfhyEO7jIP0wLEjnXsiu7NEylZBhUl8a9Mlg7R6W+qpurpIxS9YmEFOKbImyai
	zC+gjX/DymmKaYWEB4RoSgIZKTAWV1aGTQhv1yOVEDAqDtcJipjMnuBp5g7TYeRx7wTGQU1PzqG
	3+6PUHOHEAi6q2ynx/L3TxaFERhKbqvb0Y3Ha90fd9wZD15kMTozKPKBTJobOCttKSSh+3b2YAr
	Z/JxMKOC5Ttwid6KmGWiwYvZDX8Wlg17xopuRinFLNPCG1vqH6YFqK33CNK5ecz2aNRzNxNaUpw
	8RV7i4jHGl/47RwsF/ei6NYY9N7rARUA33TYLF7Kr0YS4HvX8e05mC//ulDAg/aSHYpQFItvcSs
	t6eRQVS5s/eq8kZe4oExu9FDCWQLnYFHEdEPlnBreJ/1QbsbEUeQv4jyAO3Gx4jHuVD+t/QEBbx
	Ktl3YYKq5MAU83G5Q5u980kIh91lc5A+L3zYNF9oER3niMedri5SiuBct62OIGgSs5dWjtZZlh2
	3FJQ//n4iFqQRJc7nU2B1xiEN+3DJKw+dDqmAYvrWN2kVdOSwtQftNf3h5d2qkamN40dVDKojzd
	qt1DwVAiVhN3dYlZakCTscKsnnLw26j9czGFTkG/XK2B7V/iayzKFxcrK/1YwdE88HdXWdaqdQH
	OUKqHrRJmngd5N1idAWAPWnbeJu7eiA==
X-Received: by 2002:a05:6000:4617:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4abb19c153bmr61587217f8f.21.1796021026075;
        Sun, 29 Nov 2026 22:43:46 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.45
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:45 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 21/27] scap-security-guide: Upgrade 0.1.71 -> 0.1.81
Date: Mon, 30 Nov 2026 08:43:06 +0200
Message-ID: <a027416d5df015d1bb040611eb255fb9f9055a6f.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5621
Content-Type: text/plain; charset="utf-8"

From: Yi Zhao <yi.zhao@eng.windriver.com>

Also backport HOMEPAGE and UPSTREAM_CHECK_GITTAGREGEX fixes.

Release notes:
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.72
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.73
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.74
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.75
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.76
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.77
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.78
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.79
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.80
https://github.com/ComplianceAsCode/content/releases/tag/v0.1.81

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 ...urity-guide_0.1.71.bb => scap-security-guide_0.1.81.bb} | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)
 rename recipes-compliance/scap-security-guide/{scap-security-guide_0.1.71.bb => scap-security-guide_0.1.81.bb} (91%)

diff --git a/recipes-compliance/scap-security-guide/scap-security-guide_0.1.71.bb b/recipes-compliance/scap-security-guide/scap-security-guide_0.1.81.bb
similarity index 91%
rename from recipes-compliance/scap-security-guide/scap-security-guide_0.1.71.bb
rename to recipes-compliance/scap-security-guide/scap-security-guide_0.1.81.bb
index 5e45332..d91a671 100644
--- a/recipes-compliance/scap-security-guide/scap-security-guide_0.1.71.bb
+++ b/recipes-compliance/scap-security-guide/scap-security-guide_0.1.81.bb
@@ -2,16 +2,17 @@
 # Released under the MIT license (see COPYING.MIT for the terms)
 
 SUMARRY = "SCAP content for various platforms, upstream version"
-HOME_URL = "https://www.open-scap.org/security-policies/scap-security-guide/"
+HOMEPAGE = "https://www.open-scap.org/security-policies/scap-security-guide/"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=9bfa86579213cb4c6adaffface6b2820"
 LICENSE = "BSD-3-Clause"
 
-SRCREV = "459f0abf2ac08d36e5fc4a2619bc75cff7000da9"
-SRC_URI = "git://github.com/ComplianceAsCode/content.git;branch=stable;protocol=https \
+SRCREV = "a1b32362394c7739a7a94426c61c7cb24449d9a0"
+SRC_URI = "git://github.com/ComplianceAsCode/content.git;protocol=https;branch=stable \
            file://run_eval.sh \
            file://run-ptest \
            "
 
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "openscap-native python3-pyyaml-native python3-jinja2-native libxml2-native expat-native coreutils-native"
 
-- 
2.47.3

