Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3803.1796592984552747940
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 06 Dec 2026 13:36:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LtqRNfVX;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9215934a14cso30692186d6.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 06 Dec 2026 13:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592984; x=1797197784; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrP9mE41XbcKPj8tKsMb82O6t5dybj/iJqt43Ax2MwM=;
        b=LtqRNfVXdddwqrSUc4x5+SO38YgzyiebAtSqx/vwOGzbrwqUA3T+mzTiD/RfElu3ML
         mSAcg+y8KjllMw3wfWBfuzrQPaiV0qWcf8bqf66r/DR//Sn1PdMGcCKrXnA+cyYS1AXZ
         SbKp3l8eBarq0MxqyaLVaP0VcXDX5ryY8/Y4+ZCqD5OqzSvykjDvz2A/yu5N97jMEJbJ
         TD8kzCWsl5A4DR1jH879UCd1LH4oaW7APMxT7LOOzMuNNm03G4GJ93AXqL6mLaMEnTeC
         spimGI0ZAI9Z4RicXNbAPtkjrql90vVRywUBuGhXb2Pz2xovR1o5PSe0TQn0ykQBTnbL
         o8GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592984; x=1797197784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xrP9mE41XbcKPj8tKsMb82O6t5dybj/iJqt43Ax2MwM=;
        b=I3TnNySlpAipA0/GHxC5ayOzaF2H3mJ7/cY8winaWGMUX3ssXRaPlB28Pw2y7HLFO0
         lHKmTUpMpU7TRR3r51joa3JnXCP0GxF9nnT9nAa5mG0Az5BZyvVkzHIF5ynVfUDg8fOI
         cG49ftPrFJJuiAbDpYeVG5SJu1X4oWrn9V2yNz2sH9ug9ufxx/PQ8iI4+nxtPRfGQWjG
         duKAD7lLR6iCBQ5F9nJF1y24AlmKnfVcoy9UwsvSn6k/WvKI7pC7JAxX5nspqKI5j4ZV
         loNK0tD5AxzQVPXC0gnu8wGdpbpCdzmF1fBSWzyYpn6F9mr0EEyYMV8IRqcg/BJe+sbm
         JaxQ==
X-Gm-Message-State: APuU4Z/XGVVZVBDkJk72K0LjM4KKBp/Pk8+M9I4CWPegX78pOClS7rDT
	4GD1yb0RGF6TIiLJKlU4Hi43LUL7+8XZppPkBIOUOVpgiwKawuoLXB0/bE+KUQ==
X-Gm-Gg: AZFdTZcqMyUt+lgbmMI9en9bjPfexeCjso8eIWKzIStvafOMdZWDcw/uZK7QSmaZDKr
	Kby8TzPhPRF41+f8lArR/Mop1GeT+L+cn2rT+JNctsoaJYrLBBw3bIL0LOmEWrH9gLbxOhnclIT
	uKtacpIAe5mqKk/j8N5jY9Ll4Dh2Dn83EfgneqV+a/ZozrzqtjYzyM9gVVmX2jjudfVlfY4ZKKD
	P/RghV91ijYg+BPW1x0a6RI4ZBzjk/+wgOH3jqJX71GLs0+Aw8w2ChgMYi6MNifEhT2ahbi1Anu
	zOmvCDfrpl8KvT2GtlVfDLVFrs7fFLKNn1e2vaeIboXYUwoTN11lTijKAmy5pYp8RWUdcKWXJwh
	TIAamFpgl6N4i/QOKOniOSvDHhZOi6IGEp1zSsPZKV6lrd75bSRfzXy/LasMbVHvDl55jVV8AOr
	DEWlYlpF5QZ4QINV+e3urCNcYFQ/Pl+UgtG+zijm/hUaYxL7O3wC2nxf31h13HHXVIol6554UlF
	SIzAXdkzHTbgmhc6pZ+y1V2BBGxLDEBpRMKwSnGWrURU6kE6I44Vcf/JdgD4x+ym0z1tAXAPntw
	7VoNzLHz2mHt9P3IuaUv+PcYmd3HhkA6Sd8bJpVEa0Q7ltfV99Z5cQI0MIsAwycZhqZrrh30qMR
	UoSIpJnYZuS+gUdjHrRbqUQp2aYD8rpY=
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1224250785a.11.1796592983065;
        Sun, 06 Dec 2026 13:36:23 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f52f3sm774315585a.32.2026.12.06.13.36.21
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:36:22 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH] layer.conf: migrate to the new layer format
Date: Sun,  6 Dec 2026 16:36:18 -0500
Message-ID: <20261206213618.7666-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 06 Dec 2026 21:36:34 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5681
Content-Type: text/plain; charset="utf-8"

