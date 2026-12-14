Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.66402.1797212027234896311
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 13 Dec 2026 17:33:47 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wDn78fTRh9rLVECAA--.7337S3;
	Mon, 14 Dec 2026 09:31:00 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAB3umpvRx9rFQVXAA--.2929S2;
	Mon, 14 Dec 2026 09:33:35 +0800 (CST)
Message-ID: <d4eadbce-fae3-438d-a6cd-5478b1161701@cetc.com.cn>
Date: Mon, 14 Dec 2026 09:33:27 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [PATCH meta-selinux] refpolicy: build
 file_contexts.bin without precompiled regexes
To: yocto-patches@lists.yoctoproject.org
Cc: ecordonnier@snap.com, joe.macdonald@siemens.com, yi.zhao@windriver.com,
 Gergely Szalay <gszalay@snap.com>
References: <20261211-lazy-regex-v1-1-2312d8ebd9cb@snap.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261211-lazy-regex-v1-1-2312d8ebd9cb@snap.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: C6CowAB3umpvRx9rFQVXAA--.2929S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYACmseoO0BmQADsu
X-CM-DELIVERINFO: =?B?D2flYqc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOChY5TDxb8V/J8ZyqMAlpTKJCWYNodCTEwJve/Yih3nCuvlg3HN7av17L56TfFo3iwHj
	ikwtp6+QjiK1F5NeW9ai4Gsjx66XCZ9d1e33l4kgEhJPOAaV/C3V6jHLtrrNWQ==
X-Coremail-Antispam: 1Uk129KBj93XoWxWr1kAFyfArWrXr4xJw17CFX_yoWrXFWrpF
	4jk390yF4jqr1Iyws2y3W0vr18Ka9Ivay3Z34UKr17Ca4jkFn7Kanxtry7WFZ8Zw1Sk3yj
	yF1Ut34rW3W8C3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3qc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_KbIjqfuFe4nv
	WSU5nxnvy29KBjDU0xBIdaVrnRJUUUkCb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20V
	C2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	JVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxkIecxEwVAFwVWkMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuY
	vjxUzv38DUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 01:33:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5748

Looks like a very good change!

I have a question:
The commit message used the word 'trade-off', but from the workload data 
you pasted, it looks like that things are faster.

So this patch not only reduces runtime memory but also makes things run 
faster?

Regards,
Qi

On 12/11/26 18:20, Gergely Szalay via yocto-patches wrote:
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
> The trade-off is that regexes are compiled at runtime instead of at
> build time. CPU cost measured on the same system (Cortex-A55 at
> 2 GHz, pinned to one core, 7 interleaved runs):
>
>    workload                          before     after      delta
>    selabel_open()                     8.7 ms     3.3 ms    -5.4 ms
>    daemon-like, 1900 lookups         92.3 ms    82.2 ms   -10.1 ms
>    bulk relabel-like, 30k lookups    2620 ms    2610 ms     -10 ms
>
> Compiling one regex takes about 7.25 us, so the worst case, a process
> that ends up compiling all 3977 patterns, is bounded at about 29 ms
> once per process, against about 5 ms of decoding saved at open. On
> the image above systemd-udevd used about 172 of the 3977 patterns.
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
>
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5741): https://lists.yoctoproject.org/g/yocto-patches/message/5741
> Mute This Topic: https://lists.yoctoproject.org/mt/122710011/10573603
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/15343253/10573603/1695603168/xyzzy [chenqi_hycx@cetc.com.cn]
> -=-=-=-=-=-=-=-=-=-=-=-

