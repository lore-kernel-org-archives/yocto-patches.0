Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42783.1798296173451536273
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 06:42:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kMr98sjV;
 spf=pass (domain: gmail.com, ip: 209.85.128.47, mailfrom: gael.portay@gmail.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so5727125e9.0
        for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 06:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296172; x=1798900972; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4rgEF/lwvZyaOjSbFRBeZOwxDiBvcxNiPme7hC1mgOk=;
        b=kMr98sjVBKuz4Idu6Fm60853JFvze9akXisS8kbkczz/D2LKE8dnG//37+02jZN7K0
         lweLNf5sMpw3pqxAwjK1Odgwvcj9C3bf0/nPYINzefVwm4dLuh/O7wRGDGsekF9dU7Xy
         xoiDb7M/MCzqqXpgKaPfA7MPCruyWXZ00Tk1XS3cRZeaPKkEhPjq701n9yzvwBr3eX/X
         7yFBnoaWB+aEIPB/1DsibF4/1CdVp+lf6+ILg4VZagcgCLrWVtt9VyvPjwYIJhBpvz34
         Wg4LKd1DjXvr7SVi5k67I4vb6PR+Q+ewc+0l6ewZLMMCvevm365QIWstdAjUf82Xc3Ce
         CqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296172; x=1798900972;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rgEF/lwvZyaOjSbFRBeZOwxDiBvcxNiPme7hC1mgOk=;
        b=gRpaCkCfMS/Ldh/9QqW960EI/VpBX8rRIDEOerIwcVxILeBBJhDhoibHZkgIv2K5CJ
         ZWmiU0HtTwUCL8ggy+lzo2+kz5Q8+wMuMy49OgGIS88d0c/kV31pC+Hvpg+74+DzT6T3
         Ke5QFHcVDc1g2n7VYRULF5ULmq0UWl4a9v7hK0g7EmY5qnaAdNk88cxrdxbxnCYRPR30
         aucVC9zSgBgGq7OBhu9Yfs+3Kkz3OPRjJKOsGRSBlddsJpQJaWVTQ/FtSHta5GJtTRh7
         JcSJxxQSRH7/kEaC6Of6b+8nUcuDsNLpySU4wuF5momfvCnJuDa/B1pjeeBt4jmdeSoY
         1dBQ==
X-Gm-Message-State: AB4q+uHUaQjtQWUsuRzBbSYgDcooPr0NMUXh8YFHvlbEBOhBaDEHAC3y
	CRS+LlIyHkYyQCC+XUm3A0p/soG6lKXSh0EDhIIvCgP5QuSLYp4zV/kLJpkVe72f
X-Gm-Gg: AZFdTZdl+X4Z2uQ93a0L0Ygln/81DbnCDXeniTknNN03L7BpRMlPRGUneDub+K3gous
	Jp7ts9AkMuxMltdZPjf6PLnam9UrFhtsnXT7dbaLZu94QL+JRuEU7D9B3Vi310YHwe4EwztokcN
	VZCG1iFMdlGD0pMtIhLJXS9pE4HA63s0wkgSbfGqto0pudN+Q8L/6eCymuZAEEXASy6p6Tl2RQh
	+uly9/y23yZKP5NYPZ1AdMRez90WJus5gTMmgLwFnTKB14SaqGWG5aalrJVQlfZfvlspu7RBDjP
	FaNQ3vw0kYQqPYHMsEsgrWQeWwWivg8eBYL8riCSiHqGoV3Faoahk17qUd6paNVqfcEYaMsE0Pk
	H84daiaj/fLcgbHvFh85LgyPWeWmcIotmalzo4VvYtinGr2xL/CKoBEwWg+5EUWoZasrFaec4QT
	zF8JjX0DiKUXfvs/VcsjaSCPT74K+9sP2dBIQe0KPfrQ4JVL5+6KUqtuLGNuoRnTH5BOp22hj26
	GjGiK86wwVvLZnh3aFVbnRLsEqa93T0VDY/CqYr3FNg/ScnbOwLbakcyi1W6GuCULnUe6JHO8pp
	Z0KKS6UvWAtdIWR0ZOBa9C6Ps4YYH/+oDakxCCuJ+B/8SjEGzOOtJ5aVESv/r2Hm9FE9fz9QkCW
	Gut09ZuEE
X-Received: by 2002:a05:600c:1795:b0:4bd:cbd3:1325 with SMTP id 5b1f17b1804b1-4bdcf895aedmr149258625e9.2.1798296172002;
        Sat, 26 Dec 2026 06:42:52 -0800 (PST)
Return-Path: <gael.portay@gmail.com>
Received: from localhost ([2a01:e0a:1169:72f0:5c04:87a9:8a9d:3201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm556744265e9.4.2026.12.26.06.42.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:42:51 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:42:51 +0100
Message-Id: <DNUQSGAZWCD7.3DXXQ89MTRXL7@gmail.com>
Cc: <twoerner@gmail.com>, =?utf-8?q?Ga=C3=ABl_PORTAY?=
 <gael.portay+rtone@gmail.com>
Subject: Re: [yocto-patches] [wic][PATCH] wic: Standardize on percent-style
 formatting in exceptions
From: =?utf-8?q?Ga=C3=ABl_PORTAY?= <gael.portay@gmail.com>
To: <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.17.0
References: <18C247B5B6FFBD60.2276617@lists.yoctoproject.org>
In-Reply-To: <18C247B5B6FFBD60.2276617@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 14:42:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5810

Dear Maintainers,

Gentle ping on this patch.

Please let me know if any changes or additional testing are needed.

Thanks,
Ga=C3=ABl

On Wed Jul 15, 2026 at 12:12 AM CEST, Ga=C3=ABl PORTAY via lists.yoctoproje=
ct.org wrote:
> Switch from lazy formatting with exception arguments (WicError("string
> %s", var)) to immediate percent operator formatting (WicError("string
> %s" % var)) for consistency across the codebase.
>
> This ensures unified string formatting style throughout the project.
>
> Signed-off-by: Ga=C3=ABl PORTAY <gael.portay+rtone@gmail.com>
> ---
> Dear Maintainers,
>
> I made a diff between few plugins, and I figured out that they share
> code with few differences.
>
> I made those two changes to reduce these differences with WicError. The
> raise of exceptions in the project uses the immediate percent operator
> formatting, thus, in the interest of consistency, I switch the lazy
> formatting forms to unify formatting style.
>
> Note: There are also differences with logging (83 more lines), and I
> have not tested them yet. I may post them if you are interrested in this
> unification, so you can make a review.
>
> Regards,
> Ga=C3=ABl
>  src/wic/plugins/source/bootimg_efi.py        | 2 +-
>  src/wic/plugins/source/isoimage_isohybrid.py | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/src/wic/plugins/source/bootimg_efi.py b/src/wic/plugins/sour=
ce/bootimg_efi.py
> index fe6c222..7cdd444 100644
> --- a/src/wic/plugins/source/bootimg_efi.py
> +++ b/src/wic/plugins/source/bootimg_efi.py
> @@ -171,7 +171,7 @@ class BootimgEFIPlugin(SourcePlugin):
>                               "%s for systemd-boots's boot.conf", configf=
ile)
>              else:
>                  raise WicError("configfile is specified but failed to "
> -                               "get it from %s.", configfile)
> +                               "get it from %s." % configfile)
>          else:
>              # Create systemd-boot configuration using parameters from wk=
s file
>              kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
> diff --git a/src/wic/plugins/source/isoimage_isohybrid.py b/src/wic/plugi=
ns/source/isoimage_isohybrid.py
> index 0a3ecd3..15dae01 100644
> --- a/src/wic/plugins/source/isoimage_isohybrid.py
> +++ b/src/wic/plugins/source/isoimage_isohybrid.py
> @@ -101,7 +101,7 @@ class IsoImagePlugin(SourcePlugin):
>                               configfile)
>              else:
>                  raise WicError("configfile is specified "
> -                               "but failed to get it from %s", configfil=
e)
> +                               "but failed to get it from %s" % configfi=
le)
>          else:
>              splash =3D os.path.join(target_dir, "splash.jpg")
>              if os.path.exists(splash):

