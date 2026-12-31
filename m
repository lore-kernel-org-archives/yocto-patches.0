Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1578.1798760507434941265
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qylL2QXc;
 spf=pass (domain: gmail.com, ip: 209.85.160.172, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5603d476bc8so95514311cf.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760506; x=1799365306; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LppEPx1SvyWZ82hXR9y/h9oeGcJtZ7t3tdz/Xt2pg9s=;
        b=qylL2QXcsC9wyrvnt7gra7lEQiyusbVW7ibh7hQRgWRTecD9onij2WRkzFySCXo+X5
         Kg++lF0i6mUma+gWGnG0KyOHwWpv62NnUYPHWxO0fF77yaWLyHBBAE10Hbo3/RfDMT9L
         baQ0T//XdAEdIA4z+jBlraJJoTSBA7qhGGnFpIdWK7zl/kuQH7FtDLbH0UVEFilvinfm
         6ahbIWtfKwWpNGX9bNWBvcePVrPCSGyyrhjio9XIbGgGzisEkf/OQQen/AQnUPapqQ+Z
         PpCP3DMFab3Ji2im9SoAaBuHH9bzvNrH5jnXUa90iUyuyN2niafi8Bx+x+5BpwD80opv
         qxmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760506; x=1799365306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LppEPx1SvyWZ82hXR9y/h9oeGcJtZ7t3tdz/Xt2pg9s=;
        b=Q1OFOZ05l9xy3A7wpZdZ7LPS8Qx9gzNZ5xIiNMdQUrZACqazbqVikN9tpxw666G1t5
         jZvnT4YBwiOic5hQ+2OP7yEmSMooMahnyGkzzceR+r7DvS0XLaStk1GwHHqMRMwKP/sC
         apgDtloiO8Qj+I63CU0jeBhi/vsmBbdtKHzsd7k2TxcJYnwNfvBmZ9RNGcA92lAhog9F
         HOkkeMVwu5XOXnPJU9lOL8GK7c7KdJTf/RCgiCp4kO/icGdxPWnST4LeUl3azNq11/z7
         SbcUicBdzmuERAboWzB4jP7n0takebhzDPzwhCKn9Hos0s8h/CFW8S+66bNwPiEMuu9J
         V9eg==
X-Gm-Message-State: AB4q+uGjT9WYyfA41fAsqfEmoCcP/K3Wv8SaKpIQUoRYRcsDHpGoST9E
	fJwKPNctujlXaMwJY0OoCMnvz44tO7eF3BzYevdl3Er5b4HDk8Hw5uuAZqNcwwTG
X-Gm-Gg: AZFdTZfPCk4w/RW8+hnn4o71Sm50Qp2SKfST1L2/gXisoMyIUot4vqtOwD0XcuKAO0w
	iWzX/u/udywUFPxzzTQnZnIdD+aXaghv7SxP4/rgXAN6mBRqI+gYoChGjvfOXHtHGvaPWu75kwh
	Woe9QU5ly6I5K8p6bF8FuIU6S1SlJNrSVCrKHeftkZHJOYydA9xxVo4NqRALeOnue35R4iQIzCY
	jz9P55ZntqPCBNYAIotxz30UNxjKzCAbUnbvcnCsaFttv6/uz4sdpWpNZEiwm3E8zY+2DBu/tbS
	StYqso5Yc8eDqe16VSeCKFuvhiGQ5E0cQc2h1to25umEc4S2naujqpF+P21Xufc/HKwNF7y1k7G
	g+Ze7Y8YFSHhahki30v9lx3lBucF5dOkONi8mlAbo9TbkMsQLBap6qjkMvhb3lk7iCAfKPYY+pO
	qFwv0iQgNFdqaiWPPIw3ZsVQA44slCx7vKMechKcObF3tDU4JO3H2a2oeJNBbDB7Jna6x0mlZkG
	VGkxk6VvYxTctDof48uKMpWfCwhGGgSY5VRsx27El5BAP5J0zmoIuZcbsg9c3B+7ra6PYXhEbMj
	d4yNGLEP8e5ntZt1XFsBsojIKKYR9jOGBdUBEj7+YzXaAy93mgEtCBFn/YOArSBUJerrpPky7xq
	/M/6L76S494KfgTgX7elGYcomdIU33/TLkJ4Ux13cMsk30+D8umDH
X-Received: by 2002:a05:622a:a88a:b0:562:3003:4a2 with SMTP id d75a77b69052e-56230030558mr292092611cf.66.1798760506494;
        Thu, 31 Dec 2026 15:41:46 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.42
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:43 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 4/8] kernel: add kmeta hardware fragments for Rockchip
Date: Thu, 31 Dec 2026 18:41:25 -0500
Message-ID: <20261231234129.1310423-5-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5870
Content-Type: text/plain; charset="utf-8"

