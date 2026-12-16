Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11045.1797429690561894519
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 06:01:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=d3msHeHz;
 spf=pass (domain: snapchat.com, ip: 209.85.167.54, mailfrom: gszalay@snapchat.com)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1867892e87.1
        for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 06:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429689; cv=none;
        d=google.com; s=arc-20260327;
        b=AfBYtvC9P8e6nNZHUc61Q6AlOT4OStXs6PqppN0h1uUszIKQyyNmhv5YFetQ2tVMVq
         V56h9W0E+DJlt30wcoPF3OQagespySih4tBRMEFKN1CN3t59yxwyTiph2W2+8r+mFaWR
         PkAC4EQwl4YArS2eP1Y6jkXca2AjyM38BlvxRmhqe6YhEJYeeo2Dth1n3H7fNiT8DkkN
         L1/3lGlvYUaViUBfDqRcC4KQ1QqGg4s9SQYcde6uxKgbX7p9EJ2sADrYC/hA9UcVSOX3
         9ZlN190r1UqTXkgCMoG/FlqpRvVnn02jkCX3H/yy9NX7jnE3pXAHlhlwDtB4QbyKingz
         jIpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rk+qZSLj7jGQqGWig+lMT30LKAZX+slGUb2irDAfUwU=;
        fh=61HOBPhwGQgaXc76JoM0CMnWuHkgfZFOuekJul3FjBg=;
        b=etxqkC69c2/SVOyacQbJoPiKRO76uKcyKWYh6RLemgXOIG4TDJqYHP8mKZwP7dxXmc
         gP++avDpcrSSXZhUVVbZcXGxmr22G75wHN/l5Gpah+rfV/04VgD94frG/GxcqW+Pv64F
         2NVyXp77Ue7Vc53pddEnAIpfZ1NJaCx1oCNHg5ZSINgFD4TZgNtgOWZ0E3bMZ66mI5XR
         A3IGUmz6x8Tuq1ARhoz5DyC+bas+rvafhMx83BLlvaGcjvEjAraect8KjhuoW3if/CCW
         pm8bQcsALeLk0AovnheV5Q1ExUoA4AO9vSv9MKp13exSL8faT+4iqrYRm1hNmfQoFT6p
         CVxw==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797429689; x=1798034489; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rk+qZSLj7jGQqGWig+lMT30LKAZX+slGUb2irDAfUwU=;
        b=d3msHeHzUpnhX56hWkPJilAw7AYZuBLxWZB/H/9KCZdrY9gsFKppQsZuB3P1Dvljdy
         LMUBoP87ZreCfJa8RbrztUvddDhjekK2NfMUKk8uKULHIURjVNf64Qk4kdVmAi4Z8T7O
         DTWpp+Q/HCPCNvxUNQA6MWWf7wQOBc3DEx+YY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429689; x=1798034489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rk+qZSLj7jGQqGWig+lMT30LKAZX+slGUb2irDAfUwU=;
        b=2xcZ1Zn5y7lr2Lf9Ty23b4cCmJtdp5Vf1zdMZA1kT3pmh9J9GFPoDGRNuaQ7ipuSMt
         3+ABk1npidf3TZx+43WrwvF2bnvaZ8G6kqlDtazLpVul7RKdWCvmi+lPBo6k3aXqndeG
         wRAL/k0rkMgu/5JhAqB9cRn+wt0IdUtMg7xM4LiZOe9yYq7qifxmFGswKk4fEqkpmzDE
         W13xX8eNeEC/gHaCpGUlT7eMt1M2Fu/p2/IfJMBepq69qMQ2c+0NVSVN8g9MgG69Po7D
         RcoN8bnYUEGOLibD/+0vkAGVPQJNful+rdkEGCCOVc7hZBStj7J+qRbghmZgyVgIATzJ
         eLvA==
