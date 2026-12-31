Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1580.1798760510673972415
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YkDX8fMw;
 spf=pass (domain: gmail.com, ip: 209.85.160.176, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56073bddeb9so90588971cf.0
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760510; x=1799365310; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rzzk4KyMdd/fJnLMbZ5BC0gLFR5T6Y6+8oAt1JzCxRE=;
        b=YkDX8fMwqDx+/s2zwdl27NW/Py7tbSVdcbAzLjuMFEGh13rl7q0weW8ukxriqfREWY
         6ggDN7+awQS/GytIZ+AZHKLjtWPt2kOfDGiAU5An1ySbnWlG1Bd+qjbOArij5eMfU+yx
         a/ixxgjzjBY0bnL1tG2WFx/NE2RIYGHXGU+AvAVva8tdWK0yveDZF3sb8GkocfrLi6T5
         W4cABfWpoNkki/tQkAEyy3CbJoZcCYjK9apH20OHql7hTACGromsbbzsczbj0TpyD8Rt
         dBrLT7tu6mkK7bgpiPLqeOy9oPdnZYxyPQ8sGvA7FdrP/LQg+11dXahjxTLz/KIsQiXr
         itBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760510; x=1799365310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rzzk4KyMdd/fJnLMbZ5BC0gLFR5T6Y6+8oAt1JzCxRE=;
        b=l8PoZNtw5CB0vZexDrUVeOGCMpRIPI+RcmoKHLeb9w6zjp3c2ed08YTT+hjoqkxaJx
         x3c9jSod4fhEvLMcmxI3v7EDGixpZM5+0uzIgdAcf/e195uX3DVx746mf/HBi2JmaRYh
         uIY41DIFtgvOC1CQ1dnhvnIoiePs75FtNzGVt8/k4idOOMETRiTtqeZvcZ6+gUlSGNEs
         srn3wNXU4iRBiUg/WEbex1/bzsN2QKq0y8vOIlrfJuX5I9nWcmq/Sl7jFybVpkhgszAs
         9ycikXz45U7iSOwb8AyJhhp4B8238BBJ0+kQSEYRM1M3It/2hOUw+maStCallM5i+cYw
         ke0Q==
X-Gm-Message-State: AB4q+uHtOgdAMfLW1VyXFUGwbxBpE0dy9m3omaN4NRbGc4wIWeKOEJzZ
	57aT8J3DpSA2NeHmrnoQ/VCxMpCczBeFZab4h6wSTmTCpBlGEhI7REqFJpNiZ7Yr
X-Gm-Gg: AZFdTZcVJQQCp88tJdOBifb6YPYXvPeXl0BK3i2qZFp84h7XBxCb17qRxsVpe6L7Qn4
	8CNycbvLH4A8IKV3hv9BrMQiA6cINww/mEVZSbkcQpNkazdMuNWagpeZXR2vKsN2vFeMMrYqKkl
	LjLJx2Dx0C26zd2KCKatCUFlbDdh6IKzdZpIMC9SrT3Gjqae6zMKtd835rRNdUvfGFc9WCiRqNR
	t0oEDpMcNLO5lCbXk7kkuviTtttlbujUHmS872JCpWbY/ouOLkaiOal5pimaMVUBL2+MJP4RCYW
	7Sfa8lob7GW1zR7tykHByaNQfcRT28r3pMh+Y+rUSj3DP2AyEyy6jvRnmqB34Pb8rhh+GaAl+Ba
	ih2Gj4NFfGQVL88ldRSBecwwAZ+eIFUNBkGTG800m/CKb8XT53+038ny96SUOMfBG+Ou9o5LwLe
	um5bb9Ao328Z5+kiwqxkmm/GoOucM3OGx4AboyrE4z67zfL2wjIgnw3Q9a9Mfh5IhF3tZ8fVPMT
	jyr0woo1l19sIPBNrrNzN0XZYLD3/GrzKnVHjPd/1PN2Wrs40CiVpoasDChsV0dehZkJhGvHZQw
	4p89uTW0Ug5fgOS1U/po998bJbXhsGrQE7TgjFqHJZJ7Bkj3pAi7K7f3hYZyvkGcG8lKFTBRrV7
	v7EY8KQ/u0wBGgCGQm9zjHpb1/mPSHiTo1Y6obkKnoGUVWsJpnoB2SA==
X-Received: by 2002:a05:622a:1ba6:b0:536:5880:18d4 with SMTP id d75a77b69052e-5608f448af4mr460065411cf.11.1798760509770;
        Thu, 31 Dec 2026 15:41:49 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.46
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:47 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 5/8] kernel: add kmeta policy for Rockchip boards
Date: Thu, 31 Dec 2026 18:41:26 -0500
Message-ID: <20261231234129.1310423-6-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5871
Content-Type: text/plain; charset="utf-8"

Users of a board expect tickless idle, printk timestamps, USB storage,
and (on arm64) KVM and 32-bit compat, but no Yocto kernel type provides
them. This adds them and a few similar items (using kernel-cache
features only) to the standard, developer, and preempt-rt types; any
other type (tiny included) brings its own policy. BSP .scc descriptions
include it ahead of the hardware fragments, so it cannot override them.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README                                        |  9 +++++++++
 .../bsp/rockchip/rockchip-features.scc        | 20 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-features.scc

diff --git a/README b/README
index 414dfceb6100..08f26708c606 100644
--- a/README
+++ b/README
@@ -275,6 +275,15 @@ Notes:
 	Rockchip machine: with the in-kernel defconfig it would build a
 	kernel without PREEMPT_RT.
 
+	A BSP .scc description is applied in this order: the kernel type; a
+	few kernel-cache features every Rockchip board gets with the
+	"standard", "developer", and "preempt-rt" types
+	(bsp/rockchip/rockchip-features.scc); then the hardware fragments,
+	from the Rockchip family through the SoC to the board. A board has
+	one BSP .scc description for every kernel type, and the one for the
+	selected type is composed at build time. Changing the hardware
+	fragments can stop a board booting.
+
 	To add or remove options on top, use the usual linux-yocto mechanisms:
 	kernel-cache features in KERNEL_FEATURES, or .cfg fragments added to
 	linux-yocto's SRC_URI from a bbappend in your own layer. Both are
diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-features.scc b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-features.scc
new file mode 100644
index 000000000000..2bc627761213
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-features.scc
@@ -0,0 +1,20 @@
+# Policy every Rockchip board in this layer gets on top of the standard,
+# developer and preempt-rt kernel types, taken only from yocto-kernel-cache.
+# Any other kernel type brings its own policy, so it gets none of this.
+# BSP .scc descriptions include it after the kernel type and before the
+# hardware, so that the hardware fragments always have the last word.
+if [ "$KTYPE" = "standard" ] || [ "$KTYPE" = "developer" ] || [ "$KTYPE" = "preempt-rt" ]; then
+include cfg/timer/no_hz.scc
+include cfg/debug/printk/debug-printk-time.scc
+include cfg/usb-mass-storage.scc
+include features/usb/usb-configfs.scc
+include features/usb-net/usb-net.scc
+include features/i2c/i2cdev.scc
+include features/spi/spidev.scc
+include features/power/cpu_freq_stat.scc
+
+if [ "$KARCH" = "arm64" ]; then
+include arch/arm/32bit-compat.scc
+include features/kvm/qemu-kvm-enable.scc
+fi
+fi
-- 
2.50.0.173.g8b6f19ccfc3a

