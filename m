Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12567.1798039615608466417
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 07:26:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=aMxgD7xF;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 11CB41A1BC5
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:26:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D559E6088F;
	Wed, 23 Dec 2026 15:26:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3BD98103C1421;
	Wed, 23 Dec 2026 16:26:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798039613; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=epvLGNkyRDFev0lH5IWGAgFJsL9Yg5v5dCIwt56zJuw=;
	b=aMxgD7xFINxgjZSbTpvZfiLePAC3QtzgJQzftZVK+iM8doBFDrqclWurf3V0oRH0CXB6b/
	Bzhsn50WZ6vjuZz7DuOLL3cNgFkQ664OaeEnJ3KBRy5Gmc5woDAYMEPxhrK55ObEHGk1uT
	czsto6tMGQ5b7V03fxC7oPNjpA6ALztm6VfOQGvzAxVWprR0csaZatibPZ2i3gVOgZPLQd
	OecD1kwbh3MvYKgCm4SEXfV1d4YXGkQCT2K9BWcZAWJCPbbRALElIKYM6lBtLO9GYqsxsB
	4En+/WSr0GFdSg4bin4j3rY/5qlu3+uh9Fsex0tCOhn9xe1ewqurGMPTJWoDHQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:26:51 +0100
Message-Id: <DNS7UI8HUOZX.JAWN3NABRVRD@bootlin.com>
Cc: "Alexander Kanavin" <alex@linutronix.de>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <yocto-patches@lists.yoctoproject.org>
Subject: Re: [yocto-patches] [auh][PATCH] upgrade-helper.py: use boolean
 values for BUILDHISTORY_COMMIT
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261223142317.1383076-1-alex@linutronix.de>
In-Reply-To: <20261223142317.1383076-1-alex@linutronix.de>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:27:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5802

On Wed Dec 23, 2026 at 3:23 PM CET, Alexander Kanavin via yocto-patches wro=
te:
> Also drop check for its presence, as the buildhistory class always sets i=
t.
>
> Signed-off-by: Alexander Kanavin <alex@linutronix.de>
> ---
>  README            |  1 -
>  upgrade-helper.py | 11 ++++-------
>  2 files changed, 4 insertions(+), 8 deletions(-)
>
> diff --git a/README b/README
> index c2a2554..d5fcb37 100644
> --- a/README
> +++ b/README
> @@ -44,7 +44,6 @@ file:
> =20
>  --------------- snip ---------------
>  INHERIT =3D+ "buildhistory"
> -BUILDHISTORY_COMMIT =3D "1"
>  --------------- snip ---------------
> =20
>  If upgrade is succesful buildhistory diff's are generated into
> diff --git a/upgrade-helper.py b/upgrade-helper.py
> index 6997e89..a93a31c 100755
> --- a/upgrade-helper.py
> +++ b/upgrade-helper.py
> @@ -257,14 +257,11 @@ class Updater(object):
> =20
>          if settings.get("buildhistory", "no") =3D=3D "yes":
>              if 'buildhistory' in self.base_env['INHERIT']:
> -                if 'BUILDHISTORY_COMMIT' not in self.base_env:
> -                    E(" Buildhistory was INHERIT in conf/local.conf"\
> -                      " but need BUILDHISTORY_COMMIT=3D1 please set.")
> -                    exit(1)
> =20
> -                if not self.base_env['BUILDHISTORY_COMMIT'] =3D=3D '1':
> -                    E(" Buildhistory was INHERIT in conf/local.conf"\
> -                      " but need BUILDHISTORY_COMMIT=3D1 please set.")
> +                buildhistory_commit =3D self.base_env['BUILDHISTORY_COMM=
IT']
> +                if not buildhistory_commit =3D=3D 'True':
> +                    E(" Buildhistory is enabled via INHERIT in conf/loca=
l.conf"\
> +                      " but BUILDHISTORY_COMMIT is set to {} (needs to b=
e True).".format(buildhistory_commit))
>                      exit(1)
> =20
>                  if self.opts['skip_compilation']:

This looks better than my patch, thanks.

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