X-Gm-Message-State: AB4q+uHuJ8ff3K5l0hY05p72xiRVrdQkDYeaJBn/dR5SgPjOh0v+o/lh
	xOZcWwnbCAnIgiqXYbLjPJWX/iqwvI8MulUPHNsv3BVUWmlcOaZTt2ywWG4JDtbIRVdgQmbHekS
	MXpVknkJIk+P3H4Eo33I0ShXgYyo1/GXjiHXY27fzIQ==
X-Gm-Gg: AZFdTZf7ezwrw2pm+Lzi5AmD8L3jNEz99hJZgS7h6fkjY+YypzinimRcmCs/HthhPYq
	qTD8SsusTVWZAN3e5j1hWlECdBMvrZ5LD68pgWwqEdzdyTEux8Svqvc6H+g4mbN3qdjUQa4bJ/4
	f09NXRwVTkL8r6iCcAJk78jl/ZOBMgoTLMpn3ppBIqz1TjEbfVhG7uP5P7n8z+UhtmsKgETfx4a
	8OEfF+quBk6eaotO4QadTFLCnZxdi5/CkuTPq6qnMC4556ST/7deNynzIswI2KFM0+G6Mw/oPUg
	WV0N9AbtzoDAE6GYY3EXm2Oqr0QeUeriygPy0PbaW9mvKg6feifrdeC6CWWQBlIMcdz90cRCLi8
	1jrP4Wd32Ug6at8lWUAY6wgo9mZ5CBH8ZFUZ2e5znGRKK+dpFTDqstf68roechZmDSVUnPOkTgI
	iCP/FpzHGELeAZzlf44ik=
X-Received: by 2002:a05:6512:6285:b0:5c3:9cdc:edd0 with SMTP id
 2adb3069b0e04-5c54dd2a536mr633877e87.27.1797429688239; Wed, 16 Dec 2026
 06:01:28 -0800 (PST)
MIME-Version: 1.0
References: <20261211-lazy-regex-v1-1-2312d8ebd9cb@snap.com> <d4eadbce-fae3-438d-a6cd-5478b1161701@cetc.com.cn>
In-Reply-To: <d4eadbce-fae3-438d-a6cd-5478b1161701@cetc.com.cn>
From: gszalay@snapchat.com
Date: Wed, 16 Dec 2026 15:01:17 +0100
X-Gm-Features: Aa3M54o22-q_RiMc3smTV-rnu9QNd6z12G34NDn-_nRvrqmzKyAtRCvRz2yI3kA
Message-ID: <CAMQwA8a8V1t1M7op3NGEAx9TVhUSc6S9ZpnETQLRVe8b_ytZpg@mail.gmail.com>
Subject: Re: [yocto-patches] [PATCH meta-selinux] refpolicy: build file_contexts.bin without precompiled regexes
To: Chen Qi <chenqi_hycx@cetc.com.cn>
Cc: yocto-patches@lists.yoctoproject.org, ecordonnier@snap.com, 
	joe.macdonald@siemens.com, yi.zhao@windriver.com
Content-Type: multipart/alternative; boundary="00000000000013b8a20662c0b6b4"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 14:56:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5764

--00000000000013b8a20662c0b6b4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Qi,

Thanks for the review!

Yes, on the workloads I measured it is faster and smaller. To clarify the
CPU cost, per labeling process:
- Typical case (e.g. ~170 of 3977 patterns used): 5 ms saved in
selabel_open(), +1.2 ms of lazy regex compilation, so about 3.8 ms faster.
- Worst case (nearly all ~4000 patterns used): 5 ms saved in
selabel_open(), +29 ms of compilation, so about 24 ms slower.
The CPU cost is incurred again by each restarted process.

If you think "trade-off" is misleading, I'm happy to reword it and update
the patch.

Regards,
Gergely

On Mon, Dec 14, 2026 at 2:33=E2=80=AFAM Chen Qi <chenqi_hycx@cetc.com.cn> w=
rote:

