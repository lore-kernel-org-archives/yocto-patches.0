Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10358.1798032679358080671
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 05:31:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=L4L3k1kd;
 spf=pass (domain: gmail.com, ip: 209.85.222.44, mailfrom: alex.kanavin@gmail.com)
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a35686cde4so399504241.1
        for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 05:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032678; cv=none;
        d=google.com; s=arc-20260327;
        b=QPE8IsXRiNIiWjwC+kVlIdYWCTvYwZ5OpKVWM7aTk67K0mjj8MbeYq/5kXVL1D8Kpp
         CziWolQrzShiknJUO6r7XXYrExMTg/xU5iEjD7QHi2wIxwdG5YHOK0A0n+m5qhxQ52do
         hd42xti5oy5/V+LxQBY1cZVtb9aqlU1LU42Wk8on5aUN4mBd8PfmVzakf++CezEJjeJl
         751yzrsYaABMePWOfQC+ftNv9SoqiLMiYkMudEdDc6KQCdP2f55xIOKdiDv2Sf7zS0H2
         GbDpv+8H3mwo8H/khSJjViFDDmvWJN6vyzF8D+A6aB1kEFj1RGlpaO17k/NdQYT5FVFn
         xmxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZcZGk3bepfPJulw0u5hBaN02tdJg0D5KsbDrsY0qE3c=;
        fh=U6S3SvbBV7p3WEa0MrPVr1P+sYcsK4vnTOe7HQ6taeI=;
        b=RGkG4VKQkE43oYT0BqHA2A0l1g1CkYcqqtg603rzUU6B1J3Qo5tIDZh+TZypi3Wz8S
         iQz6LGTfgKFzUzIWhreZeDyohgt1bbcVgE3puUMPFH7lvYSlZa92NyzKvMUHCqPL9x46
         Fp5bFdVouvLO0iv0LtNUdeUZAV35JfRcqegrqQk3lvCHOZ3TzHXWTcSdtDs3H11Sz+GO
         sa2YXpG5RSJS4g4dEx8Ysrg1e/07ZbTI7E84nXCXxfdj4i9pZrVS1mGdqw1qai7t1n+f
         wTjKzJWtDT7dc0/yVgfBpzS7G1V0AglBcflFNLFeMas/d232X864CP4VzqScOofQykz/
         Gunw==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032678; x=1798637478; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcZGk3bepfPJulw0u5hBaN02tdJg0D5KsbDrsY0qE3c=;
        b=L4L3k1kd2NTQc+n+1phg20vneHNhCZ0zv3PTSrZBZ/ag+R/MMYNrD0VU4S8rZViLfi
         347nzFMXBQT8mEIf6eg8CqfMhQASwNLaC2r+U1Mfg42b4VPgC7qLdaNMIYvm92Ymn6wg
         j7nZoJUF24Swq8OC8WwFtG0/oJIRqj2ll1Q0+9Hf5Ha2rKvA9RPuBl/IMOmHDuieVZTa
         PYV08oGv5ugJPTWc1dsa8/M14oOVBEKSinevAOnVFP8znej2n0vRQvDGJ0u2WFykBAVR
         g+/+AG6+Oca2INsHjhXnMX+wba9hHP3xeQUF56w47RvceKozC0E8vibK3px2l5lumi4z
         kVrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032678; x=1798637478;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZcZGk3bepfPJulw0u5hBaN02tdJg0D5KsbDrsY0qE3c=;
        b=GWUcz1LJIvxG7wNdDauH4sairP6DxyoUj0PVoa+7MsZYbqf6P7dnakTZr0aJPJOprd
         JrqBBHNcNMylB7xmcb6NlXW9dKU9lP1yvLNq5w7dulxvZ7y17kD87cNyIHAiCBP/JHjl
         wM2S3QtB7u4heGrGMHa3zxQUDvF7DRNKXxul38v/w0uKWdglA11RZFGbA5HzMcWJJwet
         UsWGqnn96QTg6Oj5p3TmyguM1x8ZxVrx60qQv0jX+1rKDFwpyTM4yFizSLlDSNIPstv2
         gUYGR+4YwpzwSPnGaWTZJzkH2hneO6hCWDC2GFyYmKMm48/T8OX0RP9NhI40GACjN6w9
         UYOg==
X-Gm-Message-State: AB4q+uHRR/dhAQ3xMncIja9m2WL5cBC5K4Kyfueo/UfjdlwjvidbwNqF
	et9WRhgu9uknoZJD2Cx/UF6iVtEXYCum0LVnE4OasHteA5sS2lHO78XvBV5R2XnedYkCZDlVNkw
	BRqyd7FnqifKIXVx1DrZxZZI6yLt//7OzA2kE
