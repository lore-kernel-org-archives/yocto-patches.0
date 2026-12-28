Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29277.1798460013169149687
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 04:13:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PfcPjO/A;
 spf=pass (domain: gmail.com, ip: 209.85.160.170, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fd7f75ff2so54175941cf.2
        for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 04:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460012; x=1799064812; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DNgEhF4eiytcnP1L3UpbwAsSTBriROABMlRLQTija0=;
        b=PfcPjO/AWhqG9cXczpPPHlXvqED25KnDV8lmhNdI5/WuUKuAKTxTzAczoQ3uaomaT4
         Qerj9wSmAIWEawbfqPjT9wmyJWLhRfYVe6QD61XHqX9J380oO51dUAZsg6RUjMbFOz/0
         1pKQeTVxjTQ9gWOFp68/XGGYQLdqNTWCsCLK6EfEdWPqy/fr04j3jg7BJoKgBdxefCdt
         6mqipwbzJ5LP6dDyfFURppejSoaAnESpfhSYs18C0lDtw9t9lmSNog9XKOvtkb1GKfIR
         pwoxobCoJnj31tJj67vpabsZntOq7JBTgYyW9FvxVbJTgsefcSICNoyBT/pom5Lx7eKg
         4UuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460012; x=1799064812;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/DNgEhF4eiytcnP1L3UpbwAsSTBriROABMlRLQTija0=;
        b=dp9I1jgl3Nf3CQPsEzsLLa4EAqH7u0DiI6QYSVHg7o1at1+CO5a8VaR02nB69DG4SX
         mjU+ab5TwAFtqrpp3eLF5gXI28sNtO6Y92lc4XeWrPenDdMPjMrBqLmj+cIJkkqdx3ah
         31bp7PjokM9mUbfzNIOakHarIkwqPKFbUqOhmOv87JcVT9m0KZmKRAXad8wv9mDQczg3
         02k1d4BoWiw77JAdHwQQPjqTo3O8JPkj+yarlus34DDOU7HZxCyq3jOyrlyAH5dQ748G
         Ol6Gay6o6Iopw7JYlPUofuNE3AU9af6JOGHSANwKrw7dFNsz0mDJdFiSiuf3gk00lKDI
         zsVA==
X-Gm-Message-State: AB4q+uHkZBXf/fzosw3viv9CQ8ucoDEaI8Ih92k21F7rAfSH3FthivPc
	6XNWYbMisQZDizfH3IE/XrZ+oXiXo5rEMTuXE8UifM/ypx6gPIGwzDb6loVBpO8i
X-Gm-Gg: AZFdTZd7Hs85GkQ//CbP0f5yonutSPlZJjuL7cfjddXR9jWN8UZifYnQWtIRWcwM8QI
	xzGhq2xFhxxfFo7BUCxxcWiVwTi2C0/s2VcSxro5jPIa2hzr7jnx0FBRre9C+Rlanyonux4CJhK
	92rdfR3Wr9e4i0ua3GvZdgYiIuCDKS3ILi7HPz67ToOw9JzeQk1RgPF9UYUj99kbb6GOtEa4mz/
	FCxapKR5CQc3DesvMRIb07fYcOTg+Yuaz7qiy4Or8jUBku/lVpmkpFqjoEgD7ZI+0xQXsqUy2Lw
	0f+nXGflDuNAqw1a4Eb3P552lQgeSYpTlNMicIOA5iq8St9hGtHxwnn1YqrRJJ0PFwOVY1Jy89l
	pQ90+JGKrEde8ppnMHE+nfJkurfp7AaaRjvYhhumSAmi6wrbvrV5nfwBydubiq3WkDIsQyVlARo
	xsrz4f3wJ7CViChx3/a5sKfWGnIMjKDhX4ZrIa1TP/mbGDg2425MGgv9sOSFcoMIjsZQkv072DI
	m/+9e8lupgQ/OZqM9KC1BGBREu8u+jIF8OBL7o83wPAKpyiNOYn//bdQmfDki7raLCwBdO6EWnV
	DWQg2Yfj0MVyoOWyNQXgWq8JGjJPAHLkqhQkhb6RiY9IthzJRbhtFNUT18aFe0oiijRzTt8xJJj
	mQhf/7umAWkoEkjbETSlFIfnqHd+Ke/hIiW2EOJvnYAz+0KOH4n90
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr341215341cf.7.1798460011671;
        Mon, 28 Dec 2026 04:13:31 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm208778501cf.22.2026.12.28.04.13.29
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:13:30 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH] treewide: use booleans for on/off variables
Date: Mon, 28 Dec 2026 07:13:28 -0500
Message-ID: <20261228121328.1016753-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 12:13:34 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5829
Content-Type: text/plain; charset="utf-8"

