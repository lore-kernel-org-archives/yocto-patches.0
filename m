Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1571.1798760495834730910
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t2WorYg5;
 spf=pass (domain: gmail.com, ip: 209.85.160.171, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56225046fb7so44244681cf.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760495; x=1799365295; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0X2zpFwnNgMKeto9smG07ttoI6AxFI4T+JRPaXKByY4=;
        b=t2WorYg5QL6UByLUwXO/7napRCX4zmzdiPSEiLh+Yr0zg5jn8a9xioH7+9SWgZ0/Xs
         lH34cOAuM7LIhaSiHRtYOVpwQPOeoLQfG4Yu3lgqJUcCDo4epm7Nt9maFEcXzd3l+4Iy
         Pdb2Cne7Q6nTTKoAj4T1zLOlSXqn7xeik3k9t7jLJRB4N1wOKG8ylMkClQn5dr2wM6JM
         sqBJCljbnhTU+9A+M92aHvc8LZ5q5HKcXEwSprpdb28PT3OO/V8dui/dCDc2yA3Rw0gO
         np+N/p76Fsu29o5n8Gb/d6nRKFHJawLGzF+mVHsekKpnq2H76+IMPVEvSvMV3ZtKfgHA
         95ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760495; x=1799365295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0X2zpFwnNgMKeto9smG07ttoI6AxFI4T+JRPaXKByY4=;
        b=orUBOwMWi7pku6/TPsBtKMbGYIwhOq6XVY/gT8lLMfsvebOhnH+4iodL2KLL/HFQ78
         g0g08Cjd/FdpgPl5nJKHH6OMQrLzSdigTC8EUedR2GTLL/dTzb3l/oF6oFFk82Cd20E5
         3akUENies7EHPnZxnTiWweC3L/bHs19QP4K/ZWLNQNxkNraCShsjWqKvnlfS1Z0vhm8l
         u0w0oDc9CBEGaHgl1Y2DPoGiOlyQWYAwh6I7a1tQXsXMvfQ/tJcifYbPJTn/yz6c17AZ
         KpIbyVtFAN5vplF+8mpGqNDus0D5Lx6/SACBcbw+5/SZB2azswttjr5KPEwnIlajJHLj
         OWZg==
X-Gm-Message-State: AB4q+uHz3XpZWYcIBw/9XT/EUfV67kYv+W/XygM6sDmtX4xhi2zpYPFg
	124fXddhN8qg+p0xRsuJWuWSTu3eXF+JZPkzB/w/EpVnTAmJbaHw0WUGGbHKKYqy
X-Gm-Gg: AZFdTZdtzdT9DCbTFY0zfHg0shBK13kPwTz6x06g4k595Tw0VKS+Af6lpPQmMu7H8YK
	M/PY6ay2bpIb6EwPvpHQLpwU9sjVfKj5PwlhvX+RKl0khSlfXjNTafpwxfNpTd6EbcI/YOuLWar
	O7QeZ+c1BndzclwIkwOGydjtmnxjya5JvawyHBaKwLrgb/OIn+lGxktafrVRXC9TShBxLT6QTT5
	c+5dUpM8uxwzPIy00VESgxS7Y27I0/8Ytz7eVwrrluMhNhVpV80dHSiM5ar2PJCiZrc02SdTTsg
	qAtWdlApwpd4Wr7pviA7yVkJCaF4AWU0CMYfIUYKpeL3hFDyu0cqR1ISCixuq44KpF6rX8Yn0s6
	h51vwhdIFxiOVRhAaCaTjeHsvPMms5GeV5LbJQjIWC9Gn26+55eseGv/dSLGu/TFYYTRfxE4CHG
	zMrr9TacJahVe1gIrFkatptOmV0ZW3TsAjbsniP2DUQ3e0kyAoHZdzXAA3u1OoiKSBd5rFDFZuT
	qrGuhpUXfHHT+XmUKd1MXwJY59WiNhpzl77qRViaLyY8ehZy4PUiwewSKGG+KMq3zv3ddN1qeGL
	73usgln6zayMTpYkcSBbDzWdKBveV0n48BGfM4ADdkCbNb0FVsASvY/lBALyMGCDiIA68a0uSA/
	sPLaBbg1Cc05NZ4195vQB818BL3eVI0yti+8s6AGUieVI8FF4BVu1NI68rndvUSKJmjrRXmFY+Q
	==
X-Received: by 2002:ac8:5e48:0:b0:560:7d39:b0da with SMTP id d75a77b69052e-5608f48beebmr523920121cf.45.1798760494701;
        Thu, 31 Dec 2026 15:41:34 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.32
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:33 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 0/8] kernel: opt-in kernel configuration from BSP .scc descriptions
Date: Thu, 31 Dec 2026 18:41:21 -0500
Message-ID: <20261231234129.1310423-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5866
Content-Type: text/plain; charset="utf-8"

