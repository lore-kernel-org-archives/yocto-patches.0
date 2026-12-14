Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72938.1797247205674384569
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 03:20:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=S8MkHQ9a;
 spf=pass (domain: gmail.com, ip: 209.85.221.54, mailfrom: martin.jansa@gmail.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2110048f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 03:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247204; x=1797852004; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5MTaDaWnBWLXRYK8Hssj0d9/voHA+cH3P3kOPA1oDM=;
        b=S8MkHQ9aa4qQDWWWf5RC5Iy2Hn+pb/E3itcOg3KGSkFjpxD4NehbYnQ/m/LJ+NaLQX
         AtopYB871EkaWhe8G5Zxyuol31QSE3a1JibTLZ+2TYo2jg0GR0FLHgG0trSEhd+VIV/Q
         aMkQoP4xdI3mCy3v7KY67GZWcVfGIEmpIgG1b4TZ5jwiHm/WAChDvr5fg4aDJVMl+U3Z
         sF8aU8/fHfflD+KK9gxEUtU5EjRu0DNtunth3oY7XXkEkkldlopEB19Q2Q0n7Giw0rqT
         bkThIUQh+Hen9Kv0FrOsCFijZjj2X8bhrFjuE15+b84FTpTsN0of3wzqMOYZ2OobEIb6
         qrUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247204; x=1797852004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5MTaDaWnBWLXRYK8Hssj0d9/voHA+cH3P3kOPA1oDM=;
        b=1ZMw4bKCAYk37gcFyuQR1TkTRd54e7zUIUxIBpoBYqQMerjlXWNO5/eiLtvrJAp+FR
         3zI7Yv5L6U1Hu1JYuSjWTFr6oAo+jzHnrIjQ+u2kKXk3k2xsDQD07ImwXsuaSFCNhYBd
         lVWjrNb74RhRAzuRkI44n//0Zg5u0YmkG50zY4qEPExkKOIl6xIC/BACoQoh9wLB5N/A
         wmvpPCqPmYlGzVVNqxriaSJJnWpzZ6EDxUlCjJii0q6CyxblfCuGLNjmC0wUD3CQjt3P
         oW6NXU3Zc5Iqrcq2WJnMExfSUudZ1gdcgQh/DGE3SusaNhwtfTc9Z3Fa+dmv5Pmf5H9K
         RKgg==
X-Gm-Message-State: AB4q+uFAsZxQVrhtb4qIka4ZkuJ9pRNgRP/WUG/ndagE3XhDp17h7ETw
	pc2PwwZJZ+eAaFf98BekYxyGxqJMQDBYDCzZGyXG/NiK7izwTcb70dd1EdUOAE8z
X-Gm-Gg: AZFdTZdudQdHqOhlgKJNVIwc7IVOXuDqgi2nBHzETcuHF6tjmHY4tvT0PfBLoEHlkLf
	RnVY4UnocgHafH4q283iHda358kxlsUYBA+ghq4v98LUHt2pUR9zHDN4QebFvppq8wGcX/ruTRh
	a6/LPRlNk5/JWekNWC7WZNvoRvr3LHDN9CgWWd+RPByE0UVW3mQTlLUA0pJzD2h+s7xcm2Tjqep
	Avam0A72zbAiG0zstgCMcctasAYyujKbiKMfXfy2rVWkTov9fXkTuFoK91KVWrRSnswM7ky/AdI
	zaRRE5TKMQShU7jNNYi7ZzCNVHerE/FV5PDjFXZqIU0Zc2Memo2uEGE3bxGjEipy73HOfXa/A99
	oH5gdxv05HYbuFCbG9hFKOrly+uYoBvre2P/LwOzAga8jVWSBLjDwMWIJAKAupJBPCYy09jbybK
	dawE7lnmUQ9j+gQLlKJiTreoEfrVKWO6BeVTxK9byW/5sui4koEgKD6zL2co/OtbE5+zhE8DXp9
	4PSMCjdbaQnmuk+LlWl4V/d8puxd99xpbfJ/pk7+7MRtja/2QmLA/4fRda6WuU3vm7lHX8hInGh
	Vjdq/rlenhf1hSL23j4YJLOpT4BRlpaQf/MFNHY2F1LJJODiExeW2d2FihLd2GSAqomWF4T5JLv
	LGbn9ijYkFg==
X-Received: by 2002:a5d:5c05:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4e7365e28ffmr4139589f8f.26.1797247203936;
        Mon, 14 Dec 2026 03:20:03 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm9783423f8f.9.2026.12.14.03.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:20:03 -0800 (PST)
From: martin.jansa@gmail.com
To: yocto-patches@lists.yoctoproject.org
Cc: hongxu.jia@windriver.com,
	jiahongxujia@163.com,
	hongxujia83@gmail.com,
	Martin Jansa <martin2.jansa@lgepartner.com>
Subject: [meta-tensorflow][PATCH 1/2] layer.conf: convert to the new layer format
Date: Mon, 14 Dec 2026 12:19:57 +0100
Message-ID: <20261214111958.1651726-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 11:20:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5749
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin2.jansa@lgepartner.com>

Signed-off-by: Martin Jansa <martin2.jansa@lgepartner.com>
---
 conf/layer.conf     | 29 ++++++-----------------------
 conf/layervars.conf |  3 +++
 2 files changed, 9 insertions(+), 23 deletions(-)
 create mode 100644 conf/layervars.conf

diff --git a/conf/layer.conf b/conf/layer.conf
index bad8eb1..e2313ca 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -1,24 +1,7 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH =. "${LAYERDIR}:"
-
-# We have a packages directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "meta-tensorflow"
-BBFILE_PATTERN_meta-tensorflow = "^${LAYERDIR}/"
-BBFILE_PRIORITY_meta-tensorflow = "10"
-
-LAYERVERSION_meta-tensorflow = "1"
-
-LAYERSERIES_COMPAT_meta-tensorflow = "blacksail"
-
-LAYERDEPENDS_meta-tensorflow = " \
-    core \
-    meta-python \
-    openembedded-layer \
+LAYERNAME = "meta-tensorflow"
+LAYERDEPENDS = " \
+    oe-core \
+    meta-oe \
+    meta-oe-python \
 "
-
-LAYER_PATH_meta-tensorflow = "${LAYERDIR}"
-
-NON_MULTILIB_RECIPES:append = " tensorflow tensorflow-lite"
+LAYERSERIES_COMPAT = "garburn"
diff --git a/conf/layervars.conf b/conf/layervars.conf
new file mode 100644
index 0000000..838e554
--- /dev/null
+++ b/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+NON_MULTILIB_RECIPES:append = " tensorflow tensorflow-lite"
