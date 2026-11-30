Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27176.1796021024125031606
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=K4zbrGNn;
 spf=pass (domain: konsulko.com, ip: 209.85.221.47, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7807679f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021022; x=1796625822; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+GuNDVOXiyVhnGL+t0FCm1qHxxe/9Wo23JIbcrg/Pg=;
        b=K4zbrGNnKvSA3RUHd9UTrD1fR2GhfiZczPo6qR+hL4MqgobUZ/b/UqaenewLNp7kv9
         N0cp7HRnxDC5Ibw/RIgYmq4pymbpeLQJg5I/2cTrPrUHLXBh1A8SkwxiwAxeT0wz0386
         lfr1IdlOsueL0Q3qGnrGqnOgUsKX671g6Tb4Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021022; x=1796625822;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+GuNDVOXiyVhnGL+t0FCm1qHxxe/9Wo23JIbcrg/Pg=;
        b=J7KNOTQieWnyc+l8ryd30MBgPu0QhFy9Ih3QpZpjIQ7Mq+5czB7NakD/h6mX1XlSzp
         mhxFMySwPeOcmZaO8QF+Hvgyg4I+MHRF8xugu/j5VGcEe9Cpiil3NjuvrxqvgA3nX+Ft
         enb8Lqf4TpcLmcbCgYkqcGPQzl5c6uLzXABmztz32/m3z+vaF8PHh1p1ciVq+s1O8HJa
         cI5FldoNyOrmnq6DWJPWmEyWmX82JXAA2xSEMjuqmYQ/819OxSLoofVlbD6NnZ3NBmDU
         V6IkdYrQLG3hxp7hhWxZZx4f/mYvLvJpNLEyOoxCpn4MpX0FWtUMFAXbbYEGByEF6N3p
         jxog==
X-Gm-Message-State: APuU4Z/6pCt1RaydqaHN4km/tIXu+jVB+pC1Z7K2RqeNXzQobjVUuV1e
	DjjolQYC/DloztLFbRZ68hTu9XUqF8XHuGhCvNCvCDBd07ZtmIjfnlztMOSzgG/Clzb2f+RLs4W
	xtpRVeU0=
X-Gm-Gg: AZFdTZeRNfqXbDjZjwnmTM7kfKAtk2WpvWLeVrs4Ut8Ejynt4/HJvzCRkFvfp3WQ+xC
	sYP1byuFLnbSnLJ+BzyU0fBl79NItgB/isxzU3wJtTXe+wx3XiZ/jNcB2rIT6i2DF+fjwx3M97N
	rFRpoFBG8VkH4z575BoJ3t4LYflsl2w9vjvTerCuSrrpqijFtvFb4/OR/3Vy/a7Jzqg6eWwos93
	Vl2n+FlrObDJKivoRZE0F4UQtstcSxxD1U8DqERgHRtkA329TAfv8Vo0Kwy3UNOKPMTCiFsnU+l
	mpSenXq/oWdCS209zz9PKkQL1diLUWAhogo5uYbQY7ONp8q+CvxWfzeqLNHof1JPR1CGIl7neS6
	p7PyNc40DJCEJXcElVktwWiH5AaG9ES52F7HTfz5yjFJa5Ez1v/TdJN/8QJn/lC0MITaKPQYTpf
	LG11iloELopcDBdkCeRDYEZeBWMv1x5tF+AhCC0Sn0mxj+AAbiIZRTsAviNpOaK/mqhKjXyT7Ry
	RQgc7gFK2vSTMX7bZ+KwLPm+t5VF/dPG1laGsGs0Cck906lbqF0Tnu+xMGzDcywOp7fnCTKRK/c
	KWkKe1/3zDtQsQ5IZCXA7FVhYWD64BwTaM+L876VyuKOHuX7qJYy+Sx8LwXMs0J32zsJaCsFR0+
	AeGXp/dEoVbz1NRstrVeJTiWqunUAPg==
X-Received: by 2002:a05:6000:4616:b0:4a8:cf12:6f34 with SMTP id ffacd0b85a97d-4abaab6318fmr62336950f8f.4.1796021022269;
        Sun, 29 Nov 2026 22:43:42 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.41
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:41 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 16/27] sssd: Upgrade 2.9.7 -> 2.9.10
Date: Mon, 30 Nov 2026 08:43:01 +0200
Message-ID: <46ada1b42c383790654a4485ad70a01d5f765c34.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5615
Content-Type: text/plain; charset="utf-8"

The patch for CVE-2025-11561 has been dropped as it was a backport
from 2.9.8.