Every machine in this layer builds its kernel configuration from the
kernel's own multi-platform defconfig, minus every non-Rockchip
platform. A defconfig leaves out whatever another platform already
selects, so removing platforms can silently remove options Rockchip
boards need, and the removal lists need updating whenever upstream adds
a platform.

This series builds the configuration from a BSP .scc description of each
board instead, in the layer's kernel metadata. The policy comes from the
kernel type (chosen with LINUX_KERNEL_TYPE): one of yocto-kernel-cache's
(standard by default; developer, preempt-rt, or tiny) or one from
another layer (such as a distro layer). With the cache's types, the
layer adds a short list of cache features that no type provides but
users of a board expect (such as tickless idle, printk timestamps, USB
storage, and KVM on arm64). Otherwise the layer supplies only hardware:
fragments shared by every Rockchip board, one per SoC (with a driver for
each of its IP blocks), and one BSP .scc description per board (which
covers every kernel type). Policy is applied before the hardware, so it
cannot override what a board needs to boot.

It is opt-in through RK_KERNEL_KMETA (off by default) and applies to
linux-yocto, linux-yocto-dev, linux-yocto-rt, and linux-yocto-upstream.
Only machines with a BSP .scc description are affected; on any other
machine RK_KERNEL_KMETA does nothing, and the kernel configuration comes
from the in-kernel defconfig (the default method). An affected machine
gets one override (rk-kmeta), for which those kernel recipes set
KMACHINE and KBUILD_DEFCONFIG, so the machine configuration names no
kernel recipe. linux-yocto-rt is made compatible only with machines that
have the override, since only a BSP .scc description applies its
preempt-rt type.

The series adds no SoC fragments and no BSP .scc description for any
board, so that SoCs and boards can be added one at a time.
scripts/dt2kconfig.py drafts a new board's fragments from its device
tree, and scripts/cfgattrib.py and doc/kernel-kmeta/ show what switching
changes for a board (option by option) and which fragment causes each
difference.

The first patch also stands on its own: it gives linux-yocto-dev the
same layer settings as linux-yocto.

Checked with linux-yocto 7.2.15 on a Radxa ZERO 3E with a BSP .scc
description:
 - with RK_KERNEL_KMETA unset, the configuration is unchanged
 - with it set, the configuration audit is clean for every kernel type,
   and the kernel compiles for every type
 - toggling it changes only the kernel and what is built against it
 - with linux-yocto-dev (7.4-rc6), the standard type also configures
   with a clean audit, and the default path keeps the layer's usual
   result
 - with linux-yocto-rt, the preempt-rt configuration gets PREEMPT_RT and
   the real-time patch set, configures with a clean audit, and compiles;
   machines without a BSP .scc description cannot select it
 - linux-yocto-upstream with the standard type configures with a clean
   audit, and differs from linux-yocto only in options that exist only
   in the linux-yocto patches
 - yocto-check-layer's signature test passes (with and without a board's
   BSP .scc description)

Trevor Woerner (8):
  kernel: apply the linux-yocto settings to linux-yocto-dev
  kernel: add RK_KERNEL_KMETA to use BSP .scc descriptions
  kernel: support linux-yocto-rt with BSP .scc descriptions
  kernel: add kmeta hardware fragments for Rockchip
  kernel: add kmeta policy for Rockchip boards
  scripts: add dt2kconfig.py to draft hardware fragments
  scripts: add cfgattrib.py to compare kernel configurations
  README: describe using a kernel type from another layer

 README                                        | 118 +++++++
 conf/machine/include/rockchip-defaults.inc    |   4 +
 conf/machine/include/rockchip-kmeta.inc       |   5 +
 doc/kernel-kmeta/README                       |  24 ++
 .../linux/linux-yocto-rt_%.bbappend           |   4 +
 recipes-kernel/linux/linux-rockchip-kmeta.inc |   8 +
 .../bsp/rockchip/rockchip-arm64.cfg           |   6 +
 .../bsp/rockchip/rockchip-features.scc        |  20 ++
 .../rockchip-kmeta/bsp/rockchip/rockchip.cfg  |  34 +++
 .../rockchip-kmeta/bsp/rockchip/rockchip.scc  |  27 ++
 recipes-kernel/linux/linux-yocto-dev.bbappend |   1 +
 .../linux/linux-yocto-rt_%.bbappend           |  10 +
 scripts/cfgattrib.py                          | 180 +++++++++++
 scripts/dt2kconfig.py                         | 287 ++++++++++++++++++
 14 files changed, 728 insertions(+)
 create mode 100644 conf/machine/include/rockchip-kmeta.inc
 create mode 100644 doc/kernel-kmeta/README
 create mode 100644 dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-rt_%.bbappend
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-arm64.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip-features.scc
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rockchip.scc
 create mode 100644 recipes-kernel/linux/linux-yocto-dev.bbappend
 create mode 100644 recipes-kernel/linux/linux-yocto-rt_%.bbappend
 create mode 100755 scripts/cfgattrib.py
 create mode 100755 scripts/dt2kconfig.py

-- 
2.50.0.173.g8b6f19ccfc3a

