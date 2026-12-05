Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4980.1796510715557073579
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 14:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=tB+1e/is;
 spf=pass (domain: konsulko.com, ip: 74.125.224.47, mailfrom: tim.orling@konsulko.com)
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c0bd676eeso1440947d50.3
        for <yocto-patches@lists.yoctoproject.org>; Sat, 05 Dec 2026 14:45:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796510715; cv=none;
        d=google.com; s=arc-20260327;
        b=e7SGAtRgeznN9r0xr1vAwY84uRzev84+1+FpgL9hYiSvAvACexwZGyuHx5j/z2X4u0
         H+M1O8pjMsgesJ07OoaJ1byej0OS5fKCKItxl0tIjaV/V+uKcXiM9js2pTYwbyydA2Y4
         hChZpQWBzh82E3IhQcQjooP1uvQK5NG5NOleD2TuG3w32L4UN3qQl2T+NOaylZgO4NKD
         ZjIPZZ02izRbqC2fuRvaRypFqEiDh99xUZPJmnnzJhOmvbcrO8N60udPMEMrcSyHUooI
         lO1m2yBSYUHoOpwiaRhjnR6No+63NuBtWrLG0PnexQzLXv5pYUFRHS7kIhThLyBGi3Fl
         9VLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SQBYR/w0u2kuXd5h1SrO2V+s7i39oj5tHx3AvDpk9ZQ=;
        fh=/yY1LKU2MABJeS4Ftq731LmimgQ4pBbc+8gA8bQZsjU=;
        b=f7XQSXny7L8HMyE1tCgP8RS3g74agyS+uOHetG6RaReJ/QOGp2uyD53+Gyyj5IbjwC
         7XjsvMOfXWTh4rkGgEZ7UvYf0QImGAyEbwxgTngWqV50utp3eAC45Fx8rg9OcHYbmu01
         KrNE63dEGeloahbZV+IM+zlremY+6fYNs862iViO30U3IXzh4ovMaz6Ll9WB09+nQMgH
         5qsNMooNil9xZWR8MVyh0wisZfGOl+VIjS0KdyQ5dBIPYeXdEOncgqlM1iuk9MZ+bOkP
         Mh5IsJslz55r4u/KnHWDfrNI78M830O3+eocaNn0b45ROG3TXNhbuapNL8RVwm+QzZRM
         m0DQ==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796510715; x=1797115515; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQBYR/w0u2kuXd5h1SrO2V+s7i39oj5tHx3AvDpk9ZQ=;
        b=tB+1e/isX5eiCKtuSVPc4dmKxtRFS5lG605bpX7rKhdNPEVoaXlrwwHuARN3EJXTOR
         x3Tef/PpHs0TXrHPLhqgMgwjPGJC5VEEhsmCwjhr3F5bnu+5c/EFFSKQn8KHxW+LQu5Q
         1R2FmSIqhqiHOdAAkd+fuTBns80uxlgK/0VTI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510715; x=1797115515;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SQBYR/w0u2kuXd5h1SrO2V+s7i39oj5tHx3AvDpk9ZQ=;
        b=gYf6wEN2LfHVe01C3CQ9eDv3F94h0AlzIwwiD5P7u3M+l0rAWyNnAJV6td5VCx2k9O
         v3Qf4qO3TZVppak6NuR18FWj6Hilc8FU+o1pLEgwubvF4JFLG1O/KDK45nAKdFn1N4Ns
         EKq7RgJ37blZX+voafOE+tQPkCiNYb3HqxQbzt+XjzpCb/l6dKzMO3pPd/YYvO4rDyTj
         meyMq3hMZuUrlY49QzhK4f+4F4JMSgNsC2Q0vO0bgT2N8lh/s5NM+AaOwz/E1NJtQ88Z
         tjDo2kfwPb5PhV1e2ysweFuQQQbxQJxuEnRNrgb8f2l3+EExAua9ZZLAZNHklejFG+gY
         UhfQ==