> Looks like a very good change!
>
> I have a question:
> The commit message used the word 'trade-off', but from the workload data
> you pasted, it looks like that things are faster.
>
> So this patch not only reduces runtime memory but also makes things run
> faster?
>
> Regards,
> Qi
>
> On 12/11/26 18:20, Gergely Szalay via yocto-patches wrote:
> > From: Gergely Szalay <gszalay@snap.com>
> >
> > By default sefcontext_compile stores a precompiled PCRE2 regex for
> > every pattern in file_contexts.bin. When a process opens a file
> > labeling handle, libselinux deserializes all of them into private
> > heap memory up front, including the patterns that process never
> > matches against.
> >
> > Pass -r to sefcontext_compile in the generated semanage.conf so that
> > the file context binaries are written without precompiled regexes.
> > libselinux then compiles each regex lazily, the first time a lookup
> > tests it. A daemon typically uses a small fraction of the patterns,
> > and compiling those few is cheaper than decoding all up front.
> >
> > A malformed expression in an .fc file still fails the build: the
> > setfiles -q -c validation step that semodule -B runs inside
> > rebuild_policy compiles every regex before sefcontext_compile is
> > called.
> >
> > Example from an aarch64 systemd image with libselinux 3.10 and an MLS
> > policy with 3977 file context patterns:
> >
> > Anonymous memory per labeling process (private, from smaps):
> >
> >    process           before     after      saved
> >    systemd (PID 1)   15.74 MB   13.91 MB   -1.83 MB
> >    systemd-udevd      8.29 MB    5.76 MB   -2.53 MB
> >    systemd-logind     4.94 MB    1.97 MB   -2.97 MB
> >    total             28.97 MB   21.64 MB   -7.33 MB
> >
> > File context binaries (shared between processes, counted once):
> >
> >    file                         before    after    saved
> >    file_contexts.bin            2.49 MB   254 KB   -2.24 MB
> >    file_contexts.homedirs.bin    229 KB    13 KB   - 216 KB
> >    total                        2.71 MB   267 KB   -2.45 MB
> >
> > The trade-off is that regexes are compiled at runtime instead of at
> > build time. CPU cost measured on the same system (Cortex-A55 at
> > 2 GHz, pinned to one core, 7 interleaved runs):
> >
> >    workload                          before     after      delta
> >    selabel_open()                     8.7 ms     3.3 ms    -5.4 ms
> >    daemon-like, 1900 lookups         92.3 ms    82.2 ms   -10.1 ms
> >    bulk relabel-like, 30k lookups    2620 ms    2610 ms     -10 ms
> >
> > Compiling one regex takes about 7.25 us, so the worst case, a process
> > that ends up compiling all 3977 patterns, is bounded at about 29 ms
> > once per process, against about 5 ms of decoding saved at open. On
> > the image above systemd-udevd used about 172 of the 3977 patterns.
> >
> > AI-Generated: Uses Claude Code (claude-fable-5-2)
> > Signed-off-by: Gergely Szalay <gszalay@snap.com>
> > Reviewed-by: Etienne Cordonnier <ecordonnier@snap.com>
> > ---
> >   recipes-security/refpolicy/refpolicy_common.inc | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/recipes-security/refpolicy/refpolicy_common.inc
> b/recipes-security/refpolicy/refpolicy_common.inc
> > index c9d752b..4bc03a7 100644
> > --- a/recipes-security/refpolicy/refpolicy_common.inc
> > +++ b/recipes-security/refpolicy/refpolicy_common.inc
> > @@ -254,7 +254,7 @@ args =3D -q -c \$@ \$<
> >   [end]
> >   [sefcontext_compile]
> >   path =3D ${STAGING_DIR_NATIVE}${sbindir_native}/sefcontext_compile
> > -args =3D \$@
> > +args =3D -r \$@
> >   [end]
> >
> >   policy-version =3D ${POLICY_VERSION}
> >
> > ---
> > base-commit: 185de71bd59bf38e7d822e146536a992aa261032
> > change-id: 20261211-lazy-regex-1f64a8f7fe8f
> >
> > Best regards,
> > --
> > Gergely Szalay <gszalay@snap.com>
> >
> >
> >
> >=20
>
>

