Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30118.1798463234305096201
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 05:07:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ed71jN0X;
 spf=pass (domain: gmail.com, ip: 209.85.222.182, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952968a0784so577631885a.1
        for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463233; x=1799068033; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IIWpDafyP3CjFSbtEYrmRFxLv+3vECqNphgyNmpUZBw=;
        b=Ed71jN0Xs+4lhC+om7X+yd0Evp229JEQr/dyD7acfWkRBWDRlXMt6ET+XXXScu0hjH
         B5h1P+7Iba5N9X5wWUIwKy1ph5sBSC82IsCpG1M+a7bwsLM6w62YbA3Mm8uOGDvz6cqF
         OY2tt0SyXA3wvJWUds4h4+K41NB33+F0VIDDiGDfcRbj+o+NUAZrNveUm60ZG0O2fIOs
         F9SaV5VyDgsTirQdskiVZUH/S1oRVA++kXajeH3l5V1WHib2WT8n4VJcczHzTVDMXHX1
         C2VaGX9xiPkBzuXcVcYSpHJoiYRsePWTsQ5W6XgZZXe0wCU9uPrRjUH4NDQFJG6E9O1U
         D15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463233; x=1799068033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IIWpDafyP3CjFSbtEYrmRFxLv+3vECqNphgyNmpUZBw=;
        b=EXKLL3IRKvcgLX1WrD9UtjYk0rrZ/CHvRse9JuLHW0++zdRfnJ3GPSHcMJMqTpUb1x
         ozLZbu+coWyHxj0BQvJtAiJc7jKk9UpoVE0KlEvM32lTHyS9rW0/3R3Bw2whN8RZpowR
         6s6ZY4nsihx7KuueohSKH91S7m48hA/nmOvmWkTnVpr+fwOhPySb0+1EcAc8Q0QueGsB
         hQ8y2UGmtHmyXdunzKpi8J2lmoZ/FP5c5WK09TUI275VR2o2FVbBkqQdbiDD22DSLLzV
         wtZNsuyH2nt0HdPVcs0SEG9Y+Y5DIsMF/lMjU6ENpC52h8Nc9phqBlOw13NF92fwe31i
         sg4g==
X-Gm-Message-State: AB4q+uFjJwdP+TvfVhNH9QS7kKQ6aT5eoFSlQpcDSZcXOBoQsLfLJ7sI
	c8D1dtWScKKjNyNIc9XQ10QCGuvVsOKL8WTP2/0k5kS7DszB8JNufHoL910Kaq8h
X-Gm-Gg: AZFdTZdeDRIgJ0pxWfdBqmmE67lH12/WjyDxGYVcVTS3e9QmhJ4PwfrRejg4viAUJNa
	p8dp3u4Yr7uk6obr90MHVI0D7BZgmOSZ6FunSx17+5+aAM5c4REqRscenC8hoYiBJSTt2uxgfEI
	OwLgwnlZsiAMYI0vmTj1UU0Ij4se5cpPeSdGBrmebFrrc3n1WsGVgGzqnQ5FIOxabfAof6o8S2c
	mSVFQB6KrcJulr+zdiaZ5RhnDgzjjp/Ma1GOk3vUgmEDau/MmECgUrFphoPlnI8K3ExXVai2m/v
	q9cN3H0XI9AVnjpTGxGIfgIMubJpYzjqukbyXIJSamptj3ecsxmaDBWLz9nBRci6QIghfgYpiBh
	R7FsaQ2T42B/Hpvpoi3uBzO0w9GsfaxAcPL1HlmzVgoY6Ehuy02xlr2AX26pGFH+yU4sEKvs9lz
	Uz4NN89SgHwlM+DBJARQULOIiQ2xa3pU9+FdjltxUBk5GMoObfN0euV905lsxgHCXSEtYUrAnsD
	fknt/zmBBsMZjwB899Ro6olzPTkCdqte/hCdoVXBsYUp2eaCIXE4ug2STEHKtt0F2nEp7vqDvrE
	OQ2AlQA8ZGJAUagZr8y2bruk6R44VRan2S0K2/OFGFAeVFI2OEqA3WHOt71AUpddbT5xhc8fvsl
	eMkGlMlWmj5Yt4tyc6eOEWC0PEUbJDh/2vdWcZZEw20j60gmWflMS
X-Received: by 2002:a05:620a:a49a:b0:949:5c1d:c9ea with SMTP id af79cd13be357-9562d27992amr2838429485a.71.1798463233344;
        Mon, 28 Dec 2026 05:07:13 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm1789675485a.36.2026.12.28.05.07.11
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:07:11 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH] kernel: add the layer's kernel files only for Rockchip machines
Date: Mon, 28 Dec 2026 08:07:09 -0500
Message-ID: <20261228130709.1021787-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 13:07:16 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5830
Content-Type: text/plain; charset="utf-8"

kernel-yocto checksums every FILESEXTRAPATHS directory that holds
configuration fragments, so prepending linux-rockchip/ for every machine
changed linux-yocto's task signatures on other machines too, and
yocto-check-layer's signature test fails. Only Rockchip machines use
these files, so add the directory for them alone.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 recipes-kernel/linux/linux-rockchip.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-kernel/linux/linux-rockchip.inc b/recipes-kernel/linux/linux-rockchip.inc
index cba82aa1c886..b023a3f607de 100644
--- a/recipes-kernel/linux/linux-rockchip.inc
+++ b/recipes-kernel/linux/linux-rockchip.inc
@@ -1,4 +1,4 @@
-FILESEXTRAPATHS:prepend := "${THISDIR}/linux-rockchip:"
+FILESEXTRAPATHS:prepend:rockchip := "${THISDIR}/linux-rockchip:"
 
 # 32-bit devices
 COMPATIBLE_MACHINE:firefly-rk3288 = "firefly-rk3288"
-- 
2.50.0.173.g8b6f19ccfc3a

