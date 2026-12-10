Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19370.1796904834377783235
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 04:13:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G0T6ae+a;
 spf=pass (domain: gmail.com, ip: 209.85.167.43, mailfrom: martin.jansa@gmail.com)
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso453664e87.2
        for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 04:13:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904832; cv=none;
        d=google.com; s=arc-20260327;
        b=llhdzuDhLOaLOARj/9P1Ojuqjw2Ti7/wtukwhdRNeHP4ULkmHaO8Pd5GP9iaI2Eh+z
         AGgwHqX0sH0JonYyUJjPwvjKq73g/0J6Ee070wzhBPcJ9bhqd5eOZ7AZdGc3S/gQw1p4
         +oOaTSV4QPVyu5+e1eQbFbrUNPOIvIaSkTEJ3GyJugfM6DQtirPRpvAwpI5n+VdBUz/X
         HHaQaY9eHO8wzF8NhDGbkeEL8wM1GMYURqM92ucFPvS+qy9PH1lzanYInviT1LKuWtRG
         SxEyParkXp1Jp9BWULkxldickjRhPt4XGD51VBKD9ezqEDPbNuBVTCLw7qWR2iimVqFw
         qGWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPXeinlPCMMTcV/Nr6A3a48OdG66nRgW7Jh9LmRs6tA=;
        fh=01q178MtgvZyjl0KA13J7e1DdbUtkSM9HM/Ge6q81TM=;
        b=aob5zEJqB9Fo+/flzvA6bwXHDCaGpIExMN6z2cHJJq0eDDDLfPmHR3l0tyWStEXr1b
         yGvS+f43tP/6skzWeRfsEkc0V9C/fDc8oUaOpgKeHzNH0VSyNV4841/Nbh1tQpvmjq2e
         NOMw8izsuY9tzoN3/Batmfc8y21M5Go7dmwmxl5JamVtmPEYgLrqnVyp/Zn/RaitbLlf
         lR3ohymGS9JOxZegemoG4tef/KlWDuSsvc/fvCoV206zZb44THxsKuMnXfOKbAbTi521
         KHXrIWNseRQYKg3pNoZjsU1LpgdIj02t6LIPlQV/GJdhtAGBMddSg/ovR6+faXTdlqQ6
         tkdA==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904832; x=1797509632; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPXeinlPCMMTcV/Nr6A3a48OdG66nRgW7Jh9LmRs6tA=;
        b=G0T6ae+aeuTHrDajaVfN2apJK/CZfT4X3toXvS+Y6qTg7PeiTS8MCuaEYaximva3oL
         A03U0nxEe/erbw+0NyDLH1rL1uEdDyFp44CY5VOEtiCBaKDyoYKaCBCnD0iyGzgEkvKd
         1Fh7A41W7mDcYu57QAydPQVR3/G9SMe3IECPdk1czKY18oB7peI6ajzZPJSX6fha5mVK
         7pWYldMKLnKuv4HxtnFumSKKGZS+Jicf2kjxZ/5OF7Om8n8TpJTVzqpdcGPCGCmvpk4o
         wNDCZUIKtHeeFv4hZAFXcMxLlVo+2JNk40ExwXAEfuOoG9tVTqzjd1ceTIpNr0EzYvcz
         TTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904832; x=1797509632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPXeinlPCMMTcV/Nr6A3a48OdG66nRgW7Jh9LmRs6tA=;
        b=C71ChFByj8b7pvRbKHNKIOUGPfi5qgqe0pjt09XIxkopAvw1QqLE8KPRw89PGZdmXF
         tKMeoYKSnFbss7DFkICMMrSK+kDsY4/LFP/CwKqeOSPlopoJGDkgzM23Ov5+dLFH9fYL
         lWORHBbKiJQ8PglOwowPyYNVSz3KXooV4Q6lcia+xrHUbvewSxoUMmXDusiYa0bBA+JJ
         O0xAozz+9uc2f/wu8IG54ZbXqBlJOLZSamxaScy+/7T+FXJUcDRTMh9mWOwEb7342sNO
         yWUMZqYMOCGxUubC/7wyMQMbzQJjxpyjwm91/XL0VsVt5y+/ercKWqc3CckhQLauQjvu
         xRig==