Release notes:
https://sssd.io/release-notes/sssd-2.9.8.html
https://sssd.io/release-notes/sssd-2.9.9.html
https://sssd.io/release-notes/sssd-2.9.10.html

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 .../sssd/files/CVE-2025-11561.patch           | 50 -------------------
 .../sssd/{sssd_2.9.7.bb => sssd_2.9.10.bb}    |  3 +-
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 dynamic-layers/networking-layer/recipes-security/sssd/files/CVE-2025-11561.patch
 rename dynamic-layers/networking-layer/recipes-security/sssd/{sssd_2.9.7.bb => sssd_2.9.10.bb} (98%)

diff --git a/dynamic-layers/networking-layer/recipes-security/sssd/files/CVE-2025-11561.patch b/dynamic-layers/networking-layer/recipes-security/sssd/files/CVE-2025-11561.patch
deleted file mode 100644
index 110444a..0000000
--- a/dynamic-layers/networking-layer/recipes-security/sssd/files/CVE-2025-11561.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 9fdc7f2b4ed50a5ce788a86f2a5be448668381f5 Mon Sep 17 00:00:00 2001
-From: Sumit Bose <sbose@redhat.com>
-Date: Fri, 10 Oct 2025 12:57:40 +0200
-Subject: [PATCH] krb5: disable Kerberos localauth an2ln plugin for AD/IPA
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-If a client is joined to AD or IPA SSSD's localauth plugin can handle
-the mapping of Kerberos principals to local accounts. In case it cannot
-map the Kerberos principals libkrb5 is currently configured to fall back
-to the default localauth plugins 'default', 'rule', 'names',
-'auth_to_local', 'k5login' and 'an2ln' (see man krb5.conf for details).
-All plugins except 'an2ln' require some explicit configuration by either
-the administrator or the local user. To avoid some unexpected mapping is
-done by the 'an2ln' plugin this patch disables it in the configuration
-snippets for SSSD's localauth plugin.
-
-Resolves: https://github.com/SSSD/sssd/issues/8021
-
-:relnote: After startup SSSD already creates a Kerberos configuration
- snippet typically in /var/lib/sss/pubconf/krb5.include.d/localauth_plugin
- if the AD or IPA providers are used. This enables SSSD's localauth plugin.
- Starting with this release the an2ln plugin is disabled in the
- configuration snippet as well. If this file or its content are included in
- the Kerberos configuration it will fix CVE-2025-11561.
-
-Reviewed-by: Alexey Tikhonov <atikhono@redhat.com>
-Reviewed-by: Pavel Březina <pbrezina@redhat.com>
-(cherry picked from commit 9939c39d1949fad48af2f0b43c788bad0809e310)
-
-Upstream-Status: Backport [https://github.com/SSSD/sssd/commit/e5224f0cb684e61203d2cd8045266f7248696204]
-CVE: CVE-2025-11561
-Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
----
- src/util/domain_info_utils.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/util/domain_info_utils.c b/src/util/domain_info_utils.c
-index edaf967..5c1f050 100644
---- a/src/util/domain_info_utils.c
-+++ b/src/util/domain_info_utils.c
-@@ -751,6 +751,7 @@ done:
- #define LOCALAUTH_PLUGIN_CONFIG \
- "[plugins]\n" \
- " localauth = {\n" \
-+"  disable = an2ln\n" \
- "  module = sssd:"APP_MODULES_PATH"/sssd_krb5_localauth_plugin.so\n" \
- " }\n"
- 
diff --git a/dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.9.7.bb b/dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.9.10.bb
similarity index 98%
rename from dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.9.7.bb
rename to dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.9.10.bb
index f92fe65..2a37da0 100644
--- a/dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.9.7.bb
+++ b/dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.9.10.bb
@@ -25,9 +25,8 @@ SRC_URI = "https://github.com/SSSD/sssd/releases/download/${PV}/${BP}.tar.gz \
            file://fix-ldblibdir.patch \
            file://musl_fixup.patch \
            file://0001-sssctl-add-error-analyzer.patch \
-           file://CVE-2025-11561.patch \
            "
-SRC_URI[sha256sum] = "6b5284a4d72b67c0897699794360d79e0f67461957e20273c2649f025e76c248"
+SRC_URI[sha256sum] = "e05bdedfcbcecf5e989599bb3ba6c84c45b3150a9f80e19fc7b481aa89562114"
 
 UPSTREAM_CHECK_URI = "https://github.com/SSSD/${BPN}/releases"
 
-- 
2.47.3

