Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26607.1798677800180773621
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 16:43:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jbmD7gPC;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9264e81898bso89356596d6.3
        for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 16:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677799; x=1799282599; darn=lists.yoctoproject.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LUFZkZot3O9qTGTcRVKZsB9cHLyAxzrscgxR0QCHQ4Q=;
        b=jbmD7gPCIUj5wRNYo+32NLX+53SrEeOEvFAGosEZOgPjPsghBB4lFPx2BmN6D2FbOp
         pLpUYOywXhMsPUrw2IvWUAZVS+EYXWdNq7FQ6FrO9mlq980gIBxM1ktHcUJjf8orZh1d
         1jFFZRf2VOIlxkshjlwc8kXCKoQP2BXh/IqksPxSXvLgfeeRc1oOu8meIiuXzhW5Zwcb
         zNMsSDLt4HnLfHhWAc+96E9WfZ2/y2CtSP4VtpEk+fHQs1l++EQIwOtvRjFVQ9hMF6CD
         BMFsa7d40SPA8RBh9qBv/MztjFnVIMpQ54bb9SsXjSTMsRTSUMsGXzxXP7orDnx+NWQn
         83+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677799; x=1799282599;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LUFZkZot3O9qTGTcRVKZsB9cHLyAxzrscgxR0QCHQ4Q=;
        b=BR1RewsHy4BJqoN0IkA7hGrVk7GN6CZsXbkJDnGQwxobKFXe/w1b4ouKCHuVRsa3cA
         yr7OuOSEh5817MbP28Jsp0oJvZw2r2W5UiDHt6s17GYuprb+NrGGcstiCz5Qt1XZktl5
         2okM+an8WmTH5+oviwcPj0geZy09pGn6iy22eyrj2ev4gsl+3Iu+LwprmJj8Ugq4TS9S
         PCnrqVP9SnwANzyVx/J6/UZHCCtFobsiN62PUHz+1hpjD+2O2QqAi+PzFJi8AmuyWjx+
         7nWaSEHF9Fh5JVq5z71s/8L8T1eFJX7kAmfPdp8eQ2k2w5t4TEPnJpf7ly+288FArCBS
         TF1w==
X-Gm-Message-State: AB4q+uG2MAEGc6LZ5qNd0AAmM09Z05fK786rVGn439BqxXZTAcfbipbU
	dJBhtOsy8fF9OfZmHCt7oLZlSqazZE1MhTZ/vsHtdCaZb/OFF0q7HHHXD/GNLXm5
X-Gm-Gg: AZFdTZcsfBVMx4I+pcAOvBHQ/ZXmP/0mnrohF2ihnC+rQVohc73hPQKJMGYhJqvlxmE
	BRk2rgQeqbv4feJfRJGilFATevUAYa5bDr0+qGTQOKBBcIb+TDDsrtYkdTGp7ovWRNE2Bi754GT
	gmMVk3/aUIWyc9PUoarQBZBMg1zLCZ55cYFBj9pRiQUyjQq5yX1qXfDN2JIq5wuIyWvMUiPWwJR
	71NwDVfkHj8BnGn4VXCT9NaDH7qfFr/AQV3gdqHBAhy7Y9r37jNMORJpDu1Do5332kbBWE3cnG1
	UASnIhEWIo6acRF4+gR4LMxM1bktiqRU6qRpiWYesbFnZnHossFIPx+BQSLdkcH/RFOegbkHRoV
	dTosA2sUnw5ALb0wMzsqIpYLniCztlU9//dh6ywQaiWjKwn2nCBLxmrqCT2Qs/5XIGCDkhlEu4q
	QtyuvGV/qJDefb0bk82T85AC35V3LkTTZXmeJaBEoyR6NAChCgGyhr7+ueg9/bGL12mDPJ1bDEP
	FaGzFfT8VecJoekeWu/ZiypT2mJhIuGm1Yj6uUcP1baa9M/NoJILWwwWTPUzplXyskc8NjIddRj
	Fs0dthrPuvrZkcbq/ptqTA7I7dZ5VMKcCUI47EGytM+IYZX5r/CSv2QtOPwDcYLmJgxtQF4V+10
	wawH++cdB8QMO5dF5P6/xhnVyxP9wDeU3fTUvPTvHPWgBJFpyyvUnEMEBMOc+7gxbOBkS8WRfLQ
	==
X-Received: by 2002:a05:6214:43c2:b0:924:943f:bb96 with SMTP id 6a1803df08f44-9249fcca45bmr518260096d6.18.1798677798996;
        Wed, 30 Dec 2026 16:43:18 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660132145sm160370596d6.33.2026.12.30.16.43.17
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:43:18 -0800 (PST)
Date: Wed, 30 Dec 2026 19:43:16 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-rockchip][PATCH] treewide: use booleans
 for on/off variables
Message-ID: <azWlJIkt_297aLJ9@localhost.localdomain>
References: <18F569DA8481F3B0.1697558@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <18F569DA8481F3B0.1697558@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 00:43:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5861

