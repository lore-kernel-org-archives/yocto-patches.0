Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30123.1796036594046130930
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 03:03:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=lQxR05Ld;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4567891f8f.2
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796036592; x=1796641392; darn=lists.yoctoproject.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RuV4Fp02k21DMvASbv2Jm5LpN7Q1WWREN4q9K2EnzXI=;
        b=lQxR05LddHjnTQtUG6kzdsdAodlrD5c7/xyeK9C5y5c20UUQoDF2TY+oMbwwSkTBXG
         RsGnv7GEjHGx0eEIq7XI6yigVX7KziqVEbWF+JwtHec5DmriiuFplHI/WkBixxGed/Vc
         y1XwGvgQPkE7eTj2d6R5nxPgOMFG73yHgOoaa8ihXV9+fGA/xttzQrwJaQnkDAtikDgc
         UGvsa3uScfq2aJXkrm7dQWPsQKC1h6EGY1p1H+5dcwNkvOxgMMeJ/XP8RU8aYcMwa8/e
         s3Y6E678kJa7XVEJiIRIg+KNEiiznrVrkBXfNiGkAONcyswDRlBYMEPvu8Q7bZqguMdh
         ZWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036592; x=1796641392;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RuV4Fp02k21DMvASbv2Jm5LpN7Q1WWREN4q9K2EnzXI=;
        b=wEiktovkF0ROEIaKhJ9e3hGESpR09lcdigmyof5EaOK+vb3F5HLV50IjWLuA3E9Jsb
         X81rcVa2iujEbPPSkl/59tHzUhYK83kqL5qbZOUrPZmpb486guT+f9bZ1T5EXfS7RQIS
         /Adll/CQGQUUrXItFy8F6LXiBO6HzuOUD4NaBXOVB4fVzCn00YAYhg5XZERlasZBr2ND
         wEyf4bznBQiZVVfulYOhPDifBkIgv8OnK9IYa/e3dMN2zQoklWlYnNvLA7v4xXWU7n6C
         iX/yzo94KJAugABVCaObGIzqgQ6zy2VxmBIFYRY3pOcedLOJkIEEtI1n4HvTTLoC7PaV
         v93A==
X-Gm-Message-State: APuU4Z/rY5F48fSs13NQyY3Q3c/sCV2C8P9lHkMh1Y4uNePxjcIK6TGc
	SjO+k2HT8pk7OCvWAb+pKbwmwiiENIJfYE5Fxk2Zja5N2mMnXNAtAIjjeomHRQ7r0CjMMb4wYsd
	fV05cDQk=
X-Gm-Gg: AZFdTZePMyZp1Pu5nftn/brNjDuVJtk0uttO6PDcfouSQMqrlLp8DDjOaqkICy11Bs4
	9CHiMQmgDChbsgNgbr4DiIEbuOB8zQFsVQdouXMPOz8moPXBJrRaQ1cxxPpzjhfZfMeb8Woh59Z
	fJVeujFjrMMMJojaWtjhtUFrQCuLrndW2T0s2qNNRNggivDiw+nGm9l+qCK44h7xDxyocaUUusg
	gsKDITa6t6BrdGkHZbTq3HKiF7L5RTJshSsKMfWdMf4bB0iQVbKOqU72KV4FfKuVJZ+MRuTyYYF
	zxJyIbVoCFr/Cr2LN6H68Y6UO84DiB+xwRF/htQaba9QdhoLT4kSl50okjD2ICh7KVAGWQy5+if
	I4z6n0KN5EPnflQRRwF3/ergqfgUawF/S5r0VNIyS8U0LWN/GMXdK3SdjrCoYaxxtk7RQ7kG5DW
	l4ho+sqGzQAIfPb7PgmEEm+84YCuH/b1gmu9PWOtb8NDsX+IrJM2wobX2sn9K/d4IlYORiJe3gR
	qQ61Q7TL8ygBVKyMr2zRf22bpsYWAHHIL94MKJQhlWn3fK+8A1AvaA2PhEGiiV4CWPixfBqkf5w
	kvw0eN+AmYr6FvyJEPO1s0cHF6VrCbEOcFhPMTVkwXAYrV6vj+Y3fGNufypXA5S+mStavDJ7UAQ
	CwdDmJ/XPsZfvso163kSztJxbnKqO6zu2w00=
X-Received: by 2002:a05:6000:2dc5:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4b371c74483mr47764663f8f.19.1796036591961;
        Mon, 30 Nov 2026 03:03:11 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm52654953f8f.27.2026.11.30.03.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:03:11 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:03:11 +0100
Message-Id: <DN8HU3K833FK.35WTSCK53RS35@smile.fr>
Subject: Re: [yocto-patches] [PATCH] test-glibc-symver: Add test for glibc
 version deps
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
To: <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.20.0
References: <20261130101923.906076-1-david.nystrom@est.tech>
In-Reply-To: <20261130101923.906076-1-david.nystrom@est.tech>
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 11:03:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5632

On Mon Nov 30, 2026 at 11:19 AM CET, David Nystr=C3=B6m via yocto-patches w=
rote:
> A symbol version the host's glibc doesn't have makes every process
> libpseudo.so is preloaded into die, so it is worth noticing at build
> time rather than on whichever host is oldest.  Fail on the __isoc23_*
> redirects, and on anything future needing more than
> PSEUDO_MAX_GLIBC_VERSION (2.34 today)
>
> Checked against both revisions of the io_uring mode parsing: it fails
> on strtol() and passes on pseudo_strtol_wrapper().
>
> AI-Generated: Uses Kiro CLI (claude-opus-5)
> Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
> ---
>  test/test-glibc-symver.sh | 68 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 68 insertions(+)
>  create mode 100755 test/test-glibc-symver.sh

Hello,

For pseudo, you need to add [pseudo] in the mail subject.

Regards,
--=20
Yoann Congal
Smile ECS

