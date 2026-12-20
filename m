Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.40138.1797808084499717834
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 20 Dec 2026 15:08:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C1RpUWOE;
 spf=pass (domain: gmail.com, ip: 209.85.160.178, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5606ff21b94so14513121cf.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 15:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808083; x=1798412883; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OdUC5FDmJnTb6Yupcx9K2mVsDkF5a+wBpbj1sh6yLY=;
        b=C1RpUWOEXeHmmjMySkqSs+Q80Ar6gmTcL5AHx8+YiMktGS+8YJJIs8QYt8an8By96a
         iFa6iKlAQVVNKaaCArNTVWaMo3Zr8FI6dpLGjDcx6UEsKL3evrbd31mHAqEEE6kvlKMx
         TmuLcxWXnuHUZeA0UCkJKCqTLn7ZIv+WT0Hm94njJVJ1M9ip/fuKx2kZZBr/0zcD3sPD
         evuVZGMUfsY6j1K0ZCeBafGH2NlKQjYQRMOnRMGHFvVtO8HpSkfI1U7/s4G2/RSyJ905
         XZotXlPhb5B8gJ7ZST+b6fneBxvpLN0afXo5p0zGuOniylYLWiHBoLamy0kx2fPJEcgC
         OBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808083; x=1798412883;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OdUC5FDmJnTb6Yupcx9K2mVsDkF5a+wBpbj1sh6yLY=;
        b=C80fNRcX++A0MnAvov5uj4VV1Y/4fG0KNMHQjNWaenFpuc3T/zM/Ib7yYvsV07JvbC
         gEXE2LQ6eAY/wTIv9WYXhpMMGIrzLujT3hIbFEk/dZb21a+M5iTWuIkP8P0Ymz6DrDuu
         6G9EcVW58Akiu3n5u+MPs4wNEd/zR/5YdpGMnxjU5eK5Z+XuZkhyc5sbVknR5ZndYlPc
         niZEtIWKteqZySw3JoE50SvweZUJ9rE8xt+FguXLw6EGh6DQqS+l10rlpXW2D0k5pzJP
         9rD/BMrbN2XuwMv3B/MMZXBWVBTf69tGLnYDC3FVxlSL5RatzQNoAwoOirag7HcQmukr
         yLGw==
X-Gm-Message-State: AB4q+uHbcyoAnaAC5twcztigQ81hmtWwQ4J33GtcFmOORtM062GnGBn/
	aURpFEfOtBbdeC7sxPJmtuUeqiKb2mbWUrTc9OAsS5JJhs8pfUPLqijUQRMoXmDXB3U=
X-Gm-Gg: AZFdTZfqAaPwHp95LZZAFhTRwE575Ofa20dGpx5BoPXmy36uYRpMl2X3hwBSIw6Ti/t
	FgDZuVRf81v40oC91gzUOs5PjpwHVzqOPR3Zg5CeOEcyZjnkfBkjedKdJpTndSasHYtC36dnzZc
	XVlqB+VxhHmvVjRsip6OzBz9xH5pe8dORAmbvyvMGRem7TzQ/K0PXg7omYQuPtquhtjAtVFCdOK
	fFH/kf/mVs6hxs1H63cNvQz7VsHDSGHgCxsX4V5ZPGdswW2Lu5kRlQNWpqYPgJXxhxAa1tLywqu
	oDVKtlzccLJHZ8blg16FdVDCCyZa8u4U4qjHkDhNWLAur4hMFI+g2s3XDNK3J9HCOTb/JLXzPPd
	KpdZzzz28BMRC2FsdoCtjQ9ePvXBWgIro4LIv0giwDkYn/aZ9OwPhSIkyRPLql855Ff9gZYmNzS
	OFKVs0RhVO2ascfM2CVrDnIB8ugStnsme9TwNiFdxp217tesvGyZ5+rPcp30YjY1Q4jspV14CPR
	42KdX0KJt7bXIGB8vLhafxQ+1qq7yVKjDGst4cO+6CGbXBTakoiGgJ4Ofgcp/gWdoApbggHHc0J
	xBeNykSu00rD7kuWdATWvOr3sUgTTY5J+9Uf8D4irvPBQqCq885M4b20qsyBcW2i5NNYMwQ7Yb9
	yNi7yn9cP3ML11vtLNY1fcbZKuVG8U20VLdY56qjnA8ZqArsJd7uI
X-Received: by 2002:a05:622a:4d1:b0:55d:6ac2:ceef with SMTP id d75a77b69052e-5606c38af3emr87172551cf.2.1797808083496;
        Sun, 20 Dec 2026 15:08:03 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm48648221cf.9.2026.12.20.15.08.00
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:08:01 -0800 (PST)
Date: Sun, 20 Dec 2026 18:07:59 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-rockchip][PATCH] bsp: rkbin: use a boolean
 for INHIBIT_DEFAULT_DEPS
Message-ID: <ayhfzwIdTggGv73Q@localhost.localdomain>
References: <18F26D8D91225326.1166444@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <18F26D8D91225326.1166444@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 23:08:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5787

On Fri 2026-12-18 @ 01:47:22 PM, Trevor Woerner via yocto-patches wrote:
> OE-Core now reads INHIBIT_DEFAULT_DEPS with getBool(), which accepts
> only True or False. The string "1" makes parsing of the rkbin recipes
> fail with a BoolValueError on every machine with which they are
> compatible.
> 
> References: oe-core f3c00fda2399 ("classes/recipes: Use a boolean for INHIBIT_DEFAULT_DEPS")
> 
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  recipes-bsp/rkbin/rockchip-rkbin.inc | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to meta-rockchip, master branch.

> diff --git a/recipes-bsp/rkbin/rockchip-rkbin.inc b/recipes-bsp/rkbin/rockchip-rkbin.inc
> index d715b44f7361..6d44b7096195 100644
> --- a/recipes-bsp/rkbin/rockchip-rkbin.inc
> +++ b/recipes-bsp/rkbin/rockchip-rkbin.inc
> @@ -6,7 +6,7 @@ NO_GENERIC_LICENSE[Rockchip-rkbin] = "LICENSE"
>  
>  inherit bin_package deploy
>  
> -INHIBIT_DEFAULT_DEPS = "1"
> +INHIBIT_DEFAULT_DEPS = True
>  
>  COMPATIBLE_MACHINE = "^$"
>  COMPATIBLE_MACHINE:rk3308 = "rk3308"
> -- 
> 2.50.0.173.g8b6f19ccfc3a
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5783): https://lists.yoctoproject.org/g/yocto-patches/message/5783
> Mute This Topic: https://lists.yoctoproject.org/mt/122833933/900817
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13168745/900817/63955952/xyzzy [twoerner@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
> 
