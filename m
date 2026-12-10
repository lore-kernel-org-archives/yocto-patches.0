Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19274.1796904488732225752
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 04:08:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=O6ZmPVbk;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so14964795e9.0
        for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 04:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796904487; x=1797509287; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kwkG/EqDQTGA1xO7Q9IRQv2rDWY4P/uGOXXtjejbkTY=;
        b=O6ZmPVbkUYaN114uSNabyXiC4gGGnIHvaqhSs9aq8a+DoT92Bn32SmfNruobwq2WVv
         rHBElqZvsdYmCKz4wgQIVYFBmaJfqSjq6wPb4DmQbTE2rd5onQS98jLu4mLuovE185em
         FE51AY3SN+79BAKWNkNj6vPhR/GkCiNxmhnVM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904487; x=1797509287;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwkG/EqDQTGA1xO7Q9IRQv2rDWY4P/uGOXXtjejbkTY=;
        b=QoS5nxzwFPGWwBK4pnRYiCy6USWsEMrSNAKHiPC9GDWiRlVPYKVaiS6ffkt7QiIgLz
         bM5vMv+/4yjRRuGKDVCqfxornQSENziPkFFpRlY8F/wW89L9Au2W5cl9GactJON3Q75N
         Sj/DA/8ZKflT7Rp330mjEz8ygaUsHVqMILwr2JtteG0ocAbkQP1O+LEc5jfDw1eJX6Sn
         JJKFEED5Vax06jRpIDOKPqO7gLSe0H/qffpzMZAkZYBcPmn18k2+lPLgo7sKyujinMsy
         VKxi9QRfOtLzOgrLJV4602zN/go9nE2qG2d6oJZ6OxHHx173YfbdWgotXz6Haedgr/Cx
         FAWw==
X-Gm-Message-State: APuU4Z8pf2zt+NlNuaFDEyx+vNDR/m2zk/9PtXLrFiQo+Qe73DXhD4Cx
	bd2DZHyjvLVE6pNvnoPAAh2lzn+pHz50FClGwljM5j3Psblq69u4DjEMdzmpAVWyUtenc3e6vVV
	6YrqfWEw=
X-Gm-Gg: AZFdTZcFH8rYCQD4wPUegMt6r0J7tx8MRoPOMmXDKtJrMcR1tQnCDf7l3Ld9IxLoHqD
	8LPqFO832SwH5fTf4ofee8vFqQWBSu/0PyzBtKFI93B4ZfrLNpIAUw/5XpN4r94si601ayWYTrs
	069jTZS/IjGUz418unzaCh4kE0PMPDYCd/7/xCF5cb4GDY4mgmwpzoiKyVAI262efMMuApe9Vtg
	b+jkP4QiNNbkvJeWq5P9KyddDegBOxkSw6YmpKpvXSW1zQxbz7E+Oh+h1jQOVswpCELfSS1tuEU
	ReRzNwNIZCBzA7Nddn6doqa8Sbsf/Ryq5TRRwCRrv0kFTQ/n64k4yxTA0jB18TBH1COkXlkQ/ON
	U9sCMWRGZSKQySi9q2ZQyw2y+YYOqSkH6+EJHsJUJKcIMcxi7mVC61hEk8gysY6zDpTyPpyHOVn
	+DbLWlIVGPG086wE331CFKlf3mOcfLsP2L1uInVfTb8siYg1uR+TkA1C80lBMc2u4qREZuQ7M98
	F0DM0b/5anHQfEDWC1IIPG3Ezl5N0cvsxtOEJUEoAiiIDJMQb+Lwdm7en1D7rpUS9OsE/Xijxzz
	6nh6buxdHcxWTgVT6i5Lm6WpRAv9VQm3YhvTnmdpBDLKXy5Q79Ki/88PmcZQ0dMZAZcMQjzOfaD
	qJMvRHjFH5B16eC8dZA==
X-Received: by 2002:a05:600c:1d03:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bc0ed0539emr104287445e9.5.1796904487134;
        Thu, 10 Dec 2026 04:08:07 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:2245:98bb:a084:139b? ([2001:8b0:aba:5f3c:2245:98bb:a084:139b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm40189285e9.0.2026.12.10.04.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:08:06 -0800 (PST)
Message-ID: <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new
 layer format
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>, Marta Rybczynska
	 <marta.rybczynska@ygreky.com>
Date: Thu, 10 Dec 2026 12:08:05 +0000
In-Reply-To: <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
	 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 12:08:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5731

On Wed, 2026-12-09 at 22:28 -0500, Scott Murray via yocto-patches wrote:
> diff --git a/meta-hardening/conf/layer.conf b/meta-hardening/conf/layer.c=
onf
> index ef61466..fd4038b 100644
> --- a/meta-hardening/conf/layer.conf
> +++ b/meta-hardening/conf/layer.conf
> @@ -1,15 +1,9 @@
> -# We have a conf and classes directory, add to BBPATH
> -BBPATH .=3D ":${LAYERDIR}"
> +LAYERNAME =3D "meta-hardening"

I appreciate this is a taste thing but the hope was layers might go for
"meta-security-hardening" so that if someone comes across this as a
dependency, they have a better hint where it might come from.



I just wanted to mention it as it is rare we get an opportunity to
consider this...

Cheers,

Richard
