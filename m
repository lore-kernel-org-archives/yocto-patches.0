Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10395.1798032848471609756
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 05:34:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PEyMT/hl;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91f0274f88cso20842286d6.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 05:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032847; cv=none;
        d=google.com; s=arc-20260327;
        b=MQsLZQJgaulMJZDcH3tgMfhMiiyBQHTK3JXzGZPL4ovzvcr0H4dATsBS5QpuEEGAJN
         0zi/bRBdeuX7IS+7vvD6z8HAvVVoH5ollLQpOrsyPXmJ8IRKWIkM833OaV38ATbq+78W
         POL+6oWqTKDbWON2H37ybRL1pxKQ6FJvMav5DBhPPydET+x1N1RhBHDdRcRPLJ5sn0er
         AUqFbil+2mdnN5w/QoClzwO5+heSehR4mO2YHgTIH7uA+ethm2GfYhq0pWsyKRdCDccX
         jl8rhcI/lfj5R+ZUkkdI+MtTTUVN4BEiEQp8e95nI/ShrGGjpoZ6AcBltB2wVmZ51SmS
         iX/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XZQrkGPCCf4FAhO0EC4G39LyD40F4uUU/rW6f2xvl0k=;
        fh=U6S3SvbBV7p3WEa0MrPVr1P+sYcsK4vnTOe7HQ6taeI=;
        b=j5Vg06FuO4RGNFGkmS4BY/6HnHSHYUfrAuZqXWykKs8V8+3KOp8ws6G1d/o0VJugrT
         pM/IV/g9p6ZkzG1ltx0NjI9z1xDDIzTDehP0T57XByUVviEnStwFt5IfPjgqoTCmeUlV
         Iwgxk4R0suO5oUuCgpLT9jY2DrquRS6M7LqidAJfoBI5TnzureWv+U349gnpccHPgBhO
         tkaU/6JeyStT0i9cYIzNlx8iabaOC9DFu334KlM2VGV+k5yXcmNbJEwCf6r0M6KUQFvC
         VNaIfM7S1Smfygtz+IuGT4/jWXA9KZyVtUw7XOiC7WkeOqCCtJJzwKzgoNMLOccxH0I2
         uNjw==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032847; x=1798637647; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZQrkGPCCf4FAhO0EC4G39LyD40F4uUU/rW6f2xvl0k=;
        b=PEyMT/hlKUMZAcx71wGdWt60Q/e/d9GAntQMt+MdoHwUorx8wP7qMawR9uWjejwLQc
         GbpWIQ5cARHCDzeb6qJx/e6eiwIzRbj3cox/K8QYiWdM98W2bljwmOvIcQHXmvnHPAKv
         N7d8u00rMDrcFgNMMcyzG9WOxHEPQmhIkREnHnWSUtKeJfmxANO7/Uc4pNWCLvEjnm7k
         mOvgeeuZk/GZ3spryX6VMac2rTb1xRQqOhaiHCBnn6FziLyL8ykE1XXst+2YA0QeR14g
         LhQzFBcOa+pjA67WhuQqBFy8mbEA0ZS/z1q+1DueSr9qHLxKBEktAIlCYvUhl38HkJgn
         W7kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032847; x=1798637647;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XZQrkGPCCf4FAhO0EC4G39LyD40F4uUU/rW6f2xvl0k=;
        b=bwnp/7xQw0s3rkOS/v6YxotWcZeRk6fvWvZKqtSt62N4fLeSnGZzOVaGwgDV8viMea
         OuxKlHnZ5vLIKJtW+pjjnJzSG5K1oAvypGUEYj5+rJbs0Pxoir14G72mpibs8JBpi0zR
         hlPYiwKxIuuvzfJENk1dr9g/wB9kBXd0Z7Hp08+OnpT4NULh2e4Kn57B/v6GnJ04LWKP
         qA3nlEiGa6UOD2f3an56rFTG9eU6LvUxNaYnlSIPPqR7ZwmJrsy1dWueLbshh4OA043N
         a83YTM77LwuFDH8sqoNjZ1A0U26ucDDHMr/rDbmIOJlYoejK6I3vO3JNt5O7Fe3Pv0XQ
         KhHg==
