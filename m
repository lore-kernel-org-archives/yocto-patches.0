Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11041.1796732907745060225
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 04:28:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=loBOWlGg;
 spf=pass (domain: gmail.com, ip: 209.85.219.43, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213f004a14so62939326d6.3
        for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 04:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732907; x=1797337707; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZFH0eqG7H5dfcMrh0XuxTCilX3653VuhfcFXkps1Oc=;
        b=loBOWlGguKKS0Yb0v1pPG/mYOwExxTSALkSjKQoAbAhY8oBW0VGcRlicO4P/+etwu4
         h3FbHw2akmASlUlAgl+wbnoI2/+v0HWyALgIHlFOS/24Ns2bB51jRA9OJGBA/3WjjctF
         qrkcESEIbvRHS6Gxqy9qUDnFcwM8dr/mySyWd+GR0hAq0yAohgUtI73V2xcnL30KFp09
         nbVmlkoveE315OkV2MBHOu3tdTehq6cuCFq/y1YmQjK9eTThww52mvnBcv6GNDBP6CWV
         1zb1V1gtHbVeP6fRlzzTiAbS1bKJe3E+iEgL0o0XPPUQGAHVK3J/A4mPfqqUnB0Lb9fW
         1D+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732907; x=1797337707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZFH0eqG7H5dfcMrh0XuxTCilX3653VuhfcFXkps1Oc=;
        b=pTNXFLXBCmgH1nedpM2zikSLbjK+KQQmq4JawtgBNWQTIGHaUp9rPSQuJuLfUNcLlY
         uBhuB1QYYUPLy2JPzrFhugxb/TI+YsOuQVCEONzEB/Cx0Iu8XUjV/qRUhxXYgZBXAqdx
         8KvAyRJMwCfN6vukyaLAAow3VRJ2xGwgIUzEh21VdSsa83Z6LhPlrro8px2Pc3YLfWC0
         c8sGTtYkqRMqgBwJA78IV0SorH2s24S7kDFnEcThpSxxIgJy5p8WnGPohr2/3r4SEya9
         9Endpbc7RU6ZW+52uOnBZPdDq8obGMJ8bivJQ028bZJ8xg4dbjK2md4hmFjcGRUlSVm2
         +WiA==
X-Gm-Message-State: AB4q+uGQkuw32fKNS31AvI/i+/O7SW8PNwYTiW7K696e5/hc3be8pZMd
	lXiof4l7pQcnNgxkVnGOTMNk/qBStFc5buurlJSXMbB9WNfYMB0qVnZIZ6NbOg==
X-Gm-Gg: AZFdTZfUyWDlFaVrwo+9ISG+FKsM0tjz/62/JFyFSfA4lFdSbVdiCXOHAmalbU8MPwc
	55Jh7/eZpET0q5gEX4+Gf+UM/Wepcev65/UktAO/7Rw7sZtBmNqa5p7uRyJsIHEnEz0T7KDIBuF
	n/lWEPRPHd3mHueBAPJvg58UyUEesp+G9Nm7DJX0Xn46QtqFOvPxhM8/pk4A+u0F19triD2qzFt
	zjLT9nUmuu20K1VYzQqjg/RH32kMUemfdvV6O5uNsDaaCSRAyQIhyPwYMerHVG8Pvr1vHX74bFI
	y1PnB5HS7JJOTaYktvldUuvElOuazOc2Q2rCA+cj9DrS8u99YmfS3jojNT8dOZe6Xm+0VEB7Esx
	0x4p5nwdCaPgu3ASUwUiDwn/87+cp7w7oFEM6v2FsW2AMDb8S0bbiqxWD5F0m4XWmKedpk1yg53
	XNkOHG7p/47FmG/+2ZvWYbBlrgS1f63s4998y2v/fU7LpLVBUcrRCH1Y0ekwaaFRXxr/Ba8qLOo
	t77LJyzROACMxmhpzbEJKMLwHagE7jzTNof8dzcStHn2sNA7fLZTv4jzSrM7SpzmyieRbY0jEUW
	1S3xYLLtN7dwIZPteLGYyrYIcc2x74Nwx0KfiGPozleAEatRASf3GuscCNfnKXwn+NYa+RZy2BA
	SeXI33bZGuPxeEaR6lR/MLZ+Mfb5bng==
X-Received: by 2002:a05:6214:4348:b0:91e:8d6d:21c8 with SMTP id 6a1803df08f44-921e26a159bmr197810556d6.54.1796732906471;
        Tue, 08 Dec 2026 04:28:26 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm110939146d6.38.2026.12.08.04.28.25
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:28:25 -0800 (PST)
Date: Tue, 8 Dec 2026 07:28:23 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-rockchip][PATCH] layer.conf: migrate to
 the new layer format
Message-ID: <axf355qs2kzkOZWL@localhost.localdomain>
References: <18EEC7CD07B269A6.221088@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <18EEC7CD07B269A6.221088@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 12:28:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5694

