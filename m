Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5895.1796706098512039945
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 21:01:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=SutdFLZs;
 spf=pass (domain: konsulko.com, ip: 209.85.221.177, mailfrom: scott.murray@konsulko.com)
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so1171103e0c.3
        for <yocto-patches@lists.yoctoproject.org>; Mon, 07 Dec 2026 21:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796706097; x=1797310897; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7RpMlR3zbELt1nI4ooCdynYT+6JLnkcrAhA9l9rorc=;
        b=SutdFLZsQYB7SHP6NHyFimqOl5OJn87Uoio6rp51Y/KmqfvABg/5HlVgDWpubtLH1m
         8QWYW5tLEJLfwoU1ROZHHyoypums9PmJ07QEm+pqLpIAKUXpU5A41eQLnSUzEIUvg7ts
         rn3f62jifoqlEkmRBXz23Fwp5mvMqFkO8za4Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706097; x=1797310897;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7RpMlR3zbELt1nI4ooCdynYT+6JLnkcrAhA9l9rorc=;
        b=u9KNVuK0HgHstwh9h4SUz6YMoIvZ2GGOOWbFM5nyol6xUlguC2lnUY/SqQ1K7MH8+Y
         dGxcWe4dlW+hoGQ2MkfbCfZ2GROGZvI0E72gAU7NJCAfkcFxuYuvv85iT/coKUsJMEKh
         4aSwnDF/bqHCtu2hp3FPbz1FrBWbZxNAbHxeGA6MIqVrRkRvFoMt7HxrKNtjdHfIu6oI
         WE3Jjv8DluA8Qwgfyelm3LDqSnfh1dAnofFUs1kNTeYCwaaksL4R+rwGAGUz3k7+ALBc
         gJZQ7LaZOojnDVr7yav+y2x4ytimffTO3eMqazici/kA1KKUqNhT06bQVW6vHVTgKJoK
         4+bQ==
X-Gm-Message-State: AB4q+uEpR2QJLPlBZyuP6by4r+D9PSwnQxsq2erDdSQhZkzXQcsgMOfE
	kVwIr5XLltg8hxEdT4anhlGxwv6VSmLqzqkfMF1yuHW/tFhBuS6LmyUEmfD2XyKgNKo=
X-Gm-Gg: AZFdTZcp5c8yXWlm7xGpuTzerRFwgS/KlmmpMG+VX69l76oMib/hPlTj951ax6Kg/6G
	PzlQm3TPLY02ZSq8cisfPwTh2XSqwmWCAifkmxK9jWPYc4JcOvGkUFX9zUDA53aEjpLdi7gNC4p
	Is1aaFrBVi623EYCZpXf3gMxY+3XTnhHGpL87vZOQMjBA6Vy8719xDqwgySAOsLbT//3LOQ/VNz
	4j1CwLbsZ3B5JRKqm7DSzhw/nHaLdq7xH0t2QX+uu5h0CPVhX5EjMEVU0hVav/8l+VvCLkkfm/t
	RXLWAeU9X3rzLdpr99Ek65VAER+dbLRsAtQBfM6OAVTd/du2xXJTcEfInFlvvjqvk/NDtNexKnJ
	MXBK2wo4u8CRa1KDsesrBBjiGuF1cA1pxkqTiZEEPQrBltZpJZQPC5J2uY3I0u1cAjDceUNfoMi
	V7vI9gOjzbBekdKKaeA8ComxlakgEm/2G3Wk54wIKE1QEFs3Cygc0W5xY7uWkNKgQr3xQM8ctGK
	IwVXWsXs+inVUj0XFC39DETw1gxlDZNz646+xWjddnsbFtudAIxNe/20D+h7GRo9AuinFOpcLhB
	eMien8QrdHhuy/xk3vjkjpocN/9UhMSPBomvVBq9kmQmtYL5aH6WMf5EOT6a8qNZ4UQYrCBhWFv
	IgpQ1dr19zs8KwoKHGnxdHcDn9iNlW0DwGr9UtTmtnJYKHQ==
