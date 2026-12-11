Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7895.1796979349448762437
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 00:55:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=WtE9rkk3;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 87945C01336
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 08:56:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A3D4E60223
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 08:55:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E408511ED01B5
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 09:55:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796979346; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1TW+iMF+VdHRsswLuPxF5fgQ83mCcafvbrzrhAr2Lgg=;
	b=WtE9rkk3vNOCW4wxplLTOw0N/nmwvDetlv5rijxoJw3j03afs84YiaEFocqaOZYY0ExIU1
	41/FkGhiXnAVekvSP20RyyEiNWOdoZNPB542dz3SB+5srqhCRGaDFKVvjqhU0G8+8Z9bID
	yGLBewNeaqcj9mAVS517ng3Was6198QH/w1YGggPLE47PLGVEecRfgzpXm/uO+Ab0zaTB1
	dcu/+zGhYx45gkD0zby+n4SDYD+3EfAAtROzK/TJfbJketbORgJWexgr3b0qrAucVjfNIN
	hI8IZxpJ+rwTOFFalhpmSq45fILAH72oNlvGCu5LqPUHBEzUqiDG6YoAn2a9Qw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 09:55:44 +0100
Message-Id: <DNHS0IFSG68W.1E1SAC3FZ9O3G@bootlin.com>
Subject: Re: [yocto-patches] [yocto-autobuilder2] [PATCH]
 yocto_console_view: keep build properties across live updates
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <yocto-patches@lists.yoctoproject.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210164145.2069837-1-richard.purdie@linuxfoundation.org>
In-Reply-To: <20261210164145.2069837-1-richard.purdie@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 08:55:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5740

On Thu Dec 10, 2026 at 5:41 PM CET, Richard Purdie via yocto-patches wrote:
> Builds that start after the console page has loaded end up in the
> "Unresolved Revision" row until the page is reloaded.
>
> The console asks for the yp_* properties only in its first builds
> query. Builds that are added or updated later over the websocket
> carry no properties, and Build.update() then resets
> build.properties to {}. The revMapping/branchMapping fallback
> remembers only the revision and branch, and only for builds that had
> properties when the page loaded. So:
>
>  - a build that starts after the page loaded never gets its revision
>    and is shown as "Unresolved Revision";
>  - a build that was loaded before its SetPropertyFromCommand step
>    ran stays unresolved;
>  - a build that finishes after the page loaded loses its other
>    properties (use_bitbake_setup, repo/commit, publish_destination,
>    reason), so its row can show wrong Error/Output links.
>
> Replace revMapping/branchMapping with a cache of all console
> properties for each build, filled from the initial query, and read
> build properties only through it. Fetch missing properties in
> batches (builds?buildid__eq=3D...&property=3D...) after rendering, for
> builds that:
>
>  - first appear after the initial load;
>  - finish after their properties were read (once more, in case a
>    property was set late);
>  - are still running with no yp_build_revision (every 30s).
>
> Wait 30s before retrying a failed fetch.
>
> Also read commit_bitbake only when it is set (it was guarded by a
> commit_oecore check), and stop reading build.properties without a
> null check.
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---

Hi Richard,

I can't say I'm particularly good with JS, but I read your changes and
they look correct.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

