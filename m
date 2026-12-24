Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7842.1798115160196799404
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 04:26:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=f7wtrYJY;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f151f8c807so371110f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 24 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798115159; x=1798719959; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=extkJoeJIDtqvGscgSx9jc/rV+zMZSiaSAqrVQudGrg=;
        b=f7wtrYJYZ85jS1dpaXd2DAbV+kjLaDugOMbJ8GW0VoAsJFh0UALppN8QS1gp7rloG/
         rVkAlrJiBaXQBujhWfDZipnQj1GyemdPSxsbjDh7xs1j6HqFMG0h7X3N5SUBjcLz2jGx
         CXglEgc4IszhQMNPNZiSZW/F00Br40mDj/PYk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115159; x=1798719959;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=extkJoeJIDtqvGscgSx9jc/rV+zMZSiaSAqrVQudGrg=;
        b=c2S9Sf68haZOezAgSN9YjBLlFz8w4vGdnwgN6j+stJATe3Do0c1F35aB+bay8CBFhx
         9ycW5mvDJZQn5RhKQyZ2pwIwEUW2YRCGDSIvnk0ntK615HkDb4TQVMN60Inq8Z1umK+f
         I1pEX2yi/CqXpwg2ksp/b8IHWB6Hq7VwtTVFXtrbpQCYRP+jYCbLksM3Emgn+Qnw9vnM
         CqzIqL3bmv/BE7Zlsaa6chCECwvtUJbt8FgLQmtwSzUBGwx+BwYajmGjGwCZab96xzTa
         O5lsZAGdYGd/c0x7WXctBXf5L6YFC/HKKX0NM0PLw+q8J5EKjjsjpaGCTp8M4SHx5IPQ
         kiKg==
X-Gm-Message-State: AB4q+uHDtQzRDv/kZl/gkLdoMA4TsRYceMecOHfWr4tbCc8+SPe/uKiT
	QOaF423l9nlNGQQXU/zld4QhVoqIVyD9PZYraiA/t9WB6zmuWT6IMK/T9NDHNmND7qY=
X-Gm-Gg: AZFdTZfkAGOASAYMoTGdEFs/U5zHE3mXtj3MDmmZD2xdvhrGzxaCCQvWHF5RFOQcP8H
	GJJ9HauqPz2LChkFKrVpsEXnzDQalc3w0/NNh+WQFdZjOrRLTrcSjTRNkUlmTXWQOCgSeb7fkbh
	SmID4XOyXeaj4RQJtb1B7KpDmycDfmqXq1tj7h57WYm0AM/gv9SqZavEWo6AFSNLOflnedJCTBn
	SaY7JZf/E9eeH3IGAIXxX46zFutB2qpB0br2dN9g81h71yufCtt2AfLf62tafZTQkl9wzqKZloy
	lxiV03DGmXpDG5E1Mwqo6yK7KND7RyD1lRXB/w70MGVBfV47JrQZnBS83SAhhH0qn/jFiNJZqOD
	/MGZXndY3exQt5dU4PConEC2j0Eop33G6ImL7BzXc+BvMESQtHY4N4GUETjlatkmmPad2UNU17t
	5MWBLwqDfJZDJrJzHwz3s4igP8A+DV3MkQ49O7YsEIIjA/B3lwFvM0/x1J35FVqBDXOU00ypGfm
	TXpso/rDy1C5Uz8S8lxSfzy2nCSXnkO2Il/2gV8ir5/BGXnl7NjZ6MlZPWNY+4XR5QBE2FVKIx2
	PT5i6Zs9KHqkk6yBypP+RrVoyNhHBgmLD8ulftmRHePQqFdH74iHP3aeunKKYa8jYlmSTnyanFq
	e1LSiToGUF5exViP282EIN3+yidu5L7U64bY5
X-Received: by 2002:adf:ffcf:0:b0:4eb:3bdb:4426 with SMTP id ffacd0b85a97d-4f00e1d5c89mr11941648f8f.52.1798115158567;
        Thu, 24 Dec 2026 04:25:58 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:57ec:be64:b0f:9089? ([2001:8b0:aba:5f3c:57ec:be64:b0f:9089])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm33709974f8f.12.2026.12.24.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:25:57 -0800 (PST)
Message-ID: <25ee98feb3f2ba1b957aaa7c11ab4c6843e3b800.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [PATCH] pseudo_client: Resolve empty and null
 *at() paths naming a descriptor
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Etienne Cordonnier <ecordonnier@snap.com>
Cc: yocto-patches@lists.yoctoproject.org
Date: Thu, 24 Dec 2026 12:25:57 +0000
In-Reply-To: <CAHUKmYY=6gOqFcujeEm-jujcRBcP0yifXno21KPtxOoLx9S-9w@mail.gmail.com>
References: <20261220224217.28048-1-ecordonnier@snap.com>
	 <415c5dd5a6e48508ca8e5f4b73cc02ba5f169b1a.camel@linuxfoundation.org>
	 <CAHUKmYY=6gOqFcujeEm-jujcRBcP0yifXno21KPtxOoLx9S-9w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 24 Dec 2026 12:26:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5804

Hi =C3=89tienne,

On Mon, 2026-12-21 at 00:54 +0100, Etienne Cordonnier wrote:
> I'm not sure I understand your reply.
>=20
> If I understand correctly, you're saying that pseudo needs rust
> coreutils to call libc and avoid raw syscalls to work correctly.

Correct, yes. If it avoids libc, pseudo will not work correctly
unfortunately. This is simply the way pseudo is currently designed.

> However, I think my patch is necessary even without any raw syscall,
> and even if pseudo intercept all libc calls correctly.
>=20
> Even a perfectly tracked fd (opened through pseudo's own open()
> wrapper) still produces "couldn't allocate absolute path for 'null'
> because base_path() never handles a NULL path as the descriptor.

I am not 100% sure. I did go down the path you're currently going down
and ultimately found a different source to the problem, which once
fixed, mean the AT_EMPTY_PATH changes I was thinking of weren't
actually needed. Sadly I'm struggling to remember all the details off
hand.

You may be right that there is a corner case we need to handle but I'd
need to spend more time looking into this again to be sure.

> I can work on switching uutil=C2=A0coreutils's rustix configuration to
> "use-libc" so that the open() call isn't made using a raw syscall,
> however I think this pseudo patch is orthogonal to that change and is
> needed anyway.

It may be, I just wanted to caution that I think there is an underlying
issue with the missing calls.

I'll try and find some time to look into this more again, or maybe Mark
will have time...

Cheers,

Richard
