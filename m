Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10292.1796396760368584397
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 07:06:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sPUZcjya;
 spf=pass (domain: gmail.com, ip: 209.85.217.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so667934137.0
        for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 07:06:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396759; cv=none;
        d=google.com; s=arc-20260327;
        b=NHBHRT4sZzcFwdk76TjhbD4o7XIiSQgbwcSXgZVwHuTBXR1+TquqSm/Vr/BrWj4iYj
         YKNtycc/WEzqqnut0/ZbA7b4qECeBdN9KV67Ze0oePpDOoPujc0ThVvWWL7fkGtvOIbP
         ZUap2AFYoQFYHp1cnQAPUHp99FBay2yCc8FgOU7Nqt+MiC3QZbQR7r5AsssZAWtzvM0C
         /FHTHMHLFrVmzcdSGcQ78ukJsAxv9TFeCDy5FpCeL/H1wE+s9Hx6q5CGCT0K9G481xR3
         rtRsOQ4q+9WWmn7QZUr0vj349lK3ke77cxRRHgot+MORXVfLbkqb6N8aCNhUPb8GZdda
         M4vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fMBbXDNqL8/DNcODqu1lyg4vGgPQzBlcwzGV1HszSRI=;
        fh=28JQhdK5h5mLF5DLv2fLR8YFHEF0yTvH5opUNnJ6Zzo=;
        b=HpwAvpu8zvX3UQPAMoPqd0l5NMHFpEKEKuLJ5elYoAACXde65SEgIKmNqg074MrYjX
         0ccMZkIkf2HFfT14IfKBBRRHWYvHeHnMAojo58A4VbSiNem77Bb8/WRR6mhet+sGD9Xf
         VfnIZyPUVGxf2de0bvPD0WNCzyYhc4ja54Qt4Hye421OY+swP8ZJiBrPTtjs+TUBChbT
         G2JEKyydVijuQvhzaL5nlr13JUZ5g22Ff0d7XPyVdJoB+nGBGsL3cCScUU2hdv3vdUuK
         cPqcuKAM2+JGALBKwsigBAupbzc05FdCess0GF5r7bPwhedi+67kQbwl+Ig5iTLpSO4w
         OSYA==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396759; x=1797001559; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMBbXDNqL8/DNcODqu1lyg4vGgPQzBlcwzGV1HszSRI=;
        b=sPUZcjya53Ih3tuB+DhT42lEOcR8zfXjTh2TdqH/UE6eGGupUIFz1kCZWiIRIguvbd
         PO/k0vfuBaxOWw/Gtj44KzKMxRJNkJKjxgPzd0TV5UCEDmR2KF8MDM9TRada63z+izg8
         MxyDqQNrqaRyA9QvZfz9PKm7zxR6bSHzaqUy01B/jn1yvsCCcXslfBLEyVpo9CMVgPjJ
         RnxaNX6RasALho8XIY437tOaLH9+7a+kwi/GuQmdIj4dGiaZ+FOc42fWpiLYQaLEWUKK
         6emiUYDA7hdmn59vaSDy15EJS2qhUleoRHI16bgHnFh6ETq3ygBGM7hAZORKXNn7h+EZ
         I/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396759; x=1797001559;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fMBbXDNqL8/DNcODqu1lyg4vGgPQzBlcwzGV1HszSRI=;
        b=AT709KHErUgmNJ0QAa3AG9msP48R3iTSoYlA5J57QDfirA3HxT4rB+MS8SfMHg9j/7
         EsqNWwDobIFOFDiTJIXH+MKTSK4dW7MNpbTKQWNagFuaoLJ9meQ5dUEJkY0xpkY4QtDR
         HLovdLvLtKhjfiCsV8Hn2rBk9AsmwOV27+xHWUuKLO+Jwlhi2y4VSVAgJkFjtBxImpnQ
         IAAWnhj4ur1mMaA3d0iya84ilEJJckxRc+q+lNaRMM/ACc8a8+iG58PNwcku011rLr1o
         CGEsLZ6iH8WlXJnxajpR70oj6LL3uWmnmWtZJaLwyt8NX3FAJGiXJqpc9e+yUFdeWwr/
         wACQ==
X-Gm-Message-State: APuU4Z8XS7TjWBNJRHU1sG947BHOv4zkAl9VrBRfcuF2eGUgucH04WNs
	/PyHlYMOFijteUBvNSZvxvh28mx/dGJGkzCjyUC5eL1FAFhZrS28vK4gT+Vg9AsMs+Qmsp9dyLG
	UsN30PKuN0I0C0R2dDdkT98q1pzUSzL8=
X-Gm-Gg: AZFdTZePr9825XhwEgbULuchul1p7F4Om5V7z2tferompZjzeUfud/DLDwmDC7BzYBO
	ghn8M9E96xns3g2SwghPkjk2GbBsfm5XuA5Pnt2Cww2vjyNs+QrBD0kVzjCwVTHVcVOk7537QqN
	fT39ec9JkzasVrgx0WCxFUPaEBntfiDWwVYZJqHwUlsq0Wk8lN0xPseEBZ2wK667Qf822SUcVBX
	WWKwyy81Xjc9m7tL7AHiOJruJd7wmcJwvKOeL9otJJNn9ZBrcDm1x8s3NRYKLoUDIvy6THWru4V
	V3stagKPTf0svI69TunaMMJbOu2enk6awWYZ5ByiUztVNnVoTSqdWr92DSuKo1qKQIURgH0AUBa
	Wmvx/Z30GJMjWRa5YMpzYM+yx5/F/U3uHb2603KGz3w059wCJioxpaXjNK0sFQF2gujF+a3Y=
X-Received: by 2002:a05:6102:509f:b0:7d2:cbb5:71fe with SMTP id
 ada2fe7eead31-7daec868eb9mr1847288137.29.1796396759334; Fri, 04 Dec 2026
 07:05:59 -0800 (PST)
MIME-Version: 1.0
References: <20261204132936.2912116-1-daniel.turull@ericsson.com>
In-Reply-To: <20261204132936.2912116-1-daniel.turull@ericsson.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 4 Dec 2026 16:05:48 +0100
X-Gm-Features: Aa3M54pEHj1aS5h4Nj07g6Nc0EcBaQ6uCeT-GG7TDODF3F65wjqMMZwFn9k_McM
Message-ID: <CANNYZj-1TrWqRHwxfTAY8eR6=xQC-UQ7MxLVzMMbWNQ3z1w1mQ@mail.gmail.com>
Subject: Re: [AUH][PATCH] README: add testing section
To: daniel.turull@ericsson.com
Cc: yocto-patches@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="000000000000b74c300661d0365c"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 15:06:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5676

--000000000000b74c300661d0365c
Content-Type: text/plain; charset="UTF-8"

Applied and pushed.

Alex

On Fri, 4 Dec 2026 at 14:29, <daniel.turull@ericsson.com> wrote:

> From: Daniel Turull <daniel.turull@ericsson.com>
>
> Add section with the command to show how to run test
>
> Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
> ---
>  README | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/README b/README
> index f94c733..c2a2554 100644
> --- a/README
> +++ b/README
> @@ -100,6 +100,14 @@ job; the "weeklyjob.sh" file distributed with this
> project is the basis
>  of a script you can call from a cron job and also provides an example
>  crontab line.
>
> +Testing
> +-------
> +
> +Unit tests live in the tests/ directory. To run them from the top of the
> +tree:
> +
> +  $ python3 -m unittest discover -s tests -v
> +
>  Maintenance
>  -----------
>
>

--000000000000b74c300661d0365c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Applied and pushed.</div><div><br></div><div>Alex</di=
v></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"lt=
r" class=3D"gmail_attr">On Fri, 4 Dec 2026 at 14:29, &lt;<a href=3D"mailto:=
daniel.turull@ericsson.com">daniel.turull@ericsson.com</a>&gt; wrote:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left:1px solid rgb(204,204,204);padding-left:1ex">From: Daniel Turull &=
lt;<a href=3D"mailto:daniel.turull@ericsson.com" target=3D"_blank">daniel.t=
urull@ericsson.com</a>&gt;<br>
<br>
Add section with the command to show how to run test<br>
<br>
Signed-off-by: Daniel Turull &lt;<a href=3D"mailto:daniel.turull@ericsson.c=
om" target=3D"_blank">daniel.turull@ericsson.com</a>&gt;<br>
---<br>
=C2=A0README | 8 ++++++++<br>
=C2=A01 file changed, 8 insertions(+)<br>
<br>
diff --git a/README b/README<br>
index f94c733..c2a2554 100644<br>
--- a/README<br>
+++ b/README<br>
@@ -100,6 +100,14 @@ job; the &quot;weeklyjob.sh&quot; file distributed wit=
h this project is the basis<br>
=C2=A0of a script you can call from a cron job and also provides an example=
<br>
=C2=A0crontab line.<br>
<br>
+Testing<br>
+-------<br>
+<br>
+Unit tests live in the tests/ directory. To run them from the top of the<b=
r>
+tree:<br>
+<br>
+=C2=A0 $ python3 -m unittest discover -s tests -v<br>
+<br>
=C2=A0Maintenance<br>
=C2=A0-----------<br>
<br>
</blockquote></div>

--000000000000b74c300661d0365c--
