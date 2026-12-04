Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2671.1796346314951732062
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 17:05:15 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wAHL9cxERJrFJAAAA--.3876S3;
	Fri, 04 Dec 2026 09:02:42 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowADnd2i_ERJrHkhJAA--.31678S2;
	Fri, 04 Dec 2026 09:05:03 +0800 (CST)
Message-ID: <696d57d3-d725-4646-b6c0-e2f80bb1e97e@cetc.com.cn>
Date: Fri, 4 Dec 2026 09:05:03 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [meta-selinux][PATCH] selinux-scripts: retain
 successful boot oneshots
To: yocto-patches@lists.yoctoproject.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
References: <20261203144535.1513357-1-wenwfu@qti.qualcomm.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261203144535.1513357-1-wenwfu@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: C6CowADnd2i_ERJrHkhJAA--.31678S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYLCmsRcB4FHgAAsK
X-CM-DELIVERINFO: =?B?PHZQoKc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoONyJppz01RY+hyxLKDryEEgWnOHUQ4zuxmNGDaeNg7+fSg76SjtprGYlDbff0AOu/Enu
	d43B7PTZzeG1PvFJGD3MzgHFr9BxHyxCH3qGAaluhdEd6CvPLbKY09y3DC5WBw==
X-Coremail-Antispam: 1Uk129KBj93XoW7urW8ur4kZF15ur18Aw4fWFX_yoW8KFW8pa
	nFya1UKr1UtFyxXr1DXF10qrWjqFZ8CFy3Cr9xGa45trykZry8Wan3GFW3GFZ8AFn7JF15
	AF40yanxu3yDGrXCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3qc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_KbIjqfuFe4nv
	WSU5nxnvy29KBjDU0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20V
	C2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j
	6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc2xSY4AK67AK6w4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UiIDcUUUUU=
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 01:05:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5667

Merged.

This also reminds me of a pending work. selinux-labeldev is not needed 
for systemd based systems. Because systemd itself will do /dev labeling. 
I'll send out a patch.

Regards,
Qi

On 12/3/26 22:45, Wenwen Fu via yocto-patches wrote:
> The selinux-autorelabel and selinux-labeldev services are boot-time
> oneshots wanted by sysinit.target. Without RemainAfterExit, they return
> to inactive after a successful run. If sysinit.target is still pending,
> a later start transaction requiring it can enqueue these dependencies
> again, rerunning work already completed during the same boot. Repeated
> starts can hit the service start limit even when the scripts exit with
> zero.
>
> Set RemainAfterExit=yes for both services so successful completion is
> kept as active (exited), preventing later start requests from rerunning
> the scripts. Explicit restarts still run them again.
>
> Assisted-by: Codex:GPT-6
> Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
> ---
>   .../selinux-autorelabel/selinux-autorelabel.service              | 1 +
>   .../selinux-scripts/selinux-labeldev/selinux-labeldev.service    | 1 +
>   2 files changed, 2 insertions(+)
>
> diff --git a/recipes-security/selinux-scripts/selinux-autorelabel/selinux-autorelabel.service b/recipes-security/selinux-scripts/selinux-autorelabel/selinux-autorelabel.service
> index 3c2a576..54dd844 100644
> --- a/recipes-security/selinux-scripts/selinux-autorelabel/selinux-autorelabel.service
> +++ b/recipes-security/selinux-scripts/selinux-autorelabel/selinux-autorelabel.service
> @@ -5,6 +5,7 @@ Before=sysinit.target
>   
>   [Service]
>   Type=oneshot
> +RemainAfterExit=yes
>   ExecStart=/usr/bin/selinux-autorelabel.sh
>   
>   [Install]
> diff --git a/recipes-security/selinux-scripts/selinux-labeldev/selinux-labeldev.service b/recipes-security/selinux-scripts/selinux-labeldev/selinux-labeldev.service
> index 96142a3..3f061ad 100644
> --- a/recipes-security/selinux-scripts/selinux-labeldev/selinux-labeldev.service
> +++ b/recipes-security/selinux-scripts/selinux-labeldev/selinux-labeldev.service
> @@ -5,6 +5,7 @@ Before=sysinit.target
>   
>   [Service]
>   Type=oneshot
> +RemainAfterExit=yes
>   ExecStart=/usr/bin/selinux-labeldev.sh
>   
>   [Install]

