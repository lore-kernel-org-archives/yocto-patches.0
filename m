Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5102.1796379895663849717
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 02:24:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ev9WkRkf;
 spf=pass (domain: gmail.com, ip: 209.85.219.43, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91c1f548f87so10243196d6.2
        for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 02:24:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796379895; cv=none;
        d=google.com; s=arc-20260327;
        b=Y24SwwcUlCRfs74d3099a8d2e1504stonmqmintgt2g6IrFQisOQclZZWnpOJ5gVbu
         BLiFNKfG5jbtzdkXaVqDF/JtxMMzvvHgL7dpBj+2UjcGvVWgv+TRDkS+Y/OcaASXPhpQ
         owtCCwyc0lAdWbifA/eqxWlDtJuDlWa0acFFeKLg5KkpNJEnULB89XT5a4GJflRCmmAn
         xwEjTxIyd9MXvM/hTtla8uWCCUw40BZWlsNudbFSqV4sRfnMzhLgir5hsaiBA5Y4GHwP
         36tePubRuQjWZUvAZ5gTXn6lZGOR8A3duhn0DkV0UWA0gMthVWFzpyp80HukLxhpZY6e
         6GTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=enUni47eol/EJW3tOy8D/6v3V6XOJw585eedx8JKbbU=;
        fh=fqWLgHDnh1Oqi/HIvHzBtVtLeSxgKpi/cfp3JtlvnFg=;
        b=MY/k7hlwlyinBfHSuXa5U4ItIebWy4CKbyBqxWD3yUU6K6JWvhTHl00XurL0xc+hc8
         3jQHWoysUFP7uP0UvY7XjwkiGgIeaCTUKm6ygDXNZSg5AXUk0Z+o9mDAsaX4t3v35fTh
         3ML5HvR4rXSa3/4JKFB3KjVBD9qXbiyPTZwWJ7wH9yr8L9pDRZj+gDF6GGDVU8T9SJFk
         AWWHQ9PW2xr3Vv5Hr2bl7VlUq5dLm4XXuDOguSX0TKJDxV0CuLGqYT37Eg5sKlrn/KS/
         QABNa9bTMFDJU/wwYL1xM2q7m70MbjyAnSvd6PLl61aFI8kuRzj8EFET6FUsZcoUD9w+
         DIXg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379895; x=1796984695; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enUni47eol/EJW3tOy8D/6v3V6XOJw585eedx8JKbbU=;
        b=Ev9WkRkf2jlAyc1NEObrd9D/0GPvRmVScjEsqdJrHaZisNSdc0qRtEAMq5J/jJYsRj
         UrnxPhqhzpTUr8d1xAFTX7R+PFAdr3aVYKZ5azFPRod7/GNeQgNSjp4Zl7LSFsMq2I+w
         UjbrEDT4IVRbq83t3vD+BcKim2e/l5C7f4uSm/69yeRQ7ftFQOgVJ5QOdblkrp4QQxYv
         GkEvQ3YPUlRGz+CmRAaxlDNoW8WL9VVs0W6VwDCr420Xpp5Bl0hr2V+8DzZgKZrSCfoT
         ShAN/1RNpucSOZwq6G9xePUFBdzTq3TTee8waGvxf2jckSyKbNFjPRyEsTVpBNNmDvUa
         FXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379895; x=1796984695;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=enUni47eol/EJW3tOy8D/6v3V6XOJw585eedx8JKbbU=;
        b=HpDDp3N66ntNtXrzwWV9g50paXp4DAzP8DslXrcxlmpijGQ2XXu5/fA1iHeIT4vdRL
         vgOFlyoTmM1FUey1W4LjPM/isMj2z+htWqmHqrMIFyxHX9LpPhv2JJbKVBOOAtr+jCQs
         g3m5I73NV4Xs374ZZJ2wI+HvKnd2LoIsFwPR1LxvMFzG9XhHnNq0qJ4n3LI1OB/ZLWbK
         5gnYz3DUmefLoKJAfxVDn2ms/oG/BHMeF63XjC8wFzagWrIli5nAEE0YU5+p2/+9DyDk
         9DGQTu6vKep8Sbq5ZxDL0Bt3PsSOdPdoFxdeFGh6q/UvM3xFMfYpZz3BB5OVgCmkXis+
         IVOw==
X-Gm-Message-State: APuU4Z+Qnai/VV37OOsyn30PumGxioB/40n7i5qdHvUMdLzDLusovdbl
	benzXaQsNm2SfG0YRuw4CceJQL9/zI403Tg8TctD1Q4U1in2CyDiTPmGQYs5BAH9VDT2CVSosQj
	WPKEfS1WYjlRGJfRi8LY79gCZxjKZdo0=
X-Gm-Gg: AZFdTZcajZO/pGBNSqXAYDZYtde3H+7H2whRjlW9NxSosWoDWbAOr6ZN3JkTKkkWoBI
	ktpewrLre4ZSyN4v12Sm3W5zr7fN6+bWqglyIwNzAzZrEST4Tr6Q3AD4+6VolhdS2gTy1rwgEYf
	+7LAg7/yPCWzpD8H7ZDysWVUR/xVxN6vZv49kYAr40L+a+qATjMHyHrfdkhiwRCwaS6XB5ODUUn
	KNtzHyBZv4LbBA7qynAVqXVAdFYr7yyGurcT+zB1tagoHqa8cwzLAbsBdRoA08YTSLDsRxEYMsE
	mW5in/Za15ipuSoxqWbRO33V2INGIS04s8LW79/9MXpQo4lWGjI9nFn8Ypppf3oo1Aksd2P/VKK
	XX6ZlZt63UA1mN6RUM/KSsaVHoqh1UsqMwJYcNwpIcW9DBvmqlu4tKfE6PjRRjdVSy/6PJuE=
X-Received: by 2002:a05:6214:29c6:b0:921:37b3:1261 with SMTP id
 6a1803df08f44-921e267e94emr20328276d6.11.1796379894639; Fri, 04 Dec 2026
 02:24:54 -0800 (PST)
MIME-Version: 1.0
References: <20261203212050.799982-1-alex@linutronix.de> <20261203212050.799982-3-alex@linutronix.de>
 <399d8bde717012d06b02a68d62bec2a88bfe34d5.camel@ericsson.com>
In-Reply-To: <399d8bde717012d06b02a68d62bec2a88bfe34d5.camel@ericsson.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 4 Dec 2026 11:24:43 +0100
X-Gm-Features: Aa3M54qseSU8OgoquLA9atYnGKVg8Dw89Pv_4Ecute-3dDxIHfv_QOI3sbEo4AQ
Message-ID: <CANNYZj-TEe01r8q8d5d4tk++BAzaj5C+M8CuAZtmUXnLUbcsCg@mail.gmail.com>
Subject: Re: [auh][PATCH v2 3/3] tests: add unit tests for modules/state.py
 and modules/statistics.py
To: Daniel Turull <daniel.turull@ericsson.com>
Cc: "yocto-patches@lists.yoctoproject.org" <yocto-patches@lists.yoctoproject.org>, 
	"alex@linutronix.de" <alex@linutronix.de>
Content-Type: multipart/alternative; boundary="000000000000806fd60661cc4951"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 10:24:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5672

--000000000000806fd60661cc4951
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 10:31, Daniel Turull <daniel.turull@ericsson.com>
wrote:

> I have tested the whole series and it works well. Should we update the
> README to
> include the test section how to run the tests?
>
> Also I don't know if it is an issue to have the commit messages with a
> wrapping
> of 100 characters.
>

Thanks! I pushed these to master, so there can be a production-grade run to
re-populate the state (there will be a patchbomb in oe-core list if
everything goes well):
https://autobuilder.yoctoproject.org/valkyrie/#/builders/38/builds/246

Can you update the README and do other tweaks if you have any in mind?

Alex

--000000000000806fd60661cc4951
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Fri, 4 Dec 2026 at 10:31, Daniel Turul=
l &lt;<a href=3D"mailto:daniel.turull@ericsson.com">daniel.turull@ericsson.=
com</a>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">
I have tested the whole series and it works well. Should we update the READ=
ME to<br>
include the test section how to run the tests?<br>
<br>
Also I don&#39;t know if it is an issue to have the commit messages with a =
wrapping<br>
of 100 characters.<br></blockquote><br></div><div class=3D"gmail_quote gmai=
l_quote_container">Thanks! I pushed these to master, so there can be a prod=
uction-grade run to re-populate the state (there will be a patchbomb in oe-=
core list if everything goes well):</div><div class=3D"gmail_quote gmail_qu=
ote_container"><a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/b=
uilders/38/builds/246">https://autobuilder.yoctoproject.org/valkyrie/#/buil=
ders/38/builds/246</a></div><div class=3D"gmail_quote gmail_quote_container=
"><br></div><div class=3D"gmail_quote gmail_quote_container">Can you update=
 the README and do other tweaks if you have any in mind?</div><div class=3D=
"gmail_quote gmail_quote_container"><br></div><div class=3D"gmail_quote gma=
il_quote_container">Alex</div></div>

--000000000000806fd60661cc4951--
