Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20281.1796908104863079654
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 05:08:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=QMiAK4IU;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3897075e9.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 05:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796908103; x=1797512903; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w7FO3G22FHzEPdhrw+BuJJAdzipagTXbXQ31i8fcBSg=;
        b=QMiAK4IUEXf9COUSpfa0tRUWnprLvdimXHbQxllLFDHLL2phpqm/qSMj2eUccnY9K2
         9K2AnSaulKJjmKGzmAF30Q5Gd0c2v3ug7h/XGq54WG/vNHn5QG/LJIo0cVsI06s9ogdI
         JAw2JpnyANeitiw29eZk5d5H+xf5GYjo3wGxE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908103; x=1797512903;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7FO3G22FHzEPdhrw+BuJJAdzipagTXbXQ31i8fcBSg=;
        b=TEzUjCFRUomL6QeLC8/O5IxOJPDit9h47ac1DLNc5tWBKndF9QoDrb0xTIa/IAmFb3
         UiPE/EU9k57vQCE1Gj36Sii8+oem7p3ed0SwaXuDXnLrGVNzvcpklAo4DQENE1vbY/St
         dNJ0THW3aEVyPNPvdrSlUirGx1bjcxXDJzErfM/xkoFSGpSQgp5tH74Qi+Z3ljSfqOs6
         Ybgz1M/5C+mprFXvWRyho4K6iBzmYQLaOKwQt3vmuAS0AAZGhu0CJR7mBxmNQVjlVf3+
         QgM6myHnFjCX1yKWwKP2UVjB05EAvgJ8FYuWVrijjJ9bKUQd+dSyOhUmOWZbWm7BCRIR
         LmVA==
X-Gm-Message-State: APuU4Z/yeqTvBs2xotm71w/d/a2WNC8w3+skQ7th69zr1Yrs27spSfNn
	c1/P8ICN/BIlre6aRFAvfHEb2KaLZsorI0b/lq2vn7rXu77l8iGgsub0OfUgcIL8U05zLu1KYvP
	X2hGh79o=
X-Gm-Gg: AZFdTZfJdoRSlmBX0AnlnmhI/3kTj3FHWC05x1+J6JXegaU0nF1Z9D+F7GFFaoDlunB
	FgLqXMgCXEfkOcGbkXgS54Bt9DO/xcdnWOQu8F0YBMhLl/nc8d+6Z/vAkCAuggqqdxmrxD8qfdL
	0LQDbMouaSTIbvwMl3XMGb+NmLkCixMIOQyJCKf3VBwwcl7q4Om/cNwUKgnlmc9Csw3CW2k7IoD
	oZpzrEQ//DlCRJtQdsS+yHtE4E6Vfwu9kInq9TbpPb7h8TIPTsHGaw5BOUfHeXPXJ8cv6fJEzSX
	uz+Kg6A2qXhAJMrc2rpfO7jnHvcXa6YpZaijNpy+g85PHwGI6VBGPWf3ShOvl3ePOvaXfodXTxa
	KNwdIVsiQYMMiHH85l44sHBv0QbV7Hd/OKuPqqmSJx8C7yFCG06XE3P+sUjzSeQTR7qlk545Cw0
	Zoyw5KGTFx0pr3vmiKbMKMaLDzgrdYY+G/rGntEzJzdLdl2qpM8/YL5rePfEkpw6w31/aR9zMxL
	sOLdo5N4i67KJzrnDSmOnAQFhGDCUVJs2mbpGptCFXnz8MkHheJ96Hcchhl0wK/bOqW8WLixWd4
	PN1/cGadYDhpKIT7JyskQDG5GwnB6WPEzb4hom89N9gUS/BzPJqApFDb8uUmeRI1cMD+4H98Ipn
	rMYlLuQdvJMOS3EwDBuRB1VLeVknJq1IcNuzDXtg=
X-Received: by 2002:a05:600c:674b:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc0ed1d382mr113709035e9.23.1796908103309;
        Thu, 10 Dec 2026 05:08:23 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:2245:98bb:a084:139b? ([2001:8b0:aba:5f3c:2245:98bb:a084:139b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de62e7sm56682475e9.1.2026.12.10.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:22 -0800 (PST)
Message-ID: <8f556623c45a1bd7bda0c670f20ab13230849688.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new
 layer format
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: yocto-patches@lists.yoctoproject.org, Marta Rybczynska
	 <marta.rybczynska@ygreky.com>
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:08:21 +0000
In-Reply-To: <18EFE48E554626C3.465441@lists.yoctoproject.org>
References: <cover.1796870940.git.scott.murray@konsulko.com>
		 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
		 <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
		 <c762d1c3-7a62-41cf-8119-8efbe56d1036@ygreky.com>
	 <18EFE48E554626C3.465441@lists.yoctoproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 13:08:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5735

On Thu, 2026-12-10 at 12:34 +0000, Richard Purdie via yocto-patches wrote:
> On Thu, 2026-12-10 at 13:17 +0100, Marta Rybczynska wrote:
> > We have in fact spent important time in Tokyo with Scott discussing
> > exactly this.
>=20
> Sorry, I wasn't aware of those :)
>=20
> > My take is that it is a namespace reservation thing and if someone has=
=20
> > "meta-hardening", they have it as meta-hardening and not as something e=
lse.
> >=20
> > It also avoids a supply chain attack with someone registering=20
> > meta-hardening for something else (potentially malicious).
>=20
> I think supply chain attacks as a metadata layer through naming would
> hopefully be rare, there are much easier and more likely ways of
> exploiting things.

One other idea that occurred to me - I do see the potential risk with
"impersonation". The layer index is probably the only area we have
which has enough scope to try and spot this. I'd not be against adding
a field like:

LAYER_RESERVEDNAMES =3D "meta-hardening"

which would mean the layer index would report conflicts if anyone ever
tried to add a layer with that name alongside it. Copying Tim...

I've not wanted to add multiple names for layers as a feature as that
in itself creates usability issues which I don't think we need to have.
Detecting conflicts is probably ok though, hence the above idea.

Cheers,

Richard

