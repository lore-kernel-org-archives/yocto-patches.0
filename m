Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42786.1798296182710922855
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 06:43:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TX5r3DYK;
 spf=pass (domain: gmail.com, ip: 209.85.221.43, mailfrom: gael.portay@gmail.com)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso415596f8f.2
        for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 06:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296181; x=1798900981; darn=lists.yoctoproject.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nAlzDLwDMFZ6PTb/xsyrcNHAVXir82cYExDAnzRI0zg=;
        b=TX5r3DYKJ6HE6YCWmeaGWFBrQWMBBC3ZxVHyNQblKnomRq4Ucgbo/DYZNxmh1ytmwN
         4LbrKFKJ/erMDXmuiSAPWJLXvF7a1cz1cGVfDX37Cbt//uTi/dVBrCdnwg2vyUv9g+fZ
         TMUyb21zV94ApUMNymuiOa5LURdcldN2JUl4flMRUuE5apP5bnUoZjtEi9CEZHO2U/nT
         p4LF0IcWiZG+pnLq2oBqUL6UIwuNI8M2ceTb39NtaxxEZwd5saGDx663fUcZfrHmYD4W
         LsSwZJaA+qVCuCefDLVKDv7ek3vMGS2mteKNEdXOewzLeNun8vlbehvTlB9YrFEdGGVU
         u3WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296181; x=1798900981;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAlzDLwDMFZ6PTb/xsyrcNHAVXir82cYExDAnzRI0zg=;
        b=Le9BTCQoG/jZ1DA4L7VGKUcs5PKEFxD80TcH8mUf0F5MybGmR4UqlM+xHWua8OxEz1
         J1xfU2027vstaHFPk2iHT+j/YsVbVxZvNN8jOU9nUjZwcnWQjJowVLz7V9Dp2UfMZcnQ
         0J9aamkySAP9LZ1/RW4Juq2Gsw/h9PfJ8rNRbkRmXXc7nlPLuwJ2TKj89sRbXfffrHgn
         mMXfG4AKVgtoY0G1xdnnKW903GD1zXLmcOPXE0EgOAQJ7S1f9UD+1tAaCF7derbEwspB
         MV64TXP9WIisWPw3xbA07odyYK6C//ZfLZT+PUogBCKjPDt1bp7NZlklpFdJ/0oK8sye
         dv+A==
X-Gm-Message-State: AB4q+uGqEVyZ0Ts3d3Vk84B3EW/5wz7Z/3iq3cNHaZP0NHMQwi7QlGVI
	cf6QcQJVuJtf5jdw9Piua/PmoQWUyNq1/bAMMGujlgjpBzO2C3BqmUz5IwryiSXc
X-Gm-Gg: AZFdTZf/Xq+qPpTUcif6vit3DOVzAqeWwAwSkHQjD9LP8pSl+tU7RfzX+R4gm9xl6Z3
	osVxx3kmmaT8aqfQFSqy5ZZ09s/f0Um3VWAaRqixVE8cpyhvtUgKspnSAqPXSHBylhqx7IPEtXJ
	2WLP9GfdEYXNOM1s3FLIMRqXuFuz6Vl8uaf0xu0tV/5FYSKFUnQSbkoAdxPuful2gQpn7QdgxPT
	LX2NsJZV8GBbo21Tr9MB6InxCwMrDvps573t9JObPwLWqhTQOgk68jqKc7Knr+8d53xFYvqHG20
	6Ea6nBZ2H43/zRDLjW463qxSY4nhx6Uwp87JyjnIsPV3M1v3PJj7gnwPjieDvlsWOLVNz9zExIY
	e+MGKrvG/Op545Dhq4Wn0ucSES0YnVzhOH9EAvUYJNPibyvlZp/UXS9/9PrAnly9eRLKYrabzED
	DMLL94kwKlIjWZTEc5VabTgfLPAlgV1Uo3xzKlOh2pc6kqNRKFAg4qovEKemu2XEiqRjkUPi3+3
	fxfEYT/PWJCbp5Y55WtP6d8wMKqdbysclris2dSAxa3oAvCA70RfdcBwKYARliwhqOdIKS1M+6a
	tfeDbxXri6x6SnAvyTw5x8PHBM2Q576RegO1g0nuxvOhtNlo4wtSPXFZEHieEAoNIr6NzDC1MBo
	BzjCZVzeQkQ==
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr184449585e9.0.1798296181245;
        Sat, 26 Dec 2026 06:43:01 -0800 (PST)
