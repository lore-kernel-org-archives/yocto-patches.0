Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9130.1796125784310844361
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 03:49:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=konxBwdk;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92123971d1bso86732226d6.1
        for <yocto-patches@lists.yoctoproject.org>; Tue, 01 Dec 2026 03:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125783; x=1796730583; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7cUyY5Q7WuhUOeClwABrFsDKzYN2KbyqnzxQ58/8xE=;
        b=konxBwdkCmKQaj+Vjjusa4knkL1VqQlocKd/cY5SsFmWKePzvC3Qvz39yIp8AIWkb5
         EnWvpkPb0HdhAmnK6ESJS9NMY5qQDPNy013ukX9ek5aKac6eGvqbavIzihZqiKeBod0T
         awAWVBMM2U/uJRWcZTTvf1I1+zzZaQnDdkdNer2O/WxIjFYWNVQr4e9xGIqyR5I4/g/k
         42SKeAcBF1/9/+sGOuKB4EykC04Tn/9huBDhXfAKOH0nGfbiB7E5O3/wg29AZRVJW3na
         GNcmf/pP26tlCICU9CB9L6bXBIpXc4LdTRaErWIx+twUEXwhatuO45tojkU39cbfXoML
         RHcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125783; x=1796730583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7cUyY5Q7WuhUOeClwABrFsDKzYN2KbyqnzxQ58/8xE=;
        b=QdKLL5CkRuDqKUAXNEVVs66s3z1MSDpjN57CEEySNAGUpsosTOYSZ0bXQ+W96nIn6z
         uyV8LJdvz+WaiwmiSlqq6dKlwwyFEiez6UNKVMwd1Q4t1w2oS5eGNMeoh7loIvXF3oRB
         zB4cdtkqk9KJaoj/wVQPKhyMakyfipl8F4xWtz0yXJs7ZhLMZS2A7DpkcfcKiIKOsz7V
         puQBdMT2zt+alZOtaZCugJAW/rf2aMOw2DNpY8zAPff0ReK2bFMg9zN+Egeo3Wk8p6SR
         gF2LYke9KO9M3thBrPkNLrW+qVgYwo9eGq1XrcrcFFmgIP8ScrB5wu3C82sPb2+nnVmf
         Kibg==
X-Gm-Message-State: APuU4Z8AcBQnKDqhmXxrSjwKkN3VLHVCGhtrWTUjjqKvBHjsDV8l6w76
	tWGjEiAh5MbgU1SYrROthehP93wtSBPx21FTpkulOwI1HJSKT0CFugwKGEVUYg==
X-Gm-Gg: AZFdTZchfzCTQ4nRa+UTV6uTklkyreui93Fr3vGePITQGL334mG9AWf6qT8AU4bNSjq
	v/Fk/ZUYL/ZD1wGiDzWLH3eNJH5CHqvLo650iL1mkmSw6DciFu4aEa0VgMQ1eI9VMExVkcKdm0u
	BcbjwRz7nt2nP5IasBn21lfeHRokHbynJlD6r3JwJPyc544Phh5lMpMzCnJyNmdq0x8OS/CiMqm
	nVWbcNcu2PYxtQhgHwhPi5mkckjnjLLXiNHcYliyR0igPw2p3rRd1p5ybLqQPJ6gYXItdkUhL/C
	cNwHpJGnSHoJ44YKLGPHppDRdZRj0+03wB4ShOeh2GCNFtcYu13p2AZ+uKYKL8XFWZkDdmeR6rh
	8lBApmltTsj+23M12sQfR5McmBpWaCkwHUq7TA1fgkBK97V+MDoo8DUe887eknqQ9/n3w/g/1Ll
	hlfeUy2l+ACy6fjI9xPzrUndDMi1rNCkChsujA6oieY8/NWizLggqJjq2mp3wuuZxoYhRh/6y+t
	AcwveZO/ZAAIO9q04OwyhW6kJ+YqyyyrZiyBkoFqHornJe3uEbP35BtCdcakDFLX8lF056ZJpVs
	LFY6jaQq+dXY0+WQPIw+kPFCxx40FrOOCS6S/xMQBNG9KT4UX6AADjHi3W0wsk1xV36pvjDRvm1
	djHmk1JtUDDoH6SGFJIXKWWuWMS8AFg==
X-Received: by 2002:a05:6214:300b:b0:921:645f:7408 with SMTP id 6a1803df08f44-921645f7595mr508094876d6.53.1796125783184;
        Tue, 01 Dec 2026 03:49:43 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm318983996d6.0.2026.12.01.03.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:49:42 -0800 (PST)
Date: Tue, 1 Dec 2026 06:49:40 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [meta-rockchip][PATCH 2/2] kernel: build the rocket NPU driver
 as a module
Message-ID: <aw60VEfDElc-WMTM@localhost.localdomain>
References: <20261127114049.3566943-1-twoerner@gmail.com>
 <20261127114049.3566943-2-twoerner@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127114049.3566943-2-twoerner@gmail.com>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 01 Dec 2026 11:49:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5643

On Fri 2026-11-27 @ 06:40:49 AM, Trevor Woerner wrote:
> DRM_ACCEL_ROCKET depends on DRM, which the arm64 defconfig builds as a
> module, so the fragment's =y always ended up as =m and the kernel config
> audit warned about the mismatch. Ask for =m.
> 
> Cc: Quentin Schulz <quentin.schulz@cherry.de>
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  .../linux-rockchip/rockchip-kmeta/bsp/rockchip/rocket-npu.cfg   | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to meta-rockchip, master branch.

> diff --git a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rocket-npu.cfg b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rocket-npu.cfg
> index 9f6af63928c6..18dcdc469904 100644
> --- a/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rocket-npu.cfg
> +++ b/recipes-kernel/linux/linux-rockchip/rockchip-kmeta/bsp/rockchip/rocket-npu.cfg
> @@ -1,2 +1,2 @@
>  CONFIG_DRM_ACCEL=y
> -CONFIG_DRM_ACCEL_ROCKET=y
> +CONFIG_DRM_ACCEL_ROCKET=m
> -- 
> 2.50.0.173.g8b6f19ccfc3a
> 
