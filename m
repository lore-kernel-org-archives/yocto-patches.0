Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8883.1796984499017480233
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 02:21:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=VjYfQa08;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so425999f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 02:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796984497; x=1797589297; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dyj2EjXu3YhIxdtFckOptwI7c0MNaIEgw5cf0/fL95Y=;
        b=VjYfQa08kyRqylH03nEo2e3TMqIOFnjHgb/Q5vkxJnoPQ00//bEaJi/O7CBRD2kZk1
         ACg/t+EYW4xLJnPiH64MwRvjH4rvp1989gcEONjdn/RZzmv+brbawM8Eqyh5/Kmdfg1e
         o4qjG3rSdk/8d8pSow/M3DowU79AODsyLw/OU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984497; x=1797589297;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dyj2EjXu3YhIxdtFckOptwI7c0MNaIEgw5cf0/fL95Y=;
        b=LgxpfXU5y3pwGQs3BFMm74U9gFIiC3OZPr99GupLvf7VDynUKBbYOLtjxcyUca8oBa
         YE1eDRbxvqnO1e9s7LiXdFSODeuzyWnwO3NzN2nbN3PnATSGLq4vYOxZ+GQzKNtvW7ay
         x3DrvRZreabUBeAbT+liU3nRT4B4/hYEanr2WggAO3FVeA4gfMqp0WF4zxFH6w9lcQwk
         XNpdWkNXoNPzh0GSNsNAMkY4cyWr811OpbL8/GA8FQ3XSdRxG4391mUcQunAzAvuzlTp
         jIDJaxO1dKC6jJ4njNRF9J/cZasjxVLkkH7lNl8gxboFSN9X7PLxoeq1e5jCRveDp53l
         Z0yw==
X-Gm-Message-State: APuU4Z8awENPADRCWEaCsVRNFrpjr/HVG6jErUgCJe4Gn4F6+KNWnenT
	nx1zn8SU0iIfekiIBAYJ17j2l6VvOYuoECzcUKKoXPXVGc/y2gpQ8TxlJ7UsBoe1u/LpJo87X9W
	0tcz+u1Q=
X-Gm-Gg: AZFdTZcWA+JL3Fw1tQ3iqsU2P2+MpqqVfYoyLn07J2aJH34yBZ27Ed+4BifDdRT9Uxf
	k40zXvkUH3aInJ7H/73ol3lfhHW/V2p3M5gMq1l8P+DUhtyGoqcIJ71urubzOPMTzJwLEHczAkq
	miqrhy3hrZMTxEf1iioYRWl/8anm4kd7pptnNsbt6JBEr4wWsngmSrsDVoNglPLbvKrt5bWJacD
	BRgsYoQKrs5JRVoaQvpqjPSaDBCaO5ZeKguhwOh+gb89Gml3EIntqZ4QcxrWTkZqABTizgSlHLn
	8SVQu9+A1F74ZtBdp0vW2pc+1knJfc3oqWIGIZR3/cDNrxXBpJaEmWAhjc8e/xrZX3CSM5ZwlPd
	mkVTZ8WyLr8OSO2scIWsf4LHvk5reQdLhBp41PRbiXgy3m/JGREA5s73DQ3pTMCRUGEQPk8Ou3G
	cqX30UXATQeO3CmaTgJK2mwH6bKvsIAqcpv5tvEGcTZ9W9TKT6W0+s5t51g1fjkSf0k2RFObu+S
	5AvvCoPSizl+V8oE5bOq2nJZS0Blp7l5BgyNOH9baVR7W6FvHEJDH0kpUu6MzsE6Adk0qwjrWz2
	/1RHY/atPkjdSnKWz3WWeO/YGc4eUUa6JQq3N4UOQYeGgsFmpXTIPDqq/n+rBHM+41UN0LwxcTm
	WlFxP8UjjOkPi+TJ0gQ==
X-Received: by 2002:a05:600c:4ecd:b0:4bc:2f11:a0ad with SMTP id 5b1f17b1804b1-4bc2f11abfbmr7097525e9.4.1796984497523;
        Fri, 11 Dec 2026 02:21:37 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:2d57:2457:b247:88f6? ([2001:8b0:aba:5f3c:2d57:2457:b247:88f6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab670sm38065505e9.12.2026.12.11.02.21.36
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:21:36 -0800 (PST)
Message-ID: <d4534b1ac4561676a66c390e3e4cbcc0bf2c1912.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [yocto-autobuilder2] [PATCH]
 yocto_console_view: keep build properties across live updates
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: yocto-patches@lists.yoctoproject.org
Date: Fri, 11 Dec 2026 10:21:36 +0000
In-Reply-To: <DNHS0IFSG68W.1E1SAC3FZ9O3G@bootlin.com>
References: <20261210164145.2069837-1-richard.purdie@linuxfoundation.org>
	 <DNHS0IFSG68W.1E1SAC3FZ9O3G@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 10:21:41 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5742

On Fri, 2026-12-11 at 09:55 +0100, Mathieu Dubois-Briand via yocto-patches =
wrote:
> On Thu Dec 10, 2026 at 5:41 PM CET, Richard Purdie via yocto-patches wrot=
e:
> > Builds that start after the console page has loaded end up in the
> > "Unresolved Revision" row until the page is reloaded.
> >=20
> > The console asks for the yp_* properties only in its first builds
> > query. Builds that are added or updated later over the websocket
> > carry no properties, and Build.update() then resets
> > build.properties to {}. The revMapping/branchMapping fallback
> > remembers only the revision and branch, and only for builds that had
> > properties when the page loaded. So:
> >=20
> > =C2=A0- a build that starts after the page loaded never gets its revisi=
on
> > =C2=A0=C2=A0 and is shown as "Unresolved Revision";
> > =C2=A0- a build that was loaded before its SetPropertyFromCommand step
> > =C2=A0=C2=A0 ran stays unresolved;
> > =C2=A0- a build that finishes after the page loaded loses its other
> > =C2=A0=C2=A0 properties (use_bitbake_setup, repo/commit, publish_destin=
ation,
> > =C2=A0=C2=A0 reason), so its row can show wrong Error/Output links.
> >=20
> > Replace revMapping/branchMapping with a cache of all console
> > properties for each build, filled from the initial query, and read
> > build properties only through it. Fetch missing properties in
> > batches (builds?buildid__eq=3D...&property=3D...) after rendering, for
> > builds that:
> >=20
> > =C2=A0- first appear after the initial load;
> > =C2=A0- finish after their properties were read (once more, in case a
> > =C2=A0=C2=A0 property was set late);
> > =C2=A0- are still running with no yp_build_revision (every 30s).
> >=20
> > Wait 30s before retrying a failed fetch.
> >=20
> > Also read commit_bitbake only when it is set (it was guarded by a
> > commit_oecore check), and stop reading build.properties without a
> > null check.
> >=20
> > AI-Generated: Uses Claude Opus 5.5
> > Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>=20
> I can't say I'm particularly good with JS, but I read your changes and
> they look correct.

Thanks, this was a good one to get a second opinion on!

Cheers,

Richard
