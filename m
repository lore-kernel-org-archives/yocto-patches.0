Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3292.1796591641922594373
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 06 Dec 2026 13:14:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oaos4Aow;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495c633eb5so155250285a.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 06 Dec 2026 13:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796591641; x=1797196441; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kjKM7jHI2IYVsSa255IRkCVSdLERrPKCWcEFx1pl5u8=;
        b=oaos4Aowa5vui00e86TcTR3kGeswhoM7nASdKeA6nPb1fYqM6wT2LIEfI5NGj8IDoQ
         TBvUtLW3nzhNnjeakmaPzDj7/vyNZBqM0I4dXMcHZ7LjYd28olDMi5M1MFs0S1Ji+DY+
         tElKiR/qA6Oqp+PxhQwVspVEUfNiBowxnLNzC3ZgSjKM8NHVOuQ+iIJ2tH7upeFh2h41
         l03mVpgNGrrTxjz9uzHo5L0cmQwdCgfHV6tfHV/OcldSBQpe32/f281lshsBYcpifGig
         GEYSueVT51D9l2LClV775rz6h9qRJ6bQ18OARCcREVgAYBULfWA8j6B2eOOo4EtKxD6V
         f6xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796591641; x=1797196441;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kjKM7jHI2IYVsSa255IRkCVSdLERrPKCWcEFx1pl5u8=;
        b=jy1qGPO+kXiA7FeH2/JHyGuHJjRYyLNqbI8nnyNizgvyxu4Fy3DBEXMRZBurPWrGep
         gaae4DwPu4Q5InvS0q9VDA4w5kKAO2D00H2DD9j6UZ+5bsklwd4dB8s2rOFlI2g+khuX
         eT2B+cHrlNJURXylBC7b2ymi52WwYqJqp1YznfhuE3EM6DIeGHMKG7Px7Q9R7/Yy24fe
         FhBXAGV83P/MKEXeBs1PqDRKdD3z+d72U9UozC7T2id3F46+c20BMK1VmAKmIq8zCEIX
         qFNPiGzzDreUTgSzFwnEAS05KQNTxB+MxvZiu8vF7Jqr7bmECPd+uLWCQTLwLbp71iHd
         oorg==
X-Gm-Message-State: APuU4Z+eIUpZfe5Yw/EyQTHsDNIh6Vfygm9Q8tXcnfwt36X4hZSMUYJe
	ifpLEYSvJqqYjadMhPb6W3wOZfsgUfwvif6gfXacSTbI2DwE1o0n7Q5nfqbKMw==
X-Gm-Gg: AZFdTZdjUZOROXVr4SelrRUCdCyaRqdvFjWi279UuKX5lJm3htELnMyTY0e25p/8iG1
	ZT5zNtYiUZDVyzpdJrYlf8WVm4YNIT0bixhwrfUSggbQhcCBY09PWKqZs6TMfbcOqpnUdrfnL98
	LK0Vu2KVwXj2ibmXDPR5Oab0oAxpinqSHk2jtp3oqp1CXGSih5UY6jDP9aY4XjqiYg6SeI8I+QY
	753QuE3pYN4kmbQjjFI2bX0hYmeaLVAG+z8WmUWglv7/98x/VfWAWgiN8maYC0Z0ui7u3gMInew
	vRVZs58jkQtIGkcAfPfiJd9s4K28WHdrpCul8egZddpFR98e4923TfbcXHw1SAiNTUkoiAV2X+0
	fCnJc29/DllmDYcXdgDC0MtdHkrvhpOAqTy9rzrOJ1xFSIgSoVe71MXQVtsYRqoeJDA2d+gegGr
	6hdht4fnsB4yCa1JQ6YuNS1fFrCbUNXHxfS4e4m9fYZsJZQ4kBOxxAy6VEMmyUZcGNWWlatmEXr
	vwGyR5R4Qk0vZlcQAfhuphLzr8hHwuGFbsTcYh/i4Cboh1iCoBBbjZOlUa/K4Q2+RJb+XwyfCyC
	wuJxzJpeZMUtrOxhTSt6BFzEK5KdzG6bsZwbZ12T+872JrpItG7HEPCsWOPChxEoyvPYF4cq4qo
	ZkMwWkUmC8f6+oU9ynMSA51FzTr7rzg==
X-Received: by 2002:a05:620a:19a5:b0:947:b201:fafd with SMTP id af79cd13be357-94a827d778dmr1275437485a.33.1796591640907;
        Sun, 06 Dec 2026 13:14:00 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4ec81asm770375985a.29.2026.12.06.13.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:13:59 -0800 (PST)
Date: Sun, 6 Dec 2026 16:13:57 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [meta-rockchip][PATCH v2] rknpu: gate the NPU support on a
 machine feature
Message-ID: <axXQFdif7Ug3pVyJ@localhost.localdomain>
References: <20261127114049.3566943-1-twoerner@gmail.com>
 <20261201114724.2719940-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201114724.2719940-1-twoerner@gmail.com>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 06 Dec 2026 21:14:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5680

