Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42781.1798296163342992741
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 06:42:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ott1AZKc;
 spf=pass (domain: gmail.com, ip: 209.85.221.54, mailfrom: gael.portay@gmail.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1378581f6so337586f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 06:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296161; x=1798900961; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mXTZWs47C6+3HCgJgPMqJijCSgwvejtZMjnSgMF9M34=;
        b=ott1AZKcGPVvB4QdE6N57y0/E+j8p9GI1pRE3bgwBzEHXv1k8eSUw/kFdCZZCmyaVH
         axV2nyJLA1PeUQ5EKBYq2i7wds/dryLqV2aBfLdJi+3sS+WrrGOpKPlA8DbrEEqYHqOe
         GvscQkJsQGDv8Gcm2iJXjrYWiljBfM4mvsner+rCaJyzZ+YZ+VVTL0VKIHbUZZGFGTOV
         iuo0KGutx+pA4rZzjgcxyoo7T60xY3GZdE53/tI1t2JDZDTlJ/rSBUaAxgVHZW0uh94T
         IT1Foj+Fy+9jymPznAt0UzvbPL1lPXLwe/PR64vHUZA8E9nDyXqBIDcBid5mpbKGTMVb
         gN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296161; x=1798900961;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mXTZWs47C6+3HCgJgPMqJijCSgwvejtZMjnSgMF9M34=;
        b=o/J4gPb1KXgIzUN4nyT9SdjxBsqFf4Qwgye9vlYQea8JpnRdX+KUsydfnJ4m51jG/4
         t2al9sVVXDRwuFwT1YUdM/dp3c/8EiKeyzom25GexkB6BWFcDlrWYGpRfc8lNC/9UY86
         A/wDtxloF9xzyxxSvEyOzh6lbWR4bHJi9vYjNqa5eVCkDGZpnIWa39qAd2qi9jEWos+Y
         V8VbVK5PQRmoq3+LGvPP3uyJK8Z15qqcGZj1sVkpvXQlhB1lCnvK9yCbFz7dqOYV3pSI
         HyMmFolx2EfkNq0GxfVHQ3+wepvd1oHR/aXe6/jBN4q9c8f9aOaX3PcNx3zT84pcEyUk
         iOgg==
X-Gm-Message-State: AB4q+uHnKiCSVmkOftTD7CyIfZkuhJ1cQEjqKgxzJoWD9ZOv+uVwha/z
	W2a1euyjNNVWHd3HL0USgadOgAZamGR1Rd7AkUi7Nx5rGjVHipZ/f88DQyeDYPhP
X-Gm-Gg: AZFdTZeuZLWvqSYeD/H18rzpOGUesDFK2MArcqplcGg8VGbj/j1jndN+7gOdqxGmznm
	vXFkpnHRdOfEj08FER3R6ak6JD9/4hcZHbNHH80DT99tzafGP7gywWE0b2TVp/AUw5eKKYdMW+1
	HBmZq8vLZ0Wol743eVogge0MQr6+Fw8ePFsQPM2koozomEA8Bz+jm9sJMJchSpXMa5OMsAJQUrW
	ACMGxj9DYGmRgaJHWPEDowHe8tyYjJIt+9TLFCuSVx5s2dbotiHiMszUyOV/xQ2QqVZbOX2Y77S
	+xlMZhLOzcLo24Nc+7AiArF3f693I5CEU+0fdTZkHFKmdkTmofHOtLGAIGxxAHez+Lnj5sz2zIZ
	Jl5RMTixYsL5/EBsW1UqKVTi3xgbYANV7uAfYB1soYNKEou4D0HL2Y9ue2u6E42tFEtwiwNgkl6
	Vof0TEHNhuaZnkWSbye8NdSVl0VerZ6A2NppSHIo4dTsh8HL8nQLIFtH6kb9zEvTSofmUimzJSa
	AkeOknLDF9TLUsO1Vxlv0+aFHOX0lShedAslEmo1q6MVTwFbDgIOj9d0z9kfv8VtihKzAmGsPOO
	k9Zls4J/dSQxHFsl93qaAkKpLc5Rf5o83C7GveeipXvONrKo3wA/G3uEutXfx2ht3oUAYHR0XRf
	YJEGj7EtSA0Z1L2UTO099KwMAVqbhLw==
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr176489675e9.0.1798296161489;
        Sat, 26 Dec 2026 06:42:41 -0800 (PST)
Return-Path: <gael.portay@gmail.com>
Received: from localhost ([2a01:e0a:1169:72f0:5c04:87a9:8a9d:3201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm477013615e9.11.2026.12.26.06.42.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:42:41 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:42:40 +0100
Message-Id: <DNUQSBHLLZ6G.292TFL1JE12NO@gmail.com>
Cc: <twoerner@gmail.com>, =?utf-8?q?Ga=C3=ABl_PORTAY?=
 <gael.portay+rtone@gmail.com>
Subject: Re: [yocto-patches] [wic][PATCH] wic: partition.py: fix output if
 mountpoint unset
From: =?utf-8?q?Ga=C3=ABl_PORTAY?= <gael.portay@gmail.com>
To: <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.17.0
References: <18C245D95C2147BC.2275650@lists.yoctoproject.org>
In-Reply-To: <18C245D95C2147BC.2275650@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 26 Dec 2026 14:42:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5809

Dear Maintainers,

Gentle ping on this patch.

Please let me know if any changes or additional testing are needed.

Thanks,
Ga=C3=ABl

On Tue Jul 14, 2026 at 11:39 PM CEST, Ga=C3=ABl PORTAY via lists.yoctoproje=
ct.org wrote:
> Set the partition number when handling partition with mountpoint unset
> in order for the debug log line to correctly identify the partition.
>
> Fixes:
>
> 	wic.WicError: File system image of partition None is larger (70993 kB + =
0 kB extra part space) than its allowed size 65536 kB
>
> Signed-off-by: Ga=C3=ABl PORTAY <gael.portay+rtone@gmail.com>
> ---
>  src/wic/partition.py | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/src/wic/partition.py b/src/wic/partition.py
> index 435d31d..8239dd4 100644
> --- a/src/wic/partition.py
> +++ b/src/wic/partition.py
> @@ -267,7 +267,7 @@ class Partition():
>          if self.fixed_size and self.size + self.extra_partition_space > =
self.fixed_size:
>              raise WicError("File system image of partition %s is "
>                             "larger (%d kB + %d kB extra part space) than=
 its allowed size %d kB" %
> -                           (self.mountpoint, self.size, self.extra_parti=
tion_space, self.fixed_size))
> +                           (self.mountpoint or self.lineno, self.size, s=
elf.extra_partition_space, self.fixed_size))
> =20
>      def prepare_rootfs(self, cr_workdir, oe_builddir, rootfs_dir,
>                         native_sysroot, real_rootfs =3D True, pseudo_dir =
=3D None):