The layer's on/off variables disagreed about what counts as true: some
accepted "1" or "yes", others only "1", and those failed to parse or
silently did nothing when set to True. Set them to True or False and
read them with d.getBool(), so any other value now stops parsing with an
error naming the variable; configurations that use "1" or "yes" need
updating. ALLOW_EMPTY in the rkbin recipes becomes True as well.
UBOOT_EXTLINUX stays "1", since OE-Core still compares it with that
string.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README                                        | 21 ++++++++++---------
 conf/machine/include/px30.inc                 |  2 +-
 conf/machine/include/rk3066.inc               |  4 ++--
 conf/machine/include/rk3188.inc               |  4 ++--
 conf/machine/include/rk3288.inc               |  4 ++--
 conf/machine/include/rk3308.inc               | 10 ++++-----
 conf/machine/include/rk3328.inc               |  2 +-
 conf/machine/include/rk3399.inc               |  2 +-
 conf/machine/include/rk3566.inc               |  4 ++--
 conf/machine/include/rk3568.inc               |  4 ++--
 conf/machine/include/rk3588s.inc              |  4 ++--
 conf/machine/include/rockchip-defaults.inc    |  6 +++---
 conf/machine/include/rockchip-extlinux.inc    |  6 +++---
 conf/machine/include/rockchip-rauc.inc        |  4 ++--
 conf/machine/include/rockchip-wic.inc         |  4 ++--
 .../linux/linux-yocto-dev.bbappend            |  4 ++--
 .../linux/linux-yocto_%.bbappend              |  2 +-
 recipes-bsp/rkbin/rk3308-rkbin_git.bb         |  2 +-
 recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb   | 16 +++++++-------
 recipes-bsp/rkbin/rockchip-rkbin.inc          |  2 +-
 recipes-bsp/u-boot/u-boot_%.bbappend          |  4 ++--
 recipes-graphics/mesa/mesa.bbappend           |  2 +-
 recipes-kernel/linux/linux-rockchip.inc       |  2 +-
 .../gstreamer1.0-plugins-bad_%.bbappend       |  2 +-
 24 files changed, 59 insertions(+), 58 deletions(-)

diff --git a/README b/README
index 3e4c94044235..4bd3d03a2c2e 100644
--- a/README
+++ b/README
@@ -75,9 +75,9 @@ Notes:
 
 	If you wish to use a configuration for the DDR binary blob provided in
 	rockchip-rkbin-ddr recipe that differs from the default, you can set the
-	RKBIN_DDR_RECONFIGURE variable to 1 for your machine, e.g.:
+	RKBIN_DDR_RECONFIGURE variable to True for your machine, e.g.:
 
-		RKBIN_DDR_RECONFIGURE:my-machine = "1"
+		RKBIN_DDR_RECONFIGURE:my-machine = True
 
 	You will need to provide your custom ddrbin_param.txt via your bbappend, e.g.
 	your ddrbin_param in
@@ -108,7 +108,7 @@ Notes:
 	If, however, the user would prefer to use the latest binary ddr
 	initializer from rkbin, simply set:
 
-		RKBIN_RK3308_LATEST = "1"
+		RKBIN_RK3308_LATEST = True
 	
 	in the configuration (e.g. conf/local.conf).
 
@@ -134,7 +134,7 @@ Notes:
 	- enable 'systemd' as your init system
 	- add the meta-rauc layer to your build (with the corresponding branch)
 	- add 'rauc' to your DISTRO_FEATURES
-	- enable RK_RAUC_DEMO in your config
+	- set RK_RAUC_DEMO = True in your config
 
 	If you wish to implement your own RAUC update without using the example from
 	this layer, perform the same steps as above except for the step enabling
@@ -166,7 +166,7 @@ Notes:
 	making use of this mechanism. To enable the demo included in this layer
 	RAUC must be enabled, then also enable:
 
-		RK_OVERLAY_DEMO
+		RK_OVERLAY_DEMO = True
 
 	This demo includes overlays for both the /etc and /home directories.
 	With these overlays in place, you can change a user's password, or add
