Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1539.1798760501793944015
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jaFfri/Q;
 spf=pass (domain: gmail.com, ip: 209.85.160.170, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5608ce4f308so89333251cf.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760501; x=1799365301; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tzS6khBzrKVMbr4oRo70pBkiu7NbNNVTaTbk7Op2c2A=;
        b=jaFfri/QChEzfeZJd0+saSGop6vxBeWA73kKNvxhTGyLe/0zO9C/Hfjrf0MSoUrRpJ
         8NOrAmkxH3cuwKbkuIXR0XB/pfFL0Lrk+wlSmo91lvHeaw/nTtPTw2IZg0IW72Bgjzom
         CeNYOxGTB0HlWj5fRa7BEmD22DTnA26q0rmDASRIgVIoVze1T6Nl1pRBmCSNz4UFsRjF
         cvwLn3kNwHBplozqJtojauzAGZDc6WKcaLH2TCLD/YRyA1lbL78ddcmPHMcPUzq1bFEx
         H/sk36Xadxzv4ZNxJSfaxtQIrWWybyjeB0HnnWxMkjBtfe1DF0XS9oCEr8AFdX7jtRQO
         9FXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760501; x=1799365301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tzS6khBzrKVMbr4oRo70pBkiu7NbNNVTaTbk7Op2c2A=;
        b=aKFDxVt09NdwAcSdonr2Erpyu/Rm2S6dc0iYz4jmorrRmZKqkZ8Yga/JFkm5KcbfNj
         C+deU9FQQvAEkzSchmO7wBy0Fx22IuJMk5I8ezloWpkJpA9GYTnj8ReB/QfuekQP3SEz
         fsQyZZJ1hpTbCg+Kh1t09kGngi3YCSwECg0PYyUGmwiDDfBzDAvvzK5uHBRoheBnGG82
         0tKuOwr1bl08BO+2pUEenLo8mKFQyDepBzHzNFb/yTU7VNl48+oMvW5X+pASNmCzC5Kk
         jXBsSqm/6rbuohoLYeeweOGqLqK5vyuN31VRb5ysylEYd2UvJaorWD8mkJRCAXSERpLK
         lt9A==
X-Gm-Message-State: AB4q+uEWms49s/pqOn0pQW+lpJWJSpLe5rv0JBFIy0TwHb8+/x+jj5l7
	FSVpCBvqb8uqONd+7bD2Clak37SnJRe+PEsaB7hBFbMs0mMwlW6cJW1SWvDBqAcl
X-Gm-Gg: AZFdTZcWnCbMek4D+rs4saZCc8D752S+DiHAieUwFvpNWlFjP1Yh4XJwYDVRARbXqbz
	FStf6LtxF7wEZrdWMZgdotFbEeKbOJ3oBdqjR6riKu73NCZmaxwIxMAiv01xSga+IqUTkjItnBh
	UyxuW9zz//smYxt573ViBREm6OhYzM4SAahyqke5RxURVr8fhPVuJTEiye9ROf9+MCXxBUdMSBp
	ccx2DqM9VXZE5mMgkT8/CdQz5Hm8JcjqJD4kyuAf/iBYnR/GSB6kaP/2CqMTfQYX6DimagNbngI
	RKEsxc2WOj68Y0TUEGj64EHR8Gfhas5rfn1Y8s5LS7mdj98d/xKXHdNfxNDP4lqweIY9rJj6Qb4
	Pw8pMeI51SNx2d81+CbweI3+RYa9l9Nn1kUGsgrz/kMz8J+hQPeKpT5uCaCcorjdZaHFyZz0Ais
	hqT4TazDoMfs1ddOSxWM98NVWbOp1Nks74ZakbskAD87OYBFbeB/2RDlRvKmqFA6vabNoxOADAy
	hif+WowkiNPFjehuOBnqPjP/pT1Pv8RadeJ7oRBDeyCA91XYlvh9gijVoyWCWeTTOTL3nuxTPy6
	OcVhHtpqlpwCH++QIoqvQoPr3fOXH732t0ajyGdcxlBFjSA78N5odNuZ2yMRtyW9C0q8jOYdJiE
	NtyjHecq2ub8CvfxLjRb6LEbSqikPIsuJPAWsWPf7ty27GJ321VWFnVJOtnS2Da8dsJ+z5QvRhQ
	==
X-Received: by 2002:a05:622a:1649:b0:560:73ed:2807 with SMTP id d75a77b69052e-5608f3d4c47mr502957881cf.9.1798760500666;
        Thu, 31 Dec 2026 15:41:40 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.37
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:38 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 2/8] kernel: add RK_KERNEL_KMETA to use BSP .scc descriptions
Date: Thu, 31 Dec 2026 18:41:23 -0500
Message-ID: <20261231234129.1310423-3-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5868
Content-Type: text/plain; charset="utf-8"

