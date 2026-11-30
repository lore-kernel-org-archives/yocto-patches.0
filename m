Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27386.1796021023404122716
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=M+JhOmLp;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49465892f7bso7371465f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021022; x=1796625822; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3Q/7+uVsmwlaAw/Sopyk7Aez12D6GT0n53QGMEsD6VM=;
        b=M+JhOmLpPQj/0gm5yae/BHcYpIWL4IHocDOIgFTzZhdrSdY+DzrnRutlpQOpMLoHoU
         1iFNEam8iYcLKPSp6lMbmZEdwCjdOumvyNwdh40CboxOHWgFCy6pexfY6ZDBS9dB++Ok
         ahBUC++hGc3K+YSZFhwhujhr4m1U7Z82eINUo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021022; x=1796625822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3Q/7+uVsmwlaAw/Sopyk7Aez12D6GT0n53QGMEsD6VM=;
        b=gEPv6YCePPR7ZXtsBNsi7m5ybJQjbLD8kGZSUt2xo1XcIm/AriVsPqQy921Vdltkgx
         qxjU3VoGUOyFbgwT9obLYFtAWT1FeF+mUAk8RtWDKk/8UQV9CpZGS/kkq1jozhkrkjkU
         if3Gy0QCuXETl7YZt9TaA3KoUA6i3kRiDBWgCj3IyJIfA1+Vv2rx6pffDElkgE3SSFKs
         ihwL4RrMsoZte7RTCQlOK/e/E0yUNMSlu9wue/8GRSAl62Ri2xKfqJClI3NATLvkJqS9
         4sIC4DtTvRw9IYjw6yfuHPkDxBycQnsUBmDCWpwyFNf89nDmU1HbcIid6zNTu7I3+4fE
         h45Q==
X-Gm-Message-State: APuU4Z98UkWoEov4sNqPYJNOFBZ8+ANoc8OWxmKkag8ZFwjRX5VvpRdY
	m3g5cymK41UNSIyZZraQFFsn3CZMN6bVN4D5w9g3uPAPbp0bvMLg1x27fncQyvVFJXFDGkF6A+N
	2qqZqiy8=
X-Gm-Gg: AZFdTZc+UMDPU+nUy3d/8NJuCJRgJJbEz8zb/EVmt2ksjNGemSMJqjUBXBL+ZzXEkZs
	p6ALvejPikMr/FIO4SPleNqH9Gy+Yp0oCXvAwPRo6q4f6JfbJgnzQO1dsLEVpNrTABcxrbgXZyy
	inCMenaDvaC5BVDd/UzTMD7TrAbX70cBLo7uNxwyXhbyas01gIqpXU/kr+BcOfsmYPGVnWKUatv
	7naooucroLr4BZsUizRgxmZhTi4h1N0JiPkOtC6g5QMn2GkZy97qcYKfTkw1tjb96hUyXh9a1Gv
	6hgpqB++mWSz1UWE7wwZb+xYtH5ZSDibBI3cmwYPIxztd6aT/i5mdMoQ6zp+TUGRiR6fjBLwHzf
	cOTGuKPXLZO6F8Uih1RU3B6u6oxV79sgbDFtlGqyRMm/pr6eXmlQsAr9JmSkg6CRkxySUaPx6a8
	9cTQ08WTvyBzRDCeArYVGAwXmb96mogAuxOtdmpIlFNtyc74UURLePzOjLrgSAIZZ/hTnbZXpOw
	IPrFtDA9GHvz6jgZBcQlpLqK5O6e8feaxpfNeb/SlQJY31YvY90/fnS6xG90e+P5vr1BK6nkwOl
	/3dWqhNX4Nn5ncH2f+ktuFY3av03JOuCigkT5UMM3uB7NgxSYL6q2iaqpn1CNhV2vhHTm/3HLbl
	WCbdU17TMcABHdBqcjMeLVCDBxh+ogw==
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4b7836306d3mr39897485f8f.16.1796021021617;
        Sun, 29 Nov 2026 22:43:41 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.41
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:41 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 15/27] ding-libs: Update SRC_URI
Date: Mon, 30 Nov 2026 08:43:00 +0200
Message-ID: <e5d6d3e27a898d6829b903ac75240ff3cdb3f07a.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5613
Content-Type: text/plain; charset="utf-8"

The download URL being used for a ding-libs 0.6.1 tarfile is no
longer valid, so switch to using the actual upstream location
on github.  LICENSE has been updated to add LGPL, as it was missing.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-security/ding-libs/ding-libs_0.6.1.bb | 12 ++++++++++++
 recipes-security/libdhash/ding-libs_0.6.1.bb  | 12 ------------
 2 files changed, 12 insertions(+), 12 deletions(-)
 create mode 100644 recipes-security/ding-libs/ding-libs_0.6.1.bb
 delete mode 100644 recipes-security/libdhash/ding-libs_0.6.1.bb

diff --git a/recipes-security/ding-libs/ding-libs_0.6.1.bb b/recipes-security/ding-libs/ding-libs_0.6.1.bb
new file mode 100644
index 0000000..b2f8713
--- /dev/null
+++ b/recipes-security/ding-libs/ding-libs_0.6.1.bb
@@ -0,0 +1,12 @@
+SUMMARY = "'DING is not GNU' helper libraries for SSSD and FreeIPA"
+HOMEPAGE = "https://github.com/SSSD/ding-libs"
+SECTION = "base"
+LICENSE = "GPL-3.0-or-later & LGPL-3.0-or-later"
+LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504 \
+                    file://COPYING.LESSER;md5=0ce682cee9e5b35c71c890b0458423f1"
+
+SRC_URI = "https://github.com/SSSD/${BPN}/releases/download/${PV}/${BP}.tar.gz"
+
+inherit autotools pkgconfig gettext
+
+SRC_URI[sha256sum] = "a319a327deb81f2dfab9ce4a4926e80e1dac5dcfc89f4c7e548cec2645af27c1"
diff --git a/recipes-security/libdhash/ding-libs_0.6.1.bb b/recipes-security/libdhash/ding-libs_0.6.1.bb
deleted file mode 100644
index 843850f..0000000
--- a/recipes-security/libdhash/ding-libs_0.6.1.bb
+++ /dev/null
@@ -1,12 +0,0 @@
-SUMMARY = "Dynamic hash table implementation"
-DESCRIPTION = "Dynamic hash table implementation"
-HOMEPAGE = "https://fedorahosted.org/released/ding-libs"
-SECTION = "base"
-LICENSE = "GPL-3.0-or-later"
-LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
-
-SRC_URI = "https://fedorahosted.org/released/${BPN}/${BP}.tar.gz"
-
-inherit autotools pkgconfig
-
-SRC_URI[sha256sum] = "a319a327deb81f2dfab9ce4a4926e80e1dac5dcfc89f4c7e548cec2645af27c1"
-- 
2.47.3