@@ -202,7 +202,7 @@ Notes:
 
 	If you wish to NOT build those plugins anymore, you can set
 
-		ENABLE_STATELESS_VPU_GST = "0"
+		ENABLE_STATELESS_VPU_GST = False
 
 	in any appropriate conf file (or in a
 	gstreamer1.0-plugins-bad_%.bbappend in your own layer).
@@ -216,8 +216,9 @@ Notes:
 
 	When generating an image, the BSP code needs to know whether or not to
 	package the kernel pieces as a fitImage or not. By default it is assumed
-	most MACHINEs will use the fitImage format. Otherwise disable the
-	RK_KERNEL_FITIMAGE variable boolean to indicate otherwise.
+	most MACHINEs will use the fitImage format. Otherwise set:
+
+		RK_KERNEL_FITIMAGE = False
 
 	NOTE: this variable must be set before any include/require in the
 	      machine configuration file
@@ -232,7 +233,7 @@ Notes:
 	This NPU is an AI hardware-accelerator. You can enable its support by
 	setting:
 
-		ENABLE_UPSTREAM_RKNPU = "1"
+		ENABLE_UPSTREAM_RKNPU = True
 
 	in the configuration (e.g. conf/local.conf). It only takes effect on
 	machines whose MACHINE_FEATURES contain "rknpu", which the RK3588(S)
@@ -260,7 +261,7 @@ U-Boot Environment:
 	If enabled, to additionally have the U-Boot environment generated and
 	stored in the image, also enable the following variable (default: off):
 
-		RK_IMAGE_INCLUDES_UBOOT_ENV
+		RK_IMAGE_INCLUDES_UBOOT_ENV = True
 
 	The script:
 
diff --git a/conf/machine/include/px30.inc b/conf/machine/include/px30.inc
index 1997f6fe6a9d..aee208dba8c0 100644
--- a/conf/machine/include/px30.inc
+++ b/conf/machine/include/px30.inc
@@ -18,4 +18,4 @@ TFA_BUILD_TARGET = "bl31"
 UBOOT_SUFFIX ?= "itb"
 UBOOT_ENTRYPOINT ?= "0x06000000"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3066.inc b/conf/machine/include/rk3066.inc
index fdca5770cc60..76ed9ef15bc5 100644
--- a/conf/machine/include/rk3066.inc
+++ b/conf/machine/include/rk3066.inc
@@ -2,7 +2,7 @@
 # Released under the MIT license (see COPYING.MIT for the terms)
 
 SOC_FAMILY = "rk3066"
-RK_KERNEL_FITIMAGE ?= "False"
+RK_KERNEL_FITIMAGE ?= False
 
 require conf/machine/include/soc-family.inc
 require conf/machine/include/rockchip-defaults.inc
@@ -12,4 +12,4 @@ SERIAL_CONSOLES = "115200;ttyS2"
 
 KBUILD_DEFCONFIG = "multi_v7_defconfig"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3188.inc b/conf/machine/include/rk3188.inc
index 102726f59e28..47cf783462ab 100644
--- a/conf/machine/include/rk3188.inc
+++ b/conf/machine/include/rk3188.inc
@@ -2,7 +2,7 @@
 # Released under the MIT license (see COPYING.MIT for the terms)
 
 SOC_FAMILY  = "rk3188"
-RK_KERNEL_FITIMAGE ?= "False"
+RK_KERNEL_FITIMAGE ?= False
 
 require conf/machine/include/soc-family.inc
 require conf/machine/include/rockchip-defaults.inc
@@ -12,4 +12,4 @@ SERIAL_CONSOLES = "115200;ttyFIQ0"
 
 KBUILD_DEFCONFIG = "multi_v7_defconfig"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3288.inc b/conf/machine/include/rk3288.inc
index 8886beafaa4b..b2f4a35030d5 100644
--- a/conf/machine/include/rk3288.inc
+++ b/conf/machine/include/rk3288.inc
@@ -2,7 +2,7 @@
 # Released under the MIT license (see COPYING.MIT for the terms)
 
 SOC_FAMILY = "rk3288"
-RK_KERNEL_FITIMAGE ?= "False"
+RK_KERNEL_FITIMAGE ?= False
 
 require conf/machine/include/soc-family.inc
 require conf/machine/include/rockchip-defaults.inc
@@ -15,4 +15,4 @@ KBUILD_DEFCONFIG ?= "multi_v7_defconfig"
 # Set UBOOT_SUFFIX to "itb" if you are going to use OP-TEE
 UBOOT_SUFFIX ?= "img"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3308.inc b/conf/machine/include/rk3308.inc