--00000000000013b8a20662c0b6b4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi Qi,<br><br>Thanks for the review!<br><=
br>Yes, on the workloads I measured it is faster and smaller. To clarify th=
e CPU cost, per labeling process:<br>- Typical case (e.g. ~170 of 3977 patt=
erns used): 5 ms saved in selabel_open(), +1.2 ms of lazy regex compilation=
, so about 3.8 ms faster.<br>- Worst case (nearly all ~4000 patterns used):=
 5 ms saved in selabel_open(), +29 ms of compilation, so about 24 ms slower=
. <br>The CPU cost is incurred again by each restarted process.<br><br>If y=
ou think &quot;trade-off&quot; is misleading, I&#39;m happy to reword it an=
d update the patch.<br><br>Regards,<br>Gergely<br></div><br><div class=3D"g=
mail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On =
Mon, Dec 14, 2026 at 2:33=E2=80=AFAM Chen Qi &lt;<a href=3D"mailto:chenqi_h=
ycx@cetc.com.cn">chenqi_hycx@cetc.com.cn</a>&gt; wrote:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">Looks like a very good change!<br>
<br>
I have a question:<br>
The commit message used the word &#39;trade-off&#39;, but from the workload=
 data <br>
you pasted, it looks like that things are faster.<br>
<br>
So this patch not only reduces runtime memory but also makes things run <br=
>
faster?<br>
<br>
Regards,<br>
Qi<br>
<br>
On 12/11/26 18:20, Gergely Szalay via yocto-patches wrote:<br>
&gt; From: Gergely Szalay &lt;<a href=3D"mailto:gszalay@snap.com" target=3D=
"_blank">gszalay@snap.com</a>&gt;<br>
&gt;<br>
&gt; By default sefcontext_compile stores a precompiled PCRE2 regex for<br>
&gt; every pattern in file_contexts.bin. When a process opens a file<br>
&gt; labeling handle, libselinux deserializes all of them into private<br>
&gt; heap memory up front, including the patterns that process never<br>
&gt; matches against.<br>
&gt;<br>
&gt; Pass -r to sefcontext_compile in the generated semanage.conf so that<b=
r>
&gt; the file context binaries are written without precompiled regexes.<br>
&gt; libselinux then compiles each regex lazily, the first time a lookup<br=
>
&gt; tests it. A daemon typically uses a small fraction of the patterns,<br=
>
&gt; and compiling those few is cheaper than decoding all up front.<br>
&gt;<br>
&gt; A malformed expression in an .fc file still fails the build: the<br>
&gt; setfiles -q -c validation step that semodule -B runs inside<br>
&gt; rebuild_policy compiles every regex before sefcontext_compile is<br>
&gt; called.<br>
&gt;<br>
&gt; Example from an aarch64 systemd image with libselinux 3.10 and an MLS<=
br>
&gt; policy with 3977 file context patterns:<br>
&gt;<br>
&gt; Anonymous memory per labeling process (private, from smaps):<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 process=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0before=C2=
=A0 =C2=A0 =C2=A0after=C2=A0 =C2=A0 =C2=A0 saved<br>
&gt;=C2=A0 =C2=A0 systemd (PID 1)=C2=A0 =C2=A015.74 MB=C2=A0 =C2=A013.91 MB=
=C2=A0 =C2=A0-1.83 MB<br>
&gt;=C2=A0 =C2=A0 systemd-udevd=C2=A0 =C2=A0 =C2=A0 8.29 MB=C2=A0 =C2=A0 5.=
76 MB=C2=A0 =C2=A0-2.53 MB<br>
&gt;=C2=A0 =C2=A0 systemd-logind=C2=A0 =C2=A0 =C2=A04.94 MB=C2=A0 =C2=A0 1.=
97 MB=C2=A0 =C2=A0-2.97 MB<br>
&gt;=C2=A0 =C2=A0 total=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A028.9=
7 MB=C2=A0 =C2=A021.64 MB=C2=A0 =C2=A0-7.33 MB<br>
&gt;<br>
&gt; File context binaries (shared between processes, counted once):<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 file=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0before=C2=A0 =C2=A0 after=C2=A0 =C2=
=A0 saved<br>
&gt;=C2=A0 =C2=A0 file_contexts.bin=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 2.49 MB=C2=A0 =C2=A0254 KB=C2=A0 =C2=A0-2.24 MB<br>
&gt;=C2=A0 =C2=A0 file_contexts.homedirs.bin=C2=A0 =C2=A0 229 KB=C2=A0 =C2=
=A0 13 KB=C2=A0 =C2=A0- 216 KB<br>
&gt;=C2=A0 =C2=A0 total=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2.71 MB=C2=A0 =C2=A0267 KB=C2=A0 =C2=A0-2.4=
5 MB<br>
&gt;<br>
&gt; The trade-off is that regexes are compiled at runtime instead of at<br=
>
&gt; build time. CPU cost measured on the same system (Cortex-A55 at<br>
&gt; 2 GHz, pinned to one core, 7 interleaved runs):<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 workload=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 before=C2=A0 =C2=A0 =C2=A0after=
=C2=A0 =C2=A0 =C2=A0 delta<br>
&gt;=C2=A0 =C2=A0 selabel_open()=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A08.7 ms=C2=A0 =C2=A0 =C2=A03.3 ms=C2=A0 =
=C2=A0 -5.4 ms<br>
&gt;=C2=A0 =C2=A0 daemon-like, 1900 lookups=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A092.3 ms=C2=A0 =C2=A0 82.2 ms=C2=A0 =C2=A0-10.1 ms<br>
&gt;=C2=A0 =C2=A0 bulk relabel-like, 30k lookups=C2=A0 =C2=A0 2620 ms=C2=A0=
 =C2=A0 2610 ms=C2=A0 =C2=A0 =C2=A0-10 ms<br>