X-Received: by 2002:a05:6122:3125:b0:5f0:424d:6a42 with SMTP id 71dfb90a1353d-5f0424d6d64mr2781511e0c.2.1796706097259;
        Mon, 07 Dec 2026 21:01:37 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03b0c3794sm2505876e0c.5.2026.12.07.21.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:01:36 -0800 (PST)
Date: Tue, 8 Dec 2026 00:01:35 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: Marta Rybczynska <marta.rybczynska@ygreky.com>
cc: yocto-patches@lists.yoctoproject.org, 
    Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: Re: [meta-security][RFC][PATCH 0/3] Updates for new layer format
In-Reply-To: <aec49296-f346-4d68-b4e2-2fcaa1e49b43@ygreky.com>
Message-ID: <7fee260e-d249-0633-caed-7f0054d2ad24@konsulko.com>
References: <cover.1796276284.git.scott.murray@konsulko.com> <aec49296-f346-4d68-b4e2-2fcaa1e49b43@ygreky.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 05:01:46 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5692

On Mon, 7 Dec 2026, Marta Rybczynska wrote:

> Hello,
>
> I have had a look and the patch looks correct, my comments below.
>
> On 12/3/26 07:03, Scott Murray wrote:
> > I have done an initial attempt at updating things for the new
> > layer format on top of initial work by Jose and Marta, and am
> > sending this out in advance of getting it fully through CI as
> > there are a couple of things that may be contentious that I
> > would like input on.  They are mentioned in the description of
> > my RFC patch, but I will mention them here:
> > - Layer names for the layers other than meta-security have
> >    been changed to meta-security-* (e.g. meta-security-tpm) to
> >    match what has been done in meta-openembedded.  This seems
> >    reasonable to me since LAYERDEPENDS will already need
> >    updating everywhere, and it aligns with the expectations
> >    that have been set by meta-openembedded.
>
> I am not sure about the rename, people are used to those names, it also
> reserves a "standard" namespace, the one people will ask for. I would go with
> meta-integrity and so on.

Note that the use of these names is in LAYERDEPENDS, I am not changing
the directory names.  This follows what was done for the sub-layers in
meta-openembedded.

> As a supply chain attack, I could imagine someone registering "meta-tpm" for
> example. Names will be even more important as they will be used even more
> after those changes.

Yes, and IMO having a prefix of 'meta-security-' makes it clear what the
dependency is on.  This likely will matter if someone updates
meta-secure-core, as it seems likely they will also end up with a
LAYERNAME of "meta-integrity" for its meta-integrity layer.  So we'd already
have a conflict there...  It is also the case that we would probably have
to worry about conflicting with its "meta-tpm2" if we were to refactor
"meta-tpm" as has been requested of me a couple of times.  Having our own
namespace would avoid those kinds of problems.

> BTW And when looking at it, meta-hardening and meta-parsec do not seem to be
> on LayerIndex. I can fix that after we confirm naming :)

AFAICT based on how the meta-openembedded sub-layers are handled atm,
layers still show up as their directory names, not their LAYERNAMES, so
we can still register those layers with those names like that.

> > - The nagging for setting DISTRO_FEATURES has not been
> >    reimplemented (yet).  Richard has outlined how this can now
> >    be done by recommending a configuration fragment, but I have
> >    not yet done so since I'm curious if people actually find
> >    the behavior useful or not...
>
> I use this feature. The warning serves as reminder, and also allows testing if
> there are no unwanted side-effects.
>
> But actually I also understand that some might find it confusing.

I experimented with the new LAYER_FRAGMENT_RECOMMENDS_ANY variable,
the nagging it produces if the fragment is not included is:

WARNING: Layer meta-security recommends one of the fragments
{'meta-security/security'} to be enabled but none are

That's perhaps less informative than before IMO, but if people are okay
with it, I'll do the same for meta-integrity and meta-tpm.

Scott