On Mon 2026-12-28 @ 07:13:28 AM, Trevor Woerner via yocto-patches wrote:
> The layer's on/off variables disagreed about what counts as true: some
> accepted "1" or "yes", others only "1", and those failed to parse or
> silently did nothing when set to True. Set them to True or False and
> read them with d.getBool(), so any other value now stops parsing with an
> error naming the variable; configurations that use "1" or "yes" need
> updating. ALLOW_EMPTY in the rkbin recipes becomes True as well.
> UBOOT_EXTLINUX stays "1", since OE-Core still compares it with that
> string.
>=20
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  README                                        | 21 ++++++++++---------
>  conf/machine/include/px30.inc                 |  2 +-
>  conf/machine/include/rk3066.inc               |  4 ++--
>  conf/machine/include/rk3188.inc               |  4 ++--
>  conf/machine/include/rk3288.inc               |  4 ++--
>  conf/machine/include/rk3308.inc               | 10 ++++-----
>  conf/machine/include/rk3328.inc               |  2 +-
>  conf/machine/include/rk3399.inc               |  2 +-
>  conf/machine/include/rk3566.inc               |  4 ++--
>  conf/machine/include/rk3568.inc               |  4 ++--
>  conf/machine/include/rk3588s.inc              |  4 ++--
>  conf/machine/include/rockchip-defaults.inc    |  6 +++---
>  conf/machine/include/rockchip-extlinux.inc    |  6 +++---
>  conf/machine/include/rockchip-rauc.inc        |  4 ++--
>  conf/machine/include/rockchip-wic.inc         |  4 ++--
>  .../linux/linux-yocto-dev.bbappend            |  4 ++--
>  .../linux/linux-yocto_%.bbappend              |  2 +-
>  recipes-bsp/rkbin/rk3308-rkbin_git.bb         |  2 +-
>  recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb   | 16 +++++++-------
>  recipes-bsp/rkbin/rockchip-rkbin.inc          |  2 +-
>  recipes-bsp/u-boot/u-boot_%.bbappend          |  4 ++--
>  recipes-graphics/mesa/mesa.bbappend           |  2 +-
>  recipes-kernel/linux/linux-rockchip.inc       |  2 +-
>  .../gstreamer1.0-plugins-bad_%.bbappend       |  2 +-
>  24 files changed, 59 insertions(+), 58 deletions(-)

Applied to meta-rockchip, master branch.

> diff --git a/README b/README
> index 3e4c94044235..4bd3d03a2c2e 100644
> --- a/README
> +++ b/README
> @@ -75,9 +75,9 @@ Notes:
>=20
>  	If you wish to use a configuration for the DDR binary blob provided in
>  	rockchip-rkbin-ddr recipe that differs from the default, you can set the
> -	RKBIN_DDR_RECONFIGURE variable to 1 for your machine, e.g.:
> +	RKBIN_DDR_RECONFIGURE variable to True for your machine, e.g.:
>=20
> -		RKBIN_DDR_RECONFIGURE:my-machine =3D "1"
> +		RKBIN_DDR_RECONFIGURE:my-machine =3D True
>=20
>  	You will need to provide your custom ddrbin_param.txt via your bbappend=
, e.g.
>  	your ddrbin_param in
> @@ -108,7 +108,7 @@ Notes:
>  	If, however, the user would prefer to use the latest binary ddr
>  	initializer from rkbin, simply set:
>=20
> -		RKBIN_RK3308_LATEST =3D "1"
> +		RKBIN_RK3308_LATEST =3D True
>=20
>  	in the configuration (e.g. conf/local.conf).
>=20
> @@ -134,7 +134,7 @@ Notes:
>  	- enable 'systemd' as your init system
>  	- add the meta-rauc layer to your build (with the corresponding branch)
>  	- add 'rauc' to your DISTRO_FEATURES
> -	- enable RK_RAUC_DEMO in your config
> +	- set RK_RAUC_DEMO =3D True in your config
>=20
>  	If you wish to implement your own RAUC update without using the example=
 from
