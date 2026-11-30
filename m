Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34606.1796051855423543584
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 07:17:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XbXk7LTN;
 spf=pass (domain: gmail.com, ip: 209.85.128.176, mailfrom: rybczynska@gmail.com)
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e18369c8so62260717b3.2
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 07:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796051854; cv=none;
        d=google.com; s=arc-20260327;
        b=FOhOaUOCzmKHeau4TgbH/8OvehLSrbAXh8O0Guqm1bedP6aa7wVsSi2rsNAdL3F5X7
         lqWu8AHL7cRxdvGn93RYNInq275Vf4dnRDr4+ksIot3/VmxPP5v+8tnwbaJPWZLZaWM5
         o9TlrQJLaf6rds/gJerCRJfSZ0JubKXrxw+csmspCOLoU4q/qTrUfwqF9+7CIOZZUbV9
         JBASDI/wPelvo+oDXCEwYE+nV61I2vrO0UEHDgYT3l9FUJgzizgQCxmUmO3C/+KBxWOf
         //vlcmnNk3w628IJmCITogHpgmpOKefU4XrvRqDUzjRrpc6WHqIHLy11AosRIF9QFg/g
         qHIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IRks0VpaCKuNxhGFXwSnl53P7ijtoA5BI5NoNMAQf9U=;
        fh=MJHUO6yvQw/3DuaL3NwsmdLwHRBfxdfVL7rVVZCFqIM=;
        b=C2cRPbNbr6PLBATJrSgK4uMkwhbK3ArbDuGO5am6b2fP3S8SU3/HouZEmpFvfE4Dms
         0etRHN2OArNqaKs8DabCzAGUhbrW49Ua8XLfli675NuKm/a91VyKpvdygHAxaLK86JvV
         /bjq4C9wYEywpqrePgibEe7xTr2ml9ERxnswsRndjR9sOTsmKEWujLDrzf0xm7v3p1Dv
         G9HKmG5lcCKQYdw/YNJVInTXP1AmhbDtPMTnOekEvFYZN/7B3Ae1sLC8qW6dCgJ/ej3/
         QInKu8ONMDwTLGAuLw4gwmShmmuHa/3W+uCyndHs3LYf5Hsf5RijzKcBrWokbdJsDVzv
         OCnw==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051854; x=1796656654; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRks0VpaCKuNxhGFXwSnl53P7ijtoA5BI5NoNMAQf9U=;
        b=XbXk7LTNREx82MiPiHAGJKpCZm2N8b+aq2heyiAJ75/QENKSU4WD2bEJTWVvHsVJiM
         YutdjoSoemFVsFawakSEkyTpI3o5CDwfIXTEHDjv/9MxxANnJ8xe86Gf9VOFBu5E6NTc
         Fl8cnUYGLb9hI3YTtkWqX5DHBS6OhOSdqxSC+lbR/gAkQg8P4RnngB21L61VE6yvVNuA
         GZxrJ5HQzRdlkqj8FOom9PTzqlrgGM4SzBJjcI2CRHbN0ZZ/PY5vrrH7G71tExG8/6C2
         jZTxs9xg2aMbpXjvDAZwtmXDPGpNRA6EyDap/nojh2Yw0AvM0GlfThoNTqZyhYE8HtTw
         7deQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051854; x=1796656654;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IRks0VpaCKuNxhGFXwSnl53P7ijtoA5BI5NoNMAQf9U=;
        b=zz5X6OUmuN4S+WjX5O1PEX24M6YvcpTzwJXt6i3xtzrxdOHghJbwP9TDBYHIZR5VfQ
         YBI82KbPqB1ZTNjIBmwrXFaYe6wlL6Kv35hQTh4SAh77U/pcNAiSvSt6QhBdho6LXFmm
         OXPKvNAuyYCNadNW4WWU5/CJjaTmUK3yGY91Tr2PHL/bHwtntNjTD/8QfJQqg8jAwE1o
         vEsXOr5YwLh7Ly5CFWG2svMjMoLT7BE1orOpfnscVyY89Z6eKNsB8TPEKsbS/0IX9SJv
         +hzRLrHVs5tX/PghMz/lPWvPz2sqgA+HKcjqwmfwopves5WbKHRc1kmm3rGTGQ+5Ba5F
         55VA==
X-Gm-Message-State: APuU4Z8F/Q7CUgIjdUTMddkJJGocFidGSDRI/7f08pqfKz9/oM4ysYrq
	5TX+k4ix5trl81BemHKFYAb+Vztb1Ddqg5cDGqVhiKmbD4o1YrEXLdQwye0o+gjZ9I2ZseuhALu
	KfCuPa5oxaf2mwegFbRgFzDzRA9BmgM+qbQ==
X-Gm-Gg: AZFdTZe1eGTaOipM8EjevKK/5PhNLf7solPHCI/nGB+HC0OxViLj+l6R+rlhHt2Kjd5
	TWY5jP/s0TfAwy2Ff3R4krBePs8opkZzHmTmVdHKg5X7Cd3dsgGORLFf6uxJvP9ZsHtNmuJejGU
	Zhki4MBj1kM1RyzDp/izHS2sZcz7kMdHs/hsG6FDo7LQgBBING2OSCCGZ+gP4vmNAaLB6QuMoZ6
	Noz98rR8Yau+PQUnJ5HVrkSo1PN8c+RNj14l1EpX9p1Kx9svz1ZFaPfsnKYbZZmi/uORAZlsLQS
	L6rMGrTJKihwl85WGwkuHHR4tu2GiohiYompWrw5s3lOB6w/tjYsP20UpTpXfrFnwKT2EhsyhBd
	DGy3+sqhK0e5nrJiHD1yHFsY58dp1g8VmOj09XZZDB+YGcd2hK2AuX8G33HWuNVjf4JKys5eQ8E
	ehEHTGLRMkan007Gf+fWeuIQ064hQEWAyiqyoh8HlNLLt8AwTViSK1CGzDP1k0a9z4kIOx3uRgl
	qgg