Return-Path: <gael.portay@gmail.com>
Received: from localhost ([2a01:e0a:1169:72f0:5c04:87a9:8a9d:3201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm565310135e9.5.2026.12.26.06.43.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:43:00 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:43:00 +0100
Message-Id: <DNUQSKKJT5YT.15OTITLN0NJRD@gmail.com>
From: =?utf-8?q?Ga=C3=ABl_PORTAY?= <gael.portay@gmail.com>
To: <yocto-patches@lists.yoctoproject.org>
Cc: <twoerner@gmail.com>, =?utf-8?q?Ga=C3=ABl_PORTAY?=
 <gael.portay+rtone@gmail.com>
Subject: Re: [yocto-patches] [wic][PATCH] bootimg_pcbios: add debug prints
X-Mailer: aerc 0.17.0
References: <18C2464552853858.947073@lists.yoctoproject.org>
In-Reply-To: <18C2464552853858.947073@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 14:43:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5811

Dear Maintainers,

Gentle ping on this patch.

Please let me know if any changes or additional testing are needed.

Thanks,
Ga=C3=ABl

On Tue Jul 14, 2026 at 11:47 PM CEST, Ga=C3=ABl PORTAY via lists.yoctoproje=
ct.org wrote:
> Add prints to see what is being copied to boot partition.
>
> See commit 5643596fd76 ("wic bootimg-efi.py: keep timestamps and add
> debug prints")
>
> Signed-off-by: Ga=C3=ABl PORTAY <gael.portay+rtone@gmail.com>
> ---
>  src/wic/plugins/source/bootimg_pcbios.py | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/src/wic/plugins/source/bootimg_pcbios.py b/src/wic/plugins/s=
ource/bootimg_pcbios.py
> index f87c337..8310cd5 100644
> --- a/src/wic/plugins/source/bootimg_pcbios.py
> +++ b/src/wic/plugins/source/bootimg_pcbios.py
> @@ -299,12 +299,14 @@ class BootimgPcbiosPlugin(SourcePlugin):
>          label =3D part.label if part.label else "boot"
> =20
>          sector_size =3D getattr(creator, 'sector_size', 512)
> -        dosfs_cmd =3D "mkdosfs -n %s -i %s -S %d -C %s %d" % \
> +        dosfs_cmd =3D "mkdosfs -v -n %s -i %s -S %d -C %s %d" % \
>                      (label, part.fsuuid, sector_size, bootimg, blocks)
> -        exec_native_cmd(dosfs_cmd, native_sysroot)
> +        out =3D exec_native_cmd(dosfs_cmd, native_sysroot)
> +        logger.debug("mkdosfs:\n%s" % (str(out)))
> =20
> -        mcopy_cmd =3D "mcopy -i %s -s %s/* ::/" % (bootimg, hdddir)
> -        exec_native_cmd(mcopy_cmd, native_sysroot)
> +        mcopy_cmd =3D "mcopy -v -p -i %s -s %s/* ::/" % (bootimg, hdddir=
)
> +        out =3D exec_native_cmd(mcopy_cmd, native_sysroot)
> +        logger.debug("mcopy:\n%s" % (str(out)))
> =20
>          syslinux_cmd =3D "syslinux %s" % bootimg
>          exec_native_cmd(syslinux_cmd, native_sysroot)

