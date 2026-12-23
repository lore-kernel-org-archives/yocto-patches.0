Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12571.1798039525915914483
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 07:25:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=nh64/WCi;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CCCB41A1BC5
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:25:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 98EB76088F
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:25:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C9A5F103C1210;
	Wed, 23 Dec 2026 16:25:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798039519; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hS1vqi+VQCH1t8AcgpBc18CKIbYkBjfWOzOlyNCPeSo=;
	b=nh64/WCisY/JEr8eGhylxrjvPw75WOi4WK4AzC5drR2vRUgWNE7ROjqGzIPZjhRb04+ies
	yY8klcjbndpFFxh+8Tl64CL7FI1sWI79gnXAoKqGmd36uOuSbtWUBTPDdS8VrlSvFcA+rC
	rt8/HvS5fdMb+7Z8bPcqDUFkZW1tcQdQNMDhTDrFmwwlQ9xkApRXUbQ3f510cHLO2MQ2tr
	xuXqoygCTWd1geA8qufVoiVLXwIxR/0uhhG0RvgoPfA9EZ0v7W4n4x6w0CShmWL8+BFe4X
	XbXu4YOnFkwOdxKCy/DujdDgSH97ExARKcWqPdNYnmhHs6FJ+xjebJ0sECblTg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:25:17 +0100
Message-Id: <DNS7TB5WBMC7.2N772GLJKT0NT@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <yocto-patches@lists.yoctoproject.org>
Subject: Re: [yocto-patches] [PATCH yocto-autobuilder-helper] setup-config:
 Use boolean value for BUILDHISTORY_COMMIT
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261223-mathieu-build-history-bool-v1-1-d6fc0f02dfc9@bootlin.com> <CANNYZj_vpCnSM5a7qac3MTAcC7OrUiQcEdYHNzMLG=fUCgvwUQ@mail.gmail.com>
In-Reply-To: <CANNYZj_vpCnSM5a7qac3MTAcC7OrUiQcEdYHNzMLG=fUCgvwUQ@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:25:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5801

On Wed Dec 23, 2026 at 2:31 PM CET, Alexander Kanavin via yocto-patches wro=
te:
> On Wed, 23 Dec 2026 at 13:34, Mathieu Dubois-Briand via yocto-patches
> <mathieu.dubois-briand=3Dbootlin.com@lists.yoctoproject.org> wrote:
>
>> --- a/scripts/setup-config
>> +++ b/scripts/setup-config
>> @@ -135,7 +135,7 @@ if bh_path:
>>      if remotebranch !=3D baseremotebranch:
>>          force =3D "-f "
>>      variables.append('BUILDHISTORY_PUSH_REPO =3D "%s%s %s:%s"' % (force=
,
>> remoterepo, remotebranch, remotebranch))
>> -    variables.append("BUILDHISTORY_COMMIT =3D '1'")
>> +    variables.append("BUILDHISTORY_COMMIT =3D True")
>
>
> The class already defaults to this, so the line could simply be dropped?
>
> Alex

I had a similar feeling to be honest. But BUILDHISTORY_COMMIT has
defaulted to 1 since 2017, before this setting was added to
setup-config, so I feel like maybe there is something else.

Yet we can try to drop it entirely.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