Setting RK_KERNEL_KMETA builds the configuration of linux-yocto (and its
linux-yocto-upstream variant) and linux-yocto-dev from a Yocto kernel
type (chosen with LINUX_KERNEL_TYPE) plus the machine's BSP .scc
description in this layer's kernel metadata, instead of from the
in-kernel defconfig with the other vendors' platforms removed. Only
machines with a BSP .scc description are affected; on any other machine
the setting does nothing and the in-kernel defconfig is still used.

An affected machine gets one override (rk-kmeta), for which the kernel
recipes that this layer extends set KMACHINE and KBUILD_DEFCONFIG, so
the machine configuration names no kernel recipe.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README                                        | 46 +++++++++++++++++++
 conf/machine/include/rockchip-defaults.inc    |  4 ++
 conf/machine/include/rockchip-kmeta.inc       |  5 ++
 recipes-kernel/linux/linux-rockchip-kmeta.inc |  8 ++++
 4 files changed, 63 insertions(+)
 create mode 100644 conf/machine/include/rockchip-kmeta.inc

diff --git a/README b/README
index 4bd3d03a2c2e..71497340dff1 100644
--- a/README
+++ b/README
@@ -223,6 +223,52 @@ Notes:
 	NOTE: this variable must be set before any include/require in the
 	      machine configuration file
 
+  RK_KERNEL_KMETA
+
+	By default the kernel configuration starts from the kernel's own
+	multi-platform defconfig, from which this layer removes every
+	non-Rockchip platform.
+
+	Some machines also have a BSP .scc description in this layer's kernel
+	metadata, which builds their configuration from one of the Yocto
+	kernel types plus their SoC and board. It yields a smaller
+	configuration aimed at the board. To use it, set:
+
+		RK_KERNEL_KMETA = True
+
+	in the configuration (e.g. conf/local.conf). It only affects machines
+	that have a BSP .scc description in this layer. On any other
+	machine it does nothing, and the kernel configuration still comes from
+	the in-kernel defconfig, so it is safe to set for a multi-machine
+	build. It applies to the linux-yocto, linux-yocto-dev, and
+	linux-yocto-upstream recipes; linux-yocto-upstream builds the
+	kernel.org stable release on which linux-yocto is based, without the
+	linux-yocto patches.
+
+	The kernel type sets the general policy. The default is "standard";
+	to choose another, set LINUX_KERNEL_TYPE, for example:
+
+		LINUX_KERNEL_TYPE = "preempt-rt"
+
+	The types are yocto-kernel-cache's: "standard", "developer" (standard
+	plus kernel debugging), "preempt-rt" (PREEMPT_RT), and "tiny"
+	(minimal, without cgroups, so not for systemd images).
+	LINUX_KERNEL_TYPE does nothing without RK_KERNEL_KMETA.
+
+	To add or remove options on top, use the usual linux-yocto mechanisms:
+	kernel-cache features in KERNEL_FEATURES, or .cfg fragments added to
+	linux-yocto's SRC_URI from a bbappend in your own layer. Both are
+	applied after the BSP .scc description, so they win. For example:
+
+		KERNEL_FEATURES:append:pn-linux-yocto = " cfg/fs/vfat.scc"
+
+	To replace the policy, add your own kernel metadata to linux-yocto's
+	SRC_URI (type=kmeta) with a BSP .scc description of your own, which
+	includes the machine's hardware file (bsp/rockchip/<machine>.scc)
+	after your policy, and point the machine at it:
+
+		KMACHINE:<machine> = "<your BSP .scc description's KMACHINE>"
+
   Neural Processing Unit (NPU)
 
 	The Aarch64 RK35xx SoCs have a Neural Processing Unit (NPU) available.
