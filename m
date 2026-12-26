Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43112.1798296153489710851
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 06:42:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oLW7P3SW;
 spf=pass (domain: gmail.com, ip: 209.85.128.50, mailfrom: gael.portay@gmail.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so2229765e9.3
        for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296152; x=1798900952; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HvM8AmiMWyoDjbO8KbN7cICD2zahDvva96At9mc4Xg8=;
        b=oLW7P3SWcpaX7GW7ihPsaG3xsLtx8OERBWUzT87NKep+EK6xuJzEtQdrRUykwmesk+
         tSqOfVfbI+mHFhenXf5MLiiLzs2lAbBDDWinrQVOKw6sqUHM6YrHmLF8ZaeLPGT2/YYc
         cTUxMG9/V5iKjJSQ4vtfCOAG4LFEgmbzOXw00qPgn4Kfk11hKfbItunM3hkjO/5b4jSm
         wOaiJkSQkpX6AiNduaQwkvysInTw/SaZNuk2hgloIlcyrhBv+yBcvRh/MnTeT0kHIrwI
         8z/0peVbSFEoL0dd9rYGE2VZc0AMFxsJbI206f9ZhLcTY7QYgztkB/bDnt86B8dlDPN2
         V2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296152; x=1798900952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HvM8AmiMWyoDjbO8KbN7cICD2zahDvva96At9mc4Xg8=;
        b=0+TJeQfwRdDIbJxfjfifyJnrduAPKsI039oWNCflHxixGqgaLJXjo+RdFymAkfASen
         J+eEgefNgo3W7r/P79xHjG6pradWR91SXtqEngwltUr4mbtwxpyxuNKxdDL3tTcOFHfl
         B0ODGgnikswFet0iehyidIeLuJSO3DJ+JB+sOua5LUSYeC2CaOuyE65VK8bDWdxLL/Xj
         cXgzcM40dCmf5wDdvIM3hpfxKkqxZa51/5NmYC7jASnQxJsqE7UgUzwtRlShJYg9Wj+Q
         8FsnJ6KlbkG9ohmwP0fek6z5CuOhitPENit20bX6YJ/lPNkdsCE/myWPTAV9YzEKRd5u
         2viQ==
X-Gm-Message-State: AB4q+uFbtGWkDqCN2gvqwoKKwKCuYHOAmk+3hVHNG4F8I0QEKfBA0ftL
	5EtQGgA2xdKi8llGywhEDU2I7D21hF2Ggeny+lAm3U6oGDbEF8yGX2t5AKz63FK/
X-Gm-Gg: AZFdTZdTajPEXdmJ1rS9q3ZexW3tu6GXRE9PT/qrgeu3dAIiPIwLFBWrWE/8BVzRywA
	yM289fCH9HKDC7coNfjABUovMavK37fWOZPxP+YoGOYu4ZpCXlUUQSHpsfP5CqJJGImRBGv2q4f
	TSjSKiT/jtpHznM+lhtk/ckLIDM76iaABfYJre8Pg5LiNarjq98u33w9MxPpBnO29hjp+FBvFhi
	A3x4rCpw42CAoDDDRUkvobeF9a4Lsd6CqjdIKeZNMMT/8uhx0MgWOjYPjXrEJuxlqfBRWw13oCu
	mAaiRVZqqqN4ShMmqYkV80EO6GZznuncN4XbZsayHdqTpz+1+5nv5TyULGwZnmzfHM2vz766Irq
	Guz1bvS/99CkXNkUtVNndD+//OwW+UMhVmA7efPb7GPgzZe9SNwKUkBTmwWnxTE/hb6EGW35OrG
	shEoN0/sZtaYyH34PCiIfgbp2pWzNQqKo1gn6zay+josU/6AlxF0uusUxil9mS9I0T26Lp0Dr+G
	ij6WW9+7raayX/1T9lg0qe3swe4djuRM8/GmB+GE2cC+mDOn85liGDheLryKdXjt43w9ikhIxq6
	rmAEidfBTViucUTgHRTU+CS25cFweQo59p70biC9BnuPUMm7xd1+95JVw8vmIsHlxbudG+XHLWF
	q8WODRMfE
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdcf89498fmr163158805e9.2.1798296151804;
        Sat, 26 Dec 2026 06:42:31 -0800 (PST)
Return-Path: <gael.portay@gmail.com>
Received: from localhost ([2a01:e0a:1169:72f0:5c04:87a9:8a9d:3201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm572589645e9.5.2026.12.26.06.42.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:42:31 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:42:30 +0100
Message-Id: <DNUQS6WZH9HT.1976K2K64C2KJ@gmail.com>
Cc: <twoerner@gmail.com>, =?utf-8?q?Ga=C3=ABl_PORTAY?=
 <gael.portay+rtone@gmail.com>
Subject: Re: [yocto-patches] [wic][PATCH] wic: bootimg_efi: fix debug output
 for mkdosfs
From: =?utf-8?q?Ga=C3=ABl_PORTAY?= <gael.portay@gmail.com>
To: <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.17.0
References: <18C245C40AA6602E.2275650@lists.yoctoproject.org>
In-Reply-To: <18C245C40AA6602E.2275650@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 14:42:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5808

Dear Maintainers,

Gentle ping on this patch.

Please let me know if any changes or additional testing are needed.

Thanks,
Ga=C3=ABl

On Tue Jul 14, 2026 at 11:37 PM CEST, Ga=C3=ABl PORTAY via lists.yoctoproje=
ct.org wrote:
> Set the copy output correctly when making the filesystem in order for
> the debug log line to correctly show the made filesystem.
>
> See commits dea8d761712 ("wic: bootimg_efi: fix debug output for
> part.include_path") and 5643596fd76 ("wic bootimg-efi.py: keep
> timestamps and add debug prints")
>
> Signed-off-by: Ga=C3=ABl PORTAY <gael.portay+rtone@gmail.com>
> ---
>  src/wic/plugins/source/bootimg_efi.py | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/src/wic/plugins/source/bootimg_efi.py b/src/wic/plugins/sour=
ce/bootimg_efi.py
> index fe6c222..6c206ca 100644
> --- a/src/wic/plugins/source/bootimg_efi.py
> +++ b/src/wic/plugins/source/bootimg_efi.py
> @@ -419,7 +419,7 @@ class BootimgEFIPlugin(SourcePlugin):
>          sector_size =3D getattr(creator, 'sector_size', 512)
>          dosfs_cmd =3D "mkdosfs -v -n %s -i %s -S %d -C %s %d" % \
>                      (label, part.fsuuid, sector_size, bootimg, blocks)
> -        exec_native_cmd(dosfs_cmd, native_sysroot)
> +        out =3D exec_native_cmd(dosfs_cmd, native_sysroot)
>          logger.debug("mkdosfs:\n%s" % (str(out)))
> =20
>          mcopy_cmd =3D "mcopy -v -p -i %s -s %s/* ::/" % (bootimg, hdddir=
)

