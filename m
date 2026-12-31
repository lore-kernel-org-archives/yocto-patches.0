Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1592.1798760540247932931
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:42:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=r0CkAQUw;
 spf=pass (domain: gmail.com, ip: 209.85.160.177, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56075a8ef5cso87363081cf.2
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760539; x=1799365339; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZL1HeKz4sJ1VJo85PaU1Fv37pH1m1R4vHNTr7O5Ad8=;
        b=r0CkAQUwj3w3O1cGXZe4uJHiyrFv/XA4R7xBqRLAL0baiNheGzrKsrm5CeOgjyN0qY
         pReFDsTbGpoVTuiqQSoejAUgtu+hyRElFIgKkSSOzGojAE3rC8+zqM5OUVrhXYUsEETC
         Xc1un1GXF7GhtspesoQUv0cqzlVVVMPqrOUeF1//pQpoojleBhi4TbUPlWHZGcZaer9/
         lrEvz2Tvz45HCol9IrPAobORTvp0xiuQ4rTNNEGzngGFfiera5mptWvjzJTfXjRqFqI3
         YsJ5LtR0aKrhr1mfz4zmyyFQkziwZrFb0UG0kOP6UfisnSADRanPGtQXHODnIAzPOy/o
         QW8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760539; x=1799365339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AZL1HeKz4sJ1VJo85PaU1Fv37pH1m1R4vHNTr7O5Ad8=;
        b=mA6nl/CsM1O80zrHR98Djg0q2IBJxtxqC3r6+CV9sPNsLaea3WJCm47N4PavAEjosr
         WO/ifPlP3dZMByTprZsxJ2wnkrikpxvCINYDUNAdzCibX0b3cI5DARlxI/dXsVzNNum1
         hISz5lzAUjU9jyayS+E1CyFBmktyKehymaxgp5MvFsbwvaQcE7D1/r9vZRXXQ4gETCjO
         aJcoHRxb2iU2S/tDJrlgm8b5DaVt4ORSNbltuC40X8GgWZWI9AIFePpbLKLQp2rtL5uR
         so8CxQKqDrBte22wsWI7cU+c2Uj9Ymfc6fM/np+ft/DQ3DmNc5Nru/0BiSWl9DV0op5C
         9ZRQ==
X-Gm-Message-State: AB4q+uG6NOsyYrtK4jdtzmyTIh1V+rnwb1dZwFV/3fMj9V5vACgtomuu
	iMmOG6Yu8973QknXWhoOjnbyo8SBB0QLl8tEX8J62ozur761F98E03pnitphdxE0
X-Gm-Gg: AZFdTZcywlFY0x16pgV5G9Quf+BBDoYecwmAUm13rpQ+lt54hEUiD5l5fRS6IbofXfs
	Q0Yae/nWX0J9QhYiyBkAhvu+RWiqpzLkGddGh19Scvk5hSAyhvnsAbfvdG7eeng3NiI5Bkg0ZEm
	3hFeetlAIRRl+QhGbMX1M7NiaMtscJP5dpnAjEdoDeyqcHLn7VUZy1NAaiuibgAs13l6ENHmzJo
	G0LRSapHwMmA2ufoqpgxFtij2+hRW6tUXLfn5C4HPgxH9b1iLHsorEImq6iXPhw5dHcD/mD8ydA
	GG7yiF/SJPNzVlk8M2m0WdoQTCcHsgno2W2+/Xq23/8VighdLANH8XH+WgHNyOpWPntTsRXLzAY
	Sd2sbmu99b60Nk9/PiQ9KYGWLhvIjbAFjfWkvO+LcnaRW0b1mOhhH8Dbkj9M/mLC8DRPmAEN7MS
	BFA9vs5hYoLp1sVJxxCdYGI+nVE3ir0a9YSde7tG/wYaY6FR6C5vEH26kvFBFWZ0s6zUdWH/W4S
	Ksgl5pNS4eiLi/0lVAnPPmeHcRdk90IVRBao4e4L0dA0VclKKMdPLQ/GqRCDN0IGDKLAx8U6TRW
	pf3CddmzFJDWSe/QGTqpDcwUb98lc/l/kn1No3sjmbxprP3d9Tkb1T2ysA92wgll58V10H5l7rn
	CkYX6aFvAxXgAFLh5ajPcq25JCcOYyq7x+kmNj+eoc7LtVF7BsrkR
X-Received: by 2002:ac8:5dce:0:b0:560:2999:ed6b with SMTP id d75a77b69052e-5608f4eae22mr522689621cf.58.1798760539347;
        Thu, 31 Dec 2026 15:42:19 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621e9a9b39sm166312401cf.12.2026.12.31.15.42.16
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:42:17 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 0/2] radxa-zero-3e: BSP .scc description and RK356x fragments
Date: Thu, 31 Dec 2026 18:42:10 -0500
Message-ID: <20261231234212.1310644-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:42:27 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5875
Content-Type: text/plain; charset="utf-8"

