Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1548.1798760543356968181
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:42:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AMYpKAop;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560203069c7so100122911cf.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760542; x=1799365342; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kpBoPQ7Nk7tvnRbnAoFQKz1gV5HqPoJLwybzPg0nz44=;
        b=AMYpKAopR7YePFXys8608K7zqahWyE1WS56SJ1vrG9uGwilbn6WJdX6+auegEMdmSs
         L4w6A+KEXWm+ciETvy7o5Y8XKB55EATdUY4LvztxVGZdqW6sSQhCl0P7XQQwCX3ptTn1
         60aXWMZPJPTzIg02QloW9sZNwoX6JTi2zmT8OcKo/5rUJg3kFjoZXtfKE2DrWDM+2JNH
         dlhjFudvgH6LOUiZfq1A0yalESt0ln43pFC4Kqg3losyz19q68PBSVS95bO9ZYK3LIc7
         /ye03OSccyWdPVE+0MBj0sBvM5dCfHeprYezIbhKjXCFH6hgmPRUemvTCOgkB2IEse+6
         9MCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760542; x=1799365342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kpBoPQ7Nk7tvnRbnAoFQKz1gV5HqPoJLwybzPg0nz44=;
        b=ZKu4AZwNis8BmwC3+PPCveG8UVH73dpd2Om0d0S9pNoefhQolI/983qhqlXRFaZEKd
         nxus6c05RtsqRgcGPPzQN/XBIP3pmDugJOLx2FQHWL6V0nj79UHgcAfU3nCOnx+DCZdK
         qRnnIMAZXkOG5mtrbee2ntOdCijZonncckCQJUrpdpJxF3zoQV1ocIVvcDuVmCNMkZTJ
         7WyfSli1IiFqRBAErE3jbH21PaLeZm1jyBBhGt3baKwacayPujAL4+RLfn4EgwuMGkeb
         cQ/lhgbAYkQ+NIXnwa2489i2rua+ZBxFLV0FiP6grnmO8EI9NAVX96cVqjmYI4Y/IreD
         vbbw==
X-Gm-Message-State: AB4q+uEWkjQ5yASF7vnBwN2JTlLaixDXzLuNMO0J5CEv4l0KZZL3EFYa
	/IIle/lOBTA7imwIGDUvhsd+PvHJ+uKLYbrPZJAJceAPwToWgyE5y8rlashT4k7M
X-Gm-Gg: AZFdTZcvd9nZ7wQS01BkDZk7JKEqbz6CpliphGUgXjjXRxGH/ledfveGqgBR4QIzHdV
	07eJz1grh7VqDvmzW2HU8MY/iSB6fJJC0TIeQ4QF01VZ+Vdr90gR68UJ6FI2mhqhaHhsk/ZAhTF
	RWPE8tpuRPehYs2BEWm5I4Fdn0vGE936FXRov5sg3tMGLtG9BQpgIQfVWWM3ZYLmwm/HNtwrvA/
	UpNi9Iyr71hHZZs06pIAwvnqKmkX+PGEl0TA6DQ/DTAA6VES1l9rsGAslk3hhlc8KS97Y14PpKY
	faK2eaV0H6D/PIFUu86BsOvAdAukin3OLWPl6wE9yblV3io9rVRvU/5eoGYio5w2NtTgCqAiJH/
	LVH/Z5x2jQyG2TLemMnFAoteh4CQAvZYwyLJ2y2vLr+xq4fh4lbpMRWIPPyIV+1OQWDffvHiXxe
	1bGaAzMlAhNRjHJMuespOynu7j6LrH3serzJ2gLo0josuusTid7cLAzBUjUrVR4e6/3GOfUm1s9
	1EcR+65FXNFXke2zZgiZFDy9e8vwfDIn3x8RoxkcZFMxkl0uU1r7UW8crw4ZcREUlg7Z9f84BUe
	Am/jdUVJ8sh3+yzzYbheShxX1juqh3xOAer5mG14A+qHWu7e2pIvvVKQWbHHH0y7CeILT/mVag2
	DuG2EN5N4wXksmIaoOpGzBH7eb9AnFol3XOFjEloURYWZKrmKnIGy
X-Received: by 2002:a05:622a:1213:b0:562:4b78:c3d2 with SMTP id d75a77b69052e-5624b78c4ebmr150730261cf.5.1798760542381;
        Thu, 31 Dec 2026 15:42:22 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621e9a9b39sm166312401cf.12.2026.12.31.15.42.19
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:42:20 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 1/2] kernel: add kmeta fragments for the RK356x
Date: Thu, 31 Dec 2026 18:42:11 -0500
Message-ID: <20261231234212.1310644-2-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234212.1310644-1-twoerner@gmail.com>
References: <20261231234212.1310644-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:42:27 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5876
Content-Type: text/plain; charset="utf-8"

These enable a driver for every IP block of the RK3566/RK3568 common SoC
device tree (whether or not a given board enables it), so that a board's
own fragments only add what sits around the SoC. They were drafted with
scripts/dt2kconfig.py and completed by hand.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 .../rockchip-kmeta/bsp/rockchip/rk356x.cfg    | 82 +++++++++++++++++++
 .../rockchip-kmeta/bsp/rockchip/rk356x.scc    |  7 ++
 2 files changed, 89 insertions(+)
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.scc

diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.cfg b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.cfg
new file mode 100644
index 000000000000..0dc88ea52ae3
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.cfg
@@ -0,0 +1,82 @@
+# Clocks; the CPU clock is owned by TF-A and reached through SCMI
+CONFIG_COMMON_CLK_ROCKCHIP=y
+CONFIG_CLK_RK3568=y
+CONFIG_ARM_SCMI_PROTOCOL=y
+CONFIG_ARM_SCMI_TRANSPORT_SMC=y
+CONFIG_COMMON_CLK_SCMI=y
+
+# Pins, GPIO, power and I/O domains, general register files
+CONFIG_PINCTRL_ROCKCHIP=y
+CONFIG_GPIO_ROCKCHIP=y
+CONFIG_ROCKCHIP_PM_DOMAINS=y
+CONFIG_ROCKCHIP_IODOMAIN=y
+CONFIG_ROCKCHIP_GRF=y
+CONFIG_MFD_SYSCON=y
+
+# DMA, IOMMU
+CONFIG_PL330_DMA=y
+CONFIG_ROCKCHIP_IOMMU=y
+
+# CPU idle, frequency, thermal; memory-controller load monitor
+CONFIG_ARM_PSCI_CPUIDLE=y
+CONFIG_ARM_PSCI_CPUIDLE_DOMAIN=y
+CONFIG_CPUFREQ_DT=y
+CONFIG_ROCKCHIP_THERMAL=m
+CONFIG_DEVFREQ_EVENT_ROCKCHIP_DFI=m
+
+# Low-speed peripherals
+CONFIG_SERIAL_8250_DW=y
+CONFIG_I2C_RK3X=y
+CONFIG_SPI_ROCKCHIP=y
+CONFIG_SPI_ROCKCHIP_SFC=m
+CONFIG_PWM_ROCKCHIP=y
+CONFIG_ROCKCHIP_SARADC=m
+CONFIG_DW_WATCHDOG=y
+CONFIG_NVMEM_ROCKCHIP_OTP=y
+CONFIG_HW_RANDOM_ROCKCHIP=y
+
+# SD/SDIO, eMMC, SATA, PCIe
+CONFIG_MMC_DW=y
+CONFIG_MMC_DW_ROCKCHIP=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_PLTFM=y
+CONFIG_MMC_SDHCI_OF_DWCMSHC=y
+CONFIG_ATA=y
+CONFIG_SATA_AHCI_PLATFORM=y
+CONFIG_AHCI_DWC=m
+CONFIG_PCIE_ROCKCHIP_DW_HOST=y
+CONFIG_PHY_ROCKCHIP_NANENG_COMBO_PHY=m
+
+# USB: one DWC3 is OTG, so neither host-only nor gadget-only will do
+CONFIG_USB_DWC3=y
+CONFIG_USB_DWC3_DUAL_ROLE=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_EHCI_HCD_PLATFORM=y
+CONFIG_USB_OHCI_HCD_PLATFORM=y
+CONFIG_PHY_ROCKCHIP_INNO_USB2=y
+
+# Ethernet
+CONFIG_DWMAC_ROCKCHIP=m
+
+# Display and GPU
+CONFIG_DRM_ROCKCHIP=m
+CONFIG_ROCKCHIP_VOP2=y
+CONFIG_ROCKCHIP_DW_HDMI=y
+CONFIG_ROCKCHIP_DW_MIPI_DSI=y
+CONFIG_PHY_ROCKCHIP_INNO_DSIDPHY=m
+CONFIG_DRM_DW_HDMI_I2S_AUDIO=m
+CONFIG_DRM_DW_HDMI_CEC=m
+CONFIG_DRM_PANFROST=m
+
+# Video codecs, 2D, camera
+CONFIG_VIDEO_HANTRO=m
+CONFIG_VIDEO_HANTRO_ROCKCHIP=y
+CONFIG_VIDEO_ROCKCHIP_RGA=m
+CONFIG_VIDEO_ROCKCHIP_CIF=m
+CONFIG_PHY_ROCKCHIP_INNO_CSIDPHY=m
+
+# Audio
+CONFIG_SND_SOC_ROCKCHIP_I2S_TDM=m
+CONFIG_SND_SOC_ROCKCHIP_PDM=m
+CONFIG_SND_SOC_ROCKCHIP_SPDIF=m
+CONFIG_SND_SIMPLE_CARD=m
diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.scc b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.scc
new file mode 100644
index 000000000000..ff5e84d06c1b
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.scc
@@ -0,0 +1,7 @@
+# Drivers for every IP block in the RK3566/RK3568 common SoC device tree
+# (rk356x-base.dtsi), whether or not a given board enables it, so that a
+# board only has to describe what it adds around the SoC.
+include features/pci/pci.scc
+include features/net/stmicro/stmmac.scc
+
+kconf hardware rk356x.cfg
-- 
2.50.0.173.g8b6f19ccfc3a

