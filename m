Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1703.1797555562180620993
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 16:59:22 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wDX8Pi_hCRriTkBAA--.8058S3;
	Fri, 18 Dec 2026 08:56:31 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowACXy9ZhhSRrWVkBAA--.2370S3;
	Fri, 18 Dec 2026 08:59:17 +0800 (CST)
Message-ID: <ea12c888-10e8-474a-99be-de680a36679c@cetc.com.cn>
Date: Fri, 18 Dec 2026 08:59:17 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-selinux][PATCH v2] refpolicy: build file_contexts.bin
 without precompiled regexes
To: gszalay@snap.com, Yi Zhao <yi.zhao@windriver.com>,
 Joe MacDonald <joe.macdonald@siemens.com>,
 yocto-patches@lists.yoctoproject.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
References: <20261217-lazy-regex-v2-1-9008b376917d@snap.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261217-lazy-regex-v2-1-9008b376917d@snap.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: C6CowACXy9ZhhSRrWVkBAA--.2370S3
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYFCmsj4Q0D4QABsM
X-CM-DELIVERINFO: =?B?jIATJ6c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOBuQz3erdT0CfPt0VmEH0CXzY/ed2j8m7MYRRcJsbg4f3McXrypi9SclEH3ghRAM0Fko
	g+U6bO4uNNahcWieUTOSfjBniWA0C4OrwIxiYpeP3Q5AHOc9AM6/cLSNcIMbJQ==
X-Coremail-Antispam: 1Uk129KBj93XoWxGw43Ww15ZFy5Xw4DWry5KFX_yoW5ur4fpF
	WYkwn0yF48X3WfKwnFy3W8Zr1fK3yfKa1Uu3429r1Yk34jkrn2kanxtr9rWFZxZw1Sg3yY
	yr1Fqay5Wa47ArgCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3qc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_tbIjqfuFe4nv
	WSU5nxnvy29KBjDU0xBIdaVrnRJUUUyEb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20V
	C2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_
	Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_twCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s02
	6c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF
	0_Jw1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_
	Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8NyCJUUUUU==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 00:59:26 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5776

Merged

Regards,
Qi

On 12/18/26 02:07, Gergely Szalay via B4 Relay wrote:
> From: Gergely Szalay <gszalay@snap.com>
>
> By default sefcontext_compile stores a precompiled PCRE2 regex for
> every pattern in file_contexts.bin. When a process opens a file
> labeling handle, libselinux deserializes all of them into private
> heap memory up front, including the patterns that process never
> matches against.
>
> Pass -r to sefcontext_compile in the generated semanage.conf so that
> the file context binaries are written without precompiled regexes.
> libselinux then compiles each regex lazily, the first time a lookup
> tests it. A daemon typically uses a small fraction of the patterns,
> and compiling those few is cheaper than decoding all up front.
>
> A malformed expression in an .fc file still fails the build: the
> setfiles -q -c validation step that semodule -B runs inside
> rebuild_policy compiles every regex before sefcontext_compile is
> called.
>
> Example from an aarch64 systemd image with libselinux 3.10 and an MLS
> policy with 3977 file context patterns:
>
> Anonymous memory per labeling process (private, from smaps):
>
>    process           before     after      saved
>    systemd (PID 1)   15.74 MB   13.91 MB   -1.83 MB
>    systemd-udevd      8.29 MB    5.76 MB   -2.53 MB
>    systemd-logind     4.94 MB    1.97 MB   -2.97 MB
>    total             28.97 MB   21.64 MB   -7.33 MB
>
> File context binaries (shared between processes, counted once):
>
>    file                         before    after    saved
>    file_contexts.bin            2.49 MB   254 KB   -2.24 MB
>    file_contexts.homedirs.bin    229 KB    13 KB   - 216 KB
>    total                        2.71 MB   267 KB   -2.45 MB
>
> Regexes are compiled lazily at runtime instead of at build time. A
> labeling process compiles only the few patterns it actually looks up,
> which costs less than decoding every precompiled pattern at open, so
> this is also faster.
>
> CPU cost measured on the same system (Cortex-A55 at 2 GHz, pinned to one
> core, 7 interleaved runs):
>
>    workload                          before     after      delta
>    selabel_open()                     8.7 ms     3.3 ms    -5.4 ms
>    daemon-like, 1900 lookups         92.3 ms    82.2 ms   -10.1 ms
>
> On the image above systemd-udevd used about 172 of the 3977 patterns:
> roughly 1.2 ms of lazy compilation against about 5 ms of decoding
> saved at open, so it comes out about 3.8 ms faster. This cost is paid
> once per process, and again each time the process restarts.
>
> AI-Generated: Uses Claude Code (claude-fable-5-2)
> Signed-off-by: Gergely Szalay <gszalay@snap.com>
> Reviewed-by: Etienne Cordonnier <ecordonnier@snap.com>
> ---
>   recipes-security/refpolicy/refpolicy_common.inc | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
> index c9d752b..4bc03a7 100644
> --- a/recipes-security/refpolicy/refpolicy_common.inc
> +++ b/recipes-security/refpolicy/refpolicy_common.inc
> @@ -254,7 +254,7 @@ args = -q -c \$@ \$<
>   [end]
>   [sefcontext_compile]
>   path = ${STAGING_DIR_NATIVE}${sbindir_native}/sefcontext_compile
> -args = \$@
> +args = -r \$@
>   [end]
>   
>   policy-version = ${POLICY_VERSION}
>
> ---
> base-commit: 185de71bd59bf38e7d822e146536a992aa261032
> change-id: 20261211-lazy-regex-1f64a8f7fe8f
>
> Best regards,
> --
> Gergely Szalay <gszalay@snap.com>