>  	this layer, perform the same steps as above except for the step enabling
> @@ -166,7 +166,7 @@ Notes:
>  	making use of this mechanism. To enable the demo included in this layer
>  	RAUC must be enabled, then also enable:
>=20
> -		RK_OVERLAY_DEMO
> +		RK_OVERLAY_DEMO =3D True
>=20
>  	This demo includes overlays for both the /etc and /home directories.
>  	With these overlays in place, you can change a user's password, or add
> @@ -202,7 +202,7 @@ Notes:
>=20
>  	If you wish to NOT build those plugins anymore, you can set
>=20
> -		ENABLE_STATELESS_VPU_GST =3D "0"
> +		ENABLE_STATELESS_VPU_GST =3D False
>=20
>  	in any appropriate conf file (or in a
>  	gstreamer1.0-plugins-bad_%.bbappend in your own layer).
> @@ -216,8 +216,9 @@ Notes:
>=20
>  	When generating an image, the BSP code needs to know whether or not to
>  	package the kernel pieces as a fitImage or not. By default it is assumed
> -	most MACHINEs will use the fitImage format. Otherwise disable the
> -	RK_KERNEL_FITIMAGE variable boolean to indicate otherwise.
> +	most MACHINEs will use the fitImage format. Otherwise set:
> +
> +		RK_KERNEL_FITIMAGE =3D False
>=20
>  	NOTE: this variable must be set before any include/require in the
>  	      machine configuration file
> @@ -232,7 +233,7 @@ Notes:
>  	This NPU is an AI hardware-accelerator. You can enable its support by
>  	setting:
>=20
> -		ENABLE_UPSTREAM_RKNPU =3D "1"
> +		ENABLE_UPSTREAM_RKNPU =3D True
>=20
>  	in the configuration (e.g. conf/local.conf). It only takes effect on
>  	machines whose MACHINE_FEATURES contain "rknpu", which the RK3588(S)
> @@ -260,7 +261,7 @@ U-Boot Environment:
>  	If enabled, to additionally have the U-Boot environment generated and
>  	stored in the image, also enable the following variable (default: off):
>=20
> -		RK_IMAGE_INCLUDES_UBOOT_ENV
> +		RK_IMAGE_INCLUDES_UBOOT_ENV =3D True
>=20
>  	The script:
>=20
> diff --git a/conf/machine/include/px30.inc b/conf/machine/include/px30.inc
> index 1997f6fe6a9d..aee208dba8c0 100644
> --- a/conf/machine/include/px30.inc
> +++ b/conf/machine/include/px30.inc
> @@ -18,4 +18,4 @@ TFA_BUILD_TARGET =3D "bl31"
>  UBOOT_SUFFIX ?=3D "itb"
>  UBOOT_ENTRYPOINT ?=3D "0x06000000"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3066.inc b/conf/machine/include/rk306=
6.inc
> index fdca5770cc60..76ed9ef15bc5 100644
> --- a/conf/machine/include/rk3066.inc
> +++ b/conf/machine/include/rk3066.inc
> @@ -2,7 +2,7 @@
>  # Released under the MIT license (see COPYING.MIT for the terms)
>=20
>  SOC_FAMILY =3D "rk3066"
> -RK_KERNEL_FITIMAGE ?=3D "False"
> +RK_KERNEL_FITIMAGE ?=3D False
>=20
>  require conf/machine/include/soc-family.inc
>  require conf/machine/include/rockchip-defaults.inc
> @@ -12,4 +12,4 @@ SERIAL_CONSOLES =3D "115200;ttyS2"
>=20
>  KBUILD_DEFCONFIG =3D "multi_v7_defconfig"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3188.inc b/conf/machine/include/rk318=
8.inc
> index 102726f59e28..47cf783462ab 100644
> --- a/conf/machine/include/rk3188.inc
> +++ b/conf/machine/include/rk3188.inc
> @@ -2,7 +2,7 @@
>  # Released under the MIT license (see COPYING.MIT for the terms)
>=20
>  SOC_FAMILY  =3D "rk3188"
> -RK_KERNEL_FITIMAGE ?=3D "False"
> +RK_KERNEL_FITIMAGE ?=3D False
>=20
>  require conf/machine/include/soc-family.inc
>  require conf/machine/include/rockchip-defaults.inc
> @@ -12,4 +12,4 @@ SERIAL_CONSOLES =3D "115200;ttyFIQ0"
>=20
>  KBUILD_DEFCONFIG =3D "multi_v7_defconfig"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3288.inc b/conf/machine/include/rk328=
8.inc
> index 8886beafaa4b..b2f4a35030d5 100644
> --- a/conf/machine/include/rk3288.inc
> +++ b/conf/machine/include/rk3288.inc
> @@ -2,7 +2,7 @@
>  # Released under the MIT license (see COPYING.MIT for the terms)
>=20
>  SOC_FAMILY =3D "rk3288"
> -RK_KERNEL_FITIMAGE ?=3D "False"
> +RK_KERNEL_FITIMAGE ?=3D False
>=20
>  require conf/machine/include/soc-family.inc
>  require conf/machine/include/rockchip-defaults.inc
> @@ -15,4 +15,4 @@ KBUILD_DEFCONFIG ?=3D "multi_v7_defconfig"
>  # Set UBOOT_SUFFIX to "itb" if you are going to use OP-TEE
>  UBOOT_SUFFIX ?=3D "img"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3308.inc b/conf/machine/include/rk330=
8.inc
> index 59007ceb0f8d..140e137f5c48 100644
> --- a/conf/machine/include/rk3308.inc
> +++ b/conf/machine/include/rk3308.inc
> @@ -2,7 +2,7 @@ SOC_FAMILY =3D "rk3308"
>=20
>  DEFAULTTUNE ?=3D "cortexa35-crypto"
>=20
> -ROCKCHIP_CLOSED_TPL ?=3D "1"
> +ROCKCHIP_CLOSED_TPL ?=3D True
>=20
>  require conf/machine/include/soc-family.inc
>  require conf/machine/include/rockchip-defaults.inc
> @@ -16,7 +16,7 @@ KBUILD_DEFCONFIG ?=3D "defconfig"
>  UBOOT_SUFFIX ?=3D "itb"
>  UBOOT_ENTRYPOINT ?=3D "0x06000000"
>=20
> -PREFERRED_PROVIDER_trusted-firmware-a =3D "${@bb.utils.contains('RKBIN_R=
K3308_LATEST', '1', 'rockchip-rkbin-tf-a', 'rk3308-rkbin', d)}"
> -PREFERRED_PROVIDER_rockchip-rkbin-ddr =3D "${@bb.utils.contains('RKBIN_R=
K3308_LATEST', '1', 'rockchip-rkbin-ddr', 'rk3308-rkbin', d)}"
> -PREFERRED_PROVIDER_rockchip-rkbin-tf-a =3D "${@bb.utils.contains('RKBIN_=
RK3308_LATEST', '1', 'rockchip-rkbin-tf-a', 'rk3308-rkbin', d)}"
> -PREFERRED_PROVIDER_rockchip-rkbin-optee-os =3D "${@bb.utils.contains('RK=
BIN_RK3308_LATEST', '1', 'rockchip-rkbin-optee-os', 'rk3308-rkbin', d)}"
> +PREFERRED_PROVIDER_trusted-firmware-a =3D "${@'rockchip-rkbin-tf-a' if d=
=2EgetBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
> +PREFERRED_PROVIDER_rockchip-rkbin-ddr =3D "${@'rockchip-rkbin-ddr' if d.=
getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
> +PREFERRED_PROVIDER_rockchip-rkbin-tf-a =3D "${@'rockchip-rkbin-tf-a' if =
d.getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
> +PREFERRED_PROVIDER_rockchip-rkbin-optee-os =3D "${@'rockchip-rkbin-optee=
-os' if d.getBool('RKBIN_RK3308_LATEST') else 'rk3308-rkbin'}"
> diff --git a/conf/machine/include/rk3328.inc b/conf/machine/include/rk332=
8.inc
> index 34a61096cb3c..2935868ee14b 100644
> --- a/conf/machine/include/rk3328.inc
> +++ b/conf/machine/include/rk3328.inc
> @@ -18,4 +18,4 @@ TFA_BUILD_TARGET =3D "bl31"
>  UBOOT_SUFFIX ?=3D "itb"
>  UBOOT_ENTRYPOINT ?=3D "0x06000000"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3399.inc b/conf/machine/include/rk339=
9.inc
> index 166db7b80059..d78f0f191674 100644
> --- a/conf/machine/include/rk3399.inc
> +++ b/conf/machine/include/rk3399.inc
> @@ -18,4 +18,4 @@ TFA_BUILD_TARGET =3D "bl31"
>  UBOOT_SUFFIX ?=3D "itb"
>  UBOOT_ENTRYPOINT ?=3D "0x06000000"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3566.inc b/conf/machine/include/rk356=
6.inc
> index f6bf5c37d60e..fa320296cb29 100644
> --- a/conf/machine/include/rk3566.inc
> +++ b/conf/machine/include/rk3566.inc
> @@ -2,7 +2,7 @@ SOC_FAMILY =3D "rk3566"
>=20
>  DEFAULTTUNE ?=3D "cortexa55"
>=20
> -ROCKCHIP_CLOSED_TPL ?=3D "1"
> +ROCKCHIP_CLOSED_TPL ?=3D True
>=20
>  require conf/machine/include/soc-family.inc
>  require conf/machine/include/rockchip-defaults.inc
> @@ -20,4 +20,4 @@ UBOOT_ENTRYPOINT ?=3D "0x06000000"
>  TFA_PLATFORM =3D "rk3568"
>  TFA_BUILD_TARGET =3D "bl31"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3568.inc b/conf/machine/include/rk356=
8.inc
> index 050110892f46..e7b2b99d9dfa 100644
> --- a/conf/machine/include/rk3568.inc
> +++ b/conf/machine/include/rk3568.inc
> @@ -2,7 +2,7 @@ SOC_FAMILY =3D "rk3568"
>=20
>  DEFAULTTUNE ?=3D "cortexa55"
>=20
> -ROCKCHIP_CLOSED_TPL ?=3D "1"
> +ROCKCHIP_CLOSED_TPL ?=3D True
>=20
>  require conf/machine/include/soc-family.inc
>  require conf/machine/include/rockchip-defaults.inc
> @@ -20,4 +20,4 @@ UBOOT_ENTRYPOINT ?=3D "0x06000000"
>  TFA_PLATFORM =3D "rk3568"
>  TFA_BUILD_TARGET =3D "bl31"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
> diff --git a/conf/machine/include/rk3588s.inc b/conf/machine/include/rk35=
88s.inc
> index a972cd61247e..bb7e43823a43 100644
> --- a/conf/machine/include/rk3588s.inc
> +++ b/conf/machine/include/rk3588s.inc
> @@ -2,7 +2,7 @@ SOC_FAMILY ?=3D "rk3588s"
>  MACHINEOVERRIDES =3D. "rk3588s:"
>  DEFAULTTUNE ?=3D "cortexa76-cortexa55-crypto"
>=20
> -ROCKCHIP_CLOSED_TPL ?=3D "1"
> +ROCKCHIP_CLOSED_TPL ?=3D True
>=20
>  require conf/machine/include/rockchip-defaults.inc
>  require conf/machine/include/arm/armv8-2a/tune-cortexa76-cortexa55.inc
> @@ -19,7 +19,7 @@ UBOOT_ENTRYPOINT ?=3D "0x06000000"
>  TFA_PLATFORM =3D "rk3588"
>  TFA_BUILD_TARGET =3D "bl31"
>=20
> -ENABLE_STATELESS_VPU_GST ?=3D "1"
> +ENABLE_STATELESS_VPU_GST ?=3D True
>=20
>  # NPU supported by the upstream Rocket driver (see ENABLE_UPSTREAM_RKNPU)
>  MACHINE_FEATURES +=3D "rknpu"
> diff --git a/conf/machine/include/rockchip-defaults.inc b/conf/machine/in=
clude/rockchip-defaults.inc
> index 59773ec2360c..3bf21a19ab6e 100644
> --- a/conf/machine/include/rockchip-defaults.inc
> +++ b/conf/machine/include/rockchip-defaults.inc
> @@ -1,17 +1,17 @@
>  # meta-rockchip default settings
> -MACHINEOVERRIDES =3D. "${@bb.utils.contains('ROCKCHIP_CLOSED_TPL', '1', =
'closed-tpl:', '', d)}"
> +MACHINEOVERRIDES =3D. "${@'closed-tpl:' if d.getBool('ROCKCHIP_CLOSED_TP=
L') else ''}"
>  MACHINEOVERRIDES =3D. "rockchip:"
>  # 'rknpu' marks an NPU supported by the upstream Rocket driver
>  MACHINEOVERRIDES .=3D "${@bb.utils.contains('MACHINE_FEATURES', 'rknpu',=
 ':rknpu', '', d)}"