index 59007ceb0f8d..140e137f5c48 100644
--- a/conf/machine/include/rk3308.inc
+++ b/conf/machine/include/rk3308.inc
@@ -2,7 +2,7 @@ SOC_FAMILY = "rk3308"
 
 DEFAULTTUNE ?= "cortexa35-crypto"
 
-ROCKCHIP_CLOSED_TPL ?= "1"
+ROCKCHIP_CLOSED_TPL ?= True
 
 require conf/machine/include/soc-family.inc
 require conf/machine/include/rockchip-defaults.inc
@@ -16,7 +16,7 @@ KBUILD_DEFCONFIG ?= "defconfig"
 UBOOT_SUFFIX ?= "itb"
 UBOOT_ENTRYPOINT ?= "0x06000000"
 
-PREFERRED_PROVIDER_trusted-firmware-a = "${@bb.utils.contains('RKBIN_RK3308_LATEST', '1', 'rockchip-rkbin-tf-a', 'rk3308-rkbin', d)}"
-PREFERRED_PROVIDER_rockchip-rkbin-ddr = "${@bb.utils.contains('RKBIN_RK3308_LATEST', '1', 'rockchip-rkbin-ddr', 'rk3308-rkbin', d)}"
-PREFERRED_PROVIDER_rockchip-rkbin-tf-a = "${@bb.utils.contains('RKBIN_RK3308_LATEST', '1', 'rockchip-rkbin-tf-a', 'rk3308-rkbin', d)}"
-PREFERRED_PROVIDER_rockchip-rkbin-optee-os = "${@bb.utils.contains('RKBIN_RK3308_LATEST', '1', 'rockchip-rkbin-optee-os', 'rk3308-rkbin', d)}"
+PREFERRED_PROVIDER_trusted-firmware-a = "${@'rockchip-rkbin-tf-a' if d.getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
+PREFERRED_PROVIDER_rockchip-rkbin-ddr = "${@'rockchip-rkbin-ddr' if d.getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
+PREFERRED_PROVIDER_rockchip-rkbin-tf-a = "${@'rockchip-rkbin-tf-a' if d.getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
+PREFERRED_PROVIDER_rockchip-rkbin-optee-os = "${@'rockchip-rkbin-optee-os' if d.getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
diff --git a/conf/machine/include/rk3328.inc b/conf/machine/include/rk3328.inc
index 34a61096cb3c..2935868ee14b 100644
--- a/conf/machine/include/rk3328.inc
+++ b/conf/machine/include/rk3328.inc
@@ -18,4 +18,4 @@ TFA_BUILD_TARGET = "bl31"
 UBOOT_SUFFIX ?= "itb"
 UBOOT_ENTRYPOINT ?= "0x06000000"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3399.inc b/conf/machine/include/rk3399.inc
index 166db7b80059..d78f0f191674 100644
--- a/conf/machine/include/rk3399.inc
+++ b/conf/machine/include/rk3399.inc
@@ -18,4 +18,4 @@ TFA_BUILD_TARGET = "bl31"
 UBOOT_SUFFIX ?= "itb"
 UBOOT_ENTRYPOINT ?= "0x06000000"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3566.inc b/conf/machine/include/rk3566.inc
index f6bf5c37d60e..fa320296cb29 100644
--- a/conf/machine/include/rk3566.inc
+++ b/conf/machine/include/rk3566.inc
@@ -2,7 +2,7 @@ SOC_FAMILY = "rk3566"
 
 DEFAULTTUNE ?= "cortexa55"
 
-ROCKCHIP_CLOSED_TPL ?= "1"
+ROCKCHIP_CLOSED_TPL ?= True
 
 require conf/machine/include/soc-family.inc
 require conf/machine/include/rockchip-defaults.inc
@@ -20,4 +20,4 @@ UBOOT_ENTRYPOINT ?= "0x06000000"
 TFA_PLATFORM = "rk3568"
 TFA_BUILD_TARGET = "bl31"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3568.inc b/conf/machine/include/rk3568.inc
index 050110892f46..e7b2b99d9dfa 100644
--- a/conf/machine/include/rk3568.inc
+++ b/conf/machine/include/rk3568.inc
@@ -2,7 +2,7 @@ SOC_FAMILY = "rk3568"
 
 DEFAULTTUNE ?= "cortexa55"
 
