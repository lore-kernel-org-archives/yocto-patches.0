Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26804.1798677834392186980
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 16:43:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yIzAz2CV;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9264bb8f4d1so61976146d6.2
        for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 16:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677833; x=1799282633; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRV7W2AbMM8AM04uH8XDp8+Qr4xu0ZWvEFDx+qOgAaA=;
        b=yIzAz2CVNoSr7yWnmVZ1I3OEaOrHTsi+81HWfEB/65DAJPFudhwP0iEkkxj0QaplWi
         cxWdmdzKbzZn86Wywc+CE5fZ4OLlM7LIvjzBgS4JeBJuwmDR9ytok/bdC2g8Xbpjkj1v
         VusnNpTS2ZnX7aoVC51uBSlVmNaURdqg26kEulZjKQo877IQoMXp87IRuFBXLbV33HGe
         YZkm7pTo+zWZusqnXMzfeOOjRGiWuI1e/gejangC4Koye2idQstUM6Pqd3jjolQpzc7f
         yxeKN8d74f8v23+SMzHMx3295F9nESa92TKrlDW4H7lSIUjopALU4MpCPv1Qi7AKqQ5u
         1fvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677833; x=1799282633;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sRV7W2AbMM8AM04uH8XDp8+Qr4xu0ZWvEFDx+qOgAaA=;
        b=cUwfJm+lfM/Sg2nbA7tUuj7SvCPXlc63HkempdmsXer5AtTxhkJg+qzCz1rk1UAaAf
         V3eI8hEigYmHLV3YvRsKQWHXWIPPVb/m+OQn3KpcSfNPjfszgfxFe7oGvg7kUFesizUP
         EXNUtRIRwXHutsUypgMTg2GtkGYLLfG6aBa06BUoX7hugCtwh9ivg+iksZ7ZTkzA7ywU
         Ow4ap315BoHw/XnZbdvT2ElYXcPTHPF+cHy3SWjEsEwsmkSlIBlbSjDu/5OnGtAwqX7o
         54naEXCFbSj4Uo7hWJMRcwKkZkUuwSBWPFG2eBUNLxk+ZK+LqhPs08SI1v1CtcY2z4d+
         zhXQ==
X-Gm-Message-State: AB4q+uFx02AMaWS/Ws7wtJrXuzarQSSu9rqiAAPIiE7aBM5HcmArxHI+
	0lNkZLFEVQEheEQqSQUw8jAxigf7I/j0pWzbgfCEi71hrhfjKSStrHf+f14cKJK9
X-Gm-Gg: AZFdTZdXvwnIzAEDjmMI+a523iPc8PD5VUIMWk+o/RT0A0gDVj4WAy0yyqxQTCtffjt
	2sIITH4Blmo8gNgEb5wpaHJSG7cXXi4YoJExA6agu67th/WchuQftP53Q0mGKfPRAgZbeXSU6t2
	zPR0tc5NciYEHbdCsv0jkFPtf7fFwAj2RpPXmYVZmlmPV25l/8UZDKj2tger5GB0OQbDmL9db3v
	VHqNCkISFls3tewwtzlB/QXFaaBhx2pqcfiJvk2oR9js7I+6bGUzmqCxI4r3liCQx/2nw9qU0yB
	3Maju8ZalDbk6xhwOsT6vOvQQxo26RSBkS48RhSV0i3oCsD37gLFZYdcIHWTG2CnGx+2xVF0foF
	8gpTrIW9cElTwdgkM6goAhRhcyYsJR2VfwUYQzsyRKQFY2807wdaivGqipsLFN1MSWSGC0whcmV
	d7YOCYVBw9/Rc4Jqgmk1XtAS/4/jHNBcSSohC8CbKG8oJg8t1g0RSjvUya0sXT944f8PwaHEqTt
	WUEsVo9TRjCSfBbOZ7g/jW//keRfGgruiiYDaUnp94T0YEQdiIafWpvFcHnXouXzCKouHtHobug
	/sdkubIRUAF0gSBSF8rNyB70b89FIfjnt6TFPrXXwR0C0nvdJ46mJj6oagEGNZ9G2OrPIdnWZtR
	/DwAZ2ntUM65VCi8vwV4wudfNL9I4R/jIcOyBJZZD26nEVlWG3qPb
X-Received: by 2002:ad4:5c87:0:b0:926:613c:2728 with SMTP id 6a1803df08f44-926613c275cmr358500336d6.18.1798677833506;
        Wed, 30 Dec 2026 16:43:53 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm250266126d6.23.2026.12.30.16.43.52
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:43:52 -0800 (PST)
Date: Wed, 30 Dec 2026 19:43:51 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-rockchip][PATCH] kernel: add the layer's
 kernel files only for Rockchip machines
Message-ID: <azWlR9OZ79_cvwlo@localhost.localdomain>
References: <18F56CC87AABA137.1697558@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <18F56CC87AABA137.1697558@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 00:44:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5862

On Mon 2026-12-28 @ 08:07:09 AM, Trevor Woerner via yocto-patches wrote:
> kernel-yocto checksums every FILESEXTRAPATHS directory that holds
> configuration fragments, so prepending linux-rockchip/ for every machine
> changed linux-yocto's task signatures on other machines too, and
> yocto-check-layer's signature test fails. Only Rockchip machines use
> these files, so add the directory for them alone.
> 
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  recipes-kernel/linux/linux-rockchip.inc | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to meta-rockchip, master branch.

> diff --git a/recipes-kernel/linux/linux-rockchip.inc b/recipes-kernel/linux/linux-rockchip.inc
> index cba82aa1c886..b023a3f607de 100644
> --- a/recipes-kernel/linux/linux-rockchip.inc
> +++ b/recipes-kernel/linux/linux-rockchip.inc
> @@ -1,4 +1,4 @@
> -FILESEXTRAPATHS:prepend := "${THISDIR}/linux-rockchip:"
> +FILESEXTRAPATHS:prepend:rockchip := "${THISDIR}/linux-rockchip:"
> 
>  # 32-bit devices
>  COMPATIBLE_MACHINE:firefly-rk3288 = "firefly-rk3288"
> --
> 2.50.0.173.g8b6f19ccfc3a
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5830): https://lists.yoctoproject.org/g/yocto-patches/message/5830
> Mute This Topic: https://lists.yoctoproject.org/mt/122965591/900817
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13168745/900817/63955952/xyzzy [twoerner@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
> 
