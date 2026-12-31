Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1540.1798760503460734777
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WiS74iu+;
 spf=pass (domain: gmail.com, ip: 209.85.160.175, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5607be82928so137951071cf.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760502; x=1799365302; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lHn5Utixh0KQH4Jc1ZwGkjCVLBJ7+yUXGkVPe3dYAIU=;
        b=WiS74iu+KAfxk4pJkUgSzzJd1YiNg9dX1CrrIgRW4PDCesJ1lFhSPqWMmQUGxJcbH+
         le7ec1UxKdA8qt5qsw4CidgDDHXeOErE5TAMybaGGc7cB6zikGNZz0KzC5kpCqjP10U6
         +bxlIC2RM3poyD0Rso5xZHCffbPSpWtIfeDBF6z4Bhioo5Qx2TgRZod//7+pmJFmmbfQ
         MGrvZrxFtECpWrvilaZHaE/wsMcumdBnWNHep6csWvBWpzUcDHUYBWjFrSfWnGiLY7Qw
         8eomRepzK5QfnaISnavvS0YUtjm7eEIYVI+iZ7f8ky3CLFFGPXFntLhj8Diah+G0aSYN
         JaTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760502; x=1799365302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lHn5Utixh0KQH4Jc1ZwGkjCVLBJ7+yUXGkVPe3dYAIU=;
        b=hrCbO7pC/+TAHa/5RPBQbBiEIhAzU2YmNOCJGtQjH9420Q44HwP3THQXXt3fcckvqA
         9CCecfVHPeyMo/pvQxtUbx9clZYolspgrOpsx+oHZp6+qPse2cHg298NR4D/TIklx2a9
         +EDg3qVa24l5Chs/9UnILfdwatRn7BldXfyJyYq8xZ6g0+5CNScx6mhX8Vce6m7uItIC
         UOTerKorRZRq13xs0I7uq8QXe5cVIbEFm75NamOgyFC7vznBf0xRvHyi3NPKmmI/7I1D
         6wEoSOtZISY8vKXG3Byus0h5ESnJ5hCD+d23TxZ06IX7uFLGi73wEK7o3cvBG2I3SIhn
         +zRQ==
X-Gm-Message-State: AB4q+uFFfZiV5mX9/osQGaA4ULDwD+jKChR2D13jyZf2dC6Y2CsRPUMt
	g9KnpgW9h5dhjXu7RIRuUVB9uPdgTuvKOZDLUq7J/XzQdpSWESDAon+1C85b5Cz+
X-Gm-Gg: AZFdTZdT5PxO2CaPbHa3ldNPF5rNTzqAjM5qlKCWwiXqIslEoCNIkEGXdKTqZsl6y7S
	IWANxmscHy2V93TYcNAqWdKF2FtefoCn414irpQqk7zg4Pe4PEW/JSfaP9KtljKDBA8Vh+/MqjU
	qmVhgGsIwBoAvJ/968PGgAXW//Y+WAVZSYTM2NpNJwloDLIMmRxup0E95LYBJkVUIcmxqj7MkaL
	A2CfotppTT0oHMHb9P1W7/398yNbBG8HS9fY/xXbq0gRCQiOfr9Z6jQTRLW9P5jWcLb3CKkTPCX
	pcNmlPK04PZ73gfqgBEeWIeaGQWEcudF+RyAZ1owW6dnx/NEKcJ5WkO1aexD9VpKEp+ttVSIcbH
	kxIrpnHdhmhmCjIpZ9EASXDfKrQUQXN7zHmthgXgPx+iQLqSh+94DdiQWOeNQ3qSEfovo3I+REa
	7OG8g9CbhxZ33Ia65/zZIhPOEa28ssbZWoK/AOn0yiODG9R4mTj8GI8VoF97x6N4OnS4qVOrFsI
	K+oGf+f9df102CtPRpoSY7we5I/5tozljEaMbloqK0oGopgw02idZe/p/lX1Z533QsnQ+ArgmFW
	flTEhxuhGTw7IeDFfCslXsBJvy5DvqVp8UXFa7luYWDiLGbi40cWn8wBCexY0lqR8GPS0aDmwQU
	9/29bAp1GZnStJC/bi6mzvEllOX1goBw1voRns79to4TT/vHjVK5D
X-Received: by 2002:a05:622a:8d0e:b0:560:73ed:280b with SMTP id d75a77b69052e-5608f4c3539mr412753031cf.16.1798760502491;
        Thu, 31 Dec 2026 15:41:42 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.40
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:41 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 3/8] kernel: support linux-yocto-rt with BSP .scc descriptions
Date: Thu, 31 Dec 2026 18:41:24 -0500
Message-ID: <20261231234129.1310423-4-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5869
Content-Type: text/plain; charset="utf-8"