-ROCKCHIP_CLOSED_TPL ?= "1"
+ROCKCHIP_CLOSED_TPL ?= True
 
 require conf/machine/include/soc-family.inc
 require conf/machine/include/rockchip-defaults.inc
@@ -20,4 +20,4 @@ UBOOT_ENTRYPOINT ?= "0x06000000"
 TFA_PLATFORM = "rk3568"
 TFA_BUILD_TARGET = "bl31"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
diff --git a/conf/machine/include/rk3588s.inc b/conf/machine/include/rk3588s.inc
index a972cd61247e..bb7e43823a43 100644
--- a/conf/machine/include/rk3588s.inc
+++ b/conf/machine/include/rk3588s.inc
@@ -2,7 +2,7 @@ SOC_FAMILY ?= "rk3588s"
 MACHINEOVERRIDES =. "rk3588s:"
 DEFAULTTUNE ?= "cortexa76-cortexa55-crypto"
 
-ROCKCHIP_CLOSED_TPL ?= "1"
+ROCKCHIP_CLOSED_TPL ?= True
 
 require conf/machine/include/rockchip-defaults.inc
 require conf/machine/include/arm/armv8-2a/tune-cortexa76-cortexa55.inc
@@ -19,7 +19,7 @@ UBOOT_ENTRYPOINT ?= "0x06000000"
 TFA_PLATFORM = "rk3588"
 TFA_BUILD_TARGET = "bl31"
 
-ENABLE_STATELESS_VPU_GST ?= "1"
+ENABLE_STATELESS_VPU_GST ?= True
 
 # NPU supported by the upstream Rocket driver (see ENABLE_UPSTREAM_RKNPU)
 MACHINE_FEATURES += "rknpu"
diff --git a/conf/machine/include/rockchip-defaults.inc b/conf/machine/include/rockchip-defaults.inc
index 59773ec2360c..3bf21a19ab6e 100644
--- a/conf/machine/include/rockchip-defaults.inc
+++ b/conf/machine/include/rockchip-defaults.inc
@@ -1,17 +1,17 @@
 # meta-rockchip default settings
-MACHINEOVERRIDES =. "${@bb.utils.contains('ROCKCHIP_CLOSED_TPL', '1', 'closed-tpl:', '', d)}"
+MACHINEOVERRIDES =. "${@'closed-tpl:' if d.getBool('ROCKCHIP_CLOSED_TPL') else ''}"
 MACHINEOVERRIDES =. "rockchip:"
 # 'rknpu' marks an NPU supported by the upstream Rocket driver
 MACHINEOVERRIDES .= "${@bb.utils.contains('MACHINE_FEATURES', 'rknpu', ':rknpu', '', d)}"
 
 # kernel
 # RK_KERNEL_FITIMAGE needs to be set before the next "require ..."
-RK_KERNEL_FITIMAGE ?= "True"
+RK_KERNEL_FITIMAGE ?= True
 PREFERRED_PROVIDER_virtual/kernel ?= "linux-yocto"
 KCONFIG_MODE ?= "alldefconfig"
 MACHINE_ESSENTIAL_EXTRA_RDEPENDS_KERNEL = "kernel-devicetree"
 MACHINE_ESSENTIAL_EXTRA_RDEPENDS += "${MACHINE_ESSENTIAL_EXTRA_RDEPENDS_KERNEL}"
-require ${@ 'conf/machine/include/rockchip-fitimage.inc' if bb.utils.to_boolean(d.getVar('RK_KERNEL_FITIMAGE')) else ''}
+require ${@ 'conf/machine/include/rockchip-fitimage.inc' if d.getBool('RK_KERNEL_FITIMAGE') else ''}
 KERNEL_IMAGETYPE ?= "zImage"
 
 # xserver
diff --git a/conf/machine/include/rockchip-extlinux.inc b/conf/machine/include/rockchip-extlinux.inc
index 20f339675483..056feb6afb14 100644
--- a/conf/machine/include/rockchip-extlinux.inc
+++ b/conf/machine/include/rockchip-extlinux.inc
@@ -13,11 +13,11 @@ NONFITDT ?= "${@d.getVar('KERNEL_DEVICETREE').split()[0].split('/')[1]}"
 
 UBOOT_EXTLINUX ?= "1"
 UBOOT_EXTLINUX_ROOT ?= "root=PARTLABEL=rootfsA"
