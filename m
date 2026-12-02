Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1697.1796253393807573260
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 15:16:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=RJAhRZDO;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so109131345e9.3
        for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796253392; x=1796858192; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnx8PK2JeXGh22uOzJgFMvu9K9nlqwSXCQ/sTeWXcTg=;
        b=RJAhRZDOkytn8qhLhSVrC8FRQuMQqRAbnerLJmVw/X8FN3s9Ye5yxhNjx9iHUVo4/W
         HAr3Y5towstKG9IhLOuYULELLD9lcpwi7FEMPD8MIa6pM0cWA+chL3eGMuac2tcFBMjE
         iNJFdEBx9BAojVHEbtjNAIFwDqKZdPVMKZgUFN/YXQ5+cHNS5YjEqTrgAJUrN5StScQA
         39AVh0cxhJ0ru+fIHiYxSon9CUhQdnz1Hnlw/9QfFV2Q1vqSINQk1X3dsC+NiD2utcLc
         K+eddHL45kTxC41a/oxnDxAm4gYbds0wqU/9bYULyyyTDq3pR4cZ8ProQRtbYxIGEzjr
         CeBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253392; x=1796858192;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnx8PK2JeXGh22uOzJgFMvu9K9nlqwSXCQ/sTeWXcTg=;
        b=tyscu/FIqWTzapT35/fALONhSIYyfTrPF3xXaZLeieHlJVfgfPLEeivCCpqimP8YWh
         vXUNBy6gZyKqEMaRc7EluOJ868pJiBOtea34ofw7SbOWg2Me7+nZz8n0GrwC/VFp9VMA
         RCgBjA8paVr9fDBboe556/M6SeJ2OV3OB8vzpaXZ+KyQcVMCejS12E8OjH7t6kh1XOTF
         BcWT0ctdWw8WHRwPvhFTjCE+N40riDLcblEgLOYYpIT2Ecb/4tsKuUDXjJiC9do9w509
         325R77IYK2Vcd9KE3drHF6jq3WD4NmoBdE2t9tazYr6iGB5+lwXt4fXtj+SRIkIKLKC3
         DA1A==
X-Gm-Message-State: APuU4Z88Vv0N1fHuMNtFW4YYqBaLDY9PB6htDBdmpe7/7vX0bT0hAdAK
	HgG61+OAHHDehsANGdLltLGRF+3Pv9ODQeEYGMyqO8gwkI7Oo/uwfzKOSUbC1lHCOXFw+I5d4FT
	RRPvNbXU=
X-Gm-Gg: AZFdTZfJKYHFzC4/pbNa1SFIf/bEENaHxt0vzwVftZJAqb+5yy4AT1h+Apq4a9d0LCh
	VmSHNVu4p1A1sZMUp6v3cmS7nMZ4cc1Y0ClGzYhcNHW0zoUXhX/7RFaD2OP8T/mm8uYeqXjlR0V
	NJ/h0tMpoCEvDSr3oNJMAWfSiOn0qXtnX6XGb2utwFnQCtM9RmP7BXfTmQK34wPk7SBbHD1TfPU
	7Sn7iA7lHKiRZUyFEwynMzkhjqe5YaPqj3ZbaGiOoTcDk/EsSwQS3hcWj1Vt+nqmXmh5+2CY7vY
	0P1+xF6XQFIhrnFo86qI6CEHUUs7Ld98PVGAscFY1oVrUq8QG3W8sTn5qzSUXQYPdw4aJBxHvBQ
	r7++vWPRK89tKkGevIODrpoBBqmpZaFOhMZqgohoYmXZo07Zid0SbnR1j7Uehls1cDhltinND3v
	aijY2Bg76v9lHG3wh08YREeCHkuIGLzHXsMlK+mWJixud6bmio2ZrBOwgo7zBZaAUt45bUdyOYD
	Acq7SmkEGZOlHbLepMgBKE0I2A1oxtHog9f+T6389svdmFH28JPYjCXjIhWs2Kqhrdsf6aEIwon
	YBbynJ9DxXIpecvq0ohiW0qxZfifvpRS6WHTUIJCBagwZtDgMN3S11wUmks2KNVk9kQvQ9Rp8Iz
	x09uOy4l/GF8dDpgwoBzLw0Zoyy3eVA==
X-Received: by 2002:a05:600c:6296:b0:4bb:c0b7:6caa with SMTP id 5b1f17b1804b1-4bbc0b76d2emr238299025e9.7.1796253392055;
        Wed, 02 Dec 2026 15:16:32 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00f9b2b638fc091846.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:f9b2:b638:fc09:1846])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c77sm24607035e9.2.2026.12.02.15.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:16:31 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: yocto-patches@lists.yoctoproject.org
Cc: Yoann Congal <yoann.congal@smile.fr>
Subject: [yocto-autobuilder2][PATCH] schedulers: add blacksail-nut to branchselector choices
Date: Thu,  3 Dec 2026 00:16:05 +0100
Message-ID: <20261202231605.2010496-1-yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 23:16:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5647
Content-Type: text/plain; charset="utf-8"

From: Yoann Congal <yoann.congal@smile.fr>

This was forgotten in commit 2f57123 (schedulers: Add blacksail-nut
build to the branch selector). Add it now to make the blacksail-nut
choice appear in the Web UI.

Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 schedulers.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/schedulers.py b/schedulers.py
index eeb009b..16a1e16 100644
--- a/schedulers.py
+++ b/schedulers.py
@@ -607,7 +607,7 @@ def parent_scheduler(target):
             name="branchselector",
             default="master",
             label="Release Shortcut Selector",
-            choices=["master", "master-next", "mathieu-next", "antonin-next", "mut", "blacksail", "wrynose", "wrynose-nut", "whinlatter", "whinlatter-nut", "walnascar", "styhead", "scarthgap", "scarthgap-nut", "nanbield", "mickledore", "langdale", "kirkstone", "kirkstone-nut", "honister", "hardknott", "gatesgarth", "dunfell", "zeus", "warrior", "thud", "sumo", "rocko", "pyro", "morty"],
+            choices=["master", "master-next", "mathieu-next", "antonin-next", "mut", "blacksail", "blacksail-nut", "wrynose", "wrynose-nut", "whinlatter", "whinlatter-nut", "walnascar", "styhead", "scarthgap", "scarthgap-nut", "nanbield", "mickledore", "langdale", "kirkstone", "kirkstone-nut", "honister", "hardknott", "gatesgarth", "dunfell", "zeus", "warrior", "thud", "sumo", "rocko", "pyro", "morty"],
             selectors=branchdefaults),
         util.BooleanParameter(
             name="swat_monitor",