On Tue 2026-12-01 @ 06:47:24 AM, Trevor Woerner wrote:
> ENABLE_UPSTREAM_RKNPU added the NPU kernel fragment on every rockchip
> machine, so setting it for a multi-machine build made the kernel config
> audit warn on all those whose NPU the driver does not support.
> 
> The RK3588(S) include now declares an "rknpu" machine feature, which
> becomes a machine override under which the kernel and mesa additions
> apply. The knob is then safe to set in local.conf, a board can opt out
> with MACHINE_FEATURES:remove, and supporting another SoC only needs the
> feature added to its include.
> 
> Cc: Quentin Schulz <quentin.schulz@cherry.de>
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
> changes in v2:
> - replace the rk3588s override with an "rknpu" machine feature, so
>   neither the kernel nor the mesa line names an SoC; v1 was "kernel:
>   only add the rocket NPU fragment on rk3588s"
> - document in the README that the knob may go in local.conf
> ---
>  README                                     | 7 +++++++
>  conf/machine/include/rk3588s.inc           | 3 +++
>  conf/machine/include/rockchip-defaults.inc | 2 ++
>  recipes-graphics/mesa/mesa.bbappend        | 2 +-
>  recipes-kernel/linux/linux-rockchip.inc    | 2 +-
>  5 files changed, 14 insertions(+), 2 deletions(-)

Added to meta-rockchip, master branch.

> diff --git a/README b/README
> index 6d9db9b31e6e..3e4c94044235 100644
> --- a/README
> +++ b/README
> @@ -234,6 +234,13 @@ Notes:
>  
>  		ENABLE_UPSTREAM_RKNPU = "1"
>  
> +	in the configuration (e.g. conf/local.conf). It only takes effect on
> +	machines whose MACHINE_FEATURES contain "rknpu", which the RK3588(S)
> +	include sets, so it is safe to set for a multi-machine build. A board
> +	whose Device Tree does not declare the NPU can opt out with:
> +
> +		MACHINE_FEATURES:remove = "rknpu"
> +
>  	This requires a kernel driver (CONFIG_DRM_ACCEL_ROCKET, v6.18+) and
>  	RKNN Device Tree nodes
>  	(e.g. https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=640366d644b1e282771a09c72be37162b6eda438).
> diff --git a/conf/machine/include/rk3588s.inc b/conf/machine/include/rk3588s.inc
> index 18c2fb2ecef8..a972cd61247e 100644
> --- a/conf/machine/include/rk3588s.inc
> +++ b/conf/machine/include/rk3588s.inc
> @@ -20,3 +20,6 @@ TFA_PLATFORM = "rk3588"
>  TFA_BUILD_TARGET = "bl31"
>  
>  ENABLE_STATELESS_VPU_GST ?= "1"
> +
> +# NPU supported by the upstream Rocket driver (see ENABLE_UPSTREAM_RKNPU)
> +MACHINE_FEATURES += "rknpu"
> diff --git a/conf/machine/include/rockchip-defaults.inc b/conf/machine/include/rockchip-defaults.inc
> index 9a5cf3a4cdc7..59773ec2360c 100644
> --- a/conf/machine/include/rockchip-defaults.inc
> +++ b/conf/machine/include/rockchip-defaults.inc
> @@ -1,6 +1,8 @@
>  # meta-rockchip default settings
>  MACHINEOVERRIDES =. "${@bb.utils.contains('ROCKCHIP_CLOSED_TPL', '1', 'closed-tpl:', '', d)}"
>  MACHINEOVERRIDES =. "rockchip:"
> +# 'rknpu' marks an NPU supported by the upstream Rocket driver
> +MACHINEOVERRIDES .= "${@bb.utils.contains('MACHINE_FEATURES', 'rknpu', ':rknpu', '', d)}"
>  
>  # kernel
>  # RK_KERNEL_FITIMAGE needs to be set before the next "require ..."
> diff --git a/recipes-graphics/mesa/mesa.bbappend b/recipes-graphics/mesa/mesa.bbappend
> index 362eced535f9..3c1134b57539 100644
> --- a/recipes-graphics/mesa/mesa.bbappend
> +++ b/recipes-graphics/mesa/mesa.bbappend
> @@ -12,7 +12,7 @@ PACKAGECONFIG:append:rockchip = "${@bb.utils.contains('MALI_DRIVER', 'panfrost',
>  
>  # Enable teflon for upstream RKNPU/rocket support
>  # Requires CONFIG_DRM_ACCEL_ROCKET in Linux kernel to actually work
> -PACKAGECONFIG:append:rk3588s = "${@' teflon rocket' if bb.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
> +PACKAGECONFIG:append:rknpu = "${@' teflon rocket' if bb.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
>  
>  # Mali Gen10 (Valhall, supported by Panthor) requires a firmware blob
>  RRECOMMENDS:mesa-megadriver:append:rk3588s = " linux-firmware-mali-csffw-arch108"
> diff --git a/recipes-kernel/linux/linux-rockchip.inc b/recipes-kernel/linux/linux-rockchip.inc
> index f91492ee7968..cba82aa1c886 100644
> --- a/recipes-kernel/linux/linux-rockchip.inc
> +++ b/recipes-kernel/linux/linux-rockchip.inc
> @@ -37,4 +37,4 @@ SRC_URI:append:nanopi-r4s = " file://realtek-r8169.cfg"
>  KERNEL_FEATURES:append:rockchip = " bsp/rockchip/lttng.scc"
>  KERNEL_FEATURES:append:rockchip:arm = " bsp/rockchip/remove-non-rockchip-arch-arm.scc"
>  KERNEL_FEATURES:append:rockchip:aarch64 = " bsp/rockchip/remove-non-rockchip-arch-arm64.scc"
> -KERNEL_FEATURES:append:rockchip = "${@' bsp/rockchip/rocket-npu.scc' if bb.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
> +KERNEL_FEATURES:append:rknpu = "${@' bsp/rockchip/rocket-npu.scc' if bb.utils.to_boolean(d.getVar('ENABLE_UPSTREAM_RKNPU'), False) else ''}"
> -- 
> 2.50.0.173.g8b6f19ccfc3a
> 