On Sun 2026-12-06 @ 04:36:18 PM, Trevor Woerner via yocto-patches wrote:
> BitBake now requires LAYERNAME and ignores collections, priorities and
> the BBPATH, BBFILES and BBFILES_DYNAMIC settings in layer.conf. Name the
> layer meta-rockchip, use the new dependency names, and move the dynamic
> layers to dynamic-recipes/<layer name>. Layers that depend on this one
> must now name it meta-rockchip.
> 
> meta-qt5 has not migrated yet, so its directory assumes it will be
> named meta-qt5.
> 
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  conf/layer.conf                               | 25 +++----------------
>  .../recipes-qt/qt5/qtbase_%.bbappend          |  0
>  .../recipes-bsp/u-boot/files/boot.cmd.in      |  0
>  .../recipes-bsp/u-boot/files/uboot-rauc.cfg   |  0
>  .../recipes-bsp/u-boot/u-boot_%.bbappend      |  0
>  .../base-files/base-files_%.bbappend          |  0
>  .../recipes-core/base-files/files/fstab       |  0
>  .../rauc-bundles/files/development-1.cert.pem |  0
>  .../rauc-bundles/files/development-1.key.pem  |  0
>  .../rauc-bundles/rockchip-rauc-bundle.bb      |  0
>  .../recipes-core/rauc/files/ca.cert.pem       |  0
>  .../recipes-core/rauc/files/system.conf       |  0
>  .../recipes-core/rauc/rauc-conf.bbappend      |  0
>  .../recipes-core/systemd/abd-partition.bb     |  0
>  .../systemd/data-partition-overlay_1.0.bb     |  0
>  .../systemd/files/25-rootfsA.conf             |  0
>  .../systemd/files/35-rootfsB.conf             |  0
>  .../recipes-core/systemd/files/45-data.conf   |  0
>  .../recipes-core/systemd/files/data.mount     |  0
>  .../recipes-core/systemd/files/etc.mount      |  0
>  .../recipes-core/systemd/files/home.mount     |  0
>  .../recipes-core/systemd/systemd_%.bbappend   |  0
>  .../linux/linux-yocto-dev.bbappend            |  0
>  23 files changed, 4 insertions(+), 21 deletions(-)
>  rename {dynamic-layers/qt5-layer => dynamic-recipes/meta-qt5}/recipes-qt/qt5/qtbase_%.bbappend (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-bsp/u-boot/files/boot.cmd.in (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-bsp/u-boot/files/uboot-rauc.cfg (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-bsp/u-boot/u-boot_%.bbappend (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/base-files/base-files_%.bbappend (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/base-files/files/fstab (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc-bundles/files/development-1.cert.pem (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc-bundles/files/development-1.key.pem (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc/files/ca.cert.pem (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc/files/system.conf (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/rauc/rauc-conf.bbappend (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/abd-partition.bb (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/data-partition-overlay_1.0.bb (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/25-rootfsA.conf (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/35-rootfsB.conf (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/45-data.conf (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/data.mount (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/etc.mount (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/files/home.mount (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-core/systemd/systemd_%.bbappend (100%)
>  rename {dynamic-layers/rk-rauc-demo => dynamic-recipes/meta-rauc}/recipes-kernel/linux/linux-yocto-dev.bbappend (100%)

Applied to meta-rockchip, master branch.

> diff --git a/conf/layer.conf b/conf/layer.conf
> index 287c124bbd5e..2af1be58cf6e 100644
> --- a/conf/layer.conf
> +++ b/conf/layer.conf
> @@ -1,27 +1,10 @@
>  # Copyright (C) 2014 NEO-Technologies
>  # Released under the MIT license (see COPYING.MIT for the terms)
>  
> -# We have a conf and classes directory, add to BBPATH
> -BBPATH .= ":${LAYERDIR}"
> -
> -# We have recipes-* directories, add to BBFILES
> -BBFILES += "${LAYERDIR}/recipes-*/*/*.bb ${LAYERDIR}/recipes-*/*/*.bbappend"
> -
> -BBFILE_COLLECTIONS += "rockchip"
> -BBFILE_PATTERN_rockchip = "^${LAYERDIR}/"
> -BBFILE_PRIORITY_rockchip = "1"
> +LAYERNAME = "meta-rockchip"
>  
>  # This should only be incremented on significant changes that will
>  # cause compatibility issues with other layers
> -LAYERVERSION_rockchip = "1"
> -LAYERSERIES_COMPAT_rockchip = "blacksail"
> -LAYERDEPENDS_rockchip = "core meta-arm"
> -
> -BBFILES_DYNAMIC += " \
> -    qt5-layer:${LAYERDIR}/dynamic-layers/qt5-layer/*/*/*.bb \
> -    qt5-layer:${LAYERDIR}/dynamic-layers/qt5-layer/*/*/*.bbappend \
> -"
> -BBFILES_DYNAMIC += " \
> -    rauc:${LAYERDIR}/dynamic-layers/rk-rauc-demo/*/*/*.bb \
> -    rauc:${LAYERDIR}/dynamic-layers/rk-rauc-demo/*/*/*.bbappend \
> -"
> +LAYERVERSION = "1"
> +LAYERSERIES_COMPAT = "garburn"
> +LAYERDEPENDS = "oe-core meta-arm"
> diff --git a/dynamic-layers/qt5-layer/recipes-qt/qt5/qtbase_%.bbappend b/dynamic-recipes/meta-qt5/recipes-qt/qt5/qtbase_%.bbappend
> similarity index 100%
> rename from dynamic-layers/qt5-layer/recipes-qt/qt5/qtbase_%.bbappend
> rename to dynamic-recipes/meta-qt5/recipes-qt/qt5/qtbase_%.bbappend
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/boot.cmd.in b/dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/boot.cmd.in
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/boot.cmd.in
> rename to dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/boot.cmd.in
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/uboot-rauc.cfg b/dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/uboot-rauc.cfg
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/files/uboot-rauc.cfg
> rename to dynamic-recipes/meta-rauc/recipes-bsp/u-boot/files/uboot-rauc.cfg
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/u-boot_%.bbappend b/dynamic-recipes/meta-rauc/recipes-bsp/u-boot/u-boot_%.bbappend
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-bsp/u-boot/u-boot_%.bbappend
> rename to dynamic-recipes/meta-rauc/recipes-bsp/u-boot/u-boot_%.bbappend
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/base-files/base-files_%.bbappend b/dynamic-recipes/meta-rauc/recipes-core/base-files/base-files_%.bbappend
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/base-files/base-files_%.bbappend
> rename to dynamic-recipes/meta-rauc/recipes-core/base-files/base-files_%.bbappend
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/base-files/files/fstab b/dynamic-recipes/meta-rauc/recipes-core/base-files/files/fstab
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/base-files/files/fstab
> rename to dynamic-recipes/meta-rauc/recipes-core/base-files/files/fstab
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.cert.pem b/dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.cert.pem
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.cert.pem
> rename to dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.cert.pem
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.key.pem b/dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.key.pem
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/files/development-1.key.pem
> rename to dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/files/development-1.key.pem
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb b/dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb
> rename to dynamic-recipes/meta-rauc/recipes-core/rauc-bundles/rockchip-rauc-bundle.bb
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/ca.cert.pem b/dynamic-recipes/meta-rauc/recipes-core/rauc/files/ca.cert.pem
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/ca.cert.pem
> rename to dynamic-recipes/meta-rauc/recipes-core/rauc/files/ca.cert.pem
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/system.conf b/dynamic-recipes/meta-rauc/recipes-core/rauc/files/system.conf
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc/files/system.conf
> rename to dynamic-recipes/meta-rauc/recipes-core/rauc/files/system.conf
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/rauc/rauc-conf.bbappend b/dynamic-recipes/meta-rauc/recipes-core/rauc/rauc-conf.bbappend
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/rauc/rauc-conf.bbappend
> rename to dynamic-recipes/meta-rauc/recipes-core/rauc/rauc-conf.bbappend
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/abd-partition.bb b/dynamic-recipes/meta-rauc/recipes-core/systemd/abd-partition.bb
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/abd-partition.bb
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/abd-partition.bb
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/data-partition-overlay_1.0.bb b/dynamic-recipes/meta-rauc/recipes-core/systemd/data-partition-overlay_1.0.bb
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/data-partition-overlay_1.0.bb
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/data-partition-overlay_1.0.bb
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/25-rootfsA.conf b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/25-rootfsA.conf
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/25-rootfsA.conf
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/25-rootfsA.conf
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/35-rootfsB.conf b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/35-rootfsB.conf
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/35-rootfsB.conf
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/35-rootfsB.conf
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/45-data.conf b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/45-data.conf
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/45-data.conf
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/45-data.conf
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/data.mount b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/data.mount
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/data.mount
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/data.mount
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/etc.mount b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/etc.mount
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/etc.mount
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/etc.mount
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/home.mount b/dynamic-recipes/meta-rauc/recipes-core/systemd/files/home.mount
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/files/home.mount
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/files/home.mount
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-core/systemd/systemd_%.bbappend b/dynamic-recipes/meta-rauc/recipes-core/systemd/systemd_%.bbappend
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-core/systemd/systemd_%.bbappend
> rename to dynamic-recipes/meta-rauc/recipes-core/systemd/systemd_%.bbappend
> diff --git a/dynamic-layers/rk-rauc-demo/recipes-kernel/linux/linux-yocto-dev.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
> similarity index 100%
> rename from dynamic-layers/rk-rauc-demo/recipes-kernel/linux/linux-yocto-dev.bbappend
> rename to dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
> -- 
> 2.50.0.173.g8b6f19ccfc3a
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5681): https://lists.yoctoproject.org/g/yocto-patches/message/5681
> Mute This Topic: https://lists.yoctoproject.org/mt/122626702/900817
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13168745/900817/63955952/xyzzy [twoerner@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
> 
