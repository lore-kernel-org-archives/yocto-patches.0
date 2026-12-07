Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9694.1796619264265683370
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 06 Dec 2026 20:54:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cR3DRoIH;
 spf=pass (domain: gmail.com, ip: 209.85.128.176, mailfrom: deepakdas.linux@gmail.com)
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5c0d8a835so31418917b3.2
        for <yocto-patches@lists.yoctoproject.org>; Sun, 06 Dec 2026 20:54:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796619263; cv=none;
        d=google.com; s=arc-20260327;
        b=tAs1kjg3luRYAxmd4tdF/XWNbnmMXFGewdl++ve2qISfjDagoe4Ecy6X+SYP90qYU5
         shIIi/FSFZzeEEbM5rrRBme1qeZjSftpgN8DasemZzjC361hN0WogzywM1a0vZeHrvSZ
         jNvdFMRq8visNf97g+yK2fR4/6fX1mDsF50Impq61D2e2Oe4L4eHg7i0C9uJreHy7BoB
         czht5hoE6dkzk5NzCTC/O3bsUK8vRvv4ZEQSBr+MWPJ/gO7mMBbBX7jFpTDf7yTphup8
         Tn9Br0RCpO1nqD2yx6zj7RNm/oxWjNwfElLXGsZNUH+QrlmGdfnHtLS300iqtB+/jQFR
         IXog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lGQz5CngfIHZvxrV4jBDC6h6cWnUiphQGM7wz1dwtWM=;
        fh=8OkRnY8U1DplMTexKBOv1rW3QQCWA1G8RgQcPrS/Zu0=;
        b=O4V5nbdayqOsQODfVrjie9p8/28iZ0mu2k62bY3BFy6aUvpWw57aIL5MXChhNgqrza
         d2opW5jS5z3BVCaFLnTwWQk1RMzgCFZwGh1x8I3iEuBfxNRDOIadKoirsyAKlyy67oXR
         I7ndQon750z3vz4O40jnh8Va98ukgc4hQ0jnt0/u3s0jFL3okf/eJne1M19wnBU2IR58
         lWqkTYTKzHwfwEBAiLLmysOo7BqBP6LaS1PGOoZfKfK2Xgo16d3BDC3r9cwj5oPD9X8P
         KXkv3wpAt90wQzQVdtvkgHJ2yV2LqGvoqgXAYy04TB9s7ny23tc9tSqPfwV9z2s1DobG
         BFlA==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619263; x=1797224063; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lGQz5CngfIHZvxrV4jBDC6h6cWnUiphQGM7wz1dwtWM=;
        b=cR3DRoIHxBHKZtPMaoOrV+ePnb4cRnUOqohI69W6ogEcgQlARALJKVLuExacZfGuIO
         6hBzbbo8/daslfCsq1PbiTK8uBRSpbYBVt3dpTHtwJ1uVnDSR1J+aKSEs4E7zSSRbiha
         /wIWvHhy38NuZLlZd2o8JMtSVIHsNiCpQ/2Smi0anrNyY4qrR97kE5S6ZOZdhkGabQK3
         5X1GPf+rqJ5a7rMkX7b2deXRiv50XgZdWeOcF9oveufWb+Wii2G9ycA8kRnthNWy1GTm
         ZYxVXs9IjYQr/SrLNGAkl2CNvORqCSQG10tdkw/u+4OO7ZMX1ofDQUq9PjsLshQr3DwI
         6HLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619263; x=1797224063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lGQz5CngfIHZvxrV4jBDC6h6cWnUiphQGM7wz1dwtWM=;
        b=qLPzIub3331rFdj0lhWOV6jqb9dchEUjW5ND3pHthgOzwYztAPACMtCYP1VC9JoTOB
         krvfhKs/PvYKrud/auTPeIOor24Ko+Lftfc6eoWr4+BJjTERK9no1A6rKhOuQ69FYNIl
         eOinlgmHPyWib65wmxFUv5hc7TXn6kfWSClSz+4naB7GiUq0ngtDmZqhzLie/pvIIWf6
         B5aqIxdOm8XnrtUCB1LkyZUnwK1QZamtNTFU2Zn1kqRonrCPYojkFyk0lctrYHaa/P2S
         m7XFoSV9ONluT/ZktRnC9+GWzO5cWQDnUtMx18gaPHoT3xlI1qGWIngQMfWXqUF2LLZE
         Ke2Q==