-UBOOT_EXTLINUX_FDTDIR ?= "${@ '' if bb.utils.to_boolean(d.getVar('RK_KERNEL_FITIMAGE')) else '/boot'}"
-UBOOT_EXTLINUX_FDT ?= "${@ '' if bb.utils.to_boolean(d.getVar('RK_KERNEL_FITIMAGE')) else '/boot/${NONFITDT}'}"
+UBOOT_EXTLINUX_FDTDIR ?= "${@ '' if d.getBool('RK_KERNEL_FITIMAGE') else '/boot'}"
+UBOOT_EXTLINUX_FDT ?= "${@ '' if d.getBool('RK_KERNEL_FITIMAGE') else '/boot/${NONFITDT}'}"
 UBOOT_EXTLINUX_CONSOLE ?= "earlycon console=tty1 console=${RK_CONSOLE_DEVICE},${RK_CONSOLE_BAUD}n8"
 UBOOT_EXTLINUX_KERNEL_ARGS ?= "rootwait rw rootfstype=ext4"
-UBOOT_EXTLINUX_KERNEL_IMAGE ?= "/boot/${@ 'fitImage' if bb.utils.to_boolean(d.getVar('RK_KERNEL_FITIMAGE')) else '${KERNEL_IMAGETYPE}'}"
+UBOOT_EXTLINUX_KERNEL_IMAGE ?= "/boot/${@ 'fitImage' if d.getBool('RK_KERNEL_FITIMAGE') else '${KERNEL_IMAGETYPE}'}"
 UBOOT_EXTLINUX_LABELS ?= "default"
 UBOOT_EXTLINUX_MENU_DESCRIPTION:default ?= "${MACHINE}"
 
diff --git a/conf/machine/include/rockchip-rauc.inc b/conf/machine/include/rockchip-rauc.inc
index 3ea95298fed6..762f998dc4df 100644
--- a/conf/machine/include/rockchip-rauc.inc
+++ b/conf/machine/include/rockchip-rauc.inc
@@ -1,5 +1,5 @@
 # 'RK_RAUC_DEMO' indicates the user wants to use the
 # rauc demo configuration from this layer
-OVERRIDES .= "${@ ':rk-rauc-demo' if bb.utils.to_boolean(d.getVar('RK_RAUC_DEMO'), False) else ''}"
+OVERRIDES .= "${@ ':rk-rauc-demo' if d.getBool('RK_RAUC_DEMO') else ''}"
 IMAGE_INSTALL:append:rk-rauc-demo = " abd-partition"
-IMAGE_INSTALL:append:rk-rauc-demo = " ${@ 'data-partition-overlay' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
+IMAGE_INSTALL:append:rk-rauc-demo = " ${@ 'data-partition-overlay' if d.getBool('RK_OVERLAY_DEMO') else ''}"
diff --git a/conf/machine/include/rockchip-wic.inc b/conf/machine/include/rockchip-wic.inc
index 0e0aa5d9b340..33980e83a46f 100644
--- a/conf/machine/include/rockchip-wic.inc
+++ b/conf/machine/include/rockchip-wic.inc
@@ -17,10 +17,10 @@ WKS_FILE_DEPENDS ?= " \
 	virtual/bootloader \
 	"
 
-RK_IMAGE_INCLUDES_UBOOT_ENV ?= "no"
+RK_IMAGE_INCLUDES_UBOOT_ENV ?= False
 RK_UBOOT_ENV = " "
 RK_UBOOT_ENV:rk-u-boot-env = "${@ '--source rawcopy --sourceparams=file=u-boot.env' \
-	if bb.utils.to_boolean(d.getVar('RK_IMAGE_INCLUDES_UBOOT_ENV'), False) else ' '}"
+	if d.getBool('RK_IMAGE_INCLUDES_UBOOT_ENV') else ' '}"
 
 WICVARS:append = " \
 	RK_UBOOT_ENV \
diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
index 0f0e67f4f770..d9996a0e9e73 100644
--- a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
+++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
@@ -1,4 +1,4 @@
-require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if bb.utils.to_boolean(d.getVar('RK_RAUC_DEMO'), False) else ''}
+require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if d.getBool('RK_RAUC_DEMO') else ''}
 
 # the overlay demo mounts /etc and /home with overlayfs
-KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
+KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if d.getBool('RK_OVERLAY_DEMO') else ''}"
diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
index d8fe50f92bf3..237e8b178452 100644
--- a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
+++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
@@ -1,2 +1,2 @@
 # the overlay demo mounts /etc and /home with overlayfs
-KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
+KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if d.getBool('RK_OVERLAY_DEMO') else ''}"
diff --git a/recipes-bsp/rkbin/rk3308-rkbin_git.bb b/recipes-bsp/rkbin/rk3308-rkbin_git.bb
index 2ee173c5ecf7..925ee4ca5fc1 100644
--- a/recipes-bsp/rkbin/rk3308-rkbin_git.bb
+++ b/recipes-bsp/rkbin/rk3308-rkbin_git.bb
@@ -25,7 +25,7 @@ do_install() {
 }
 
 PACKAGES = "${PN}"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 do_deploy:rk3308() {
 	# Prebuilt TF-A
diff --git a/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb b/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb
index 7f1e82081ed2..9da84958b679 100644
--- a/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb
+++ b/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb
@@ -25,29 +25,29 @@ DDRBIN_TOOL_SOC:rk3588s ?= "rk3588"
 
 # The following is only required if DDR bin blob needs to be modified
 # (e.g. different UART controller, UART mux, or baudrate)
-# RKBIN_DDR_RECONFIGURE = "1" if it needs to be modified, all below logic needs to
-# depend on that value be 1, and not run if 0.
-RKBIN_DDR_RECONFIGURE ?= "0"
+# RKBIN_DDR_RECONFIGURE = True if it needs to be modified, all below logic needs to
+# depend on that value being True, and not run if False.
+RKBIN_DDR_RECONFIGURE ?= False
 
 # The tool (ddrbin_tool.py) for modifying the DDR bin is from rockchip-rkbin-native...
-DEPENDS += "${@'rockchip-rkbin-native' if d.getVar('RKBIN_DDR_RECONFIGURE') == '1' else ''}"
+DEPENDS += "${@'rockchip-rkbin-native' if d.getBool('RKBIN_DDR_RECONFIGURE') else ''}"
 
 # ... and it expects a file as input, which is named ddrbin_param.txt in the tree.
-SRC_URI += "${@'file://ddrbin_param.txt' if d.getVar('RKBIN_DDR_RECONFIGURE') == '1' else ''}"
+SRC_URI += "${@'file://ddrbin_param.txt' if d.getBool('RKBIN_DDR_RECONFIGURE') else ''}"
 
 python __anonymous() {
     # Because rockchip-rkbin.inc inherits bin_package and we need to run some step before
     # the install task re-enable do_configure task.
     # We could use
-    #  do_configure[noexec] = "${@'0' if d.getVar('RKBIN_DDR_RECONFIGURE') == '1' else '1'}"
+    #  do_configure[noexec] = "${@'False' if d.getBool('RKBIN_DDR_RECONFIGURE') else 'True'}"
     # but this spams the console with deprecation warnings, see
     # https://bugzilla.yoctoproject.org/show_bug.cgi?id=13808
-    if d.getVar('RKBIN_DDR_RECONFIGURE') == '1':
+    if d.getBool('RKBIN_DDR_RECONFIGURE'):
         d.delVarFlag("do_configure", "noexec")
 }
 
 do_configure() {
-	if [ "${RKBIN_DDR_RECONFIGURE}" = "1" ]; then
+	if [ "${RKBIN_DDR_RECONFIGURE}" = "True" ]; then
 		# ddrbin_tool.py always modifies a date in the DDR blob, based on current time.
 		# This is bad for reproducibility and hashequiv usage, so use the commit author
 		# date of the last change made to the DDR bin.
diff --git a/recipes-bsp/rkbin/rockchip-rkbin.inc b/recipes-bsp/rkbin/rockchip-rkbin.inc
index 6d44b7096195..c0554c497eb9 100644
--- a/recipes-bsp/rkbin/rockchip-rkbin.inc
+++ b/recipes-bsp/rkbin/rockchip-rkbin.inc
@@ -22,7 +22,7 @@ do_install() {
 }
 
 PACKAGES = "${PN}"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RKBIN_BINDIR:rk3308 ?= "bin/rk33/"
 RKBIN_BINDIR:rk3566 ?= "bin/rk35/"
diff --git a/recipes-bsp/u-boot/u-boot_%.bbappend b/recipes-bsp/u-boot/u-boot_%.bbappend
index 08e1730b5d3d..1f5a12e86541 100644
--- a/recipes-bsp/u-boot/u-boot_%.bbappend
+++ b/recipes-bsp/u-boot/u-boot_%.bbappend
@@ -37,7 +37,7 @@ rk_generate_env() {
 	echo "/dev/disk/by-partlabel/uboot_env 0x0000 ${UBOOT_ENV_SIZE}" > ${UNPACKDIR}/fw_env.config
 
 	# convert text-based environment to binary suitable for image
-	if [ "${@bb.utils.to_boolean(d.getVar('RK_IMAGE_INCLUDES_UBOOT_ENV'), False)}" = "True" ]; then
+	if [ "${@d.getBool('RK_IMAGE_INCLUDES_UBOOT_ENV')}" = "True" ]; then
 		if [ ! -f ${B}/u-boot-initial-env ]; then
 			echo "initial, text-formatted U-Boot environment file \"${B}/u-boot-initial-env\" not found"
 			return 1
@@ -48,7 +48,7 @@ rk_generate_env() {
 do_compile[postfuncs] += "${@'rk_generate_env' if 'rk-u-boot-env' in d.getVar('MACHINEOVERRIDES').split(':') else 'rk_no_env'}"
 
 do_deploy:append:rk-u-boot-env() {
-	if [ -f ${B}/u-boot.env -a "${@bb.utils.to_boolean(d.getVar('RK_IMAGE_INCLUDES_UBOOT_ENV'),False)}" = "True" ]; then
+	if [ -f ${B}/u-boot.env -a "${@d.getBool('RK_IMAGE_INCLUDES_UBOOT_ENV')}" = "True" ]; then
 		install -d ${DEPLOYDIR}
 		install -m 0644 ${B}/u-boot.env ${DEPLOYDIR}
 	fi
diff --git a/recipes-graphics/mesa/mesa.bbappend b/recipes-graphics/mesa/mesa.bbappend
index 3c1134b57539..abd49a89c662 100644
--- a/recipes-graphics/mesa/mesa.bbappend
+++ b/recipes-graphics/mesa/mesa.bbappend
@@ -12,7 +12,7 @@ PACKAGECONFIG:append:rockchip = "${@bb.utils.contains('MALI_DRIVER', 'panfrost',
 
 # Enable teflon for upstream RKNPU/rocket support
 # Requires CONFIG_DRM_ACCEL_ROCKET in Linux kernel to actually work
-PACKAGECONFIG:append:rknpu = "${@' teflon rocket' if bb.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
+PACKAGECONFIG:append:rknpu = "${@' teflon rocket' if d.getBool('ENABLE_UPSTREAM_RKNPU') else ''}"
 
 # Mali Gen10 (Valhall, supported by Panthor) requires a firmware blob
 RRECOMMENDS:mesa-megadriver:append:rk3588s = " linux-firmware-mali-csffw-arch108"
diff --git a/recipes-kernel/linux/linux-rockchip.inc b/recipes-kernel/linux/linux-rockchip.inc
index cba82aa1c886..38b29fa18a8e 100644
--- a/recipes-kernel/linux/linux-rockchip.inc
+++ b/recipes-kernel/linux/linux-rockchip.inc
@@ -37,4 +37,4 @@ SRC_URI:append:nanopi-r4s = " file://realtek-r8169.cfg"
 KERNEL_FEATURES:append:rockchip = " bsp/rockchip/lttng.scc"
 KERNEL_FEATURES:append:rockchip:arm = " bsp/rockchip/remove-non-rockchip-arch-arm.scc"
 KERNEL_FEATURES:append:rockchip:aarch64 = " bsp/rockchip/remove-non-rockchip-arch-arm64.scc"
-KERNEL_FEATURES:append:rknpu = "${@' bsp/rockchip/rocket-npu.scc' if bb.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
+KERNEL_FEATURES:append:rknpu = "${@' bsp/rockchip/rocket-npu.scc' if d.getBool('ENABLE_UPSTREAM_RKNPU') else ''}"
diff --git a/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend b/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend
index 276230411e9c..260943e2e354 100644
--- a/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend
+++ b/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend
@@ -1 +1 @@
-PACKAGECONFIG:append:rockchip = "${@' v4l2codecs' if bb.utils.to_boolean(d.getVar('ENABLE_STATELESS_VPU_GST'), False) else ''}"
+PACKAGECONFIG:append:rockchip = "${@' v4l2codecs' if d.getBool('ENABLE_STATELESS_VPU_GST') else ''}"
-- 
2.50.0.173.g8b6f19ccfc3a