X-Received: by 2002:a05:690e:128a:b0:67e:5bd:d21b with SMTP id
 956f58d0204a3-67e05bdd22bmr10831293d50.78.1796051854427; Mon, 30 Nov 2026
 07:17:34 -0800 (PST)
MIME-Version: 1.0
References: <20261127165425.726917-1-jose.quaresma@oss.qualcomm.com> <ca908d34-7221-b942-03a4-8f86345cb742@konsulko.com>
In-Reply-To: <ca908d34-7221-b942-03a4-8f86345cb742@konsulko.com>
From: Marta Rybczynska <rybczynska@gmail.com>
Date: Mon, 30 Nov 2026 16:17:18 +0100
X-Gm-Features: Aa3M54oEQs_mlXxx7hIzxBy2CL_n2nWiExMgyCCW3Cykuwwnn4iT0DolYBo_6aE
Message-ID: <CAApg2=TDDm_wtd-nvhG1iMijkQZ3ycynFyKRs5kJJLszskiv7w@mail.gmail.com>
Subject: Re: [yocto-patches] [RFC meta-security][PATCH] Move meta-security
 main layer into a sub-layer
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000c80afa06617fe804"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 15:17:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5636

--000000000000c80afa06617fe804
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 1:16=E2=80=AFAM Scott Murray via yocto-patches
<scott.murray=3Dkonsulko.com@lists.yoctoproject.org> wrote:

> On Fri, 27 Nov 2026, Jose Quaresma via yocto-patches wrote:
>
> > With the new layer configuration bitbake will refuses nested layers.
> > The meta-security=E2=80=99s top-level layer contains all the other laye=
rs inside.
> >
> > To avoid nested layers, we'll create a sublayer for the top level.
> > Creating a sublayer for the main layer solves the problem and is a
> > simple change that only change the layer=E2=80=99s path.
> > There are no functional changes other than the relocation to the
> > new sub-layer path.
> >
> > Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
>
> I have been following the discussion on oe-architecture and am aware
> of the likely upcoming change.  I'm going to hold off on moving things
> until we are forced to by the layer.conf format change to not make
> people go through two flag days.  As well, this may be an opportunity
> to do things like split out some of the sub-layers like meta-tpm, so
> if people have an opinion on that idea or other suggestions, please voice
> them.
>
>
We'll need to get that change through  the complete CI run, and I agree
with Scott
that it is a good occasion to do some other splits that we were thinking
about for
a long time (like tpm1/tpm2).

What we can do is a temporary branch that allows us to check if it is
working and test
other splits at the same time.

Kind regards,
Marta

--000000000000c80afa06617fe804
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Nov 28,=
 2026 at 1:16=E2=80=AFAM Scott Murray via yocto-patches &lt;scott.murray=3D=
<a href=3D"mailto:konsulko.com@lists.yoctoproject.org">konsulko.com@lists.y=
octoproject.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex">On Fri, 27 Nov 2026, Jose Quaresma via yocto-patches wrote:<=
br>
<br>
&gt; With the new layer configuration bitbake will refuses nested layers.<b=
r>
&gt; The meta-security=E2=80=99s top-level layer contains all the other lay=
ers inside.<br>
&gt;<br>
&gt; To avoid nested layers, we&#39;ll create a sublayer for the top level.=
<br>
&gt; Creating a sublayer for the main layer solves the problem and is a<br>
&gt; simple change that only change the layer=E2=80=99s path.<br>
&gt; There are no functional changes other than the relocation to the<br>
&gt; new sub-layer path.<br>
&gt;<br>
&gt; Signed-off-by: Jose Quaresma &lt;<a href=3D"mailto:jose.quaresma@oss.q=
ualcomm.com" target=3D"_blank">jose.quaresma@oss.qualcomm.com</a>&gt;<br>
<br>
I have been following the discussion on oe-architecture and am aware<br>
of the likely upcoming change.=C2=A0 I&#39;m going to hold off on moving th=
ings<br>
until we are forced to by the layer.conf format change to not make<br>
people go through two flag days.=C2=A0 As well, this may be an opportunity<=
br>
to do things like split out some of the sub-layers like meta-tpm, so<br>
if people have an opinion on that idea or other suggestions, please voice<b=
r>
them.<br><br></blockquote><div><br></div><div>We&#39;ll need to get that ch=
ange through=C2=A0 the complete CI run, and I agree with Scott</div><div>th=
at it is a good occasion to do some other splits that we were thinking abou=
t for</div><div>a long time (like tpm1/tpm2).</div><div><br></div><div>What=
 we can do is a temporary branch that allows us to check if it is working a=
nd test</div><div>other splits at the same time.</div><div><br></div><div>K=
ind regards,</div><div>Marta</div></div></div>

--000000000000c80afa06617fe804--