linux-yocto-rt carries the real-time patch set, but only a BSP .scc
description applies its preempt-rt kernel type to a Rockchip machine;
with the in-kernel defconfig it builds a kernel without PREEMPT_RT. So
it is made compatible only with machines that use a BSP .scc
description (those with the rk-kmeta override), and gets what
linux-yocto-dev gets (the layer's kernel metadata, its KMACHINE and
KBUILD_DEFCONFIG, the composition of BSP .scc descriptions, and the
RAUC demo's kernel fragments).

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README                                        | 24 +++++++++++++++++--
 .../linux/linux-yocto-rt_%.bbappend           |  4 ++++
 .../linux/linux-yocto-rt_%.bbappend           | 10 ++++++++
 3 files changed, 36 insertions(+), 2 deletions(-)
 create mode 100644 dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-rt_%.bbappend
 create mode 100644 recipes-kernel/linux/linux-yocto-rt_%.bbappend

diff --git a/README b/README
index 71497340dff1..414dfceb6100 100644
--- a/README
+++ b/README
@@ -240,8 +240,8 @@ Notes:
 	that have a BSP .scc description in this layer. On any other
 	machine it does nothing, and the kernel configuration still comes from
 	the in-kernel defconfig, so it is safe to set for a multi-machine
-	build. It applies to the linux-yocto, linux-yocto-dev, and
-	linux-yocto-upstream recipes; linux-yocto-upstream builds the
+	build. It applies to the linux-yocto, linux-yocto-dev, linux-yocto-rt,
+	and linux-yocto-upstream recipes; linux-yocto-upstream builds the
 	kernel.org stable release on which linux-yocto is based, without the
 	linux-yocto patches.
 
@@ -255,6 +255,26 @@ Notes:
 	(minimal, without cgroups, so not for systemd images).
 	LINUX_KERNEL_TYPE does nothing without RK_KERNEL_KMETA.
 
+	There are two ways to build a real-time (PREEMPT_RT) kernel. Both
+	need RK_KERNEL_KMETA, so both work only on machines with a BSP .scc
+	description. The first is linux-yocto with the "preempt-rt" type,
+	which uses the PREEMPT_RT support in mainline Linux:
+
+		RK_KERNEL_KMETA = True
+		LINUX_KERNEL_TYPE = "preempt-rt"
+
+	The second is linux-yocto-rt, which builds the same type from
+	linux-yocto's real-time branch (mainline Linux plus the real-time
+	patches not yet merged there). It selects the "preempt-rt" type
+	itself:
+
+		RK_KERNEL_KMETA = True
+		PREFERRED_PROVIDER_virtual/kernel = "linux-yocto-rt"
+
+	Without RK_KERNEL_KMETA, linux-yocto-rt cannot be selected for a
+	Rockchip machine: with the in-kernel defconfig it would build a
+	kernel without PREEMPT_RT.
+
 	To add or remove options on top, use the usual linux-yocto mechanisms:
 	kernel-cache features in KERNEL_FEATURES, or .cfg fragments added to
 	linux-yocto's SRC_URI from a bbappend in your own layer. Both are
diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-rt_%.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-rt_%.bbappend
new file mode 100644
index 000000000000..d9996a0e9e73
--- /dev/null
+++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-rt_%.bbappend
@@ -0,0 +1,4 @@
+require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if d.getBool('RK_RAUC_DEMO') else ''}
+
+# the overlay demo mounts /etc and /home with overlayfs
+KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if d.getBool('RK_OVERLAY_DEMO') else ''}"
diff --git a/recipes-kernel/linux/linux-yocto-rt_%.bbappend b/recipes-kernel/linux/linux-yocto-rt_%.bbappend
new file mode 100644
index 000000000000..90204d13ebe7
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-rt_%.bbappend
@@ -0,0 +1,10 @@
+require linux-rockchip-kmeta.inc
+
+# Only a BSP .scc description applies the preempt-rt kernel type to a
+# Rockchip machine, so this recipe is compatible only with machines that use
+# one (the rk-kmeta override), not with every Rockchip machine as
+# linux-rockchip.inc would make it.
+COMPATIBLE_MACHINE:rk-kmeta = "${MACHINE}"
+FILESEXTRAPATHS:prepend:rockchip := "${THISDIR}/linux-rockchip:"
+SRC_URI:append:rockchip = " file://rockchip-kmeta;type=kmeta;name=rockchip-kmeta;destsuffix=rockchip-kmeta"
+KERNEL_FEATURES:append:rknpu = "${@' bsp/rockchip/rocket-npu.scc' if d.getBool('ENABLE_UPSTREAM_RKNPU') else ''}"
-- 
2.50.0.173.g8b6f19ccfc3a

