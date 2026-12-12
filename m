Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34504.1797079600437954476
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 12 Dec 2026 04:46:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=UC9AMG+e;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so1031785e9.1
        for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 04:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797079599; x=1797684399; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=42y3eMFIYWbHsUsswvQ1Bk3UivyCxWSUTr8lQAyb1qE=;
        b=UC9AMG+exNS2gvPAXuTDTuVdGu7bWWh46RdmGVdobUx8rLQeMyeaxl1/grPTtBQWp8
         3htYNblC3s/n5+BkZKdAClQS/fLvnsjWTJ3tXMAFic8+57RIl8xvKibIfdDi3prH61zG
         6ggbsm6iWtpYP7HUtkTLoejgvOShKE2aoJutQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079599; x=1797684399;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42y3eMFIYWbHsUsswvQ1Bk3UivyCxWSUTr8lQAyb1qE=;
        b=cKBIYIPFMCQxqSOpN4htcFHBEKdVcjTjyfsQWHwuOgmeX0bxefKnKbNVe2FVt/UT2B
         VnN3hQ9eAWQI9pjvCP1JwzrtjGRd2Iuc1HPbdce16rUlnwxK8DW6//cAkipPJIpoP2AY
         7ctgvRlU6G5eHiBo6ZWYoK+r0/MVb3bqKgB7FCwiqyyxpsQqBYw3ptV67CUJlCHK73ko
         clgFA9RiXM04MZ3tvjC87FRetAoZL5XgIGrSUyj3zCPIFM3j2WPz/XrJ8WATglN/Tu3x
         PQkO/RRw49KjsFWrtp/yCGtE04/OiR+g760q3NUSsraSrleKnoneURrp/tbrkPcM3X+u
         ZDcw==
X-Forwarded-Encrypted: i=1; AL+hErGfn9ACkvPeKt8wGklGBqkjLA/2KoJ9EDfr+wPcxcQZbjdlw6urAxb1aOFjr9g6ZAKB9DClaSATxdoKMBwh@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z/Wew7PD5SvhU6LddicbaUMAYZKS4/kYQhZRdve8L/0GaMo5GcW
	3OdvqkDm6rihAuQcUtZLivBC7pNi3UDQG9qbISQnZ3LWXWSSCeVGXxwq0pR9ZPKywJs=
X-Gm-Gg: AZFdTZeFZGJ0eLs8ubBP2Ms3+HrD9Vu0ngV/aP7OBZqNSqukHXiK0of9AxXBaCgR9ZB
	bJN7WAYRuKpHZELr2EEPYREJ0aXF6wc47n7XwqJ8So750BYpiMmJ6W45gsml2Ckle4thgHgxmJO
	+obsnA212vD1N5i6a189SiKcAH011nc8KTF1t5p5lshkGXY8wA0qNOBU0SwHr4wZRGMC5kYLzAg
	KrI14c4DsyTxqXEYiA+QU9VAqn6Lhs5G5y5htBlvZbcsBMO0+rvbi/G6s25V3uql5Dc/E9LdOXO
	XSV0Gc1/XiqBIv7GoZxgvqpi53entadFL7ToAtu98ekEdMEcwQETZLEUyQi1oauv5VW+pIAqA8N
	TnmlDoCyFmD6xi1ly0YBitUs/uZpkKYJ6S6yzVoqrMSSL/Q33wu1OHZcvgFbZpRqr+4ZIRBjcra
	tXK/IM8aZ2RuU4JlBeZWS7q/9u93W01OOgouZr/lzOIzksnXLkErNyuaoQf74nT7NB1kuW1IhAR
	Bbt4m92Bgd+DoXHXhCYjtQCYTiL5FllrKU7TEK72QWlAHIxBegNiblQvPj6dLt1UmA95XKJFrJ9
	Vxx+Nr8WmrVRtHZA3usKT6ZiRhtEYAcrvM9icMdozsQ9zcO5dLaL83WRV7mmdHF2rryBgYoP8Ig
	XuQ7WqcKMQ5UfdL0waa7R034I9Cnnrqul/3Shg/s=
X-Received: by 2002:a05:600c:468a:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bc34d238b9mr28806195e9.13.1797079598762;
        Sat, 12 Dec 2026 04:46:38 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:dd84:bbb4:1d9a:963a? ([2001:8b0:aba:5f3c:dd84:bbb4:1d9a:963a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cabasm13015583f8f.37.2026.12.12.04.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:46:38 -0800 (PST)
Message-ID: <ce99a50fc2b982d57e9f74adc013ad50285184a6.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new
 layer format
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Scott Murray <scott.murray@konsulko.com>, 
	yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>, Marta Rybczynska
	 <marta.rybczynska@ygreky.com>, martin.jansa@gmail.com
Date: Sat, 12 Dec 2026 12:46:37 +0000
In-Reply-To: <1dc98031-92bf-45af-d006-f01d5f732b16@konsulko.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
	 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
	 <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
	 <CA+chaQfUXCotUSMXZLLqGkya3=ypLWTVFqi0OsvDA5aXJDNfwQ@mail.gmail.com>
	 <1dc98031-92bf-45af-d006-f01d5f732b16@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 12 Dec 2026 12:46:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5744

On Thu, 2026-12-10 at 19:18 -0500, Scott Murray wrote:
> On Thu, 10 Dec 2026, Martin Jansa via yocto-patches wrote:
>=20
> > On Thu, Dec 10, 2026 at 1:08=E2=80=AFPM Richard Purdie via yocto-patche=
s
> > <richard.purdie=3Dlinuxfoundation.org@lists.yoctoproject.org> wrote:
> > >=20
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
> > >=20
> > > I appreciate this is a taste thing but the hope was layers might go f=
or
> > > "meta-security-hardening" so that if someone comes across this as a
> > > dependency, they have a better hint where it might come from.
> > >=20
> > > I just wanted to mention it as it is rare we get an opportunity to
> > > consider this...
> >=20
> > And it was like that in RFC version of this patch still in master-next:
> > https://git.yoctoproject.org/meta-security/diff/meta-hardening/conf/lay=
er.conf?h=3Dmaster-next&id=3D49a6885877299919baa3c4a1fa656a31ca93f28d
> >=20
> > so people depending on one of these layers might have already migrated
> > their setup to use these names.
>=20
> If that has impacted someone, I would appreciate an indication that their
> expectations of the master-next branch are that stringent so I know to
> avoid using it in the future.=C2=A0 I have only been pushing to it to sav=
e
> people the time to apply the patches to test, but if it's going to be hel=
d
> to a higher standard than other project's master-next branches, I will
> take more care, and likely stop using it altogether, tbh.

I don't think that was what was meant. Certainly my master-next usage
has a long history of changing a lot, much more than this! I see the -
next branches as a place to share and work on changes/review and people
should expect those to change. We have to do that somewhere!

> With respect to the LAYERNAMES, I did ask when I sent out the RFC patch
> if people would be okay with those names, and there were no responses
> other than from Marta, who did not want that naming.=C2=A0 When I was tes=
ting
> adding the layer fragments for the distro features, I came around to
> her point of view, as having "meta-security-*" in the fragment names
> seemed more likely to confuse people unless we renamed all the layer
> directories to match, which is kind of a non-starter IMO.

Sorry I missed the question :(. I didn't/don't think the directories
needed to change.

Cheers,

Richard

