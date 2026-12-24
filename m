Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7952.1798115620175417124
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 04:33:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hPSqJZIB;
 spf=pass (domain: gmail.com, ip: 209.85.219.44, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91c1f548f87so31923486d6.2
        for <yocto-patches@lists.yoctoproject.org>; Thu, 24 Dec 2026 04:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115619; x=1798720419; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5HpAZKJrZuCBLi6FRX6Omzjch/gHccIQPF2cp1iYQ94=;
        b=hPSqJZIB8txJFVufhcv4B8fbI4dDnDGYKwad1f7BDbF8+K+WvQfditq2S8BkNrD2ec
         SJsJGBnE0Vctz+QoVeoo+/ULHilODS/moL0WBpmznsjzVK3w6t5GPbHN8KVa+mbpUyP6
         A5cK+noPkWa42ZRa/QRJWLHeFrjfgdVJ6C6K6CFgBgOYElzp98Dac9CyvWuIhIxDlAm3
         iGkUL3vMkLcD1XebVCTKd7sRa7BGsbBGJsEE6CRzTAdmJjtK9nxi3A8D3Otadx4Y2U4l
         B7knvf3QrC5DaA8AO5nRlPBkYT66At5D+lk6MLBSX5tZyCMmLk1/yQcWl8bPQnmMR27w
         LlnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115619; x=1798720419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5HpAZKJrZuCBLi6FRX6Omzjch/gHccIQPF2cp1iYQ94=;
        b=Ts582ZMSnokl8Su26ZGtAx7bjq6DOZfdGd+vMh9p9XI+RgeJ2ffSKAElOKLaMAqT2X
         ztY0OBoQbOC+01qHrid2LyEob9wQtMqESFkGtUuUUj6xETYWJFEhTXLa1eq46KaSjXjd
         vNsAKE5FmO1hc5a0jpYRl+ah+W/TnaxHPvxjli8nDJq2+CoZa0zUA65cFyAZ7/V9dceF
         jLbF43sEzHC4m95KQ1lz4ssmG6nIcaPLfzQx3mFOPmkkEpNCtf8JrOBWIyErf7EcEhwB
         HjF7l6tSPYK31pQfXQT8JRMvd6stvUepL/6Y4spW54GXbvf/qHHe3s+G6OJwfz8yiuDI
         t9Pw==
X-Gm-Message-State: AB4q+uHR/EiF3Tqnt9sJy6Yw7nnaGY26ZlbcwpsVi7CRPZjkQdeM4M5a
	Tt4nJeOj04Kfda8jfgd+MCcYsWDURLXF73xIUhfFyUk12syQY8JwtXXZwFQ9xCd9
X-Gm-Gg: AZFdTZclNeqmoDZPONIueMbDChOVJypi7G2ChZF/lt1V2BS50YD5ixEYrMTDvgHv2pb
	Sg3WF537wDRzulXmrnCAaCqyc/+U5Xng/WeEP1mAeiuri1Oh3T5ZFJyJd2UakM+wm5X7dmTMu/1
	ypExAX/iZA6GXg+F+S1LZjS5//von9UkNYQohiUnc6c9x8CYNr6uXAUjjmKM7i68OXvh/LlMTjn
	uvkfnN47YHpsrkidj9uZVtYooGqx2t96Jl9k4WDA/fyXsFlSKiEU0BsD3Jecl0CdBruRgrEur81
	uopoRff3xkpOikeEw+eKqieYQrCPcUngaru9HKQj8Wg1ZKTcnskjtwaNyjgY4xjdYmhB3gWlmYl
	hmlni3P9XBsWkiVjd17P0QI/BMsWeB4aSCrN1d+IGVoBKmSkFfaNIwWVINmHrlEZJ6rvKe3zKc3
	C9jmVUK8RNaGrFJeRnBOKzG5gGAZ5OsCUwmKpEIoTlol+O7r+QCHfhPInAfttGhBFjuEvcFVt+r
	Tj6+b9839aBfLLS7Z3wEQuSyL7hfxZEMkt+EYbOuINWjdVf0pyYOWZE283vMSk4pcNyPwynlkwO
	iNAkXx1YQyevE3WblPJAxUkt7pnb637+k3k/itdKn4ihx6Kcnl/BrCo4Myr5mFMBplzjpDqV7If
	9XRTbohpSmTAJbhapopyS+J+Nwj9NDM/l+DtB2edDusON8USBZ4sR
X-Received: by 2002:a05:6214:5711:b0:924:9647:48a0 with SMTP id 6a1803df08f44-9249fabc02amr169132716d6.0.1798115619050;
        Thu, 24 Dec 2026 04:33:39 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm134485496d6.27.2026.12.24.04.33.38
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:33:38 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH] rauc: request overlayfs for the overlay demo
Date: Thu, 24 Dec 2026 07:33:35 -0500
Message-ID: <20261224123335.1622761-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 24 Dec 2026 12:33:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5805
Content-Type: text/plain; charset="utf-8"

The overlay demo mounts /etc and /home with overlayfs. Request it from
linux-yocto and linux-yocto-dev whenever the demo is enabled, rather
than relying on each board's defconfig to include it.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 .../meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend    | 3 +++
 .../meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend      | 2 ++
 2 files changed, 5 insertions(+)
 create mode 100644 dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend

diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
index 1a51380f0db1..0f0e67f4f770 100644
--- a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
+++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
@@ -1 +1,4 @@
 require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if bb.utils.to_boolean(d.getVar('RK_RAUC_DEMO'), False) else ''}
+
+# the overlay demo mounts /etc and /home with overlayfs
+KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
new file mode 100644
index 000000000000..d8fe50f92bf3
--- /dev/null
+++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
@@ -0,0 +1,2 @@
+# the overlay demo mounts /etc and /home with overlayfs
+KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
-- 
2.50.0.173.g8b6f19ccfc3a

