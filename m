Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19708.1796906075636526091
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 04:34:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=VTC9P6Iy;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1644606f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 04:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796906074; x=1797510874; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UQSoSXhOuVAK0QM1gPFe1hjkEYzw/M5FjuWq4ZaZhDQ=;
        b=VTC9P6Iy+ENcjBnC5YMj5itaN7hbzIeQVLTsQ5WFuJiToCSl5pwei0f6VmYZJzxEM6
         dSDXPq3ouu92cBuITblyQTIUvljCSidE7zC0TZg0sL0cHsKVsn9/RUSu10L7P+nrQEst
         FZrmOA7WYMS4j7EjUxCc8JTz8zgGXK2cl/F4U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906074; x=1797510874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQSoSXhOuVAK0QM1gPFe1hjkEYzw/M5FjuWq4ZaZhDQ=;
        b=JEXI/9R3qRY4k9XkQYNzD5Ohhj164mVNXy1sohHEeg/eifY7nS8ZbxZEp3Mdkup17u
         +nJ1Z2N13nf3QvYeMaREbfOk5Wi2sYFWdKurLGwVQHr/8tPH66mvvfc30vy8cSZ1TcXg
         XZLwunKYo1aCdkGx0BIByETXrx0ig+a2AXCwoGPNkpnZLkjOL/Oa4aU6lyjfMIfbbKVA
         iF5NRRlmaNujCWLS7oiiTsKERJAYp9RUcJ74FBRWeMCgG/6QGjxiWrs7UH5M2VvSzakA
         kkf9W7Jpozql3fzaAt/RCgFC1NaC9yhUUNos34f8IIN8wsRQddPuIVJfMc+LMytRyNL8
         MbZg==
X-Forwarded-Encrypted: i=1; AL+hErFo4OFtehmP/towbj0V3LK5Ec3U9fm0mXB1weqslm0BtY8OQuxzlN4WIp/HmZM1XY7l7/kYS0nu5HmT03hU@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uE3dQH3WakYNgZRiKZe8lSuSQY1KzlnCftnMTUyxXU2dEi3Hy6a
	5Y4rhKzqQ3tPFBvxL/8x6KKmGdo61RlnnQ83WMal6WMhaq6XM0JLKPi9rrTou2nFsMQ=
X-Gm-Gg: AZFdTZf9EtMlUWjrfJ9HG4recblcpZNxqkU5LAVKfVCNXhGC97HaqSCu6rzys6YBAU+
	8gIKzEPvXp7zVOmKzPPtVf0oc7NMKpWHmv5yZXB8QPXRPFJKs6lu4z0hjfBzW6zIZSR6chajHdi
	12dhi+YCMr2wfet0svcpa5fpDrVFHGAA3TjhHT9l5K9aNmdJNJpP5YjabiQ9r/NlarGV3IfwGfD
	zF50auVJ0Vz59yeNqqAZ9xKIMMD6rqhpfdPDwgxBvyvk8bE5eqdQgOn6TqYWD4SMuEktUpXZ8Rf
	7wtiBmiVsOtCL/W49HW6kRIyyCs24FqvTdGkyeNvnkKmdIUaN2VqikeBxYMCmgOKTjdFMYixj4S
	EqzunjKYsWF0p+Mh1D6GdhWSpnXCzjdSRAi6FOE3SQCOZudbKpwJU5a0j60MlBCeHXzk0eB94iV
	dhCWm1nB7GGgNoAphEZ6sIMgzS0ctq10GvMr4D7OSbN7/ESyJ+WwCzJ7sb7OVEoYVY87FbvYujb
	HPEDWz7cQoOgOyC1o730m5/X0gX0e9i7GZUTYvJwJlyINLFRBNN5SPNU0mxd5/591x0R9vGjbMT
	gtq3ceYf87JhRum4y0JnrzvqJt9REcL/CtU9PizGtMUguaT7yktHwmBaKlBkk93w4+jrYkWAhNo
	qSuqnjw+Ez76CgZPSrg==
X-Received: by 2002:a05:6000:984:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4e048b6f70cmr10373194f8f.18.1796906073993;
        Thu, 10 Dec 2026 04:34:33 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:2245:98bb:a084:139b? ([2001:8b0:aba:5f3c:2245:98bb:a084:139b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12947371f8f.44.2026.12.10.04.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:33 -0800 (PST)
Message-ID: <27cafb7a2ea25f7d938036d6a963087ff8c7af19.camel@linuxfoundation.org>
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new
 layer format
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Marta Rybczynska <marta.rybczynska@ygreky.com>, 
	yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:34:32 +0000
In-Reply-To: <c762d1c3-7a62-41cf-8119-8efbe56d1036@ygreky.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
	 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
	 <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
	 <c762d1c3-7a62-41cf-8119-8efbe56d1036@ygreky.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 12:34:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5734

On Thu, 2026-12-10 at 13:17 +0100, Marta Rybczynska wrote:
> We have in fact spent important time in Tokyo with Scott discussing=20
> exactly this.

Sorry, I wasn't aware of those :)

> My take is that it is a namespace reservation thing and if someone has=
=20
> "meta-hardening", they have it as meta-hardening and not as something els=
e.
>
> It also avoids a supply chain attack with someone registering=20
> meta-hardening for something else (potentially malicious).

I think supply chain attacks as a metadata layer through naming would
hopefully be rare, there are much easier and more likely ways of
exploiting things.

> Scott has found out that renaming while keeping the directory name=20
> causes confusing error messages.

It would be nice to find a way to improve the error messages. I'm not
sure that was reported anywhere.

I would note that different maintainers deciding to do their own things
is exactly how user confusion over inconsistencies develops. I have
tried to create something workable as a standard which is all I
can/could do.

There was a comment about this not being given as feedback to the RFC,
I'm sorry I didn't spot this there. It doesn't sound like it would have
made a difference anyway. I could also argue there could have been
feedback against my own RFCs! :)

You are the maintainers, this is therefore your decision.

Cheers,

Richard

