Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36779.1797088422607185899
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 12 Dec 2026 07:13:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mMAInYOH;
 spf=pass (domain: gmail.com, ip: 209.85.128.42, mailfrom: teomaria200610@gmail.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso1775375e9.2
        for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 07:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088421; x=1797693221; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1ReWAPElxOeo+mPrG5jiZbXAvVcylC5bTRL6inIkFI=;
        b=mMAInYOHsCj6FfXhnjyBWRSOBt56rHH+TJqeBQ1YlOBwT/DOJ/J8uojqtMtIO9/7P3
         0BLk8RmZmiZv9OB00Emk3W7gMF0HaV/Cjmgl6Yp6kczIs8+K6242/8IPCQRp3hEBCCOY
         9TDt7MjvguRN6IZ9TZ0ggQnmiLRtlxEzsQMebxdQToXi2v3qzDtMJZgcK1ZQl6DMsBbb
         6PNzH8qrJiMqcLjSVeTAWzjaVfLDWJ9KXFFkkVJBcnHX+1U35/vfUlJYkbF4gLQx1RfC
         f4m+6F04TeqEwRVb4S+e6zB0IF8RUyBpr0AeQVP7OuGc4N1xKaaVvdB/e4a2hNDT4NYH
         DgYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088421; x=1797693221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1ReWAPElxOeo+mPrG5jiZbXAvVcylC5bTRL6inIkFI=;
        b=lNFR/LXVm98fvGlaAhIsdkPpnxQGf2fREMc82uZ59x17qcJAqr5iffJ1kzLH8DOQKA
         bju7ucUGR8TlhibsDy5sbIoSp1osEIdVCnj9eTW91geBBARWdxIDuHnatraDsFw1emMQ
         Vpt4GQ4c5pbtFla0LseRjiXPF2i251IbXQK5mkv6/cGXSgoF+ifP1ipA2zQcLUHJzX5k
         xb3fyOWE2M/Neqpefi2ynqBFcAJaQfMFqbVe+EYPcdKVj7K7sV4tN1Lp/HWKKjfUjJhR
         P9n1MZjebopLfqkS/gWasAzYQjR8orVLDuzPIcUokw4hZDbx53lFJBJqVShZpD0OTYOK
         xpOw==
X-Gm-Message-State: APuU4Z/5BhgK7qPb3pmEMlbHSJI6qJuxVBK6F8+0P63bDF54s2sGZX5q
	03r0tTAJxSzRMwPElODY/LrhsyFX3QzqK6e5f2eht+Rhu5EPpe9if7NGHOKXp/i3
X-Gm-Gg: AZFdTZdbC3nqz+W5UzTK8DutIB+PxVQWuAOWdhom0k55oKOZ0bz/xTiC+EhdTbiUYyb
	jdP5LDyuljPoTsklhfp/8i9XhpqQB5ccZTqsu7CsK8dFPfWFhmMTOmyfQeVe9Cq1SZlKhaRxyuR
	ZM0ZKLNfSzOs31EdtLnhI8cHpfdtHD2rHDCLHySUzLwXgK22BLiAIfgTg26B2YR/3Pzy4Lw/R+P
	0X4qN9KMTbhfhErROewAbEs0GNkuVptrtGKXzK8CRZNwbfmGlFuaXwTPUIFtGcqzjkxsv+dCfqa
	k8r6jdUdiApia7sIsKDqJvOBU5acEMC/pewStjK+lB163N0/MhgzwYNzBCjOD21XKeFtMb7JdF/
	rVGFZSwtw5dJl9BODjXaeh3HjOdddy1KKWN+7z1RUtJHiPRGl9BkqPvRfi/ZssnRSnq8cTWG4y1
	lUMq/e5PhtYNuv+LTy+bPYON54sxEl4MyV2stjBWdSDj58MJwlC+NA5Amlxcz89gicvsYAqmmb5
	v1844fFhMX7ff+3Nn0Xag6dJGDm1W8k286m2Vh4eTqvJmYsxmMWVsrK69X/tIho6HiaTZfMudJ9
	VolHbf8O0m9CaHh19CelZaPMMFQVkjRnJM4lYS9x/DfVsFpXS3zD+1VM+YG2C0fDcaIXMWUe0hg
	=
X-Received: by 2002:a05:600c:1988:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc34d74314mr36928715e9.31.1797088420926;
        Sat, 12 Dec 2026 07:13:40 -0800 (PST)
Return-Path: <teomaria200610@gmail.com>
Received: from Chariot.wifi-guest.upb.ro ([141.85.150.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm12439460f8f.59.2026.12.12.07.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:13:40 -0800 (PST)
From: Teodora Micu <teomaria200610@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: jpuhlman@mvista.com,
	Teodora Micu <teomaria200610@gmail.com>
Subject: [meta-cgl][PATCH] core-image-cgl.bb : remove obsolete meta-lsb support
Date: Sat, 12 Dec 2026 17:13:28 +0200
Message-ID: <20261212151329.144170-1-teomaria200610@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 15:13:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5745
Content-Type: text/plain; charset="utf-8"

meta-lsb is not longer maintained and is not compatible with current releases

Signed-off-by: Teodora Micu <teomaria200610@gmail.com>
---
 meta-cgl-common/recipes-core/images/core-image-cgl.bb | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/meta-cgl-common/recipes-core/images/core-image-cgl.bb b/meta-cgl-common/recipes-core/images/core-image-cgl.bb
index 1c5ed7b..b46425f 100644
--- a/meta-cgl-common/recipes-core/images/core-image-cgl.bb
+++ b/meta-cgl-common/recipes-core/images/core-image-cgl.bb
@@ -1,14 +1,5 @@
-require ${@bb.utils.contains("BBFILE_COLLECTIONS", "lsb", "recipes-lsb/images/core-image-lsb.bb", "recipes-core/images/core-image-base.bb", d)}
+require recipes-core/images/core-image-base.bb
 
-
-LSB_WARN ?= "1"
-python () {
-    lsb_warn = d.getVar("LSB_WARN")
-    if bb.utils.contains("BBFILE_COLLECTIONS", "lsb", "1", "0", d) == "0" and lsb_warn == "1":
-       bb.warn("CGL compliance requires lsb, and meta-lsb is not included.\n" + \
-               "To disable this warning set LSB_WARN='0'")
-}
-      
 VALGRIND ?= ""
 VALGRIND:powerpc ?= "valgrind"
 VALGRIND_e500v2 ?= ""
-- 
2.43.0