X-Gm-Gg: AZFdTZegGylJU+NsQ0iN8OP8KQ+huZTQagBG4nV4xU/v2W/K6pazoUIoG5J/jm3X1++
	xO/hBtxb3D6jJpNmU+NXKBcNCq31ODERGl7aXyALbtA5g8iOI+HTPrCIaQZzv6m7KxfBABxh2BF
	clkT2mYrZFbEmZkgONtYaj9OEuthKdIVFIP8lBMddF5T2cjsKLz51P2OSSi5kXLd+vSREvWAQdf
	PmrHuEcGGlhTQMi/TUq9eC15/sy9+NNQGyJrnFDLwxsF3a7e2f+B1OuWrRNTdWOkAnUB8Ecr2kZ
	7s8bxQgtASbXoUW0OcT7Usrq7l9vI054IMSnyCkq+MyFNCZyWs4EiCkKnNcHWNDGiujhKJkFkhi
	n/CsFEa8n2WfqLBxcO5U4G65ItKMZSrPMM5w//g+YWxlR80+EE9sj0/yPdOqNFL3W5kjJGPl4so
	8u68HdUSg3Dkpio7VwoQFxs87gTfPIqeaiDvDE
X-Received: by 2002:a05:6102:2911:b0:7db:bbe5:8ed0 with SMTP id
 ada2fe7eead31-7ddbffd7d26mr1801250137.6.1798032678216; Wed, 23 Dec 2026
 05:31:18 -0800 (PST)
MIME-Version: 1.0
References: <20261223-mathieu-build-history-bool-v1-1-d6fc0f02dfc9@bootlin.com>
In-Reply-To: <20261223-mathieu-build-history-bool-v1-1-d6fc0f02dfc9@bootlin.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 14:31:05 +0100
X-Gm-Features: Aa3M54qK807L1JxVgUVA3AyBeP6o1PQwl7WW55dtLY9yRnQYcPNj8CyTvFpLPzY
Message-ID: <CANNYZj_vpCnSM5a7qac3MTAcC7OrUiQcEdYHNzMLG=fUCgvwUQ@mail.gmail.com>
Subject: Re: [yocto-patches] [PATCH yocto-autobuilder-helper] setup-config:
 Use boolean value for BUILDHISTORY_COMMIT
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Content-Type: multipart/alternative; boundary="000000000000146a6306634d1b92"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 13:31:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5798

--000000000000146a6306634d1b92
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 13:34, Mathieu Dubois-Briand via yocto-patches
<mathieu.dubois-briand=bootlin.com@lists.yoctoproject.org> wrote:

> --- a/scripts/setup-config
> +++ b/scripts/setup-config
> @@ -135,7 +135,7 @@ if bh_path:
>      if remotebranch != baseremotebranch:
>          force = "-f "
>      variables.append('BUILDHISTORY_PUSH_REPO = "%s%s %s:%s"' % (force,
> remoterepo, remotebranch, remotebranch))
> -    variables.append("BUILDHISTORY_COMMIT = '1'")
> +    variables.append("BUILDHISTORY_COMMIT = True")


The class already defaults to this, so the line could simply be dropped?

Alex

--000000000000146a6306634d1b92
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, 23 Dec 2026 at 13:34, Mathieu Dub=
ois-Briand via yocto-patches &lt;mathieu.dubois-briand=3D<a href=3D"mailto:=
bootlin.com@lists.yoctoproject.org">bootlin.com@lists.yoctoproject.org</a>&=
gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">--- a/scripts/setup-config<br>
+++ b/scripts/setup-config<br>
@@ -135,7 +135,7 @@ if bh_path:<br>
=C2=A0 =C2=A0 =C2=A0if remotebranch !=3D baseremotebranch:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0force =3D &quot;-f &quot;<br>
=C2=A0 =C2=A0 =C2=A0variables.append(&#39;BUILDHISTORY_PUSH_REPO =3D &quot;=
%s%s %s:%s&quot;&#39; % (force, remoterepo, remotebranch, remotebranch))<br=
>
-=C2=A0 =C2=A0 variables.append(&quot;BUILDHISTORY_COMMIT =3D &#39;1&#39;&q=
uot;)<br>
+=C2=A0 =C2=A0 variables.append(&quot;BUILDHISTORY_COMMIT =3D True&quot;)</=
blockquote><div><br></div><div>The class already defaults to this, so the l=
ine could simply be dropped?</div><div><br></div><div>Alex=C2=A0</div></div=
></div>

--000000000000146a6306634d1b92--
