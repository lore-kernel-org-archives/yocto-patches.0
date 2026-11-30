Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27379.1796021013105275398
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kklMLGdO;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6316241f8f.2
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021011; x=1796625811; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Pae6RFNR2q3ii7svaUCNqB7Jqt+r2pydhwioMfIw8+I=;
        b=kklMLGdOEFl5cHE3KVYvhG+TgG6umFxjIIod1q0/15YXE167wQtxfOrJOzc9Lh/GTc
         zhXb2gmcgazfjGO9PwNGEyWUXEBpCsnT4RExmzxigdukcQtziVaXP87mTRB+/b+peg7J
         N9MrrJAKijuUPaB0JEX68sAjYO/aNEoXW/BEg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021011; x=1796625811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Pae6RFNR2q3ii7svaUCNqB7Jqt+r2pydhwioMfIw8+I=;
        b=uM7WrZXk+i8C/NbXAMrstInmvbfJjr/0n7lOcHC5fYtbxxu7Dhz2TPpZ+NqY+Bk+RT
         HJVBMXiO781E6eUIqBrt4SweoK+isBwg/FZ/C5TNfwuQh8OEcZzy6O6VglygPebJq4V6
         cqnT0MVCqjJ4OOVoS///DF3UX8mmcpFyB/D7UqEg3ubTTwikLLJp/6z4Wuuu0usxt/lM
         ogrIc06Qh2fuyPiFs8ve2bMviAk41uoZtE/tmWaKFh5vT3Z2INnO2JvUazt4CVmk//ni
         vfOochjbxL27AYKhdQsRrlp3e3TCmOmEtYKZQjOODkraMpDDxNDArBMZjKf96TfVjoSs
         v+Lg==
X-Gm-Message-State: APuU4Z9OO9FwLitPRDiGlJb8tUkijbN4ibByS/+MBoIWLCtYCG/SO+vO
	aIF+ng6gGIPGt+hJiJwN46M2QWxz5nwNrQNwe18Go8MgYztoO2l7fnT0iCxKJRL+k+2xaE6Tr2f
	y5vXPlxM=
X-Gm-Gg: AZFdTZcMoXTqhwoXO+BL1NsalVy+A4Scv0XHOYv83nXzXt0TbW6/fNsQpWZt0HZODJJ
	4seAKeoSpfAxyYT7RhlpnU0lE5wdeAUheyr8avSUsbsbGkHKx3j+U8lLCzrv/bChoYtLyTiZ4Rd
	fnpO8FqvrqXU+egWYbMNdbIFvoIVo+VEDAfoInF28HOJsg+RECzB3WFIWQ8JXm5loyI8cUgEwtR
	pRtM0EdkN7dz8yNzWnpoe4rsOElS/HlgH+/phDUnsxT1FfnyvevzYucXlbR1PgAMgBbe2/AUz7T
	K38XRf4R0QsZLvQbsqUmvKUpae0azFlk+Sz5Il1370VEV1Ys+NHoD7ZcdOUSkmnBf5kS/V8Dd6R
	BK4ZGoe5Xf5Y8LUstWy3irwRnDK8YqXqCMuZF4/sJN0Cp3LQca9QTyGeZU+6yPDkweKp8YRKJ0Y
	ygSChVr85IeppRZC6ItMRcjpiAcZJG57nmH4AaV4akOYKKFE3qoz8tOh9IxFHSkYnn/Gp3efWK3
	aNJ7ISyWD3hObGmtckhCOfyqO2Xm5wlSu3Qw0rikSuzsCjv+0iegwYDa2Gm9vy1plIH5JtTgDW+
	CLKdZ0AcAaGMdaIrrkFym690Z1C53esSDpsJ41H0d+n2aNcy2PFg84JDCkJfx+L1+WizKwgMHGq
	0gnyj0j4wtBNPHfR6/96LGeL2Wux1bA==
X-Received: by 2002:a05:6000:2586:b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4b7760c713cmr39772574f8f.4.1796021011258;
        Sun, 29 Nov 2026 22:43:31 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.30
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:30 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 02/27] swtpm: Add missing useradd inherit
Date: Mon, 30 Nov 2026 08:42:47 +0200
Message-ID: <7e7c2b499b2e2867e7e51e0b8d9bac3264ce96e0.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5602
Content-Type: text/plain; charset="utf-8"

The swtpm recipe has USERADD and GROUPADD definitions, but has never
inherited the useradd bbclass, fix that.

Reported-by: Ehsan Emami <ehsan@emami.net>
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb b/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb
index 7a538da..b67913b 100644
--- a/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb
+++ b/meta-tpm/recipes-tpm/swtpm/swtpm_0.8.1.bb
@@ -13,7 +13,7 @@ PE = "1"
 S = "${WORKDIR}/git"
 
 PARALLEL_MAKE = ""
-inherit autotools pkgconfig perlnative
+inherit autotools pkgconfig perlnative useradd
 
 TSS_USER="tss"
 TSS_GROUP="tss"
-- 
2.47.3

