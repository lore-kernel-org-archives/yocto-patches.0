Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27396.1796021032806514620
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=diPVJ1iK;
 spf=pass (domain: konsulko.com, ip: 209.85.221.50, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4579948f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021031; x=1796625831; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fDVvLYZaP33wj/Z3NIlGowVNI131L5Cxb+XI+sUjnxk=;
        b=diPVJ1iKCbQO8ycWZcbnBRafBPJyy5p0gLNPg6szzR93HNPmG2+fTvWFC5Ra0jLaSX
         9pcKNxr5On0ltn6VzhxriX2RDJE5xYCGXGBD4iTY4WaYI1r+k0lUJw6IeZj1Qg2/y1cn
         X+hko120ZJl8WS1Bi74spXfqIm3D999oO6UCo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021031; x=1796625831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fDVvLYZaP33wj/Z3NIlGowVNI131L5Cxb+XI+sUjnxk=;
        b=qzKEPtkGYwLMsXATquKCL8/noP+SXfhPul/WcMpTuaNPfnOG0Hdv8WVM0kQw9zN1oM
         lmQJyXbGSxKIdELIbr3km2kOC1tOzAGqE+18ihlQehFC0de75hnwv1doiLd5LCdXJAVp
         GPJcseg46u/m/OoAXvdYbZmT4Tln5vK2u++upGoLS97xfmf9Ml6jtrBdm7DdWKHhlq80
         DkTZjYrU9ACphzBfeSRgOMxigFwqcfa5c3GuNWEQDM7o8+n2awFKCIfNY3SM0ttA47hn
         ZlkGgbyS/bOThZLvPH0Meq3YFt8RQ/KuKOpnpgTohUK7Y9kL22rf2O3VD+cztujSQ6y1
         E8DA==
X-Gm-Message-State: APuU4Z/fkFG9Nol0Op9Cjuv3aGEqkq82TuqH/jLgP6ktbLt+0x19tcOZ
	2en+cujFRVD/egpeVglpi+uFmLuyHOBdpeMIkc/DLyMThM7rp73VJc1iHguUnxuFgaX23fh40GR
	lDyPi25U=
X-Gm-Gg: AZFdTZegMUwLSjwYTOPzXDemGDuYuljsPK1raO3Bng1CUe08+RqzDDN4yNFbnNR6eMu
	hk43c07fTdKFsBhG+LD1+86ao1ZtTqKvnc2WBrAFiU6Os3I9gYLANR2vwvFjfYbQWt37IH68PIY
	doRamhqlMaj0xeR5boRKKr/8D9pmsKMij4gY5jpeGbZFur53SnIthKft0LXtEuVktjtx06NJDPx
	R6LCRQgplc2y6mNSoPVnwueQuN9STbrUxtkCi5A+LERrSNBDs6aM1ZqOQn3rxAGLxOgzw5tP/58
	21HZQJoVf+pcVwqvkoN68JabMga1rWpHbcUeWGbJ/SRkGgEsVVbtv2xvG2DS8ZUL/lzv590KdZq
	GhIiO36CVVbwFc77PVfigNqTmh5j1yixtnyUCfNaXlTdMxWaRWOF+NhsNLccj9MgcYvkrkHNSWb
	qa80lacbJFENbe+E6mpNvO7tZ8muCGpRb5qaiAmBKcqIAY5gnNiysjDVc2xzwGcG4gzLIDjMQ4j
	zkNJEojAMRKnWOCbCtLmaLqBX8cX50Ex51qMwD1IjPe5vs1Ef9LHKr85EiYBaHE8HrcEODTn9HO
	GND3emuVBSp/hC0HvonbRmPUy5RS1PbAdOQJvRsJnqPxObZGvIMWkU+X1GHxxX2FjUDXo6leGn7
	Zsqj1/6uqW6DRufkGYoc2mvRwwkSgUYvVhAJaeUOV1uInfxaV7c7x
X-Received: by 2002:a5d:64c9:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4aec8ff24c1mr53778434f8f.49.1796021030991;
        Sun, 29 Nov 2026 22:43:50 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.49
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:49 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 27/27] aide: upgrade 0.19.3 -> 0.19.5
Date: Mon, 30 Nov 2026 08:43:12 +0200
Message-ID: <12c1ddce4f839e37fd0de32f51edaf932c039286.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:44:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5627
Content-Type: text/plain; charset="utf-8"

Release notes:
https://github.com/aide/aide/releases/tag/v0.19.4
https://github.com/aide/aide/releases/tag/v0.19.5

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-ids/aide/{aide_0.19.3.bb => aide_0.19.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename recipes-ids/aide/{aide_0.19.3.bb => aide_0.19.5.bb} (96%)

diff --git a/recipes-ids/aide/aide_0.19.3.bb b/recipes-ids/aide/aide_0.19.5.bb
similarity index 96%
rename from recipes-ids/aide/aide_0.19.3.bb
rename to recipes-ids/aide/aide_0.19.5.bb
index 58aae58..8058148 100644
--- a/recipes-ids/aide/aide_0.19.3.bb
+++ b/recipes-ids/aide/aide_0.19.5.bb
@@ -10,7 +10,7 @@ SRC_URI = "https://github.com/aide/aide/releases/download/v${PV}/${BPN}-${PV}.ta
            file://aide.conf \
 "
 
-SRC_URI[sha256sum] = "6513170bb5b8c22802dd1b72f02d8aa9f432aef2b4470522db03e755212a3f47"
+SRC_URI[sha256sum] = "6b004557e9493048ceb5fa84fb44b904c16e23bed8850dc21316e7c44247a350"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 
-- 
2.47.3

