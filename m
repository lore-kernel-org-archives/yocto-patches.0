Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12964.1796871419619062537
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:56:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=cSd04rI0;
 spf=pass (domain: konsulko.com, ip: 209.85.222.52, mailfrom: scott.murray@konsulko.com)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99071945aa7so734290241.3
        for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796871418; x=1797476218; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oy/cKkJxfGGhwcPD77PmCV4eEWsgSeCBBgbNHzGsuJs=;
        b=cSd04rI0YS2eCUgTaxrCQN0cyQYmY0QvUyVfbPy0PyrGkU1rqdVzAS+HybpTDA9qCl
         K9BRyeljUoka7ETCbIO4ieodwG2/ZAcvS1A0b/m/2jO/QO0gBwQGKxbmxAlg5uZ27UFj
         ATLVZaJqsM0yet09pHorIU6LfUFgGuVkTolQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871418; x=1797476218;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oy/cKkJxfGGhwcPD77PmCV4eEWsgSeCBBgbNHzGsuJs=;
        b=Gp3WZAdEvTAvWfMfYjUxO6hUIZm8EG9AIfuQsQhKeaIGysl2qwSHB/VnSaVJI+GDd0
         eKE1qfdnz7HLEx0y5mFo6vRlgn74xC4wSQyvPNmEYxC5RUNUoNxTWzrulAcOHYAIy7LK
         kRfaqHRrMBpSIg9r1ul1t2iGwSmhdE+Ng/SRMfBhKW9cf9FM3lLcG0QCVja8gi2XzUXM
         cwUXGdJKht+g3Gp0X9VXPG7zFYiCwLltpg28R/0wuI/f1kPFZXft0zjaWuC2rk8soMiN
         FoJ1Nqo9ZHZvkk6EtZ9Xqp2DZ41WzX/riyD9NiSqQnSmn7xYsMGCutcybtIVtPX8HFda
         8leQ==
X-Gm-Message-State: AB4q+uGlem33modLh9ewcRN8zq3AJlyFOY9AVDdwgSwBFXigph3fwXAX
	3fPGydbEJufSHukaKjEMEJPAd1cDVM3VjA2LmTC41XY8K84CCkBcqyv4Z/NBErsYZ0Q3U6US1VP
	WkpYV
X-Gm-Gg: AZFdTZe+r1Ea7Z5kIG3/pQasZKN1Tw5mnG/Mtj+I/K3jLpRaALpyO5bt4o4bQCVhNfo
	TsF1ja8hxLpwbQuU834upJztJ9HXIsSbWxQC2HPpZbys3wlVKnSyHaZnkltMWSm+ukGPD1J2ORd
	T7jaKxvwRX+iLwIzfGXtuhgAclzlnAO0U5Vab03W3S1IOX6jbgQnpWHUwNtgsu1nFlE1fpZErIW
	mY8d75e+EVRGfK+HQ5OwEst24huVQxKLqrHF4t5pUBES0ioBPQO5LONZVlPuofwcoOKSFMrTNoP
	QzYn67PiSzoogaPG6WOpChGfLeKoT8kDg6GjnJCcEgkmrDNKbNy6VNo+79SV77hlsCVMdKBdniR
	mc4wU/6QhPkRJ0RRu38njdqUEiS+z0NxpaMG3Cdy2/l6oz5V2NCH3+eNZt87beFZFwH5/o9b8Zy
	I+rTox7ItNm2ZThL3/f40EZfx9aQ549LO6H+kw63Lqjovv5/synGc9QwOLOod/YJR2MrPoRuSRL
	CS/v9AXCSko+niyf7S1rc73Tbkxe94a5PJJDAKW4Wg54nZ7Dn47JxQFSnhd9rPK+jq3wMG3kFAf
	doDw8km+DUdSXw11Byc5Pi5ZjD3CIdpzSaVFDottjqhCywKRV/urbzfOCKW2iXevfe9GJgLYI2c
	wZo2ZBtf09zVK51V7t+TGYuLh
X-Received: by 2002:a05:6102:2927:b0:7d2:7654:86ac with SMTP id ada2fe7eead31-7db48adece1mr2716700137.4.1796871418363;
        Wed, 09 Dec 2026 18:56:58 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db48523556sm1763946137.8.2026.12.09.18.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:57 -0800 (PST)
Date: Wed, 9 Dec 2026 21:56:57 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
cc: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Subject: Re: [yocto-patches] [PATCH 0/4] recipes-scanners: bump checksec to
 3.2.0
In-Reply-To: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
Message-ID: <d58d49db-c013-c93f-141d-11c1414c5983@konsulko.com>
References: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:57:00 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5720

On Wed, 9 Dec 2026, Tanguy Raufflet via yocto-patches wrote:

> This series replaces the checksec 2.6.0 recipe, which packages the
> old shell-script implementation, with checksec 3.2.0 built from the
> Go-based implementation. According to the upstream documentation, the
> Go version is almost 15 times faster than the shell script version.
>
> The recipe was generated with devtool and then completed by hand:
> - checksec-licenses.inc lists the licenses of the Go module dependencies
> - checksec-go-mods.inc lists the Go module dependencies (go-mod class)
> - go-mod-update-modules is not inherited because some licenses are not
>   detected properly and need manual adjustment
[snip]

You should not remove go-mod-update-modules, it will be required to
generate any further updates going forward.  I have the same problem with
"Unknown" licenses for a couple of things in crowdsec, and fixing those up
by hand is not that big of a deal.

On the whole the rest seems okay, but it should all be in one patch, it
does not really make sense to submit them piecemeal.  Please squash before
resending.

Scott
