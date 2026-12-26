Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42916.1798296714369856430
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 06:51:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Nmot5oVX;
 spf=pass (domain: gmail.com, ip: 209.85.221.53, mailfrom: gael.portay@gmail.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13c9092d2so303084f8f.2
        for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 06:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296713; x=1798901513; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kUM+/l5bMSaRdA49ahbTSIAXnVi1b1lrBReyhZAvADA=;
        b=Nmot5oVXdf+lFjRSWluxj3i3GENEhsI4+7gdv9BXl4DK1Cw/7QKc98iqcMA6p2VGlz
         shhOUYZp9bXowgngBs/I+irPE1pktYc0HKsZ3ajuoLaGlDhg3CzSERhtPnPg77/zPoVQ
         N2ojokUM3X9fAZaIjoHNsYIyWBsZAApo+7WsixF64PmGS0QXY7VotVM9E9/B4aQMs0SJ
         IN2r7GUSiU4kmQT5UtNu6gy72eGdK44kyvUe9sRPq15J86H8NLyxiasn+JFPTzqnh3AM
         kUOQ8OWUvoS21Cbdi/yLn8yhrxkjhgDgDxE0gAn6CcT+ShIQf5TUOv9+OqHoGiVzCklN
         fxsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296713; x=1798901513;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUM+/l5bMSaRdA49ahbTSIAXnVi1b1lrBReyhZAvADA=;
        b=pR2f5z2XAqGSE9/FGGMdGus7S01px24DtaNjfklOzb3IB9g13rvmAYkLHCm5adL3Ae
         xRraDscxYe8GJ5MEYKgY3XIXJ2ECdyelYdGtYNJQoGYsb/JK70kbb/vfh4ggeTruWCcI
         YbS8OnMJZQLTwYmbqsTkDcAZufDv5qr7k9gAqRNBt/+9H+G2taxf3hUPJG6Q7KFp25vp
         GN9STF3PfG99/8nU/MKateEE0H5xFg4n64O5Uvu63f5d2SlzdpFOa0P1+2y9nKgjx2nH
         ID9yzep+XauyZmeHPCGLHdZUPSIwy4VDacvRcM6du5En3ptgYLoxGN05IOjk5A76+01g
         nOvQ==
X-Forwarded-Encrypted: i=1; AL+hErEtUwuGihmhWq/lfIo+Ig89ybA1SyEAnwufcp3FnX/dsqiy9AQ/PEdmdItGfM/cEQIL5PDkKehyw4w21sdN@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uHkrNzqlk4fpQLzoQGUu8uGFoRwuWh+LVBm1qkOMkv8XqlKSX7g
	d9N8zyJUskA6oA1Q7Yo7Gkt3H+zP1LOrdTlJBbvpdXwMy8kKM//pbNui
X-Gm-Gg: AZFdTZf9QBEUMedw/wUaQpzG0cfIt55WhrsHtOngOKhsdeE1V3q8DHFW3p7M4se+/V+
	9tTu6EPQsC8L7k3nGTcgusYvZrssftpXwitok+tBcpivH6Vc88SCbWnGyg1gosIiO3VL7c8Y6zD
	4xjIrKZbVSATONFnyw5uaf7O4bFTmJjR7XExOirU7If++k3xNPPWVEEQE/bw1f6uCV0doqqKNhh
	t1HoKHjq4qKPHyY+hhC8te62GJU+4UHHmqOcK2yqYQf2Q1rjgR6/2vyVx7X+Q4Z3hoD0LhBpUKG
	UjO1rwITTvu0DKP4NL3xIAfe0IjvoEFy1Io5qfz8JDqJwOuY0mhL+POUztgVR4Ptxqaa+XWNcyi
	YNCVA4N4l90/jv8M0UPWu0YcMi5pekbk4K+1XQxw76c7EZz+7gooaAyg3Ar2+JqA8PTE75hsan3
	Sdq3RY0vm5IOZchlmIwNizsJTyaGIP63AvdMijn2qMTOdEvFzWGaZLTvKmQaBj3RndUuTrNXJqj
	0egh2mGpv5xKNSDMRNfLHJpdOBxzICihZjfMbeeHbOUw8vPf0iAMbaW3Hoyx03wYIqpkK0oNiiV
	h5kTcKK3gT8rnI9sq93SoOzoA9KcPyFaU1T53j4dLE7LLXGKVrVyDxGFLq/a/eOZW8Ry+VTDXsx
	6/IWuKE37
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr164511145e9.1.1798296712902;
        Sat, 26 Dec 2026 06:51:52 -0800 (PST)
Return-Path: <gael.portay@gmail.com>
Received: from localhost ([2a01:e0a:1169:72f0:5c04:87a9:8a9d:3201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm243475025e9.4.2026.12.26.06.51.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:51:52 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:51:52 +0100
Message-Id: <DNUQZCP10EST.DYH4L07QQHEO@gmail.com>
Cc: <twoerner@gmail.com>
Subject: Re: [wic][PATCH] bootimg_pcbios: fix examples
From: =?utf-8?q?Ga=C3=ABl_PORTAY?= <gael.portay@gmail.com>
To: =?utf-8?q?Ga=C3=ABl_PORTAY?= <gael.portay+rtone@gmail.com>,
 <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.17.0
References: <20260630164701.651165-1-gael.portay+rtone@gmail.com>
In-Reply-To: <20260630164701.651165-1-gael.portay+rtone@gmail.com>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 14:51:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5812

Dear Maintainers,

Gentle ping on this patch.

Please let me know if any changes or additional testing are needed.

Thanks,
Ga=C3=ABl

On Tue Jun 30, 2026 at 6:47 PM CEST, Ga=C3=ABl PORTAY wrote:
> The command part (or partition) takes the mountpoint as an optional
> parameter. If set, mountpoint defines the path where the partition is
> mounted, or swap.
>
> This fixes the missing leading / to boot mountpoint, and replaces the
> roots mountpoint, with its typo, by /.
>
> See commit 5cc8c767e31 ("bootimg_pcbios: add help and usage comments")
>
> Signed-off-by: Ga=C3=ABl PORTAY <gael.portay+rtone@gmail.com>
> ---
>  src/wic/plugins/source/bootimg_pcbios.py | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/src/wic/plugins/source/bootimg_pcbios.py b/src/wic/plugins/s=
ource/bootimg_pcbios.py
> index f87c337..a8598ac 100644
> --- a/src/wic/plugins/source/bootimg_pcbios.py
> +++ b/src/wic/plugins/source/bootimg_pcbios.py
> @@ -54,10 +54,10 @@ class BootimgPcbiosPlugin(SourcePlugin):
> =20
> =20
>      **************** Example kickstart Legacy Bios Grub Boot ***********=
*****
> -    part boot --label bios_boot --fstype ext4 --offset 1024 --fixed-size=
 78M
> +    part /boot --label bios_boot --fstype ext4 --offset 1024 --fixed-siz=
e 78M
>          --source bootimg_pcbios --sourceparams=3D"loader-bios=3Dgrub" --=
active
> =20
> -    part roots --label rootfs --fstype ext4 --source rootfs --use-uuid
> +    part / --label rootfs --fstype ext4 --source rootfs --use-uuid
>      bootloader --ptable msdos --source bootimg_pcbios
>      **************** Example kickstart Legacy Bios Grub Boot ***********=
*****
> =20
> @@ -66,7 +66,7 @@ class BootimgPcbiosPlugin(SourcePlugin):
>      part /boot --source bootimg_pcbios --sourceparams=3D"loader-bios=3Ds=
yslinux"
>             --ondisk sda --label boot --fstype vfat --align 1024 --active
> =20
> -    part roots --label rootfs --fstype ext4 --source rootfs --use-uuid
> +    part / --label rootfs --fstype ext4 --source rootfs --use-uuid
>      bootloader --ptable msdos --source bootimg_pcbios
>      """
> =20

