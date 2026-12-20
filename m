Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39738.1797807632243055558
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 20 Dec 2026 15:00:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=icMiFMej;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso30592315e9.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 15:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797807631; x=1798412431; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GoX1MxWnharEufaMXDHDE/hTHx0tJXyLA/B02Y3nuD8=;
        b=icMiFMejJrAr1QI97akpis/coJLAywkg07eaXhRwLZcikv6DVeO6eCoUx4zfhw612B
         XJJrwTjxeMn8Uyb1EgIy0LT436z9AwoEafOsPZklQZhvjVOWVMXIDuPbvyvecGGt/jN8
         1o5UAq8Xmb8/pxUJXE3QE3DnydUTQs01jIVfQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807631; x=1798412431;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GoX1MxWnharEufaMXDHDE/hTHx0tJXyLA/B02Y3nuD8=;
        b=24zhPEpujbo8crxdXBZJZgF/qKhCbSF4zXN6HJKKyl7iMoD91Q+ckNt4DcA5ljMVii
         G1WeA+K6SjiTtQM/YbSU4KRrETuGxQLWmpm2sXtLXlltJ0jPqyHPnoZCHo1qQ9BDlebF
         9Lzwz7zFKPdQMPWXGSYzpqfZTe++6ZXglGH6YZnaTEAH8X/qxdvwK9nRli0bXwler4iF
         PfAfHMfUcGJIUsCIAtMEycxtHrmo5PZVdz3b8TS6/GUwnEQCrnVEkF8FtTXgvcNLWvAc
         sZoCl28y9qqbkmYWCcBghW85bibECtQPtfSf+syrZa9/zv2be0VyHcSa9fpkhGrhyax6
         XI/g==
X-Gm-Message-State: AB4q+uH1bi4XDGl4vCLbVInPLVCVNqpMRuMxbQfEJUxt3CwZmKGyv59J
	iLyUD3nnRyu57oPKWxaDHUrVWvgeDP9RQnXXTJQMjPD4G4hMoy0iTRVbXZLNYTB7qxgOOGvjQlN
	Uu1LQsns=
X-Gm-Gg: AZFdTZej+GGrBZqfjyj+GJo3jG1AwNPWwT8yan0XXrgzpfjkE/DGjt+cgQ5d/dciaJm
	veqDjgr90A9fe5QU/jixUW8E9vAdDWvrYhZehS9f+//aVyKi5e2Kf3bjJvMivBIFf06Bm4+LV4R
	abNaAPXRVke7+LTtelFhditxhVAjKqHjkUiFbEMXdypqsrdfy1R13Au7FKBSEcRvCUBj3VjQ7QI
	fUmpO3Uwu5BxrJ+oR98yQHY6d1oxp4DJx+kAorp9wKaBagn+MBRo5innH93Eo7KWLxqb2nE00TY
	JHEGjXOrTWB7EWbidj9A4mSb8B84JMbl/qozIKuLIHx0DYPo1//1olfQ0qt5Sq9EHOPfQ+Q79uk
	bAQVy1nTeyzbonFA9j6HsycWBKOEMb4gPj3JZtC3WQtMPmxg2N0uj9n/nst5FfEwF/fU8lSHXFv
	MqlsaXcWF0I9AyCCr39+yNiJh+qbsZk8h5O0saOO1oHpRPZMs/BIsQZRkqVSmoaCiuWb8RqO2Sn
	Gg+Gq5UGvGsCTtW2qPwos73DHrl8DSeGeQYJiFlH7aoZNBJr1EeEmCwEjeqx6OjjWYJN7yxFtJB
	QTbDYVNguddhbB+bkTAiKfz2IOb1hLV8BckljgoJsRwxY+1sVfpQlk0fG3QfQYn3aPFBbK1Kqlc
	yd5geUAfdMhPtjvrSnugMTU4VeOD64tSe3O/F
X-Received: by 2002:a05:600c:4f0e:b0:4bd:972f:d342 with SMTP id 5b1f17b1804b1-4bdb25760bbmr93632845e9.16.1797807630665;
        Sun, 20 Dec 2026 15:00:30 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:6e80:533:64f1:d497? ([2001:8b0:aba:5f3c:6e80:533:64f1:d497])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm68627145e9.10.2026.12.20.15.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:00:30 -0800 (PST)
Message-ID: <415c5dd5a6e48508ca8e5f4b73cc02ba5f169b1a.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [PATCH] pseudo_client: Resolve empty and null
 *at() paths naming a descriptor
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: yocto-patches@lists.yoctoproject.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
Date: Sun, 20 Dec 2026 23:00:29 +0000
In-Reply-To: <20261220224217.28048-1-ecordonnier@snap.com>
References: <20261220224217.28048-1-ecordonnier@snap.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 23:00:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5786

On Sun, 2026-12-20 at 23:42 +0100, Etienne Cordonnier via yocto-patches wro=
te:
> From: Etienne Cordonnier <ecordonnier@snap.com>
>=20
> An *at() call with an empty path and AT_EMPTY_PATH names dirfd itself,
> and the kernel also accepts a null path for statx() with the same
> meaning; statx(2) documents this as valid since Linux 6.11. Rust
> programs use it for the metadata of an open file, and they may open
> their files with raw syscalls the wrappers never see, so the descriptor
> table has no path for the descriptor. pseudo then printed "couldn't
> allocate absolute path" for every such call and left the database
> lookup without a path.
>=20
> Reported from the uutils side as
> https://github.com/uutils/coreutils/issues/9288.
>=20
> Treat a null statx path like an empty one in the generated wrapper, and
> resolve an empty path on an untracked descriptor through the kernel's
> own name for it, /proc/self/fd/<dirfd>; a file with no remaining links
> is still treated as unknown, as its reported path no longer names it.
> Unlike passing the call through untouched, the database lookup still
> happens, so fake metadata keeps applying to stats by descriptor.
>=20
> Verified with the new test-at-empty-path and the full suite.
>=20
> [YOCTO #16075]

I wish it was this simple.

Pseudo relies on being able to intercept the glibc calls (and
occasionally syscalls). If it doesn't/can't, it won't work.

I appreciate in this case, you can hack it to work out the missing fd,
but there is nothing to say that the rust program is reading/writing
things without seeing pseudos user/groups/modes. That means there are=20
paths where things are likely escaping and those will be sourcess of
the next bug reports.

The missing fds get flagged as a warning of problems but this doesn't
fix the underlying issue and I'm not sure it is a good idea to even
pretend that it does.

Cheers,

Richard

