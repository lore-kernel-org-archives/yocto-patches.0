Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2469.1796950626293087409
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 16:57:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UgaCiydb;
 spf=pass (domain: gmail.com, ip: 209.85.167.54, mailfrom: martin.jansa@gmail.com)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be4fea434bso70454e87.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 16:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950624; cv=none;
        d=google.com; s=arc-20260327;
        b=kGPO4W9dZhnfZLcGNCfjC/Vfa8exGY+ty3U2Oo3q4iX7lhrfP15veK+Hle4O2PxWKB
         ekATygHQmkfHxPBiqMhWh4viU2/hBWkY/O9b41UlJSrsr1MwA9zZj/k0eQvTmzdDnW3H
         R6nHDjP6jRkNAem4qh9SsX9m7bXNa/dA+ECzzyYNuttLoXcEkIe+PtVcx87HUZIXTrrj
         QHT0f914ZL5dTXdjEdE9YhjcDfEDPIHPYMvWM7uMQz80oFldaUGenffbWxzWCVtvksYE
         UJEyN8oH6wKvnoEelETh30GZvrw00Ph05xy1bhaRJYT+s07QVB/7HiXlPs5nQltY1367
         vlDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UUmAoC+41Jeh5YHtm11i1DbQibNuj4VTL2m+y+EQFGI=;
        fh=JMtymSlwhdUKoDWcchYMlv9/GepYmsumj/nbjj+KoCs=;
        b=aqziSQyJnwnA4QqyagcTFnMpp1gRrgTbyrNPAQVXuWIyf4aqShrCyMkNuDTOufXaJ0
         +UMg4xalZ/3Kga7XvxTCVAzB48O6FuMaApD0ALP7+9C4z9VGMFJouENO9rKYbSodvh85
         OR65A2QXDIlnwn4qJ0TmXJODvLE430mLjn3Hs5H6rNlXZG+oF0glKKUctu2JOt45kWnI
         v0ddRi2mRSrWwXYRBTAvMjKVYyv+GrpOF780PB0xAACWFEcXBphQqlfOBv20seMVE5GG
         fb2OTflqoLkX419lJOywVds+z84qBjnuUq803wP+tLlXUmneJkXnmNNcK98XK3kdt7rI
         1W0A==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950624; x=1797555424; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UUmAoC+41Jeh5YHtm11i1DbQibNuj4VTL2m+y+EQFGI=;
        b=UgaCiydbulriQbI89m9O30etI3mCmz8aGFGA0iSWKvb+QnkmBLOsKh8CucDLHAr1EQ
         MGQpSht9lx3RnIomkRoGEBrMydaADvXYXVWwM60LPPOTHR6DeDHi//D8P9AOmwfmhrWw
         sBWtSrEz1emUDlJnxZ1IOUoRWeuXJbdoeabYmALQjiBvAL6PSy0K+vDrDN87/cKLFYOr
         11D3Sc7FeHc2RkEMUglmzoaAuniypRJ2j0KwYmikoqblPhDazs7JmJoJ6CAYEWBEB/TL
         pDPQn4RXcSVdZX/KyGVOJFDRiCkEiSX0WNdaXmo6w3jqwYTQ7/MPud+pede+hNOfKfW3
         0ZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950624; x=1797555424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UUmAoC+41Jeh5YHtm11i1DbQibNuj4VTL2m+y+EQFGI=;
        b=wFR+rzIDQuhKmFFLskJlEPmsfe1BK/eCynM+lejP4Tf6SaqjHUbaWD5HwYms2CDKX8
         HaobH+jXKDUkv71KanbtMWTyuLcSdFb6+CLzC3hXzzkgMR8Gc52K82esGj8T7kqXOAc4
         iuxWbFHEUpFR6mRDIZDZKpEv7Dngsl38S8dDwkSlWzAzr4n4CaUlxs93tL3stnD/pf1f
         hUM9uyq9SujHayPmGIAZQWVUJZhqySC+jaUo3iGVveOvYyLCXb41hrfKEVWeEaLGWQyE
         Dz70PpKVXGomw3vXyw/3PjRHNopCpALowIeSQupVmvfl9GR8jf7m4+xIeo3ncN+3HxhT
         pVqQ==
X-Gm-Message-State: AB4q+uEACETyLwC9+LzWuDrR3V2ih8O/W1bgcBMS7+OQ0NQ1+5Rkegah
	aHhbkN2q6xOi+5hVWw3xrjVjAt8B6DZfLaZJKKq8QdaU0Iy8OI3eAsHaLvlVjs67y51sS5HbUtO
	9zVQ1OE9t+uUPc+3301FpPoCmePlr1lw=
