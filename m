Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9561.1797597545606661088
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 04:39:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=a9ywAF4t;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 60859143D;
	Fri, 18 Dec 2026 04:39:02 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 97FAA3F86F;
	Fri, 18 Dec 2026 04:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797597545; bh=n9mJmWWyo9V00qbfD7DAFR8FE0wBv+16RiiO1GysY0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a9ywAF4tU3o+IEKHDmKy1OIFpMXExeWK9ijUROzIez1SFPZqZI3PrloPkAV32b23p
	 +W//YTnhOeEEuLhQAQiTwIq0Hjw5HszLpiiCHvUg3Jof6CqX4D2MLswh52O9zxZRCx
	 gScRZWHxOUJIh+r+ezJLAxe7pgSXSpnVH5WsIgE0=
From: Ross Burton <ross.burton@arm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: twoerner@gmail.com
Subject: [wic][PATCH 3/3] README: set git-send-email configuration as defaults for convenience
Date: Fri, 18 Dec 2026 12:38:56 +0000
Message-ID: <20261218123856.3020100-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218123856.3020100-1-ross.burton@arm.com>
References: <20261218123856.3020100-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:39:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5780
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 README.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/README.md b/README.md
index c9c38eb..a77bcc8 100644
--- a/README.md
+++ b/README.md
@@ -76,10 +76,12 @@ The patches should be sent with the mailing list (yoc=
to-patches@lists.yoctoproje
 in the To: recipients and the maintainer address (twoerner@gmail.com) in=
 Cc:
 recipients.
=20
-When generating the patches manually, this will generate what's expected=
:
+These can be set as defaults in the repository when using `git-send-emai=
l`:
=20
 ```
-git send-email -M -1 --to yocto-patches@lists.yoctoproject.org --cc twoe=
rner@gmail.com --subject-prefix=3D'wic][PATCH'
+git config format.subjectPrefix wic][PATCH
+git config sendemail.to yocto-patches@lists.yoctoproject.org
+git config sendemail.cc twoerner@gmail.com
 ```
=20
 Nothing, except running `b4 send` to actually send the patches, needs to=
 be done
--=20
2.43.0