X-Gm-Message-State: AB4q+uEFLzGqgDROxSfq+5PmfQEOEodiRlAWCuA+pxEQ5CekN0PoXcJZ
	iopO1C7xMP7Hxm6ldtyMFUXNE1MDrc84M2ZJygD17lSVfVCHULbMAnzkV1jcy7c+U2FUHYlAJOD
	bCzgv3TJ2246SDTWJdjd0C0tZhM//ddCMsujj93o=
X-Gm-Gg: AZFdTZdvwFooHHGzKaBsbkY5PEjcfnMsUCf3LCVM67UI2lvxtAacA1VLunVSMH6edE+
	NjAT8dBVteEDiHGDbwGQ8ajzVH44xRwKvvgWorqYg1yr2LKCQUM/8JfVgPmkT1RFuKZ76c3I7iL
	yyBBDCjoXcNavhuJIKWOLmGTNAJsLWghCS15R/UqAEYVwX3PIlKpkZzFAjR6ItoZ/lw9D4cvJfM
	mkHQyScuirNkNl2dQAbes2qK29t2/cIlQfE2ZCvPPbBY6q3MlkqW4ZIQY46YgQOPP5JCuhCxnUk
	3JAmk154WvTYUAar14Q1xHm8vLyJX6/iQ9K4ksWn4IpnDOLgm190Bb5GkMhnqwtDseouHbv0UZv
	CIyC3yvO7H45dgBJ4GBVxngw9TNRchZ5FU9pqHg4/+Zd1cFlONRAX/Lraz0KQiqvw7g7S9vuG3d
	NSZBv6/eg+P6Gi92ybGiCM1H3Lx/Twxvc2tEzC8Cg=
X-Received: by 2002:a05:6512:6ca:b0:5bf:b996:d8ee with SMTP id
 2adb3069b0e04-5c3b4b7290bmr1426587e87.47.1796904832162; Thu, 10 Dec 2026
 04:13:52 -0800 (PST)
MIME-Version: 1.0
References: <cover.1796870940.git.scott.murray@konsulko.com>
 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
 <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
In-Reply-To: <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Thu, 10 Dec 2026 13:13:39 +0100
X-Gm-Features: Aa3M54p9kjHkN3bFyP82ZOI15Xkp11rl4jvpb8qnU75IJYE0qKJfeDJNJH30yhs
Message-ID: <CA+chaQfUXCotUSMXZLLqGkya3=ypLWTVFqi0OsvDA5aXJDNfwQ@mail.gmail.com>
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new layer format
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>, 
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 12:14:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5732

On Thu, Dec 10, 2026 at 1:08=E2=80=AFPM Richard Purdie via yocto-patches
<richard.purdie=3Dlinuxfoundation.org@lists.yoctoproject.org> wrote:
>
> On Wed, 2026-12-09 at 22:28 -0500, Scott Murray via yocto-patches wrote:
> > diff --git a/meta-hardening/conf/layer.conf b/meta-hardening/conf/layer=
.conf
> > index ef61466..fd4038b 100644
> > --- a/meta-hardening/conf/layer.conf
> > +++ b/meta-hardening/conf/layer.conf
> > @@ -1,15 +1,9 @@
> > -# We have a conf and classes directory, add to BBPATH
> > -BBPATH .=3D ":${LAYERDIR}"
> > +LAYERNAME =3D "meta-hardening"
>
> I appreciate this is a taste thing but the hope was layers might go for
> "meta-security-hardening" so that if someone comes across this as a
> dependency, they have a better hint where it might come from.
>
>
>
> I just wanted to mention it as it is rare we get an opportunity to
> consider this...

And it was like that in RFC version of this patch still in master-next:
https://git.yoctoproject.org/meta-security/diff/meta-hardening/conf/layer.c=
onf?h=3Dmaster-next&id=3D49a6885877299919baa3c4a1fa656a31ca93f28d

so people depending on one of these layers might have already migrated
their setup to use these names.

Cheers,
