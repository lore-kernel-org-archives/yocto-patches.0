Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27389.1796021025664113898
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=QOO78Z0a;
 spf=pass (domain: konsulko.com, ip: 209.85.221.44, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3edaso6853274f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021024; x=1796625824; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1VwZYJydQw9SZQQB+/xC18DVnpmvoSsfqjYPqIwsUqc=;
        b=QOO78Z0aPSHKVSRCu6UDyqhSfSsbVgKeAn8dSCjz7pxIOZSQf0HbZxh7KiRj8O2AKP
         i3xYf8o/jwQPJuBfZrFoE+3NUxF9eWnWPmFRYKN72YJDBztY5gyuTDj/5LhZVLe4BFfc
         9VPSNPWypQkyaMqRbjuWqr9LvtkIQPgnGWjow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021024; x=1796625824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1VwZYJydQw9SZQQB+/xC18DVnpmvoSsfqjYPqIwsUqc=;
        b=lcq1UkKoswWYYVF8KSo/0VadUUNHfXoNSK7GBA6/ZF5k+UGQ1PYR4TXUi5Af14WfV6
         Lb0yCfu00UvAjwL7pm83LE16J0IAVlwujFSMzO/KOU+gyhof5rJ9qUGimFEJR1Gg92en
         ZuuM2jYDXost6dc7/DrJtIJEZsDarXeLW3t0dnlFt7jkvvyaxKEv9AxXP56dr+nDE/Of
         TiFJVH5/VaLPf5+cSEG8rha9CN2nercF16wNxqabZ3kZ/mv7tU1HthmrOVNsXuuzoXGT
         fEMoTtF6nMe3E08JrCbxQ8Aoic7IRJNq2MGvdp6HBA+HHp7MMIf3q0bNvzsA94XSiAc3
         z5rg==
X-Gm-Message-State: APuU4Z+IdK4MEp9aPvfIvcwqZSHQUdveGjkcSQhcHQ0koYay5gZpz/6F
	O5vyquMU8gIw3O1Sv1rxCXYKo/oVFHZhvOB1K1y20E2ITzFKIfvy9c6JF6bXskuLYH/UXHsh9tR
	nOvFzf2E=
X-Gm-Gg: AZFdTZf148wQ4vwJkDFetLzcMn7ON6zn2R/vC/AEUQo9ZqgodOfr/+nacbQmojB8+qP
	JjpTpUrCDuIj6e9f0EQp5HUTVT/Vi9wz0LbGp4UigNtXliivje/fb6kVExJn0qXPbusp3EU7a0Q
	vCVRgp+cVDxUokuUEE4Soyiavk6J80LYRsmLB6UDDyxJG3USgYJFBoxDmeMmj0p+BC6gCRVT+0A
	wuKCP63Bgm05DtRSZ/hF+Ig/Z3ATM7rZ5v4iKHB7usY/nvFzhsYNXcbhIaEntv/EjRzuc3xQrCg
	St29bLFvBkGDaVO+A26xf26wRPc1S7gaq3XBi31Tp8zcXkCQV3+whuixp0Z0IdFDFAyMfcxhTDA
	fjdOwmc6K8alwL398BDoXkQyjDOW9Q0fuOYR9Ne8HOhY35NrARctB0jIcXBrXYP2gnOhyubI8/Z
	+bRwRY9mHfsVcBUGdaTMZTqu2jlI6sDlbF/lsq4T3rvG3IBmUd5BGzv3DhAMJWyimDf2xt/Tx7n
	3hv4C95a6ofBcyvVuZqiZ2pAntGa8T3nRuwGzhRWVDBI8YdcoSVisKFh1/5z9ChdFcqNsYxCPnx
	kwz+h+zGhVMTXE7ssYLC16EKeJrLZ6YPr6Oo9Rdmhn/JElFyWKpkAZlDfeKjB1HGWK3N8IfBlzc
	AvNonZcpkuVU7FxumIAF1iVtgCHSt+2/6vAEK/iyUJRDWUfBVroQ=
X-Received: by 2002:a05:6000:47d4:b0:48a:f4d4:e1f3 with SMTP id ffacd0b85a97d-4abb16e2c51mr46030291f8f.13.1796021023762;
        Sun, 29 Nov 2026 22:43:43 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.43
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:43 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 18/27] openscap: upgrade 1.3.9 -> 1.3.10
Date: Mon, 30 Nov 2026 08:43:03 +0200
Message-ID: <4814612fcbd23a7478a6d1cdf39a583698a97eff.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5618
Content-Type: text/plain; charset="utf-8"

From: Yi Zhao <yi.zhao@eng.windriver.com>

ChangeLog:
https://github.com/OpenSCAP/openscap/releases/tag/1.3.10

Signed-off-by: Yi Zhao <yi.zhao@windriver.com>
Signed-off-by: Armin Kuster <akuster808@gmail.com>
---
 .../openscap/{openscap_1.3.9.bb => openscap_1.3.10.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename recipes-compliance/openscap/{openscap_1.3.9.bb => openscap_1.3.10.bb} (98%)

diff --git a/recipes-compliance/openscap/openscap_1.3.9.bb b/recipes-compliance/openscap/openscap_1.3.10.bb
similarity index 98%
rename from recipes-compliance/openscap/openscap_1.3.9.bb
rename to recipes-compliance/openscap/openscap_1.3.10.bb
index b35ce9f..d3e44a8 100644
--- a/recipes-compliance/openscap/openscap_1.3.9.bb
+++ b/recipes-compliance/openscap/openscap_1.3.10.bb
@@ -10,7 +10,7 @@ DEPENDS = "dbus acl bzip2 pkgconfig gconf procps curl libxml2 libxslt libcap swi
 DEPENDS:class-native = "pkgconfig-native swig-native curl-native libxml2-native libxslt-native libcap-native libpcre-native xmlsec1-native"
 
 #March 18th, 2024
-SRCREV = "0e7f654570971c1acee6dd3f34b17121372d6152"
+SRCREV = "6d008616978306ce5e68997dce554a1683064f8f"
 SRC_URI = "git://github.com/OpenSCAP/openscap.git;branch=maint-1.3;protocol=https "
 
 S = "${WORKDIR}/git"
-- 
2.47.3