>=20
>  # kernel
>  # RK_KERNEL_FITIMAGE needs to be set before the next "require ..."
> -RK_KERNEL_FITIMAGE ?=3D "True"
> +RK_KERNEL_FITIMAGE ?=3D True
>  PREFERRED_PROVIDER_virtual/kernel ?=3D "linux-yocto"
>  KCONFIG_MODE ?=3D "alldefconfig"
>  MACHINE_ESSENTIAL_EXTRA_RDEPENDS_KERNEL =3D "kernel-devicetree"
>  MACHINE_ESSENTIAL_EXTRA_RDEPENDS +=3D "${MACHINE_ESSENTIAL_EXTRA_RDEPEND=
S_KERNEL}"
> -require ${@ 'conf/machine/include/rockchip-fitimage.inc' if bb.utils.to_=
boolean(d.getVar('RK_KERNEL_FITIMAGE')) else ''}
> +require ${@ 'conf/machine/include/rockchip-fitimage.inc' if d.getBool('R=
K_KERNEL_FITIMAGE') else ''}
>  KERNEL_IMAGETYPE ?=3D "zImage"
>=20
>  # xserver
> diff --git a/conf/machine/include/rockchip-extlinux.inc b/conf/machine/in=
clude/rockchip-extlinux.inc
> index 20f339675483..056feb6afb14 100644
> --- a/conf/machine/include/rockchip-extlinux.inc
> +++ b/conf/machine/include/rockchip-extlinux.inc
> @@ -13,11 +13,11 @@ NONFITDT ?=3D "${@d.getVar('KERNEL_DEVICETREE').split=
()[0].split('/')[1]}"
>=20
>  UBOOT_EXTLINUX ?=3D "1"
>  UBOOT_EXTLINUX_ROOT ?=3D "root=3DPARTLABEL=3DrootfsA"
> -UBOOT_EXTLINUX_FDTDIR ?=3D "${@ '' if bb.utils.to_boolean(d.getVar('RK_K=
ERNEL_FITIMAGE')) else '/boot'}"
> -UBOOT_EXTLINUX_FDT ?=3D "${@ '' if bb.utils.to_boolean(d.getVar('RK_KERN=
EL_FITIMAGE')) else '/boot/${NONFITDT}'}"
> +UBOOT_EXTLINUX_FDTDIR ?=3D "${@ '' if d.getBool('RK_KERNEL_FITIMAGE') el=
se '/boot'}"
> +UBOOT_EXTLINUX_FDT ?=3D "${@ '' if d.getBool('RK_KERNEL_FITIMAGE') else =
'/boot/${NONFITDT}'}"
>  UBOOT_EXTLINUX_CONSOLE ?=3D "earlycon console=3Dtty1 console=3D${RK_CONS=
OLE_DEVICE},${RK_CONSOLE_BAUD}n8"
>  UBOOT_EXTLINUX_KERNEL_ARGS ?=3D "rootwait rw rootfstype=3Dext4"
> -UBOOT_EXTLINUX_KERNEL_IMAGE ?=3D "/boot/${@ 'fitImage' if bb.utils.to_bo=
olean(d.getVar('RK_KERNEL_FITIMAGE')) else '${KERNEL_IMAGETYPE}'}"
> +UBOOT_EXTLINUX_KERNEL_IMAGE ?=3D "/boot/${@ 'fitImage' if d.getBool('RK_=
KERNEL_FITIMAGE') else '${KERNEL_IMAGETYPE}'}"
>  UBOOT_EXTLINUX_LABELS ?=3D "default"
>  UBOOT_EXTLINUX_MENU_DESCRIPTION:default ?=3D "${MACHINE}"
>=20
> diff --git a/conf/machine/include/rockchip-rauc.inc b/conf/machine/includ=
e/rockchip-rauc.inc
> index 3ea95298fed6..762f998dc4df 100644
> --- a/conf/machine/include/rockchip-rauc.inc
> +++ b/conf/machine/include/rockchip-rauc.inc
> @@ -1,5 +1,5 @@
>  # 'RK_RAUC_DEMO' indicates the user wants to use the
>  # rauc demo configuration from this layer
> -OVERRIDES .=3D "${@ ':rk-rauc-demo' if bb.utils.to_boolean(d.getVar('RK_=
RAUC_DEMO'), False) else ''}"
> +OVERRIDES .=3D "${@ ':rk-rauc-demo' if d.getBool('RK_RAUC_DEMO') else ''=
}"
>  IMAGE_INSTALL:append:rk-rauc-demo =3D " abd-partition"
> -IMAGE_INSTALL:append:rk-rauc-demo =3D " ${@ 'data-partition-overlay' if =
bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
> +IMAGE_INSTALL:append:rk-rauc-demo =3D " ${@ 'data-partition-overlay' if =
d.getBool('RK_OVERLAY_DEMO') else ''}"
> diff --git a/conf/machine/include/rockchip-wic.inc b/conf/machine/include=
/rockchip-wic.inc
> index 0e0aa5d9b340..33980e83a46f 100644
> --- a/conf/machine/include/rockchip-wic.inc
> +++ b/conf/machine/include/rockchip-wic.inc
> @@ -17,10 +17,10 @@ WKS_FILE_DEPENDS ?=3D " \
>  	virtual/bootloader \
>  	"
>=20
> -RK_IMAGE_INCLUDES_UBOOT_ENV ?=3D "no"
> +RK_IMAGE_INCLUDES_UBOOT_ENV ?=3D False
>  RK_UBOOT_ENV =3D " "
>  RK_UBOOT_ENV:rk-u-boot-env =3D "${@ '--source rawcopy --sourceparams=3Df=
ile=3Du-boot.env' \
> -	if bb.utils.to_boolean(d.getVar('RK_IMAGE_INCLUDES_UBOOT_ENV'), False) =
else ' '}"
> +	if d.getBool('RK_IMAGE_INCLUDES_UBOOT_ENV') else ' '}"
>=20
>  WICVARS:append =3D " \
>  	RK_UBOOT_ENV \
> diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-d=
ev.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-de=
v.bbappend
> index 0f0e67f4f770..d9996a0e9e73 100644
> --- a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbap=
pend
> +++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbap=
pend
> @@ -1,4 +1,4 @@
> -require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if bb.utils.to_b=
oolean(d.getVar('RK_RAUC_DEMO'), False) else ''}
> +require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if d.getBool('RK=
_RAUC_DEMO') else ''}
>=20
>  # the overlay demo mounts /etc and /home with overlayfs
> -KERNEL_FEATURES:append:rk-rauc-demo =3D "${@' features/overlayfs/overlay=
fs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
> +KERNEL_FEATURES:append:rk-rauc-demo =3D "${@' features/overlayfs/overlay=
fs.scc' if d.getBool('RK_OVERLAY_DEMO') else ''}"
> diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%=
=2Ebbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.=
bbappend
> index d8fe50f92bf3..237e8b178452 100644
> --- a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappe=
nd
> +++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappe=
nd
> @@ -1,2 +1,2 @@
>  # the overlay demo mounts /etc and /home with overlayfs
> -KERNEL_FEATURES:append:rk-rauc-demo =3D "${@' features/overlayfs/overlay=
fs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
> +KERNEL_FEATURES:append:rk-rauc-demo =3D "${@' features/overlayfs/overlay=
fs.scc' if d.getBool('RK_OVERLAY_DEMO') else ''}"
> diff --git a/recipes-bsp/rkbin/rk3308-rkbin_git.bb b/recipes-bsp/rkbin/rk=
3308-rkbin_git.bb
> index 2ee173c5ecf7..925ee4ca5fc1 100644
> --- a/recipes-bsp/rkbin/rk3308-rkbin_git.bb
> +++ b/recipes-bsp/rkbin/rk3308-rkbin_git.bb
> @@ -25,7 +25,7 @@ do_install() {
>  }
>=20
>  PACKAGES =3D "${PN}"
> -ALLOW_EMPTY:${PN} =3D "1"
> +ALLOW_EMPTY:${PN} =3D True
>=20
>  do_deploy:rk3308() {
>  	# Prebuilt TF-A
> diff --git a/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb b/recipes-bsp/rk=
bin/rockchip-rkbin-ddr_git.bb
> index 7f1e82081ed2..9da84958b679 100644
> --- a/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb
> +++ b/recipes-bsp/rkbin/rockchip-rkbin-ddr_git.bb
> @@ -25,29 +25,29 @@ DDRBIN_TOOL_SOC:rk3588s ?=3D "rk3588"
>=20
>  # The following is only required if DDR bin blob needs to be modified
>  # (e.g. different UART controller, UART mux, or baudrate)
> -# RKBIN_DDR_RECONFIGURE =3D "1" if it needs to be modified, all below lo=
gic needs to
> -# depend on that value be 1, and not run if 0.
> -RKBIN_DDR_RECONFIGURE ?=3D "0"
> +# RKBIN_DDR_RECONFIGURE =3D True if it needs to be modified, all below l=
ogic needs to
> +# depend on that value being True, and not run if False.
> +RKBIN_DDR_RECONFIGURE ?=3D False
>=20
>  # The tool (ddrbin_tool.py) for modifying the DDR bin is from rockchip-r=
kbin-native...
> -DEPENDS +=3D "${@'rockchip-rkbin-native' if d.getVar('RKBIN_DDR_RECONFIG=
URE') =3D=3D '1' else ''}"
> +DEPENDS +=3D "${@'rockchip-rkbin-native' if d.getBool('RKBIN_DDR_RECONFI=
GURE') else ''}"
>=20
>  # ... and it expects a file as input, which is named ddrbin_param.txt in=
 the tree.
> -SRC_URI +=3D "${@'file://ddrbin_param.txt' if d.getVar('RKBIN_DDR_RECONF=
IGURE') =3D=3D '1' else ''}"
> +SRC_URI +=3D "${@'file://ddrbin_param.txt' if d.getBool('RKBIN_DDR_RECON=
FIGURE') else ''}"
>=20
>  python __anonymous() {
>      # Because rockchip-rkbin.inc inherits bin_package and we need to run=
 some step before
>      # the install task re-enable do_configure task.
>      # We could use
> -    #  do_configure[noexec] =3D "${@'0' if d.getVar('RKBIN_DDR_RECONFIGU=
RE') =3D=3D '1' else '1'}"
> +    #  do_configure[noexec] =3D "${@'False' if d.getBool('RKBIN_DDR_RECO=
NFIGURE') else 'True'}"
>      # but this spams the console with deprecation warnings, see
>      # https://bugzilla.yoctoproject.org/show_bug.cgi?id=13808
> -    if d.getVar('RKBIN_DDR_RECONFIGURE') =3D=3D '1':
> +    if d.getBool('RKBIN_DDR_RECONFIGURE'):
>          d.delVarFlag("do_configure", "noexec")
>  }
>=20
>  do_configure() {
> -	if [ "${RKBIN_DDR_RECONFIGURE}" =3D "1" ]; then
> +	if [ "${RKBIN_DDR_RECONFIGURE}" =3D "True" ]; then
>  		# ddrbin_tool.py always modifies a date in the DDR blob, based on curr=
ent time.
>  		# This is bad for reproducibility and hashequiv usage, so use the comm=
it author
>  		# date of the last change made to the DDR bin.
> diff --git a/recipes-bsp/rkbin/rockchip-rkbin.inc b/recipes-bsp/rkbin/roc=
kchip-rkbin.inc
> index 6d44b7096195..c0554c497eb9 100644
> --- a/recipes-bsp/rkbin/rockchip-rkbin.inc
> +++ b/recipes-bsp/rkbin/rockchip-rkbin.inc
> @@ -22,7 +22,7 @@ do_install() {
>  }
>=20
>  PACKAGES =3D "${PN}"
> -ALLOW_EMPTY:${PN} =3D "1"
> +ALLOW_EMPTY:${PN} =3D True
>=20
>  RKBIN_BINDIR:rk3308 ?=3D "bin/rk33/"
>  RKBIN_BINDIR:rk3566 ?=3D "bin/rk35/"
> diff --git a/recipes-bsp/u-boot/u-boot_%.bbappend b/recipes-bsp/u-boot/u-=
boot_%.bbappend
> index 08e1730b5d3d..1f5a12e86541 100644
> --- a/recipes-bsp/u-boot/u-boot_%.bbappend
> +++ b/recipes-bsp/u-boot/u-boot_%.bbappend
> @@ -37,7 +37,7 @@ rk_generate_env() {
>  	echo "/dev/disk/by-partlabel/uboot_env 0x0000 ${UBOOT_ENV_SIZE}" > ${UN=
PACKDIR}/fw_env.config
>=20
>  	# convert text-based environment to binary suitable for image
> -	if [ "${@bb.utils.to_boolean(d.getVar('RK_IMAGE_INCLUDES_UBOOT_ENV'), F=
alse)}" =3D "True" ]; then
> +	if [ "${@d.getBool('RK_IMAGE_INCLUDES_UBOOT_ENV')}" =3D "True" ]; then
>  		if [ ! -f ${B}/u-boot-initial-env ]; then
>  			echo "initial, text-formatted U-Boot environment file \"${B}/u-boot-i=
nitial-env\" not found"
>  			return 1
> @@ -48,7 +48,7 @@ rk_generate_env() {
>  do_compile[postfuncs] +=3D "${@'rk_generate_env' if 'rk-u-boot-env' in d=
=2EgetVar('MACHINEOVERRIDES').split(':') else 'rk_no_env'}"
>=20
>  do_deploy:append:rk-u-boot-env() {
> -	if [ -f ${B}/u-boot.env -a "${@bb.utils.to_boolean(d.getVar('RK_IMAGE_I=
NCLUDES_UBOOT_ENV'),False)}" =3D "True" ]; then
> +	if [ -f ${B}/u-boot.env -a "${@d.getBool('RK_IMAGE_INCLUDES_UBOOT_ENV')=
}" =3D "True" ]; then
>  		install -d ${DEPLOYDIR}
>  		install -m 0644 ${B}/u-boot.env ${DEPLOYDIR}
>  	fi
> diff --git a/recipes-graphics/mesa/mesa.bbappend b/recipes-graphics/mesa/=
mesa.bbappend
> index 3c1134b57539..abd49a89c662 100644
> --- a/recipes-graphics/mesa/mesa.bbappend
> +++ b/recipes-graphics/mesa/mesa.bbappend
> @@ -12,7 +12,7 @@ PACKAGECONFIG:append:rockchip =3D "${@bb.utils.contains=
('MALI_DRIVER', 'panfrost',
>=20
>  # Enable teflon for upstream RKNPU/rocket support
>  # Requires CONFIG_DRM_ACCEL_ROCKET in Linux kernel to actually work
> -PACKAGECONFIG:append:rknpu =3D "${@' teflon rocket' if bb.utils.to_boole=
an(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
> +PACKAGECONFIG:append:rknpu =3D "${@' teflon rocket' if d.getBool('ENABLE=
_UPSTREAM_RKNPU') else ''}"
>=20
>  # Mali Gen10 (Valhall, supported by Panthor) requires a firmware blob
>  RRECOMMENDS:mesa-megadriver:append:rk3588s =3D " linux-firmware-mali-csf=
fw-arch108"
> diff --git a/recipes-kernel/linux/linux-rockchip.inc b/recipes-kernel/lin=
ux/linux-rockchip.inc
> index cba82aa1c886..38b29fa18a8e 100644
> --- a/recipes-kernel/linux/linux-rockchip.inc
> +++ b/recipes-kernel/linux/linux-rockchip.inc
> @@ -37,4 +37,4 @@ SRC_URI:append:nanopi-r4s =3D " file://realtek-r8169.cf=
g"
>  KERNEL_FEATURES:append:rockchip =3D " bsp/rockchip/lttng.scc"
>  KERNEL_FEATURES:append:rockchip:arm =3D " bsp/rockchip/remove-non-rockch=
ip-arch-arm.scc"
>  KERNEL_FEATURES:append:rockchip:aarch64 =3D " bsp/rockchip/remove-non-ro=
ckchip-arch-arm64.scc"
> -KERNEL_FEATURES:append:rknpu =3D "${@' bsp/rockchip/rocket-npu.scc' if b=
b.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
> +KERNEL_FEATURES:append:rknpu =3D "${@' bsp/rockchip/rocket-npu.scc' if d=
=2EgetBool('ENABLE_UPSTREAM_RKNPU') else ''}"
> diff --git a/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbap=
pend b/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend
> index 276230411e9c..260943e2e354 100644
> --- a/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend
> +++ b/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_%.bbappend
> @@ -1 +1 @@
> -PACKAGECONFIG:append:rockchip =3D "${@' v4l2codecs' if bb.utils.to_boole=
an(d.getVar('ENABLE_STATELESS_VPU_GST'), False) else ''}"
> +PACKAGECONFIG:append:rockchip =3D "${@' v4l2codecs' if d.getBool('ENABLE=
_STATELESS_VPU_GST') else ''}"
> --
> 2.50.0.173.g8b6f19ccfc3a
>=20
>=20
>=20
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5829): https://lists.yoctoproject.org/g/yocto-patches=
/message/5829
> Mute This Topic: https://lists.yoctoproject.org/mt/122965101/900817
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/1316874=
5/900817/63955952/xyzzy [twoerner@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>=20
>=20
