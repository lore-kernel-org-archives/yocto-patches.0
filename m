Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26627.1798677879620911749
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 16:44:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rphM7LoG;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c3441515fso995838885a.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 16:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677879; x=1799282679; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0O5ztRbb0+KWDDVEMk+2v/ZrwULfyqfh6dSYUgX0teE=;
        b=rphM7LoGw3sMTE5b/mdj+ZaExK6MLcSRz8VRWBssRhd82lAdiYq2Se9PoSmsnJ8TDj
         ICYFXvh8mMsjPIWBMTC5hELMPFdzRF31LcVTQ4kfoo/TJFG6zyKfSRU7OyMvMPmjjV18
         nltyDWgk9Qq/sRfmSHsOp7Rkk29NA8WcU8gTmmE439U36fWBnTLGMxwfahcIXJa/9094
         NjM2pQZ22Xh5rdFo3GfEoRbHK/RFjMJfoDjilcVgup9v9n9mScygZxUzI0CVx85S3IYV
         sdVvMaR0uqIx2T/UYe6DOLHOWC315YJBG/g/lcrNiEeE0qlBofrHJUVRXKaIf0MjCXmF
         MNbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677879; x=1799282679;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0O5ztRbb0+KWDDVEMk+2v/ZrwULfyqfh6dSYUgX0teE=;
        b=djqEYlkmJ5Evm86QecBDIJGs4CLHR8wkseChsUgPj9Y75COVACKuJFqzUOjNKWZYPG
         8VVIxl6rtO/nrWJ6MWGoq1HQsb4qEJ/B7pBy+DwOTVjISjpVNJRaxgltfVWTQKixvnWc
         mgu2SQtoCtqf5vFTs8Z4Gw0I5RIPG4PNMR2pVTW30t7npH7zdvIT3K0DRMLV23H0YDXq
         nxkanIot2zbYB26h5cL3MKghQc7DeBaWSwpejZar88bFkLP/qR1BExL1CYQ3yF5GH0tO
         iyOdT0la7ps0ByUeNXQ88mJhR8wBTHCKJbzwHVj2+p9vWUHgxcldbnNgSqkh8YcAuHod
         eC7A==
X-Gm-Message-State: AB4q+uEue81A73aE4bnJtpW+dvXgmjbVvF0KuEAd51EioAtxAMMdabGd
	OlSqfriFByAfstarrS24TDPTzuNbrpe28hd+aQKea/13/yKY95Eye6l5BaG4XC8V
X-Gm-Gg: AZFdTZdy2nKuLlpjOW7/1Q1tvdbqPITfwquwY+XTPuJdtF5udybfeGuHEy+XwbIdItK
	uBQXDHYA/8AHqVWn3bG4xO8+gv4kkbLAdNEpFH6Pzl2/gzWadKwIwvCDEHRhIEC/eLlhUqH6u/g
	6j7OJNxScAZIWl7cZQENSf0nWcbUnS/COq/+WUe7xyklq2sxVU2zkcP/Hs7BvPTGJqO81MGtQYv
	yLotA08sbqU4vVf2UieZ6DG86zfLzso5gJcYI7xQcD51/guJ5Hu6HCF8kuUrCbgpjcINo32OVe3
	BH7/2c2B0M8CGa27FAEHDsrdVkAVkzdge42QOff3Rx11ZHrns2YtnEtPdi4DsV8Adt7mKL84aus
	y++MDUcR32DOurJjkfaWdzjjkQadzzWqFyl7bdlV53Exb7ZK+NTW/UeqmvLIpWvOwToUM47kyn8
	PgfwBvH6waVAJn6g20yi4cuyxnB4yVraOXW9gvd47SVZhc+F+fPM91Q33bYBxE0l2iUaFTrEi2B
	J9xWyu/N98Bc6Jf7ewdDhgus3Ul9wRoJVJjmfGK0+2ORMGLZMNnVpe+zpUovoAFXkPKEavbqxZA
	QnVeuPYZdFI6/amgeWIJzEClU5JDqfn0XKgvQuJdQVQUw9Q2BcTJ4YjuSrLXCRYRmvSmqxKqrWY
	TV9xvAQQfEM9EHsoCuhSawZrshVEvWWXMYBf+/UdgqRCKD/BYDi9gGWxQ+Y6M6YV1Xf2VZxBDaw
	==
X-Received: by 2002:a05:620a:7085:b0:954:f5d8:85e6 with SMTP id af79cd13be357-955a2067688mr5223455085a.22.1798677878672;
        Wed, 30 Dec 2026 16:44:38 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm2600956885a.29.2026.12.30.16.44.37
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:44:37 -0800 (PST)
Date: Wed, 30 Dec 2026 19:44:36 -0500
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-rockchip][PATCH] SECURITY.md: add file
Message-ID: <azWldICDOYyodswy@localhost.localdomain>
References: <18F5C72E5614C91C.1918283@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <18F5C72E5614C91C.1918283@lists.yoctoproject.org>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 00:44:41 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5863

On Tue 2026-12-29 @ 11:43:42 AM, Trevor Woerner via yocto-patches wrote:
> The file gives users and security researchers one place to learn how
> to report a vulnerability in this layer, including privately before it
> is public, what the layer covers, and which branches receive fixes.
> 
> AI-Generated: codex/claude-opus 5.5 (xhigh)
> Signed-off-by: Trevor Woerner <twoerner@gmail.com>
> ---
>  SECURITY.md | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
>  create mode 100644 SECURITY.md

Applied to meta-rockchip, master branch.

> diff --git a/SECURITY.md b/SECURITY.md
> new file mode 100644
> index 000000000000..7413e74421d7
> --- /dev/null
> +++ b/SECURITY.md
> @@ -0,0 +1,31 @@
> +How to Report a Potential Vulnerability
> +======================================+
> +If you would like to report a public issue in this layer (for example,
> +one with a released CVE number), please send it to the yocto-patches
> +mailing list (yocto-patches@lists.yoctoproject.org) with
> +"[meta-rockchip]" in the subject, copying the maintainer listed in the
> +README.
> +
> +If you are dealing with a not-yet-released or urgent issue, please send
> +it privately to the maintainer listed in the README, copying the Yocto
> +Project Security team at security@yoctoproject.org. Include as many
> +details as possible: the machine, the recipe and its version, the
> +layer's revision, and any example code, if available.
> +
> +Scope
> +-----
> +
> +This covers the layer's own metadata: its recipes, classes, machine
> +configurations, kernel configuration fragments, and patches. Issues in
> +the software it builds, such as the Linux kernel, U-Boot, Trusted
> +Firmware-A, or Rockchip's binary firmware, belong with those projects,
> +and issues in another layer's recipes belong with that layer.
> +
> +Branches maintained with security fixes
> +---------------------------------------
> +
> +Fixes are made on master first, and backported to a release branch on
> +request while the corresponding Yocto Project release is maintained.
> +The [Releases page](https://www.yoctoproject.org/development/releases/)
> +lists which releases those are.
> --
> 2.50.0.173.g8b6f19ccfc3a
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5853): https://lists.yoctoproject.org/g/yocto-patches/message/5853
> Mute This Topic: https://lists.yoctoproject.org/mt/122982592/900817
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13168745/900817/63955952/xyzzy [twoerner@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
> 
