Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27179.1796021027175292847
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=gk40VRRk;
 spf=pass (domain: konsulko.com, ip: 209.85.221.53, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5439346f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021025; x=1796625825; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GuN0ycKikcBNaVcRJS6iVJfm0xrr5nZAlqfhhOfmtiQ=;
        b=gk40VRRkS1vwxV/tgdaR/ADL+PhCioKp4BN1Epj5C0WvP9ysFIZyqhehquzxPEiXZc
         nuuVCnyC/zsgcK2pC3yrQphHRSp/ap/OPgADhSYV7qcNQ0QbM+zUK8fxlLl6vDhOuDxS
         kN7XapsvrsmTOVMFq5R65sy3+F8NkZ7iFXCCc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021025; x=1796625825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GuN0ycKikcBNaVcRJS6iVJfm0xrr5nZAlqfhhOfmtiQ=;
        b=qju50wWUSEsj+/Ij4EF1mu9ed5Ir8LWFwzbksJSJlHCOEbnTPZc32bpBBFSEYFvo2a
         HFzTl2LgOKdpVFnzPzCzeYihHn6MxR9tphK5JvuC8YbavhaLWmEwatNCf40jImG6LlGE
         21ydVhCiYxm1oYwTMX1X+GuJ5bvu4aQ1g0Y4joLgaowMdgmZ/Z2p/1RxqADQmwbszoAe
         /5pBVwHkPFhpHbTr8DGvTdNiiaPa1sKSpPIENOlbGEYNQg3pePLdYzCsyPcCoXll6LHr
         ucMyCfEQaaLYLtcMEiP1Rzxbcf7uHdWE+bL8G5RIW5Ni4x320NnSoPh/366yc5jA3WGo
         e7kQ==
X-Gm-Message-State: APuU4Z/o7A9dymvW86NER3Q4Zq0MDkbkxa2n2mEcy+CaiHa3QQ2ekemB
	FOoLYzABNRaEASHCIeMgDz6DlFfUF9SDtS7ybOWsV2LUrmqbf1wSCXu1gsBXdlfowsWyOnyxp4v
	/1mMJrlA=
X-Gm-Gg: AZFdTZfbX1xpLC8MiD9PYbK1TylnS/gMSt02owU8/OGfOF7NNqv9Dd3ZUzOrXVuD1WQ
	DgpozQH5x6HBCbDKcUpVtxgrccNQDLc3nmYnkyA7TpJl0SlNN3bqbPV9dbCI5Dxm8+D+Yt81YTP
	hbCG7nbe9dT9Nj2okZiPR8fqQCosnifEuxcjqsTcc1zS/bK+d28B/aoCOrk0JiAPGYEd+A8wJYz
	lRf4x2N8CXXlCACka/96bBRDCoT6KqfhQbjHGQIYzFOs7MTyK+TuOh4BNDGU+iOU/G1Q+LjqW/d
	U6etOz9YkIwB34MOyzjx4F6WFm50Xy9W8OYrtL730Szmw0pMadiDS+r7Gir8+VhZkp86n6XORWK
	p2mH+0OV4yesUE9XMbxMGyOKqr0fCsj5WPlqhiT/+8fTAxUKoN9Jwx3TUuzjIA7jGnErO5OE5/X
	H43FsFL82u9ypS1pVK1jxrAGzyHIVbksclHK+DtSgT62y9Qec5lqT7QhUEdELiOFnAd3mJLXE/7
	bkMk63L9/0wlq87TEOo5lr1UP2BxMq9Ei+VmuVEwUbSJHH2VXFL2mQGbw3gBqWQ57+eKj63DMs0
	9t+QOIsFgXVpXx/fxLJQy/4UAJpgBtO2OXaLMeuj8gAb410L2p/8WffKemUjxmGFFqiKHYe+gXX
	rVbjpnQv2x4r073CW4sDKN0h5wY5G4g==
X-Received: by 2002:a05:6000:40e0:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4b85cccefccmr35363663f8f.51.1796021025318;
        Sun, 29 Nov 2026 22:43:45 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.44
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:45 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 20/27] openscap: Upgrade 1.3.10 -> 1.3.16
Date: Mon, 30 Nov 2026 08:43:05 +0200
Message-ID: <d44c3a719adb9187b732c6bd4544df54ed56c452.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5620
Content-Type: text/plain; charset="utf-8"

Release notes:
https://github.com/OpenSCAP/openscap/releases/tag/1.3.11
https://github.com/OpenSCAP/openscap/releases/tag/1.3.12
https://github.com/OpenSCAP/openscap/releases/tag/1.3.13
https://github.com/OpenSCAP/openscap/releases/tag/1.3.14
https://github.com/OpenSCAP/openscap/releases/tag/1.3.15
https://github.com/OpenSCAP/openscap/releases/tag/1.3.16

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 .../openscap/{openscap_1.3.10.bb => openscap_1.3.16.bb}        | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
 rename recipes-compliance/openscap/{openscap_1.3.10.bb => openscap_1.3.16.bb} (97%)

diff --git a/recipes-compliance/openscap/openscap_1.3.10.bb b/recipes-compliance/openscap/openscap_1.3.16.bb
similarity index 97%
rename from recipes-compliance/openscap/openscap_1.3.10.bb
rename to recipes-compliance/openscap/openscap_1.3.16.bb
index c439d71..c43fa0e 100644
--- a/recipes-compliance/openscap/openscap_1.3.10.bb
+++ b/recipes-compliance/openscap/openscap_1.3.16.bb
@@ -9,8 +9,7 @@ LICENSE = "LGPL-2.1-only"
 DEPENDS = "dbus acl bzip2 pkgconfig gconf procps curl libxml2 libxslt libcap swig libpcre  xmlsec1"
 DEPENDS:class-native = "pkgconfig-native swig-native curl-native libxml2-native libxslt-native libcap-native libpcre-native xmlsec1-native"
 
-#March 18th, 2024
-SRCREV = "6d008616978306ce5e68997dce554a1683064f8f"
+SRCREV = "30ac32f5840dd165836232023c380c50dda0870c"
 SRC_URI = "git://github.com/OpenSCAP/openscap.git;branch=maint-1.3;protocol=https \
            file://0001-CMakeLists.txt-fix-installation-directory-for-system.patch \
           "
-- 
2.47.3

