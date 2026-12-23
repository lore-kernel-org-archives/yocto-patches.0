Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9597.1798029493000149016
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 04:38:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=bZPNlIeC;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6C9D7C0D605
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:38:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D3096088F
	for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:38:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6B3D3103C1421;
	Wed, 23 Dec 2026 13:38:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798029490; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9vYiQ5Ib7TQPcrPrMuHgKAeB4gbJoinzpu/kzFpmXdE=;
	b=bZPNlIeC0Q2brk7VWbIARiDzycEMuni4XveHW7g8nd5CeyL0Lnpmro/CFXWlaIewUoG56L
	P4wRKKy+JD5xnbVv+cnmc+TGaY8x6ZUkqA9pVDvc1MgG0KBF62DR85RzK5xVxLw/dEBRcs
	YvgoMBpMDhe8SZV9DBYbiVsnaVO0lAgc4eLxXiXRJhbscKRE8jd3WyLhivgqlxcfa2mKCw
	1JYKQsCzma19FWUGFxtEfp5yR/Nib3cS1T+vmxx8Yx+BUrtC/NWNlWT24RbfXHiU+rklcY
	EcNTi5h3J+iAEFyL4Wxm3YkpbAl2zbW+ukgCIVx/ECLYVcaBteQLz2eKdNEFYg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 13:38:09 +0100
Message-Id: <DNS49CIQ5GHU.GRIMZXWUQS6P@bootlin.com>
Subject: Re: [yocto-patches] [PATCH][auh] upgrade-helper: recommend boolean
 value for BUILDHISTORY_COMMIT
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <18F3E229E040A9EE.1469984@lists.yoctoproject.org>
In-Reply-To: <18F3E229E040A9EE.1469984@lists.yoctoproject.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 23 Dec 2026 12:38:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5797

On Wed Dec 23, 2026 at 1:35 PM CET, Mathieu Dubois-Briand via yocto-patches=
 wrote:
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> ---
>  upgrade-helper.py | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/upgrade-helper.py b/upgrade-helper.py
> index 6997e899d8fa..61f2de3b12c4 100755
> --- a/upgrade-helper.py
> +++ b/upgrade-helper.py
> @@ -259,12 +259,12 @@ class Updater(object):
>              if 'buildhistory' in self.base_env['INHERIT']:
>                  if 'BUILDHISTORY_COMMIT' not in self.base_env:
>                      E(" Buildhistory was INHERIT in conf/local.conf"\
> -                      " but need BUILDHISTORY_COMMIT=3D1 please set.")
> +                      " but need BUILDHISTORY_COMMIT=3DTrue please set."=
)
>                      exit(1)
> =20
> -                if not self.base_env['BUILDHISTORY_COMMIT'] =3D=3D '1':
> +                if not self.base_env['BUILDHISTORY_COMMIT']:
>                      E(" Buildhistory was INHERIT in conf/local.conf"\
> -                      " but need BUILDHISTORY_COMMIT=3D1 please set.")
> +                      " but need BUILDHISTORY_COMMIT=3DTrue please set."=
)
>                      exit(1)
> =20
>                  if self.opts['skip_compilation']:
>
> ---
> base-commit: b758bdcbc8a64aae070f4ac317891a269d00724e
> change-id: 20261223-mathieu-build-history-bool-2164816509c8
>
> Best regards,

Sorry, the [AUH] prefix was missing in the title. I can see the b4
config file is different here. I uses:
send-presubject =3D "[auh]"
While on other gits we use send-prefixes:
send-prefixes =3D yocto-autobuilder-helper

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

