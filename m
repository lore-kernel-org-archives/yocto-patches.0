Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26789.1798677756582953341
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 16:42:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UhEtAoZ2;
 spf=pass (domain: gmail.com, ip: 209.85.219.45, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9248fbc20c1so66963726d6.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 16:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677756; x=1799282556; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16LPZ32Clc7DQZ1ELFzcxpmoqxu7ab48/VKcFkICHQQ=;
        b=UhEtAoZ2vTOgQ9d20hANVQVjLjHwEZiqr+dmYaE90Ujhm1Sm9WL9S73MgeOWl9pkG6
         zTkGTPGvx1zQExy9/q3cicXvCFWJFiaRQQzF2lPuRuMCRifRYKQWwmUMhy6ekh/9BAQB
         BsNPSwt0mXLmEWZ34onNfjd1kqGmT7dwTCGSYbYDAgHaLyS6It+ONviY/3ZXV1pmAwqg
         Ghxo5PHqAbWSerONktbQUEGKnGMO/PFPZyTIxWMjEVKxDBvhXYCCJNZ83zDdUR8cAtBM
         5aV7oMMc9n6p8hxu5kajwGF6ZghGZgFru8mfzqGQix18Ee1fiW7oNcW5r9N52U0xgpvk
         a0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677756; x=1799282556;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16LPZ32Clc7DQZ1ELFzcxpmoqxu7ab48/VKcFkICHQQ=;
        b=l0KCnjybYNI+lYk/JTJObZ/HKhlyhNtOWE48iCaQ91uxdRSFle9MeowybtURueyj4D
         ejXN/NMO8tzqvw0AXehEhclN51FiuGn0C+EAEWEKK+g/lXkE7z7cIVbs8bTZRWuSot/l
         i3CCYJuSzJ0X8VfKYsH27qN4rTA2ZCRvp3iOvH5MWxR/pdAnloeVZaV1lDbH2d6TnGVu
         IYonAKH63p14pnEtxy1bro+G2PkhU2BnhlgAaC67NA+9aH38u0Yis6GBec7aNiz1Tfh+
         /I8NqL6zrJYE+ia9Feo4PetFb19I6sTpqV0OFHc1Lrwxkzf51DDw/iN/JVU8xBkfRZpu
         doiQ==
X-Gm-Message-State: AB4q+uHpcwJnPIqndMJGXa7SobaObhkJWKYHjSytC+1TAK1UMbAt6UvN
	XKYJwVh21JY8YJGGqTnRFaumPzHRSbxy+vTebHT+OaU4a9Pz3RMKgTq9BZmNtF+a
X-Gm-Gg: AZFdTZeEfszKlEvylRC1pS5I2VNdB1RKkCBumoM/EmIyEavWOLQkSts2g0MVWzyVXvK
	/qCQE0Et3XhdonncL9SDf/NkcavnCeXLd1zhDQEFjthiKsU0Jqyrwnq0do3zYzQJZO2f7uZJ4nv
	ZT6N8nT15k7JfGtSVbTmSZCGxdKbvMvSSgnt+soecMW462kLeWadJEinoO2k8dvhO4n3TYRYZ9E
	R/NuvwS/bZAoTZd7AIyvXFjwh6k5MfdR/COPlu6hGxBuUx8C5GGEPFO/abiGwpPOiLUI1osmy0E
	YDPZ9e7iszk1C7mbvCqnRhs4i31sVL0YdaMoJv9Kf0xcfQIehIskoa3q4Ge5vQK7b8uSNTag6Nj
	I1D9iAqHajPf2ybWngKbUEJOP0SFod24aLQehF5736FJdlaMzf7vsuynd/yLqYUckSHWcTLJr5V
	EG76cixmCkw8iryZUEOqCNttvsHT5qXd0p6sEyMnak1uduqo41VgIHCITuFj1pAJhOBbexl5yrc
	vOi8sCYkU3j6zr6o/AvCB+jMfSdCUTmvFtayUvaLdHvHx1JhP3nb6qndqgn43ER1lK7wAl0+8qm
	CDpCi3u4S7a0n3TWSkEGCd4AHWCZxQdX07+Ax5puefGYcEbFI/KY2hcxH+mC4XJ+t0xh4ykTo+q
	wKITVr1TitFdVhgxLNDHSoqy5wfdfX15Ud3Q45Gqa5D45B4kz+P8A
X-Received: by 2002:a05:6214:418c:b0:924:3318:107f with SMTP id 6a1803df08f44-9249fc83017mr467977406d6.24.1798677755475;
        Wed, 30 Dec 2026 16:42:35 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm290928296d6.42.2026.12.30.16.42.33
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:33 -0800 (PST)
Date: Wed, 30 Dec 2026 19:42:31 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-rockchip][PATCH] rauc: request overlayfs
 for the overlay demo
Message-ID: <azWk9xuB5266pXdv@localhost.localdomain>
References: <18F430A14164A473.1545866@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <18F430A14164A473.1545866@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 00:42:41 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5860

On Thu 2026-12-24 @ 07:33:35 AM, Trevor Woerner via yocto-patches wrote:
> The overlay demo mounts /etc and /home with overlayfs. Request it from
> linux-yocto and linux-yocto-dev whenever the demo is enabled, rather
> than relying on each board's defconfig to include it.
> 
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  .../meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend    | 3 +++
>  .../meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend      | 2 ++
>  2 files changed, 5 insertions(+)
>  create mode 100644 dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend

Applied to meta-rockchip, master branch.

> diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
> index 1a51380f0db1..0f0e67f4f770 100644
> --- a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
> +++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto-dev.bbappend
> @@ -1 +1,4 @@
>  require ${@ 'recipes-kernel/linux/linux-yocto_rauc.inc' if bb.utils.to_boolean(d.getVar('RK_RAUC_DEMO'), False) else ''}
> +
> +# the overlay demo mounts /etc and /home with overlayfs
> +KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
> diff --git a/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
> new file mode 100644
> index 000000000000..d8fe50f92bf3
> --- /dev/null
> +++ b/dynamic-recipes/meta-rauc/recipes-kernel/linux/linux-yocto_%.bbappend
> @@ -0,0 +1,2 @@
> +# the overlay demo mounts /etc and /home with overlayfs
> +KERNEL_FEATURES:append:rk-rauc-demo = "${@' features/overlayfs/overlayfs.scc' if bb.utils.to_boolean(d.getVar('RK_OVERLAY_DEMO'), False) else ''}"
> --
> 2.50.0.173.g8b6f19ccfc3a
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5805): https://lists.yoctoproject.org/g/yocto-patches/message/5805
> Mute This Topic: https://lists.yoctoproject.org/mt/122923416/900817
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13168745/900817/63955952/xyzzy [twoerner@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
> 