X-Gm-Message-State: AB4q+uGCNf4cPtxVpWpLY8FRV4NDb4PUAhy1vYh0guqGlANMkiJGR2RE
	i7i8z85ghaUrhPhR19PIdCAFCZsvi5kavhLpo5rrrnp+W4y8C6/ar5u9M0qQZF+ZDrQL+qEDqY6
	qHAVnftVm0epGBYi0mHa56Nv1g3eirsAWbqJ0XMg54GTmxjsxu6pa
X-Gm-Gg: AZFdTZd8p/V3ZzJcMWNgj0NbJqhe7EcrW4mG2/jBHiF1qAbKE2KjmUBKVqcsBZTT9Jf
	b8dcNFaMMpyq8jczpHMhPS5GaJ11mYUAjEAzwgZA6sNJ4sh5Imhyj/7PPFdCxR0AekH7vQL0j88
	eogPYce3WuTnd+6KzK+lXxBXDfKJ/rKbAvI5Ft28j3zFwsTtr3urn3fTIOPlQsuqXIIC/u1pQ//
	bg+rsDnod/x89ScUALKhvBZw2dx/Wr39wJGUeaYTQMBVdXdGuOjrNq3QcIoKQ/wQVnmQ6AM4a9C
	f0LnkHOSHDIHIwD0pHlcWTDdydeRgKQMRLqRydn8qm7GWedMJp+KwMMP7CHcH13BwK8srCNwMLY
	+LZRUbn1LEiyelKIDRZclbmvmwNOTzxVJI4HyU2wYZrHwk6LvnWuFP8yrKxNBbSyq5mEBmC3gXQ
	ub70WOyVWZ6hTGK1w+yNwJ2EqtBroWw4k2DAkbcpQfrfztkdNctnossPeInu3XXdxGfEnfzyF3t
	A==
X-Received: by 2002:a05:690e:47a0:10b0:67e:a1af:2f7 with SMTP id
 956f58d0204a3-67f72448eafmr1967739d50.79.1796510714663; Sat, 05 Dec 2026
 14:45:14 -0800 (PST)
MIME-Version: 1.0
From: Tim Orling <tim.orling@konsulko.com>
Date: Sat, 5 Dec 2026 14:45:01 -0800
X-Gm-Features: Aa3M54o2QY6DrEluaEf_uh1EoNiSNgTAk_pMzr6g7DbLSeXoE_RhyF85I3nCKT0
Message-ID: <CAOyo-8674pM9cT-eNsy3udbFwGpohGFwC0z_1dhK2b7yn6Leig@mail.gmail.com>
Subject: [meta-java] new things coming
To: yocto-patches@lists.yoctoproject.org
Cc: Filipe Pires <filipe.pires@konsulko.com>
Content-Type: multipart/alternative; boundary="000000000000fba2c60661eabee7"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 05 Dec 2026 22:45:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5678

--000000000000fba2c60661eabee7
Content-Type: text/plain; charset="UTF-8"

Thanks to the work of my colleague, Filipe Pires, we are bringing meta-java
back to life. More details will follow soon, but I wanted to give a teaser:

https://github.com/meta-java/meta-java/pull/65

I will send the series to the mailing list soon. More to come.

--Tim

--000000000000fba2c60661eabee7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks to the work of my colleague, Filipe Pires, we are bringing meta-java=
 back to life. More details will follow soon, but I wanted to give a teaser=
:<div dir=3D"auto"><br></div><div dir=3D"auto"><div style=3D"font-size:inhe=
rit"><a href=3D"https://github.com/meta-java/meta-java/pull/65">https://git=
hub.com/meta-java/meta-java/pull/65</a></div><div style=3D"font-size:inheri=
t" dir=3D"auto"><br></div><div style=3D"font-size:inherit" dir=3D"auto">I w=
ill send the series to the mailing list soon. More to come.</div><div style=
=3D"font-size:inherit" dir=3D"auto"><br></div><div style=3D"font-size:inher=
it" dir=3D"auto">--Tim</div><br></div>

--000000000000fba2c60661eabee7--