X-Gm-Message-State: AB4q+uExdlNAnhNa00b+e4UD1sFjxea5UvmCUcl0hzw4PyIsTJz8sJHJ
	7LWTppTGswyqa3G9kCJidTeFUWpxfBNM71ENnUZYmA7NzaWfkYKKPhBlX9daQFRoh6xoYdoXE2j
	/01PQ+j3LfNyNe7T+RSQE+3RmrNB1lyI=
X-Gm-Gg: AZFdTZfJgdjb7dj4wsBKWTRX2kRvbEa8W9FXBvsYadmT4jzWl9OqjNpiFC+ok4ceKqd
	Bh5gpi6lHvOopS4VOGixEn/YVeto7ikXtq9t3tCwM+YRJ+EB2Rtj7kb53MOgGEX1EsSHcc9HDfc
	w3Tm+ZRGhTwUPVHJEPjnT/+/CxuYES08hW6GNpphtHl/LrfoanMtLhfU0IeFHoi9Ka+mWkoN/nA
	xDphu4zqldyUZ/dP8v5SqUnxbX606Wbq1ekfh0W8pphKTmoCRBZNviI9ZTpDdKHndJnmC0X+4Fv
	6hjTcrEvgwGqhLRbXkdrJzZA49O71fYVv2dBX6lW94KRrHl1cHfP7YPDp+WoXQbQ90lOw+lok2b
	r7onXFcGTwZTTfb56HWPiknOvnd0k+EjP2ijOtMN6sWM9IX+BdNy5ZLpku4CX1BYGjo8LnEpQpu
	d6kE23byrfAxtw1e4=
X-Received: by 2002:a05:690c:6b89:b0:8b4:ccfc:e397 with SMTP id
 00721157ae682-8b660661e2fmr43937847b3.11.1796619263437; Sun, 06 Dec 2026
 20:54:23 -0800 (PST)
MIME-Version: 1.0
References: <20261124052240.1121147-1-deepakdas.linux@gmail.com>
 <20261125112632.3177-1-deepakdas.linux@gmail.com> <f199a94f-2fc1-4c03-bec2-f4530efffd3c@cherry.de>
In-Reply-To: <f199a94f-2fc1-4c03-bec2-f4530efffd3c@cherry.de>
From: Deepak Das <deepakdas.linux@gmail.com>
Date: Mon, 7 Dec 2026 10:24:11 +0530
X-Gm-Features: Aa3M54r9jzaNHuxnR5KnTV_HhJeO1SGFra9tnlI_zNijY6H0RnbO9SwtK7JAJOw
Message-ID: <CADkO9SOzCtf3btGnWWjU-_sWDE2=cG+HJ1nip7QocyYTr7TH_Q@mail.gmail.com>
Subject: Re: [meta-rockchip][PATCH v2] nanopc-t4: add
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: yocto-patches@lists.yoctoproject.org, twoerner@gmail.com
Content-Type: text/plain; charset="UTF-8"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 07 Dec 2026 04:54:29 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5683

On Wed, 25 Nov 2026 at 22:55, Quentin Schulz <quentin.schulz@cherry.de> wrote:
>
> Hi Deepak,
>
> On 11/25/26 12:26 PM, Deepak Das wrote:
> > The FriendlyElec NanoPC-T4 is an RK3399 SBC with 4GB LPDDR3 RAM and
> > 16GB onboard eMMC.
> >
> > Documentation page:
> > https://wiki.friendlyelec.com/wiki/index.php/NanoPC-T4
> >
> > Specs:
> > - Rockchip RK3399
> > - Dual-Core Arm Cortex-A72 + Quad-Core Arm Cortex-A53
> > - Arm Mali T860MP4 GPU
> > - 4GB LPDDR3 RAM
> > - 16GB eMMC
> > - 1x Micro SD Card Slot
> > - 1x M.2 M-Key (4-lane PCIe 2.1)
> > - 1x Gigabit Ethernet
> > - 802.11ac WiFi and Bluetooth
> > - 1x USB3 Type-C, 2x USB3 HOST, 1x USB2 HOST
> > - 1x HDMI 2.0, 1x eDP, 1x MIPI DSI, 2x MIPI CSI
> > - 40-pin GPIO header
> > - Debug UART at 1500000 baud
> > - 12V DC input
> >
> > Upstream U-Boot (nanopc-t4-rk3399_defconfig) and the upstream kernel
> > device tree (rk3399-nanopc-t4.dts) are used.
> >
> > Tested by building core-image-base on master and booting the wic
> > image from the SD card to a login prompt.
> >
> > AI-Generated: Claude Code, Opus 5.5
> > Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
>
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
>

Hi Trevor,
When will this patch be applied to master ?

Thanks,
Deepak

> Thanks!
> Quentin
