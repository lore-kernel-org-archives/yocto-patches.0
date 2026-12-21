Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47706.1797849845917480443
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 21 Dec 2026 02:44:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=DEQ89N9i;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso12435e9.0
        for <yocto-patches@lists.yoctoproject.org>; Mon, 21 Dec 2026 02:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797849844; x=1798454644; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeziCCTFamOoxiEoTJH9G2VtJ4glhNF0xT//+Xb3vck=;
        b=DEQ89N9izEbaoq5pfyVuv1xH8hsw70Y3aWhjNIs4hu+qCs44PU5FcO0AzoELn9nizh
         LoDjWxi17k9OWRTS+tl4sqQgR99gAx52pF77/ur+u37l/fEgrqTnnCCQTDqsygHhDDge
         1UwxcGqSWUSRx23lH0uyO0Uq1KHsMoNyL0NDTYZZZGW/0rK3f64iog2TP/HnNuai/nnx
         dzuEop0aKoadvG5uwD1kM27tgaLvZROTSMQTkiTOcqCwB40FO0SAQAqMEgz2OQbDzpkV
         j/4OxQsU/h4GuAHOyHB5Qg45EPNNMNbRfJfFT44Wmm3ENKhi/EZXmH28yzrMn398uLEc
         QbZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849844; x=1798454644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeziCCTFamOoxiEoTJH9G2VtJ4glhNF0xT//+Xb3vck=;
        b=ZseTSjkJbvzv7vdsq48kOqFX5UtypOEtHN/dmyZXJ915AMV9mgD97btHbpWHml3Q43
         637sQn1lHj9xqC7cJVq/1bsrZs/BXO9bsIt8wzSZIpefY5cuY1993/+Gttr4vGOx3LD/
         ve5fOzqpCIX8hlqlP7+Pz0NvuD8sqv4FPDzZEh76xrj9kESGwRmg1B1lRRyJyErIyLrp
         sr9SkTBxMmc/dO6Vq2V95SjfXMGBQy6VslmWZhkFkwR4A0UO0AZYX36DYbOkNMuywuTW
         xtpoc8zUfuA8r/fJostFofGVWQ/kT1QnF/ve4d9Yoy/6783ghgrGTaeTulN9RnLWxdZ6
         s1sg==
X-Gm-Message-State: AB4q+uFeg7ERMCxsILa+GcTJhWuMbAtF5TS6kPV4LTBIORgcPnHQTug8
	SaEbeot5SpdkXCyXFfcxTDKBucE9JAj+JNvAOD7KYltrHm3JTS7ZBHpPG/RzXTJNzNE7sZfIUcQ
	yGS/TaqY=
X-Gm-Gg: AZFdTZdzS1oyd6ZtA/jouSkhiz6lpyqUoJVCgZxUstFoDI78T4hAufFBnH4T/MWdafT
	5LDHiSrtkpwlmZI3/ngr49Eh1/Z4Rtqw5UE1nOAoUW7wkUSXxHsSrlMZO21XSyDNnrVnJ6U4BpQ
	9hhNqKWJKMDMQoN/d0uzxOfo3dHD0/QhL9ZJGf0EwvBZE2dQszfldHAVE/69WO6jUmzjPo+3YIa
	KE2NDzpNWz/DaQjss+ylXqrH4R1W4khEEPCXfTGN2t5AdTD+wIRhENFDqP6TkOphqPKlSeOKfDr
	WdGnz6sWJl0esPrO1hPrvbvgXKcmq37Plu+SvdAgKa9mJ5W36m6muG6R1iLqBvuK8RFGYB/1hUT
	FVFxp7xVp3HPVgoWmJ0RAtb8zVYmIoCg/lCyV2kH/f+8Qgtb3EY6Fd03s9PWQP74ozLuXXJyF8K
	CMBH58yXOXZ2z6j+P9eIgDT7lOxihycKua5at287zdiQ3KSEagGGnd1lfe0iLgck+s6bLLj5dfD
	5gjcbrEZj8Tcwi9lJvqKO9sj0a8tpMGtPO9ufSfAGTRvyzmRD/pnwqfADMJVqherzbaICN9RxWb
	u5rw+Z4iggjVEDSKggUIg4lJFnLWfyLVar8KoDARViskwNxk2OyXQRpT56o62QhYyoS+QA14ivW
	NQUc9Y9W8ENzM/w/VKnOp4+1jpFYTl+3GXf4DS0bO77N9Ho6hzA==
X-Received: by 2002:a05:600c:6703:b0:4bd:b781:bde9 with SMTP id 5b1f17b1804b1-4bdb781c06amr87448635e9.13.1797849844449;
        Mon, 21 Dec 2026 02:44:04 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm15852325f8f.43.2026.12.21.02.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:44:04 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: yocto-patches@lists.yoctoproject.org
Cc: Yoann Congal <yoann.congal@smile.fr>
Subject: [yocto-autobuilder2][PATCH] schedulers: Use blacksail branch for meta-intel
Date: Mon, 21 Dec 2026 11:43:36 +0100
Message-ID: <20261221104335.596418-2-yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 21 Dec 2026 10:44:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5789
Content-Type: text/plain; charset="utf-8"

From: Yoann Congal <yoann.congal@smile.fr>

meta-intel now has a blacksail branch use it.

Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 schedulers.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/schedulers.py b/schedulers.py
index 99b7464..553e15d 100644
--- a/schedulers.py
+++ b/schedulers.py
@@ -78,6 +78,7 @@ branchdefaults = {
         'branch_bitbake': '2.20',
         'branch_meta-arm': 'blacksail',
         'branch_meta-exein': 'blacksail',
+        'branch_meta-intel': 'blacksail',
         'branch_meta-mingw': 'blacksail',
         'branch_meta-openembedded': 'blacksail',
         'branch_meta-riscv': 'blacksail',
