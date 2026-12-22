Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71767.1797934495752643154
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:14:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CSBswmjB;
 spf=pass (domain: gmail.com, ip: 74.125.224.48, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681ff2aeaeaso642950d50.1
        for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 02:14:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797934495; cv=none;
        d=google.com; s=arc-20260327;
        b=kyR/Ava+S+oUUKaUkfbWq2b30f6q0Kn4rIf248imtm2nQ+n3jNDg7kk5JcGVgBn0e3
         MYVU2LE1mrVvEc3iee+tHaRLKp1kOOH6q56866XQQxH1eo6CnjZiXGb/gRXWUBnqLIjB
         fE2sE5v6C+KIvrhgiv8k9stn8C2FFrUpPHkNefXfTaFLMP6Jmj4E6O0dlXdlopK4zkeq
         WxnkPdDo8XvwlGKJz1H1qq30padx/HNdqk1e2KB5CpycZEJDZ4CstgiszgPasnsWQfaH
         oUIaFm4f/HlHGuWvC9R978q3Akyo0RQWJI6a6/LBxrS2LI0NTMmTaLdZbuoP87wYAbk2
         pHkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xXsvUbTkgm09FZrBiXAL1ckaI+8iNn76ePy5uwV/UCg=;
        fh=1R1k1WKyu9i3d10E4hGUVG4QHyp0Sa+qvs3pv7mwl6M=;
        b=j463t9drPNNWMvPPo0fSi4xognGaEAGAvvVdtjeVJdBiM95gx3RoYuuiXw/L3BgV2N
         xJz+SMu+qMQoPtfeTLIL+hWT1d0z+buV130QY04g5xoauC5f0oqsToov/o03DP+e9qMi
         PH4I3IDPguAfEbKiw1J2HnHPjDMcbxCRCVd4f7d8FI2+c/NYHzsCAVn7BnZ8VZIXvp+l
         iwWCwYQjnE+jv80G55+n/YOROlk8N4CHbuVd98lD2OOv4zkwHmpl51kaTFwexcfAUgzL
         BSGGa12KZQciPTYUOtEYM/KlgeckLXnlbdG0xx8cdsqpaKn4xOGHY/o27f2Sl0EfT0NS
         VCnQ==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934495; x=1798539295; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXsvUbTkgm09FZrBiXAL1ckaI+8iNn76ePy5uwV/UCg=;
        b=CSBswmjBOM+djrkYIRDbM/AB84ZcNz6oOMkCv0WHxCuNdq/kUOIMebSibCZ9k8okhG
         6sIuQfSG9JGZ4xqumo4mMdAEoy//VAn9NSXz+UKXarICOVJXwhwLeZ/crvP9pJjNRskj
         uDGRA+u8I5U82Ia5fhSZHk8nk5Fa1gCREbok2Usbzf2rEwj0xqsXpG7tvRG7movcv/iC
         43BfBtXAGkwHJQID0DjoDHMdxXkFYkj+3AMdCDGfSXg8YvjtjJjagAkYmOhjXgyZ2c4Y
         m8PjZNGfChu4GlyXEv/4lp6vPNXZhX6KDrqZqIDUX1ASDTcKFEzaFCqaRqumIZ/SCgdI
         vlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934495; x=1798539295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xXsvUbTkgm09FZrBiXAL1ckaI+8iNn76ePy5uwV/UCg=;
        b=KXMfCAHHstWqdCNgbWhbjYt1kIHK7PBCiFh0uji32cp0bOWixpyXoC6ukwfDEa3+ve
         Ukp/9UNGsHJZuj00BJ4dvlDjtPNJybuOupKHmySryt1tXos4PxI4DqkzwuT9tDFEtwZV
         t/NWVVe9rS9Zgn4boLH5LAjhwsWiSYjf1kS+Ylth5unfbJrULtI96Hys9SLD5NxS4tiy
         6HpWby06XL1CP7drWXwpLVz8+FaS/LWyXaNDNTrH/iPUbMwzdh+ueIG3pwapWSYV9BVJ
         kZGXpiP+E8mNIN6xb8XtdOif5YtY+P5Bh/FL3Pm4Nz1tj1u57LlMmX1xjmnJYtI0PUJA
         Qgyg==
X-Gm-Message-State: AB4q+uHugdO44BMZNyoqs+i927BEEtLuGuvaqYLFvotBhRcNo1IQ0WwF
	bawiZNEnxcxYTefeVplEzNfhzb/n+pVs+093Vp5CLUjYeGpJecDpLLssh5jfMDRipFbtJPTupYS
	fG/i329j3kmhlRpvIG0N80LZCHkWVJOs=
X-Gm-Gg: AZFdTZfCLT59yPisaRmowhflgSHjEkQitB7z6BDDdL3zTfI2Wiqty6AeFP7lsD/9tmX
	xvSCnuTLwVNr7x/MGGdDIsBaEj2JEBF9qtxDiJpbN8hy/1+9HfitasTKHd8XbiEGjux/z152kCT
	PjSCvupe62wEShpkphjQTnSHAHqByDT8Gppk/xWKLSp5GKvUaP9rbbQHHaticH56smAmA7oyUYl
	y1zdZByE4KOcqFz3/C6M1dxIoaMddVOMKn1UWjkm/wTC43wKIRUVq+46MmASQKbqMtMhohTxyUt
	uuYmbaraQFnkL0hSFhi0I1Ql9lBQSw3ndzY0VVeOCbhpJwfEhZ1MhvHcrFvP4qOBTmrhF/IHFH6
	J8SiqCEkdprYhvfuiEwData5FY/iew/v8tFR8SweN8QtfDDOirkSoJLLMExBFb/tiKkmgdOPDRM
	teOVniaRW58wv3oJgyaTpsK5iV4zIf6lyO9rTusHNFOD1sQLwlaB++iePEuJodLrbpPmADPKDqG
	vZ/6UPMariYtjRsdDyK3+/4qPuPH+kPDpSruXc+FFbv5syvSCwHbGyOSvmw94DlDm9sPh6h9aUM
	9jluPsgkQSYX97a5TIh+q+Cz8xV8RTKTHLzEe0zyohNQFdtAIUqHB7rbrxOKHSYAEaxUm53IIek
	hqpJzvOCuyoE=
X-Received: by 2002:a05:690e:80f:10b0:67d:bedd:4943 with SMTP id
 956f58d0204a3-6820e9a128cmr316781d50.13.1797934494836; Tue, 22 Dec 2026
 02:14:54 -0800 (PST)
MIME-Version: 1.0
References: <20261222-mathieu-remove-meta-clang-v1-1-3922c58df0ce@bootlin.com>
In-Reply-To: <20261222-mathieu-remove-meta-clang-v1-1-3922c58df0ce@bootlin.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Tue, 22 Dec 2026 18:14:43 +0800
X-Gm-Features: Aa3M54rnQoWOrzXMvnsAyoAv9SQYgBOhkFdwouqGcACgcBTrivSQgF3wV0ix_0g
Message-ID: <CAMKF1sqXiZCR+f1ucV2MHOKwVR=agmGMa9GbdgAC2coAc33wkg@mail.gmail.com>
Subject: Re: [PATCH yocto-autobuilder-helper] config: Remove meta-clang
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: yocto-patches@lists.yoctoproject.org, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: multipart/alternative; boundary="000000000000e4eb750663363ee8"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:15:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5791

--000000000000e4eb750663363ee8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Lgtm

On Tue, Dec 22, 2026, 6:12=E2=80=AFPM Mathieu Dubois-Briand <
mathieu.dubois-briand@bootlin.com> wrote:

> Meta-clang is no longer needed with the master branch of
> openembedded-core: remove the meta-clang builder configuration and
> remove meta-clang from the check-layer-nightly builder.
>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> ---
>  config.json | 17 ++++-------------
>  1 file changed, 4 insertions(+), 13 deletions(-)
>
> diff --git a/config.json b/config.json
> index e30ae754e6c4..ae836adf4e63 100644
> --- a/config.json
> +++ b/config.json
> @@ -1284,7 +1284,7 @@
>              }
>          },
>          "check-layer-nightly" : {
> -            "NEEDREPOS" : ["bitbake", "meta-agl", "meta-arm", "meta-aws"=
,
> "meta-intel", "meta-ti", "meta-openembedded", "meta-virtualization",
> "meta-clang", "meta-exein", "meta-qcom", "meta-riscv", "meta-mingw"],
> +            "NEEDREPOS" : ["bitbake", "meta-agl", "meta-arm", "meta-aws"=
,
> "meta-intel", "meta-ti", "meta-openembedded", "meta-virtualization",
> "meta-exein", "meta-qcom", "meta-riscv", "meta-mingw"],
>              "step1" : {
>                  "shortname" : "Test meta-agl YP Compatibility",
>                  "EXTRACMDS" : ["yocto-check-layer-wrapper
> ../meta-agl/meta-agl-core ../meta-agl/meta-netboot --dependency
> ../meta-openembedded/meta-oe ../meta-openembedded/meta-networking
> ../meta-openembedded/meta-python --no-auto-dependency"]
> @@ -1315,25 +1315,21 @@
>                  "EXTRACMDS" : ["yocto-check-layer-wrapper
> ../meta-virtualization --dependency ../meta-openembedded/meta-oe
> ../meta-openembedded/meta-networking ../meta-openembedded/meta-python
> ../meta-openembedded/meta-filesystems --no-auto-dependency"]
>              },
>              "step8" : {
> -                "shortname" : "Test meta-clang YP Compatibility",
> -                "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-clang
> --no-auto-dependency"]
> -            },
> -            "step9" : {
>                  "shortname" : "Test meta-exein YP Compatibility",
>                  "extravars" : [
>                      "HOSTTOOLS:remove =3D 'clang llvm-strip'"
>                  ],
>                  "EXTRACMDS" : ["export
> PATH=3D$PATH:${SCRIPTSDIR}/exein-path-intercepts; yocto-check-layer-wrapp=
er
> ../meta-exein --dependency ../meta-openembedded/meta-oe
> --no-auto-dependency"]
>              },
> -            "step10" : {
> +            "step9" : {
>                  "shortname" : "Test meta-qcom YP Compatibility",
>                  "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-qcom
> --no-auto-dependency"]
>              },
> -            "step11" : {
> +            "step10" : {
>                  "shortname" : "Test meta-riscv YP Compatibility",
>                  "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-riscv
> --no-auto-dependency"]
>              },
> -            "step12" : {
> +            "step11" : {
>                  "shortname" : "Test meta-mingw YP Compatibility",
>                  "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-mingw
> --no-auto-dependency"]
>              }
> @@ -2080,11 +2076,6 @@
>              "revision" : "HEAD",
>              "no-layer-add" : true
>          },
> -        "meta-clang": {
> -            "url" : "https://github.com/kraj/meta-clang.git",
> -            "branch" : "master",
> -            "revision" : "HEAD"
> -        },
>          "meta-ti" : {
>              "url" : "ssh://git@push.yoctoproject.org/meta-ti",
>              "branch" : "master",
>
> ---
> base-commit: e8616bfe9b139700e2901ff678b81d6b45bd9988
> change-id: 20261222-mathieu-remove-meta-clang-56d7af31557f
>
> Best regards,
> --
> Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
>
>

--000000000000e4eb750663363ee8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Lgtm</div><br><div class=3D"gmail_quote gmail_quote_conta=
iner"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 22, 2026, 6:12=E2=
=80=AFPM Mathieu Dubois-Briand &lt;<a href=3D"mailto:mathieu.dubois-briand@=
bootlin.com">mathieu.dubois-briand@bootlin.com</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">Meta-clang is no longer neede=
d with the master branch of<br>
openembedded-core: remove the meta-clang builder configuration and<br>
remove meta-clang from the check-layer-nightly builder.<br>
<br>
Signed-off-by: Mathieu Dubois-Briand &lt;<a href=3D"mailto:mathieu.dubois-b=
riand@bootlin.com" target=3D"_blank" rel=3D"noreferrer">mathieu.dubois-bria=
nd@bootlin.com</a>&gt;<br>
---<br>
=C2=A0config.json | 17 ++++-------------<br>
=C2=A01 file changed, 4 insertions(+), 13 deletions(-)<br>
<br>
diff --git a/config.json b/config.json<br>
index e30ae754e6c4..ae836adf4e63 100644<br>
--- a/config.json<br>
+++ b/config.json<br>
@@ -1284,7 +1284,7 @@<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;check-layer-nightly&quot; : {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;NEEDREPOS&quot; : [&quot;b=
itbake&quot;, &quot;meta-agl&quot;, &quot;meta-arm&quot;, &quot;meta-aws&qu=
ot;, &quot;meta-intel&quot;, &quot;meta-ti&quot;, &quot;meta-openembedded&q=
uot;, &quot;meta-virtualization&quot;, &quot;meta-clang&quot;, &quot;meta-e=
xein&quot;, &quot;meta-qcom&quot;, &quot;meta-riscv&quot;, &quot;meta-mingw=
&quot;],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;NEEDREPOS&quot; : [&quot;b=
itbake&quot;, &quot;meta-agl&quot;, &quot;meta-arm&quot;, &quot;meta-aws&qu=
ot;, &quot;meta-intel&quot;, &quot;meta-ti&quot;, &quot;meta-openembedded&q=
uot;, &quot;meta-virtualization&quot;, &quot;meta-exein&quot;, &quot;meta-q=
com&quot;, &quot;meta-riscv&quot;, &quot;meta-mingw&quot;],<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;step1&quot; : {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;shortna=
me&quot; : &quot;Test meta-agl YP Compatibility&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EXTRACM=
DS&quot; : [&quot;yocto-check-layer-wrapper ../meta-agl/meta-agl-core ../me=
ta-agl/meta-netboot --dependency ../meta-openembedded/meta-oe ../meta-opene=
mbedded/meta-networking ../meta-openembedded/meta-python --no-auto-dependen=
cy&quot;]<br>
@@ -1315,25 +1315,21 @@<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EXTRACM=
DS&quot; : [&quot;yocto-check-layer-wrapper ../meta-virtualization --depend=
ency ../meta-openembedded/meta-oe ../meta-openembedded/meta-networking ../m=
eta-openembedded/meta-python ../meta-openembedded/meta-filesystems --no-aut=
o-dependency&quot;]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;step8&quot; : {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;shortname&qu=
ot; : &quot;Test meta-clang YP Compatibility&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;EXTRACMDS&qu=
ot; : [&quot;yocto-check-layer-wrapper ../meta-clang --no-auto-dependency&q=
uot;]<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 },<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step9&quot; : {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;shortna=
me&quot; : &quot;Test meta-exein YP Compatibility&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;extrava=
rs&quot; : [<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;HOSTTOOLS:remove =3D &#39;clang llvm-strip&#39;&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0],<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EXTRACM=
DS&quot; : [&quot;export PATH=3D$PATH:${SCRIPTSDIR}/exein-path-intercepts; =
yocto-check-layer-wrapper ../meta-exein --dependency ../meta-openembedded/m=
eta-oe --no-auto-dependency&quot;]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step10&quot; : {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step9&quot; : {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;shortna=
me&quot; : &quot;Test meta-qcom YP Compatibility&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EXTRACM=
DS&quot; : [&quot;yocto-check-layer-wrapper ../meta-qcom --no-auto-dependen=
cy&quot;]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step11&quot; : {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step10&quot; : {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;shortna=
me&quot; : &quot;Test meta-riscv YP Compatibility&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EXTRACM=
DS&quot; : [&quot;yocto-check-layer-wrapper ../meta-riscv --no-auto-depende=
ncy&quot;]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step12&quot; : {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;step11&quot; : {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;shortna=
me&quot; : &quot;Test meta-mingw YP Compatibility&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EXTRACM=
DS&quot; : [&quot;yocto-check-layer-wrapper ../meta-mingw --no-auto-depende=
ncy&quot;]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
@@ -2080,11 +2076,6 @@<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;revision&quot; : &quo=
t;HEAD&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;no-layer-add&quot; : =
true<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0},<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;meta-clang&quot;: {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;url&quot; : &quot;<a href=
=3D"https://github.com/kraj/meta-clang.git" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">https://github.com/kraj/meta-clang.git</a>&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;branch&quot; : &quot;maste=
r&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;revision&quot; : &quot;HEA=
D&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;meta-ti&quot; : {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;url&quot; : &quot;ssh=
://<a href=3D"http://git@push.yoctoproject.org/meta-ti" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">git@push.yoctoproject.org/meta-ti</a>&quot;,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;branch&quot; : &quot;=
master&quot;,<br>
<br>
---<br>
base-commit: e8616bfe9b139700e2901ff678b81d6b45bd9988<br>
change-id: 20261222-mathieu-remove-meta-clang-56d7af31557f<br>
<br>
Best regards,<br>
-- <br>
Mathieu Dubois-Briand &lt;<a href=3D"mailto:mathieu.dubois-briand@bootlin.c=
om" target=3D"_blank" rel=3D"noreferrer">mathieu.dubois-briand@bootlin.com<=
/a>&gt;<br>
<br>
</blockquote></div>

--000000000000e4eb750663363ee8--
