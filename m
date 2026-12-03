Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1106.1796325432156760222
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 11:17:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FJFwHtU0;
 spf=pass (domain: gmail.com, ip: 209.85.219.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91e7af9a67fso1380706d6.2
        for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 11:17:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325431; cv=none;
        d=google.com; s=arc-20260327;
        b=UKT49Y0t6uAQE+9ShNNfLvOGVlRime9+e8xg3ujwFSZuHVA5PmSXWPPqPIIFu8QT79
         94uCd6BJJrWxfdl/EQSkJo1VgHxPCYlZ8O95Rz+HEdTO1CFbTpscBn4f0qoCBa066zPA
         hK5SpFq7vXjs9IqHCwbVZKqQU68U8eiyCu4Fh3Yo4l0hTzf4jke10MDRix17d6aLHhrE
         MOgq6cvB64MXXnwFKXPdTk9lkVvFB5JDguL5DPZ57wQ5w6mw3PwoUq9Q8v80v2Dscppp
         YpUFMuri4GPCT8Frtkcz407TZtj77UtM9u/w7yTXvULpES0xWX6mFI4VXfzjhwA6oNC/
         nqEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zOAWNq1CjhznRvKdIBBVhAgMaDVspg7KK3JcNhkpAe4=;
        fh=fpyk56+PAFlWdMm0DMnXnH3Uq5gePFXNnrsyaVM/RZ0=;
        b=O7u7aL8F9RzOgazlcwH5z5cfg4piMY79wjK4pha4roQLWGCUaL/A/looxTousU9x4h
         pt1HKtQO70LaFkVND2b36UmF0BI2Ty6PdUizK6C9uw9wz5jiNGU6WmUf5HnnwkVSv4xc
         KEZKHpDqINvt9e1uFIA2VL0koAmOxe6RgXjyD+aAsZLNE6Yq0Rx4Rgb9L+xtEsZYSLTp
         F1nbrdRm0iNqMlRw9n/pE6TSvLUYzpnOHMn8tbHW5S1Ha9QXbw7+6Buz9oY8PTuBdTE2
         pfRj7fSJ333I4sF3XZffMmob/IWk1YT6JvofQrD+APmxCASaStvfH7UG5qfcrs8jS9Ln
         ii2g==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325431; x=1796930231; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOAWNq1CjhznRvKdIBBVhAgMaDVspg7KK3JcNhkpAe4=;
        b=FJFwHtU0A0A03Kl+YnAt2Faq9m8mSHYpVwuwEIs/bInFcqV7v/t2jm5zTdVDGHC98K
         kQGU0ZYJAjbhYllSH282ag+9XWxB/sbHdXqHkwMplkEeeyRC6XUZvXSxb2QFLq+x71i+
         ypzMvoStRlkfTSBkrEzK0PHkxu/XpzvYwAwAqvAda+x66X15clri8nmFzNQp/YRpgZxl
         X8eTLE93GbdCnUAU5gmJIzP3gvA64+482JG2D3vDAK83+Fgt+FFAZMnzjxeFPtivp+cg
         dYdPKG2tlcllUiFwK0Ohqoy6nz4hUW36ibyES8oDPwTVNfBb2qsY48Lf58kzRo09/TVv
         kdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325431; x=1796930231;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zOAWNq1CjhznRvKdIBBVhAgMaDVspg7KK3JcNhkpAe4=;
        b=ZgCRheEnX/UF7rOyuKAuvFY29XD0H+UaqL8d580AV6JRPi5im6DB08/wM78u888da8
         suLJfAu2hTd2Nk1ALWlnn5/aya1mM5uIJDBoe1+sVNCh4uvP5vOQhba/pyDN2adZYAfE
         YHX6o+Qx60X1pjKzUJhS6q/vDFRoZRpGMU1HRYcDQTifgHFekYSvZC6JhGPoBLG2EBLO
         EnvzifsaTsRASuQxRs2v0/D49gL5ewoCo4qIezbd5NDMxjqIiXgodgx7d4c3q4+7wGBy
         6xN40rfLku6iYSl5IqmuTDtt/aObcy1x79+qyNunvh8VSq5MXi63G9BKi73IjovDxAZv
         fWtw==
X-Gm-Message-State: APuU4Z/wvtzhG1FPJw2uNi6Rs9QPsJatNwtDDIKFTniGJK1ZQYRL/ANy
	FnO0LyFJEu8Vkw6OLgyJJOwzHkWNDZKDTEWS8PsQR1tZZ6Mn/N0ffF16YHIOdar1WyVARbpcpv3
	80nqHCKV1qN+L+pleIQbQccvZnNq711baSA==
X-Gm-Gg: AZFdTZc7VELki4BcnWoLCBiF+oueeOeVKx+FVLspzgQ6AZE2iFN71dq2M7j9LWKzdv2
	8cyrTEu4aJTv1+GPKFUiyjaR68dsVloM4gYoBIZBsyc7zcjOA9KJM2C485+OJw2sPolxI3MdEd4
	UQTPFD39K7YEIMKzL6Yj+IHPb0DZl+dtYcUgvtvVC15qqxILO38Kp74CyGeFKZzEUYX/AObzHFz
	6i8zq4OrsmActFaFXCQg/pFzZx+M4u+RHLogiKvC/laPDLbZRxOGSrRatTUvyHG4jc8Kbx3hVzC
	+AN/Oiw/rAk5TKH0xDCCJBzxe2Z+2z8G/SGVOkcReLsbB6KszY7HArg24nmCj1s/7iSeoC6oTjL
	9joql8mTizRDCLgeYVj8uyBYMBqahAFYjL5AQ3brxwREw2Uh5c0h+WPXyyk1B1R9lyoXzr/8=
X-Received: by 2002:ad4:5762:0:b0:921:26ee:3f4a with SMTP id
 6a1803df08f44-9213476de21mr868559286d6.0.1796325430671; Thu, 03 Dec 2026
 11:17:10 -0800 (PST)
MIME-Version: 1.0
References: <18EDC9A2C89DC2A0.2432523@lists.yoctoproject.org>
In-Reply-To: <18EDC9A2C89DC2A0.2432523@lists.yoctoproject.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 3 Dec 2026 20:16:59 +0100
X-Gm-Features: Aa3M54q4EaQW1vG9MXdYjEK6AghF-fhqG9Uwg7VD-5ffZ48ZHlRuR0m6w3mwatQ
Message-ID: <CANNYZj_RZpX5exzM3KiyDN9BKph8fiRm5gRSxuz6rMvh-k-8Kg@mail.gmail.com>
Subject: Re: [yocto-patches] [auh][PATCH 1/2] modules/state: rework state to
 include both original and updated version
To: yocto-patches@lists.yoctoproject.org
Cc: daniel.turull@ericsson.com, Alexander Kanavin <alex@linutronix.de>
Content-Type: multipart/alternative; boundary="000000000000323f090661bf9bb2"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 19:17:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5663

--000000000000323f090661bf9bb2
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 16:58, Alexander Kanavin via yocto-patches
<alex.kanavin=gmail.com@lists.yoctoproject.org> wrote:

> The patch reworks the state format from being a dict of recipes containing
> a dict
> of (latest) versions to a flat dict of recipes that contains the original
> version,
> the new version, when either was first seen, and when an AUH did the
> update. The
> rest of the code is adapted to that; it's difficult to test all the corner
> cases, but
> I confirmed that at least the update and the skipping after work as they
> should.


I thought this is a good moment to ask claude to write tests at least for
this module (AUH has none, which makes it notoriously difficult to
develop), since it does not require execution of actual upgrades. It did,
and it found bugs. I'll review if those bugs are hallucinated, but in any
case v2 will come.

Alex

--000000000000323f090661bf9bb2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Thu, 3 Dec 2026 at 16:58, Alexander Ka=
navin via yocto-patches &lt;alex.kanavin=3D<a href=3D"mailto:gmail.com@list=
s.yoctoproject.org">gmail.com@lists.yoctoproject.org</a>&gt; wrote:</div><d=
iv class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">The patch reworks the state format from being a dict =
of recipes containing a dict<br>
of (latest) versions to a flat dict of recipes that contains the original v=
ersion,<br>
the new version, when either was first seen, and when an AUH did the update=
. The<br>
rest of the code is adapted to that; it&#39;s difficult to test all the cor=
ner cases, but<br>
I confirmed that at least the update and the skipping after work as they sh=
ould.</blockquote><div><br></div><div>I thought this is a good moment to as=
k claude to write tests at least for this module (AUH has none, which makes=
 it notoriously difficult to develop), since it does not require execution =
of actual upgrades. It did, and it found bugs. I&#39;ll review if those bug=
s are hallucinated, but in any case v2 will come.</div><div><br></div><div>=
Alex</div></div></div>

--000000000000323f090661bf9bb2--