These describe what every Rockchip board needs whatever its SoC: the
platform, the frameworks its SoC drivers require, the serial console,
the ext4 root filesystem of this layer's images, and CMA (for the
display, video, and GPU blocks).

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 .../bsp/rockchip/rockchip-arm64.cfg           |  6 ++++
 .../rockchip-kmeta/bsp/rockchip/rockchip.cfg  | 34 +++++++++++++++++++
 .../rockchip-kmeta/bsp/rockchip/rockchip.scc  | 27 +++++++++++++++
 3 files changed, 67 insertions(+)
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-arm64.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.scc

diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-arm64.cfg b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-arm64.cfg
new file mode 100644
index 000000000000..ba6fe4b5dd73
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-arm64.cfg
@@ -0,0 +1,6 @@
+# Every 64-bit Rockchip SoC has the ARMv8 cryptography extensions.
+CONFIG_CRYPTO_AES_ARM64_CE_BLK=y
+CONFIG_CRYPTO_AES_ARM64_CE_CCM=y
+CONFIG_CRYPTO_GHASH_ARM64_CE=y
+CONFIG_CRYPTO_AES_ARM64_BS=m
+CONFIG_CRYPTO_AES_ARM64_NEON_BLK=m
diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.cfg b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.cfg
new file mode 100644
index 000000000000..388786cbd631
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.cfg
@@ -0,0 +1,34 @@
+CONFIG_ARCH_ROCKCHIP=y
+
+# Frameworks the SoC drivers require
+CONFIG_REGULATOR=y
+CONFIG_NVMEM=y
+CONFIG_IIO=y
+CONFIG_THERMAL=y
+CONFIG_THERMAL_OF=y
+CONFIG_CPU_THERMAL=y
+CONFIG_PM_DEVFREQ=y
+CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND=y
+CONFIG_DEVFREQ_THERMAL=y
+CONFIG_PM_DEVFREQ_EVENT=y
+CONFIG_HW_RANDOM=y
+CONFIG_WATCHDOG=y
+CONFIG_INPUT_MISC=y
+CONFIG_EXTCON=y
+CONFIG_DRM=m
+CONFIG_SOUND=m
+CONFIG_SND=m
+CONFIG_SND_SOC=m
+CONFIG_MEDIA_PLATFORM_SUPPORT=y
+CONFIG_MEDIA_PLATFORM_DRIVERS=y
+CONFIG_V4L_PLATFORM_DRIVERS=y
+CONFIG_V4L_MEM2MEM_DRIVERS=y
+
+# Every Rockchip SoC has at least one OTG port; a modular gadget core
+# would rule out dual-role for a built-in controller driver.
+CONFIG_USB_GADGET=y
+
+# The display, video and GPU blocks need physically contiguous buffers.
+CONFIG_CMA=y
+CONFIG_DMA_CMA=y
+CONFIG_CMA_SIZE_MBYTES=32
diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.scc b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.scc
new file mode 100644
index 000000000000..aee90d774d15
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.scc
@@ -0,0 +1,27 @@
+# What every Rockchip board in this layer needs, whatever its SoC: the
+# platform, the frameworks its SoC drivers require, and what booting this
+# layer's images takes. Policy belongs in rockchip-features.scc.
+
+# yocto-kernel-cache leaves each of these to the BSP to request.
+include cfg/8250.scc
+include cfg/timer/rtc.scc
+include cfg/dmaengine.scc
+# the root filesystem of this layer's images
+include cfg/fs/ext4.scc
+
+include features/mmc/mmc-block.scc
+include features/usb/usb-base.scc
+include features/usb/ehci-hcd.scc
+include features/usb/ohci-hcd.scc
+include features/i2c/i2c.scc
+include features/spi/spi.scc
+include features/leds/leds.scc
+include features/pwm/pwm.scc
+include features/power/arm.scc
+include features/media/media.scc
+
+# Last, so that these win over the defaults of the features above.
+kconf hardware rockchip.cfg
+if [ "$KARCH" = "arm64" ]; then
+	kconf hardware rockchip-arm64.cfg
+fi
-- 
2.50.0.173.g8b6f19ccfc3a