X-Gm-Message-State: AB4q+uHAn4MR/f5Eo3Hm8UJLoCs38jACWO7n3g/AF2lLuzAnveJ01Jvu
	d/cfWoPHi4zwkUD3TT9G2lBlB8nxJgw+xKueIAZ/15gMjnXxKbWXwBhZuBn3PPN/vYK3+CAeYhT
	sfS/2ccX0gv2gZF4z1JKqyTEYNgls5M5IJquI
X-Gm-Gg: AZFdTZdnLgKl6lLyYJHxuJsyVWLo3KdOCEhrVgASuPqgZXjXiH8wulQXV2JVlGCtlAP
	D0GFRjEOhAv1xUrn2Ixfzrt+6ef32RpvPUICpnWXkD1spXo82HDgTwRQT33O0oTDKUUxqMdui26
	JMzVWw30nCxrKldTsrACYMCpew1WFZG79s3kbStxlP2moqa7ETXDXuREb3YdNFA03b4wzU5+qwJ
	x5jrowMFqfh0AqTKG/7ySwyQggHqDoqD0elVuDdvfFQ5bz59E2zf7Y20DD4QBG1B5j2nPQOCuou
	zVMsF5U+VqyblP2vAia1Do7EO85pDyQMa2jlEGH49FTJ7v7RguVZuUg/SbeVrW/E+pMoMJtzo5x
	azt/quAzArPmLFC/qGSEFU7b/uuucZEWRW5boK0D5AWrecR4OWS6rmqQ5C450C2+a4piSpgg75l
	0JP3fxFTQAKxt1ylIU
X-Received: by 2002:a05:6214:8357:10b0:926:4bcc:c7f7 with SMTP id
 6a1803df08f44-9264bccc94emr57333086d6.33.1798032847274; Wed, 23 Dec 2026
 05:34:07 -0800 (PST)
MIME-Version: 1.0
References: <20261223-mathieu-build-history-bool-v1-1-e254178ed883@bootlin.com>
In-Reply-To: <20261223-mathieu-build-history-bool-v1-1-e254178ed883@bootlin.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 14:33:56 +0100
X-Gm-Features: Aa3M54rsvkzI8bRyN_aUP5C8yRFkL3VpyhzIsb_WDxbZZhtuSvZD82xBFgd_mzw
Message-ID: <CANNYZj94_rU1ZkVwn0bS0PYTvXiJCaTC5dpZEf2nE9t9w3FD=Q@mail.gmail.com>
Subject: Re: [yocto-patches] [PATCH] upgrade-helper: recommend boolean value
 for BUILDHISTORY_COMMIT
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Content-Type: multipart/alternative; boundary="00000000000028073e06634d25aa"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 13:34:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5799

--00000000000028073e06634d25aa
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 13:35, Mathieu Dubois-Briand via yocto-patches
<mathieu.dubois-briand=bootlin.com@lists.yoctoproject.org> wrote:

> -                if not self.base_env['BUILDHISTORY_COMMIT'] == '1':
> +                if not self.base_env['BUILDHISTORY_COMMIT']:


I'm not sure this is correct, as base_env reduces every value to a string
at the moment, so a negative value would show as "False". I'll develop a
fix that is locally verified.

Alex

--00000000000028073e06634d25aa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, 23 Dec 2026 at 13:35, Mathieu Dub=
ois-Briand via yocto-patches &lt;mathieu.dubois-briand=3D<a href=3D"mailto:=
bootlin.com@lists.yoctoproject.org">bootlin.com@lists.yoctoproject.org</a>&=
gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 if not self.base_env[&#39;BUILDHISTORY_COMMIT&#39;] =
=3D=3D &#39;1&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if not self.base_e=
nv[&#39;BUILDHISTORY_COMMIT&#39;]:</blockquote><div><br></div><div>I&#39;m =
not sure this is correct, as base_env reduces every value to a string at th=
e moment, so a negative value would show as &quot;False&quot;. I&#39;ll dev=
elop a fix that is locally verified.</div><div><br></div><div>Alex</div></d=
iv></div>

--00000000000028073e06634d25aa--