X-Gm-Gg: AZFdTZcVC4LHPVemuyBpePkjHIk1uHkZz0CHumecCBBP/iWUoD8KjKlZqJYnstqSiwn
	iF9UBxPizCjDqbQaGbYlvQ+342m4Jka6mcfkrKJ35mWJdluVaavd+C4joTFfKMDgLcm+kJ0OtMI
	qMXM8UV4m6koPXHF4Bds9qU91m/8SVK2fjx3AuRc8DG0zx0qhfWSvET+3mOc87FCnMx63LzCIRW
	FRMHAI2FEOOZAim5c+nYDFruk/ZjmgHMUVHZ1/B8G8XSBKnOk8bwbtNylLDU2kafbrsOp8TLEHh
	nefu7NRnw9YuSBc88vtk7khzR9fScUt7+HVjWmsySemKHVRTOTre241f8IpopMiqnYOkD7IZgeG
	iIXoKsjmFCMEv3aa0VNRKGXXDlgT4EazrrFnh15Y47ORtuZXLfvM8GusjfGp2Uw8K0C0vSDD8Od
	9ERJwORuTmdqKmRWiSWA==
X-Received: by 2002:a05:6512:1083:b0:5c1:5b12:1f87 with SMTP id
 2adb3069b0e04-5c50745ab43mr51947e87.26.1796950624147; Thu, 10 Dec 2026
 16:57:04 -0800 (PST)
MIME-Version: 1.0
References: <cover.1796870940.git.scott.murray@konsulko.com>
 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
 <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
 <CA+chaQfUXCotUSMXZLLqGkya3=ypLWTVFqi0OsvDA5aXJDNfwQ@mail.gmail.com> <1dc98031-92bf-45af-d006-f01d5f732b16@konsulko.com>
In-Reply-To: <1dc98031-92bf-45af-d006-f01d5f732b16@konsulko.com>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Fri, 11 Dec 2026 01:56:51 +0100
X-Gm-Features: Aa3M54paoGIWLEM2THs936-Da9SV6xXaI_fyU_dS77wX-QLd5jqRei43wX1pND8
Message-ID: <CA+chaQeQ1WtUrty5YpUKXqju4SM7YU67ZBLyM4UrK2pTdv9wfw@mail.gmail.com>
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new layer format
To: Scott Murray <scott.murray@konsulko.com>
Cc: yocto-patches@lists.yoctoproject.org, 
	Jose Quaresma <jose.quaresma@oss.qualcomm.com>, 
	Marta Rybczynska <marta.rybczynska@ygreky.com>, richard.purdie@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 00:57:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5738

On Fri, Dec 11, 2026 at 1:18=E2=80=AFAM Scott Murray <scott.murray@konsulko=
.com> wrote:
>
> On Thu, 10 Dec 2026, Martin Jansa via yocto-patches wrote:
>
> > On Thu, Dec 10, 2026 at 1:08=E2=80=AFPM Richard Purdie via yocto-patche=
s
> > <richard.purdie=3Dlinuxfoundation.org@lists.yoctoproject.org> wrote:
> > >
> > > On Wed, 2026-12-09 at 22:28 -0500, Scott Murray via yocto-patches wro=
te:
> > > > diff --git a/meta-hardening/conf/layer.conf b/meta-hardening/conf/l=
ayer.conf
> > > > index ef61466..fd4038b 100644
> > > > --- a/meta-hardening/conf/layer.conf
> > > > +++ b/meta-hardening/conf/layer.conf
> > > > @@ -1,15 +1,9 @@
> > > > -# We have a conf and classes directory, add to BBPATH
> > > > -BBPATH .=3D ":${LAYERDIR}"
> > > > +LAYERNAME =3D "meta-hardening"
> > >
> > > I appreciate this is a taste thing but the hope was layers might go f=
or
> > > "meta-security-hardening" so that if someone comes across this as a
> > > dependency, they have a better hint where it might come from.
> > >
> > > I just wanted to mention it as it is rare we get an opportunity to
> > > consider this...
> >
> > And it was like that in RFC version of this patch still in master-next:
> > https://git.yoctoproject.org/meta-security/diff/meta-hardening/conf/lay=
er.conf?h=3Dmaster-next&id=3D49a6885877299919baa3c4a1fa656a31ca93f28d
> >
> > so people depending on one of these layers might have already migrated
> > their setup to use these names.
>
> If that has impacted someone, I would appreciate an indication that their
> expectations of the master-next branch are that stringent so I know to
> avoid using it in the future.  I have only been pushing to it to save
> people the time to apply the patches to test, but if it's going to be hel=
d
> to a higher standard than other project's master-next branches, I will
> take more care, and likely stop using it altogether, tbh.

Hi Scott,

I didn't mean it as expectation of the master-next branch. I just
wasn't aware of the reason for the rename between RFC and current
master (until the reply from Marta). I'm sorry if it sounded
differently and I have appreciated when you pushed master-next with
the layer.conf changes.

I don't have strong preference either way for LAYERNAMES (other than
that consistency is "nice"), we're using only apparmor recipe from the
main meta-security layer, so this change didn't even affect our
builds.

Cheers,