The Radxa ZERO 3E is the first board with a BSP .scc description in the
layer's kernel metadata: one for every kernel type, with board fragments
that follow the device tree's own includes. Its SoC gets fragments first
(a driver for every IP block of the RK3566/RK3568 common SoC device
tree), so that later RK356x boards only add what sits around the SoC.
The SoC and board fragments were drafted with scripts/dt2kconfig.py,
then completed by hand. The BSP .scc description is used only when
RK_KERNEL_KMETA is set.

Checked on the ZERO 3E with linux-yocto 7.2.15:
 - with RK_KERNEL_KMETA unset, its configuration is unchanged
 - with it set, the configuration audit is clean for every kernel type,
   every hardware option the fragments request takes effect under each,
   and every enabled device tree node has its driver
 - the configuration of each kernel type is identical to the one from a
   BSP .scc description written for that type alone
 - the kernel compiles for every type, and core-image-base builds both
   with the standard type and with a kernel type defined in a distro
   layer (on linux-yocto-upstream)

Booted with the standard type and compared with an image built from the
same layer revisions with RK_KERNEL_KMETA unset
(doc/kernel-kmeta/radxa-zero-3e-boot.txt):
 - every device the defconfig path binds is bound, and the HDMI sound
   card (which the defconfig path leaves unbound) registers
 - Ethernet, the USB 3 host, the GPU, the video codecs, cpufreq,
   thermal, the RTC, the LED, and KVM work on both
 - the kernel holds about 5 MB less memory, mostly by loading fewer
   modules
 - the image is 110 MiB smaller with every module installed (756 MiB
   against 866 MiB, mostly in modules), and so quicker to write to a
   card
 - the kernel reaches init 0.3 s later, because the standard type builds
   RAID6 in and benchmarks it at every boot; without that it would be
   0.3 s earlier
 - KASLR, transparent hugepages, and the display console are off, as the
   kernel type leaves them

Trevor Woerner (2):
  kernel: add kmeta fragments for the RK356x
  radxa-zero-3e: add a BSP .scc description

 conf/machine/radxa-zero-3e.conf               |   4 +
 doc/kernel-kmeta/README                       |   5 +
 doc/kernel-kmeta/radxa-zero-3e-boot.txt       | 104 +++
 doc/kernel-kmeta/radxa-zero-3e.txt            | 783 ++++++++++++++++++
 .../bsp/rockchip/radxa-zero-3.cfg             |  14 +
 .../bsp/rockchip/radxa-zero-3.scc             |   2 +
 .../bsp/rockchip/radxa-zero-3e-kmeta.scc      |  10 +
 .../bsp/rockchip/radxa-zero-3e.cfg            |   2 +
 .../bsp/rockchip/radxa-zero-3e.scc            |   7 +
 .../rockchip-kmeta/bsp/rockchip/rk356x.cfg    |  82 ++
 .../rockchip-kmeta/bsp/rockchip/rk356x.scc    |   7 +
 11 files changed, 1020 insertions(+)
 create mode 100644 doc/kernel-kmeta/radxa-zero-3e-boot.txt
 create mode 100644 doc/kernel-kmeta/radxa-zero-3e.txt
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/radxa-zero-3.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/radxa-zero-3.scc
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/radxa-zero-3e-kmeta.scc
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/radxa-zero-3e.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/radxa-zero-3e.scc
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.cfg
 create mode 100644 recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rk356x.scc

-- 
2.50.0.173.g8b6f19ccfc3a