&gt;<br>
&gt; Compiling one regex takes about 7.25 us, so the worst case, a process<=
br>
&gt; that ends up compiling all 3977 patterns, is bounded at about 29 ms<br=
>
&gt; once per process, against about 5 ms of decoding saved at open. On<br>
&gt; the image above systemd-udevd used about 172 of the 3977 patterns.<br>
&gt;<br>
&gt; AI-Generated: Uses Claude Code (claude-fable-5-2)<br>
&gt; Signed-off-by: Gergely Szalay &lt;<a href=3D"mailto:gszalay@snap.com" =
target=3D"_blank">gszalay@snap.com</a>&gt;<br>
&gt; Reviewed-by: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@snap=
.com" target=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 =C2=A0recipes-security/refpolicy/refpolicy_common.inc | 2 +-<br>
&gt;=C2=A0 =C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes=
-security/refpolicy/refpolicy_common.inc<br>
&gt; index c9d752b..4bc03a7 100644<br>
&gt; --- a/recipes-security/refpolicy/refpolicy_common.inc<br>
&gt; +++ b/recipes-security/refpolicy/refpolicy_common.inc<br>
&gt; @@ -254,7 +254,7 @@ args =3D -q -c \$@ \$&lt;<br>
&gt;=C2=A0 =C2=A0[end]<br>
&gt;=C2=A0 =C2=A0[sefcontext_compile]<br>
&gt;=C2=A0 =C2=A0path =3D ${STAGING_DIR_NATIVE}${sbindir_native}/sefcontext=
_compile<br>
&gt; -args =3D \$@<br>
&gt; +args =3D -r \$@<br>
&gt;=C2=A0 =C2=A0[end]<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0policy-version =3D ${POLICY_VERSION}<br>
&gt;<br>
&gt; ---<br>
&gt; base-commit: 185de71bd59bf38e7d822e146536a992aa261032<br>
&gt; change-id: 20261211-lazy-regex-1f64a8f7fe8f<br>
&gt;<br>
&gt; Best regards,<br>
&gt; --<br>
&gt; Gergely Szalay &lt;<a href=3D"mailto:gszalay@snap.com" target=3D"_blan=
k">gszalay@snap.com</a>&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; <br>
<br>
</blockquote></div></div>

--00000000000013b8a20662c0b6b4--