diff --git a/conf/machine/include/rockchip-defaults.inc b/conf/machine/include/rockchip-defaults.inc
index 3bf21a19ab6e..0edc5a1255e5 100644
--- a/conf/machine/include/rockchip-defaults.inc
+++ b/conf/machine/include/rockchip-defaults.inc
@@ -9,6 +9,10 @@ MACHINEOVERRIDES .= "${@bb.utils.contains('MACHINE_FEATURES', 'rknpu', ':rknpu',
 RK_KERNEL_FITIMAGE ?= True
 PREFERRED_PROVIDER_virtual/kernel ?= "linux-yocto"
 KCONFIG_MODE ?= "alldefconfig"
+# a machine with a BSP .scc description in this layer requires
+# ${RK_KERNEL_KMETA_INC}, which is empty unless RK_KERNEL_KMETA is true
+RK_KERNEL_KMETA ?= False
+RK_KERNEL_KMETA_INC = "${@'conf/machine/include/rockchip-kmeta.inc' if d.getBool('RK_KERNEL_KMETA') else ''}"
 MACHINE_ESSENTIAL_EXTRA_RDEPENDS_KERNEL = "kernel-devicetree"
 MACHINE_ESSENTIAL_EXTRA_RDEPENDS += "${MACHINE_ESSENTIAL_EXTRA_RDEPENDS_KERNEL}"
 require ${@ 'conf/machine/include/rockchip-fitimage.inc' if d.getBool('RK_KERNEL_FITIMAGE') else ''}
diff --git a/conf/machine/include/rockchip-kmeta.inc b/conf/machine/include/rockchip-kmeta.inc
new file mode 100644
index 000000000000..4ef80a16effd
--- /dev/null
+++ b/conf/machine/include/rockchip-kmeta.inc
@@ -0,0 +1,5 @@
+# With this override, the kernel recipes that this layer extends build their
+# configuration from a Yocto kernel type plus the board's BSP .scc
+# description in this layer, rather than from the in-kernel defconfig with
+# the other vendors' platforms removed (linux-rockchip-kmeta.inc).
+MACHINEOVERRIDES =. "rk-kmeta:"
diff --git a/recipes-kernel/linux/linux-rockchip-kmeta.inc b/recipes-kernel/linux/linux-rockchip-kmeta.inc
index f4a0f2d7cbb0..4305c0203202 100644
--- a/recipes-kernel/linux/linux-rockchip-kmeta.inc
+++ b/recipes-kernel/linux/linux-rockchip-kmeta.inc
@@ -1,3 +1,11 @@
+# On a machine with the rk-kmeta override (rockchip-kmeta.inc), configure the
+# kernel from its BSP .scc description (found by KMACHINE and
+# LINUX_KERNEL_TYPE) instead of the in-kernel defconfig. Its KMACHINE ends in
+# "-kmeta" because the lookup accepts any whose KMACHINE ends with the
+# requested one, so the default KMACHINE (${MACHINE}) can never select it.
+KMACHINE:rk-kmeta = "${MACHINE}-kmeta"
+KBUILD_DEFCONFIG:rk-kmeta = ""
+
 # A board's BSP .scc description can cover every kernel type, with
 # "define KTYPES all" in place of a KTYPE. kernel-yocto looks for the
 # machine's BSP .scc description for the selected type, so when no layer
-- 
2.50.0.173.g8b6f19ccfc3a

