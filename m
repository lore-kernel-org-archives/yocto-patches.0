Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1528.1798760465203477632
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nHkFFhAj;
 spf=pass (domain: gmail.com, ip: 209.85.222.179, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so1132937385a.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760464; x=1799365264; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3xvzcRCwpUgcqdE3f3Yfr+JlTX4UJV+bfwewYMEqUQI=;
        b=nHkFFhAj7ZZ7RxNBTcKel7rbBxn+xPAMyzT6GSVrG/SlE46DK1Pye87OstpD2dBdvy
         rX/TSZA3it+AFFVAK6MRRMmiLP5rNh63M94qwzoqSCoOTcYLbvB9Et18bf8QGKFlXURJ
         5GFop2HwLZBgoO5eb8FAtVoOsXrx5xt5F3cYTTlxl5yKoj3CGpIcv3e4w9qTYUSZM12F
         9X7oH6Y+ugSDXploXyjCLah2srGxW6qIgxi+6z+4yaocL/egaykYwn+bKPTYtNPx10G1
         9tsdbgrXSLqNoRy/cKuVIe30TpXzWhHRGYGv4NGxK1Wib7GkEx9knsozoRet4HSOxKtW
         VIvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760464; x=1799365264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3xvzcRCwpUgcqdE3f3Yfr+JlTX4UJV+bfwewYMEqUQI=;
        b=JX2LrQJnTGHeGkCAyom4N4fQA24ovKmyeXLLu8fSTig2AmVkc/6TwpnU5RSjIxTXL1
         KIXnfzB2M3LylpNLJtIv2ETsxlRZQY7NZh4s2K9o1iEMoo3YD8zDAgmlpPBoOviTuW7U
         ZMZj1NlKrGo4eA1xjnNhgY6BY/kbnDX4LEFCve1TvqYolQof4+5wl50CcclOAM0tW5pF
         BKUh51Y5edwkqzbdHnXUCk45aNUv+mv/nW7evKIJKCztDzZ4DcItaMb0Hf9W/QwvqmMk
         pL72RKoPDmD4gP1Vf741h50vwwnriDVR/cz+cvMUSh/qmX5UToLv4Mz4KbB3H7oF/sOJ
         hPYA==
X-Gm-Message-State: AB4q+uEaCP5fcI4PIRv2vzsVk7D+kLHW4xdHKW+34GtHzMJUDzZJ1N9L
	v+uoNdXUO945mILq4X70TIlXQ5PD0EqGzJKAowKkNfaNFXRPktMJpXqADwHl1+a2
X-Gm-Gg: AZFdTZfy2rxwsNLMeVvAQSOUABygUmv65AmlvUXcBuV42GVpqvHQRf4wxq975YmHO+K
	sMTClCAs5q2QfzvEFvo+Qh9ig1KJeuAWErGkmZtvQlJ0bN0jaDddUy5d0d906xsXhmAfTx2t7Z5
	jQ0RZJ98DBWQjoynPCmFu3gj09BviApFd0MdwWorxMyXOf1EkY/na0Fc3PAVGE26P6LoP/mU0HS
	VPBRm2rVvlITvN3agIJ4Ic9Gk9VUce5YKjn72qslTg3lG6h6gZdMBIteCISTCi8hAXI+9LhYFwk
	n0Bk/NL9PegV6z5FznA8a/em/fe/N5XzbwPWOC/JLcSlYwamENG6OpoVlyw6XbpU+C2/hf0cbvv
	G1X1NrDqWPJlKzz7Du/YfN/KAAbQlou9IHQzJ0LxT7aOvclLOt3FWfEFc90Psgyn1+LeTkKfV0Y
	nIH6egt2lOVMPYljHItPOr07gYgHsRxiEFBIoAiiXeE9xdsz4Cm0qW2geWtO9c2n0eblRTbvlRu
	86HlZ6/euhFT5azpPskdQRr/fIQ1FHHBjDO7S5f3RzMreO9fK0zjE3Bo1PaelZ5Rheb6avKeJLM
	jHez2yhHetAzlnWt6DFkHbLln80c4Y5EREwPPljBwY6+IRcMiZVlDshmdaGQ9zte6s5YMoL1jOa
	VpRN76vXltO5xufY/srRCC7qhFgoQvclBCXC+S1+TuYSrq0TuNbe1
X-Received: by 2002:a05:620a:44cd:b0:949:a623:515b with SMTP id af79cd13be357-9562a6c61e3mr5624418085a.22.1798760464241;
        Thu, 31 Dec 2026 15:41:04 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm2954894885a.30.2026.12.31.15.41.01
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:02 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 0/1] kernel: compose BSP .scc descriptions dynamically
Date: Thu, 31 Dec 2026 18:40:57 -0500
Message-ID: <20261231234058.1310216-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5864
Content-Type: text/plain; charset="utf-8"

A bootable kernel configuration needs two parts: the hardware (the
board's SoC, its peripherals, and how it boots) and the policy (the
features the system includes, such as tickless idle, cgroups, and
tracing). In Yocto, policy comes from a kernel type (such as standard,
tiny, or preempt-rt). Ideally the two live in separate layers (hardware
in a BSP layer, policy in a distro or policy layer), so that either can
change without the other and a user can combine any board with any
policy.

kernel-yocto does not work that way today. It only builds a
configuration from a BSP .scc description, which names one machine and
one kernel type and includes that type followed by the machine's
hardware. Whoever maintains a board therefore has to write a BSP .scc
description for every (machine, kernel type) pair in advance. A distro
or policy layer that defines a kernel type of its own cannot apply it to
a board unless someone writes that pair, and a BSP layer cannot support
a type unknown to it.

This series sidesteps that requirement by composing the pair dynamically
at build time. A board's BSP .scc description leaves the kernel type out
(it defines KTYPES as "all" in place of a KTYPE). If no BSP .scc
description exists for the machine and the selected kernel type, one is
generated just before kernel-yocto's lookup (from the selected type and
the board's BSP .scc description) and placed where the lookup finds it.
The BSP layer describes only hardware, the policy layer defines only its
kernel type, neither names the other, and the user picks the combination
with LINUX_KERNEL_TYPE.

The composition runs only for Rockchip machines and does nothing for a
machine without such a BSP .scc description, so on its own this patch
changes no configuration.

Checked with linux-yocto 7.2.15 on a Radxa ZERO 3E with one BSP .scc
description for every kernel type:
 - the standard, developer, tiny, and preempt-rt configurations (and
   linux-yocto-rt's) are identical to those from one BSP .scc
   description per type (the same fragments in the same order)
 - a kernel type defined in a distro layer configures with a clean audit
   on linux-yocto-upstream, and core-image-base builds with it
 - yocto-check-layer's signature test passes

Trevor Woerner (1):
  kernel: compose BSP .scc descriptions dynamically

 recipes-kernel/linux/linux-rockchip-kmeta.inc | 36 +++++++++++++++++++
 recipes-kernel/linux/linux-rockchip.inc       |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 recipes-kernel/linux/linux-rockchip-kmeta.inc

-- 
2.50.0.173.g8b6f19ccfc3a

