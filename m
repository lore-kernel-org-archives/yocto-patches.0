Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1702.1797555562180465230
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 16:59:22 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wBngPi+hCRrhjkBAA--.7864S3;
	Fri, 18 Dec 2026 08:56:31 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowACXy9ZhhSRrWVkBAA--.2370S2;
	Fri, 18 Dec 2026 08:59:13 +0800 (CST)
Message-ID: <23638b46-5ab4-4ce2-8b1b-0378545d3b38@cetc.com.cn>
Date: Fri, 18 Dec 2026 08:59:05 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [meta-selinux][PATCH] refpolicy: quote
 CUSTOM_BUILDOPT on the make command line
To: yocto-patches@lists.yoctoproject.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
References: <20261216074958.3718069-1-wenwfu@qti.qualcomm.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261216074958.3718069-1-wenwfu@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: C6CowACXy9ZhhSRrWVkBAA--.2370S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYFCmsj4Q0CpQABsJ
X-CM-DELIVERINFO: =?B?oNDVGqc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOBuQz3erdT0CfPt0VmEH0CWhtg8L91eU727KILkEYft9dk3p7iMwZfn3VRcPJN9+UgVM
	ZME3RfiehEYqrlTZomOSfjBniWA0C4OrwIxiYpePo1LaT2/ALgrzJClq+wK6jA==
X-Coremail-Antispam: 1Uk129KBj93XoW7Kw18AF18ur48WFWDXr1UJwc_yoW8GF18p3
	y3A345AFWqqa4Igrn7CFy8Wry7Kas8Ja1j9rWDGFs8A34qqa48CaykXr97Xa18Ary7Aws7
	Aw1ayanxCF4UAFgCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3qc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_tbIjqfuFe4nv
	WSU5nxnvy29KBjDU0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20V
	C2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r10
	6r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc2xSY4AK67AK6w1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1NtxUUUUU=
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 00:59:26 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5775

Merged

Regards,
Qi

On 12/16/26 15:49, Wenwen Fu via yocto-patches wrote:
> POLICY_CUSTOM_BUILDOPT takes a space-separated list of refpolicy build
> options, but EXTRA_OEMAKE passes it to make unquoted. With more than one
> option the shell splits the value: make receives only the first option
> in CUSTOM_BUILDOPT, treats the rest as goals and stops with
> "No rule to make target".
>
> Quote the value so that every option reaches the refpolicy Makefile.
>
> Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
> ---
>   recipes-security/refpolicy/refpolicy_common.inc | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
> index c9d752b..7eeaa6f 100644
> --- a/recipes-security/refpolicy/refpolicy_common.inc
> +++ b/recipes-security/refpolicy/refpolicy_common.inc
> @@ -133,7 +133,7 @@ EXTRA_OEMAKE = "NAME=${POLICY_NAME} \
>       DIRECT_INITRC=${POLICY_DIRECT_INITRC} \
>       SYSTEMD=${POLICY_SYSTEMD} \
>       MONOLITHIC=${POLICY_MONOLITHIC} \
> -    CUSTOM_BUILDOPT=${@d.getVar('POLICY_CUSTOM_BUILDOPT').strip()} \
> +    CUSTOM_BUILDOPT='${@d.getVar('POLICY_CUSTOM_BUILDOPT').strip()}' \
>       QUIET=${POLICY_QUIET} \
>       MLS_SENS=${POLICY_MLS_SENS} \
>       MLS_CATS=${POLICY_MLS_CATS} \