BitBake now requires LAYERNAME and ignores collections, priorities and
the BBPATH, BBFILES and BBFILES_DYNAMIC settings in layer.conf. Name the
layer meta-rockchip, use the new dependency names, and move the dynamic
layers to dynamic-recipes/<layer name>. Layers that depend on this one
must now name it meta-rockchip.

meta-qt5 has not migrated yet, so its directory assumes it will be
named meta-qt5.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 conf/layer.conf                               | 25 +++----------------
 .../recipes-qt/qt5/qtbase_%.bbappend          |  0
 .../recipes-bsp/u-boot/files/boot.cmd.in      |  0
 .../recipes-bsp/u-boot/files/uboot-rauc.cfg   |  0
 .../recipes-bsp/u-boot/u-boot_%.bbappend      |  0
 .../base-files/base-files_%.bbappend          |  0
 .../recipes-core/base-files/files/fstab       |  0
 .../rauc-bundles/files/development-1.cert.pem |  0
 .../rauc-bundles/files/development-1.key.pem  |  0
 .../rauc-bundles/rockchip-rauc-bundle.bb      |  0
 .../recipes-core/rauc/files/ca.cert.pem       |  0
 .../recipes-core/rauc/files/system.conf       |  0
 .../recipes-core/rauc/rauc-conf.bbappend      |  0
 .../recipes-core/systemd/abd-partition.bb     |  0
 .../systemd/data-partition-overlay_1.0.bb     |  0
 .../systemd/files/25-rootfsA.conf             |  0
 .../systemd/files/35-rootfsB.conf             |  0
 .../recipes-core/systemd/files/45-data.conf   |  0
 .../recipes-core/systemd/files/data.mount     |  0
 .../recipes-core/systemd/files/etc.mount      |  0
 .../recipes-core/systemd/files/home.mount     |  0
 .../recipes-core/systemd/systemd_%.bbappend   |  0
 .../linux/linux-yocto-dev.bbappend            |  0
 23 files changed, 4 insertions(+), 21 deletions(-)
 rename {dynamic-layers/qt5-layer => dynamic-recipes/meta-qt5}/recipes-qt/qt5/qtbase_%.bbappend (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-bsp/u-boot/files/boot.cmd.in (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-bsp/u-boot/files/uboot-rauc.cfg (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-bsp/u-boot/u-boot_%.bbappend (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/base-files/base-files_%.bbappend (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/base-files/files/fstab (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc-bundles/files/development-1.cert.pem (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc-bundles/files/development-1.key.pem (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc/files/ca.cert.pem (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc/files/system.conf (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc/rauc-conf.bbappend (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/abd-partition.bb (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/data-partition-overlay_1.0.bb (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/25-rootfsA.conf (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/35-rootfsB.conf (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/45-data.conf (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/data.mount (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/etc.mount (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/home.mount (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/systemd_%.bbappend (100%)
 rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-kernel/linux/linux-yocto-dev.bbappend (100%)

diff --git a/conf/layer.conf b/conf/layer.conf
index 287c124bbd5e..2af1be58cf6e 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -1,27 +1,10 @@
 # Copyright (C) 2014 NEO-Technologies
 # Released under the MIT license (see COPYING.MIT for the terms)
 
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
-
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "rockchip"
-BBFILE_PATTERN_rockchip = "^${LAYERDIR}/"
-BBFILE_PRIORITY_rockchip = "1"
+LAYERNAME = "meta-rockchip"
 
 # This should only be incremented on significant changes that will
 # cause compatibility issues with other layers
-LAYERVERSION_rockchip = "1"
-LAYERSERIES_COMPAT_rockchip = "blacksail"
-LAYERDEPENDS_rockchip = "core meta-arm"
-
-BBFILES_DYNAMIC += " \
-    qt5-layer:${LAYERDIR}/dynamic-layers/qt5-layer/*/*/*.bb \
-    qt5-layer:${LAYERDIR}/dynamic-layers/qt5-layer/*/*/*.bbappend \
-"
-BBFILES_DYNAMIC += " \
-    rauc:${LAYERDIR}/dynamic-layers/rk-rauc-demo/*/*/*.bb \
-    rauc:${LAYERDIR}/dynamic-layers/rk-rauc-demo/*/*/*.bbappend \
-"
+LAYERVERSION = "1"
+LAYERSERIES_COMPAT = "garburn"
+LAYERDEPENDS = "oe-core meta-arm"
diff --git a/dynamic-layers/qt5-layer/recipes-qt/qt5/qtbase_%.bbappend b/dynamic-recipes/meta-qt5/recipes-qt/qt5/qtbase_%.bbappend
similarity index 100%
rename from dynamic-layers/qt5-layer/recipes-qt/qt5/qtbase_%.bbappend
rename to dynamic-recipes/meta-qt5/recipes-qt/qt5/qtbase_%.bbappend
diff --git a/dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/boot.cmd.in b/dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/boot.cmd.in
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/boot.cmd.in
rename to dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/boot.cmd.in
diff --git a/dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/uboot-rauc.cfg b/dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/uboot-rauc.cfg
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/uboot-rauc.cfg
rename to dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/uboot-rauc.cfg
diff --git a/dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/u-boot_%.bbappend b/dynamic-recipes/meta-rauc/recipes-bsp/u-boot/u-boot_%.bbappend
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/u-boot_%.bbappend
rename to dynamic-recipes/meta-rauc/recipes-bsp/u-boot/u-boot_%.bbappend
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/base-files/base-files_%.bbappend b/dynamic-recipes/meta-rauc/recipes-core/base-files/base-files_%.bbappend
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/base-files/base-files_%.bbappend
rename to dynamic-recipes/meta-rauc/recipes-core/base-files/base-files_%.bbappend
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/base-files/files/fstab b/dynamic-recipes/meta-rauc/recipes-core/base-files/files/fstab
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/base-files/files/fstab
rename to dynamic-recipes/meta-rauc/recipes-core/base-files/files/fstab
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.cert.pem b/dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.cert.pem
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.cert.pem
rename to dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.cert.pem
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.key.pem b/dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.key.pem
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.key.pem
rename to dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.key.pem
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb b/dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb
rename to dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/ca.cert.pem b/dynamic-recipes/meta-rauc/recipes-core/rauc/files/ca.cert.pem
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/ca.cert.pem
rename to dynamic-recipes/meta-rauc/recipes-core/rauc/files/ca.cert.pem
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/system.conf b/dynamic-recipes/meta-rauc/recipes-core/rauc/files/system.conf
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/system.conf
rename to dynamic-recipes/meta-rauc/recipes-core/rauc/files/system.conf
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc/rauc-conf.bbappend b/dynamic-recipes/meta-rauc/recipes-core/rauc/rauc-conf.bbappend
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc/rauc-conf.bbappend
rename to dynamic-recipes/meta-rauc/recipes-core/rauc/rauc-conf.bbappend
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/abd-partition.bb b/dynamic-recipes/meta-rauc/recipes-core/systemd/abd-partition.bb
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/abd-partition.bb
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/abd-partition.bb
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/data-partition-overlay_1.0.bb b/dynamic-recipes/meta-rauc/recipes-core/systemd/data-partition-overlay_1.0.bb
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/data-partition-overlay_1.0.bb
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/data-partition-overlay_1.0.bb
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/25-rootfsA.conf b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/25-rootfsA.conf
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/25-rootfsA.conf
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/25-rootfsA.conf
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/35-rootfsB.conf b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/35-rootfsB.conf
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/35-rootfsB.conf
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/35-rootfsB.conf
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/45-data.conf b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/45-data.conf
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/45-data.conf
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/45-data.conf
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/data.mount b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/data.mount
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/data.mount
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/data.mount
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/etc.mount b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/etc.mount
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/etc.mount
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/etc.mount
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/home.mount b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/home.mount
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/home.mount
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/home.mount
diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/systemd_%.bbappend b/dynamic-recipes/meta-rauc/recipes-core/systemd/systemd_%.bbappend
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/systemd_%.bbappend
rename to dynamic-recipes/meta-rauc/recipes-core/systemd/systemd_%.bbappend
diff --git a/dynamic-layers/rk-rauc-demo/recipes-kernel/linux/linux-yocto-dev.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
similarity index 100%
rename from dynamic-layers/rk-rauc-demo/recipes-kernel/linux/linux-yocto-dev.bbappend
rename to dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
-- 
2.50.0.173.g8b6f19ccfc3a

