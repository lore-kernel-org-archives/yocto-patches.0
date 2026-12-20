Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.40744.1797810883245771756
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 20 Dec 2026 15:54:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=LR00ujvi;
 spf=pass (domain: snapchat.com, ip: 209.85.221.52, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efce145bd7so260870f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 15:54:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797810882; cv=none;
        d=google.com; s=arc-20260327;
        b=JPd1TH2A9DgQ3nHJfDCch8GAdMhF5qxEflmLkDm99AupL1WLksWjUlwYw6UhKPMaJG
         YT7lUBrH56GPV1Gn0EUD5OK8C+UjuAqLArN68ctS3uf9NbdLUsfCM4r0l9Ys04cnPeOn
         Ku80XsNl+SsLEkhPTRc9ugZusMBysHZT2vGhyUmIoCfvrBRx3Spf8r3BMQS420yzJyYL
         Tj5SyQi0tA/XISTwUy/trfThiwpST1F+yfI95bb/cPelyBWZVDOpPEjr78QGmC36ifzx
         Sq4S+HUo5iGTAZzmYh6R/+FM6Yjj3tJm7pLNgnr5tkl0MBmlx+OjRRUzL14nP6zTPIm+
         HGxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZOvVP3GPsexDXx3NLz9V1dqiTjaWbMRCSj7VGIEDCDA=;
        fh=/MH4wvhPUtbRPiZV7Tvq3PiOTTSvYSOpadHYMgLRw3c=;
        b=hEKoa2M55fg+iQQSNxelsgxc32aMlwVClrBmdIKoGRC+VCH+bZoVSG2M9clQ0kplN+
         Q8Y8zzjmUO+/B0ePgek7hjuRjB9LjcfUW45uJXHfdpB7R3EYzdybX69vnYIW9qokVZil
         Zt6ikwk249MPVsaky5dJoE2EBMnlQZshTxr8X2phqQsKv6zBCNDw9d7ukRUHkgDr1eto
         q5s44R+TMtIaRlXsBjcKUme/K1rUdureX3ekk/NXFm75OsWpwKTeRxmyPZLFCeD4qGeI
         Kg7O9vRpCSA9x2cgr7Z0zcu370e5BVej4pJMjtMo3uUm8+miWrVF4FjcpKCPOk6L80EA
         ndvA==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797810882; x=1798415682; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOvVP3GPsexDXx3NLz9V1dqiTjaWbMRCSj7VGIEDCDA=;
        b=LR00ujvijwr4ZoRBaHMiWcntR2FOgqxWiQTGyNOyN/tBd9IuN5qoTY32CSOUytGh9U
         ahYxzgv39jGX9IdCwvvoItUS0QTq1z26W1BBwygxu4YwcwPerjFBgYuziLsVFPDihywz
         aQ8a+0LsHt0vKFABxFtws8Mhp4BkxYmUVCpqU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810882; x=1798415682;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZOvVP3GPsexDXx3NLz9V1dqiTjaWbMRCSj7VGIEDCDA=;
        b=BM3FY8xRjrQmGvl7QHTHdeKTs++1MXaqepCF+MLFIqne8sv89wO9w7GG2mu1yswQT1
         fX1jMrZgLwhB6GwbeKNhTuQ7EY1+zHlDv9GawARRmx7ZGjwQqkFlXinBk71rXr18nejs
         Ml9fbP9PByZdRqytRa+esBJlUDXNI/q+1en+kaqNNu/FSUnTkh5zGL0RwTFHty4BtiP9
         AnkJ4v6zr9SJhTW6TZUCli613aiRV7Hcxdi1idrayTIhBJIHvyfDQtftnjGBJeRdFe5r
         PPD2o4jCVZA7pjfwfjup+Jrp2x6Qzf3RNpujUhaPJcFpJhWXg0Jz7fs0JPZjPdRjOK56
         5qEg==
X-Gm-Message-State: AB4q+uGe/0V2EZBk3/FQyh0yL7+2bChYAu9spzT6NeuX+lCZpd/pCcRK
	qR6Z//qW8YapP6PfAyN8pDMvgpSss2v9IKMdYhp+fk5IoZvsgGPfaqYZZ3cw+fgvip/l+cTZpTD
	2fYTT0b1fMsY/GSMlv051GHhRyD/LKvlY1scH2oaeaw==
X-Gm-Gg: AZFdTZdxKyY8ngTgTCx4130huMjQKtjPVaBg+rKfQdlyIOy9wzKRxuPbxAdaMRpwqhE
	TF1OXOGjWuHh22PxITMrW5ZckqlZWZ6eLd+4RU/rL0vfzd3ZNU5iCX80S8ZuDhXp2r33ezuYWSa
	HcUIlI1NjVeBlMH1Y/lJAZoYdU5na9FZe6tf1IV63GIG0hP5oMuruEIOaJPePfu9ZLbSSCFL1N8
	OldesIT752tGBgs1wspWN8i6kf+3DevNuto2CyTzgjVsGzg4quUNYaPXCE3O0jCnFvifUz7kFGQ
	oHJcLqJxucuHTC6lPVqvd3lJTy/g56y5G1KxKCr7DbixS7b6Z+RiByG1rqpx2rWAwcROiuxivbE
	hYU+6S9rfzUWQC0pHRSyjcB5w7yEYnPHWrHZ3MYE97B6WCgbo0bBxTorl3tIsOj6yUFgzdh+yZB
	uUAOUFTTweysJakxLmIJFgyb+Vk5DLBJ6Jkj6cF9BP1xlm3d4iHw==
X-Received: by 2002:a5d:5c83:0:b0:4ef:ce18:ac83 with SMTP id
 ffacd0b85a97d-4efce18af5emr2937565f8f.51.1797810881566; Sun, 20 Dec 2026
 15:54:41 -0800 (PST)
MIME-Version: 1.0
References: <20261220224217.28048-1-ecordonnier@snap.com> <415c5dd5a6e48508ca8e5f4b73cc02ba5f169b1a.camel@linuxfoundation.org>
In-Reply-To: <415c5dd5a6e48508ca8e5f4b73cc02ba5f169b1a.camel@linuxfoundation.org>
From: Etienne Cordonnier <ecordonnier@snap.com>
Date: Mon, 21 Dec 2026 00:54:30 +0100
X-Gm-Features: Aa3M54oga_4e4N80qPLw-o_MnzziI7SORg8pdiBAteiR3qKlpiQqaTN8OWgKwcg
Message-ID: <CAHUKmYY=6gOqFcujeEm-jujcRBcP0yifXno21KPtxOoLx9S-9w@mail.gmail.com>
Subject: Re: [yocto-patches] [PATCH] pseudo_client: Resolve empty and null
 *at() paths naming a descriptor
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: yocto-patches@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="000000000000f846e506631976b8"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 23:54:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5788

--000000000000f846e506631976b8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Richard,

I'm not sure I understand your reply.

If I understand correctly, you're saying that pseudo needs rust coreutils
to call libc and avoid raw syscalls to work correctly.

However, I think my patch is necessary even without any raw syscall, and
even if pseudo intercept all libc calls correctly.

Even a perfectly tracked fd (opened through pseudo's own open() wrapper)
still produces "couldn't allocate absolute path for 'null' because
base_path() never handles a NULL path as the descriptor.

I can work on switching uutil coreutils's rustix configuration to
"use-libc" so that the open() call isn't made using a raw syscall, however
I think this pseudo patch is orthogonal to that change and is needed anyway=
.

=C3=89tienne

On Mon, Dec 21, 2026 at 12:00=E2=80=AFAM Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

> On Sun, 2026-12-20 at 23:42 +0100, Etienne Cordonnier via yocto-patches
> wrote:
> > From: Etienne Cordonnier <ecordonnier@snap.com>
> >
> > An *at() call with an empty path and AT_EMPTY_PATH names dirfd itself,
> > and the kernel also accepts a null path for statx() with the same
> > meaning; statx(2) documents this as valid since Linux 6.11. Rust
> > programs use it for the metadata of an open file, and they may open
> > their files with raw syscalls the wrappers never see, so the descriptor
> > table has no path for the descriptor. pseudo then printed "couldn't
> > allocate absolute path" for every such call and left the database
> > lookup without a path.
> >
> > Reported from the uutils side as
> > https://github.com/uutils/coreutils/issues/9288 .
> >
> > Treat a null statx path like an empty one in the generated wrapper, and
> > resolve an empty path on an untracked descriptor through the kernel's
> > own name for it, /proc/self/fd/<dirfd>; a file with no remaining links
> > is still treated as unknown, as its reported path no longer names it.
> > Unlike passing the call through untouched, the database lookup still
> > happens, so fake metadata keeps applying to stats by descriptor.
> >
> > Verified with the new test-at-empty-path and the full suite.
> >
> > [YOCTO #16075]
>
> I wish it was this simple.
>
> Pseudo relies on being able to intercept the glibc calls (and
> occasionally syscalls). If it doesn't/can't, it won't work.
>
> I appreciate in this case, you can hack it to work out the missing fd,
> but there is nothing to say that the rust program is reading/writing
> things without seeing pseudos user/groups/modes. That means there are
> paths where things are likely escaping and those will be sourcess of
> the next bug reports.
>
> The missing fds get flagged as a warning of problems but this doesn't
> fix the underlying issue and I'm not sure it is a good idea to even
> pretend that it does.
>
> Cheers,
>
> Richard
>
>

--000000000000f846e506631976b8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Richard,<br><br>I&#39;m not sure I understand your repl=
y.<br><br>If I understand correctly, you&#39;re saying that pseudo needs ru=
st coreutils to call libc and avoid raw syscalls to work correctly.<br><br>=
However, I think my patch is necessary even without any raw syscall, and ev=
en if pseudo intercept all libc calls correctly.<br><br>Even a perfectly tr=
acked fd (opened through pseudo&#39;s own open() wrapper) still produces &q=
uot;couldn&#39;t allocate absolute path for &#39;null&#39; because base_pat=
h() never handles a NULL path as the descriptor.<br><br>I can work on switc=
hing uutil=C2=A0coreutils&#39;s rustix configuration to &quot;use-libc&quot=
; so that the open() call isn&#39;t made using a raw syscall, however I thi=
nk this pseudo patch is orthogonal to that change and is needed anyway.<br>=
<br>=C3=89tienne</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Mon, Dec 21, 2026 at 12:00=E2=80=AFAM Richard Purdie &lt=
;<a href=3D"mailto:richard.purdie@linuxfoundation.org" target=3D"_blank">ri=
chard.purdie@linuxfoundation.org</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">On Sun, 2026-12-20 at 23:42 +0100, Etienne=
 Cordonnier via yocto-patches wrote:<br>
&gt; From: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@snap.com" t=
arget=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt; <br>
&gt; An *at() call with an empty path and AT_EMPTY_PATH names dirfd itself,=
<br>
&gt; and the kernel also accepts a null path for statx() with the same<br>
&gt; meaning; statx(2) documents this as valid since Linux 6.11. Rust<br>
&gt; programs use it for the metadata of an open file, and they may open<br=
>
&gt; their files with raw syscalls the wrappers never see, so the descripto=
r<br>
&gt; table has no path for the descriptor. pseudo then printed &quot;couldn=
&#39;t<br>
&gt; allocate absolute path&quot; for every such call and left the database=
<br>
&gt; lookup without a path.<br>
&gt; <br>
&gt; Reported from the uutils side as<br>
&gt; <a href=3D"https://github.com/uutils/coreutils/issues/9288" rel=3D"nor=
eferrer" target=3D"_blank">https://github.com/uutils/coreutils/issues/9288<=
/a> .<br>
&gt; <br>
&gt; Treat a null statx path like an empty one in the generated wrapper, an=
d<br>
&gt; resolve an empty path on an untracked descriptor through the kernel&#3=
9;s<br>
&gt; own name for it, /proc/self/fd/&lt;dirfd&gt;; a file with no remaining=
 links<br>
&gt; is still treated as unknown, as its reported path no longer names it.<=
br>
&gt; Unlike passing the call through untouched, the database lookup still<b=
r>
&gt; happens, so fake metadata keeps applying to stats by descriptor.<br>
&gt; <br>
&gt; Verified with the new test-at-empty-path and the full suite.<br>
&gt; <br>
&gt; [YOCTO #16075]<br>
<br>
I wish it was this simple.<br>
<br>
Pseudo relies on being able to intercept the glibc calls (and<br>
occasionally syscalls). If it doesn&#39;t/can&#39;t, it won&#39;t work.<br>
<br>
I appreciate in this case, you can hack it to work out the missing fd,<br>
but there is nothing to say that the rust program is reading/writing<br>
things without seeing pseudos user/groups/modes. That means there are <br>
paths where things are likely escaping and those will be sourcess of<br>
the next bug reports.<br>
<br>
The missing fds get flagged as a warning of problems but this doesn&#39;t<b=
r>
fix the underlying issue and I&#39;m not sure it is a good idea to even<br>
pretend that it does.<br>
<br>
Cheers,<br>
<br>
Richard<br>
<br>
</blockquote></div>

--000000000000f846e506631976b8--
