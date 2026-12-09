Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [208.88.110.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13.1796833381746937616
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:23:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@savoirfairelinux.com header.s=DFC430D2-D198-11EC-948E-34200CB392D2 header.b=kR8Ckobk;
 spf=pass (domain: savoirfairelinux.com, ip: 208.88.110.44, mailfrom: tanguy.raufflet@savoirfairelinux.com)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 0D1673D815DB
	for <yocto-patches@lists.yoctoproject.org>; Wed,  9 Dec 2026 11:23:01 -0500 (EST)
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10032)
 with ESMTP id VSzRHOp-34mL; Wed,  9 Dec 2026 11:23:00 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 512753D81784;
	Wed,  9 Dec 2026 11:23:00 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.savoirfairelinux.com 512753D81784
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=savoirfairelinux.com; s=DFC430D2-D198-11EC-948E-34200CB392D2;
	t=1796833380; bh=a/8VlWmzsCgCeRBACFYDdmSOhQN85Sw3rDSVOcP9HUk=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=kR8CkobkBsI5ORbEk3pcz5DIJCG6w/OzYh0TpJMjzusKtOl976Z4XnayhuJw2VxaM
	 6Elf1WCUJUJUZ4u80u+IQDsi8IfrLxUhS7qxj/c+lkQGJvIY60U7M/ck2dFoijNolZ
	 S2UBEX5GDceaUUAZw6w5ltcYCKdHpPipmduCpcVIhkZZp2LYRm8q0zemmrgvhxopXn
	 +Lm9hsFD6h1dWgrDyYDlbU184uxVglYAOjjQFd/leAXsrpFfqlemHKm4qgL21B29gE
	 SolvWaVm71ixaGi2Kc10Jdm0ndXHBlkOsvLXofopL/MuihKIcHy4aHE2l1tFUh81FR
	 jA1SVqxgeQFZA==
X-Virus-Scanned: amavis at mail.savoirfairelinux.com
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10026)
 with ESMTP id biJKDUdbGdKA; Wed,  9 Dec 2026 11:23:00 -0500 (EST)
Received: from traufflet-desktop.rennes.sfl (80-15-101-118.ftth.fr.orangecustomers.net [80.15.101.118])
	by mail.savoirfairelinux.com (Postfix) with ESMTPSA id D38A53D815DB;
	Wed,  9 Dec 2026 11:22:59 -0500 (EST)
From: "Tanguy Raufflet" <tanguy.raufflet@savoirfairelinux.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Subject: [PATCH 4/4] checksec: adapt runtime tests to the Go implementation
Date: Wed,  9 Dec 2026 17:22:44 +0100
Message-ID: <20261209162244.158034-5-tanguy.raufflet@savoirfairelinux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
References: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 20:56:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5719
Content-Type: text/plain; charset="utf-8"

The Go-based checksec 3.x no longer accepts the options used by the
shell script version. Update the tests to use the Go-based subcommands.

Signed-off-by: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
---
 lib/oeqa/runtime/cases/checksec.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/oeqa/runtime/cases/checksec.py b/lib/oeqa/runtime/cases/=
checksec.py
index 53e6c1d..bf97b74 100644
--- a/lib/oeqa/runtime/cases/checksec.py
+++ b/lib/oeqa/runtime/cases/checksec.py
@@ -19,15 +19,15 @@ class CheckSecTest(OERuntimeTestCase):
=20
     @OETestDepends(['checksec.CheckSecTest.test_checksec_help'])
     def test_checksec_xml(self):
-        status, output =3D self.target.run('checksec --format=3Dxml --pr=
oc=3D1')
+        status, output =3D self.target.run('checksec proc 1 --output xml=
')
         msg =3D ('checksec xml failed. Output: %s' % output)
         self.assertEqual(status, 0, msg =3D msg)
=20
     @OETestDepends(['checksec.CheckSecTest.test_checksec_xml'])
     @OEHasPackage(['binutils'])
     def test_checksec_fortify(self):
-        status, output =3D self.target.run('checksec --fortify-proc 1')
-        match =3D re.search('FORTIFY_SOURCE support:', output)
+        status, output =3D self.target.run('checksec fortifyProc 1')
+        match =3D re.search('FORTIFY_SOURCE support', output)
         if not match:
             msg =3D ('checksec : fortify-proc failed. '
                'Status and output:%s and %s' % (status, output))
--=20
2.56.1

