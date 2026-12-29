Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5113.1798546211299581298
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 29 Dec 2026 04:10:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tld-robotics.com header.s=google header.b=RYVDPGQC;
 spf=pass (domain: easymile.com, ip: 209.85.221.51, mailfrom: antoine.lubineau@easymile.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1579078b9so2854315f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 04:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tld-robotics.com; s=google; t=1798546210; x=1799151010; darn=lists.yoctoproject.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s9DaDY7BHsQX7O7MZPQ7GbubyMU61ynKUfRS8OeECSw=;
        b=RYVDPGQCSIMVwSCHBZB3DcEJ2EX5M0bEobX5VkWTmQqayiFuv/zRj2BRWqygODClNH
         zPoMnVqTm2DgfKLA7B0un7TozbkMIbP6pxWboCypfQPR8dnfakHARcvuy5nWkxou/GhJ
         EIFKtdP/TGL55xjT01tVSBx7wIos3qkrPXYoQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546210; x=1799151010;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s9DaDY7BHsQX7O7MZPQ7GbubyMU61ynKUfRS8OeECSw=;
        b=s0YXK+EjZ2fZf9O4OjgrWqm1Bkc0I/1+aD7cnkxuXgeG9vpjqaU/8UxLhiNkNzSbIc
         sRRDsFjjxYbytrSm6VZyNXZqXmQi25yxtkqNyfatVZgk5LXQnCtx2FO8yWPFnmuRjDVh
         QPQFKVWBC1UTTe38Eylc3QGhOEABwNXinIN7wJwkaxEQvdo6uz5evI4bW5zHwgK+a3gU
         ELF6xIztk76V0F3qhLT9DytC8sMO61TY4Zg6mjtzG9SULxZUytrhLBVO9RHEUdrH7C+T
         49d39cQCen4O9gft1K2IfYzDryDP/hbPe7YrZe2BDRr60M0rMA/MYqMQWNzjfDKXGcVn
         yM+A==
X-Gm-Message-State: AB4q+uG6XPY7EWeW8EPr93VIhvLzhdGIukhKqDS6NAxt4/jqk2iGGwGe
	3/1Qz2ufgq2lWMzKAlnZVEAeHNqsrEcQyEoYSiASCupvWZjINO/3Z9W8PkwWyy+W2PinCChDmLc
	i/FDpH98NjmKBqpPeAcUiNmtQ+bCUckSSAi7OAH2NIEv8m8W6iTTzWKsgwfWiIc4Zh/NGJyCrdI
	hy5m6HiVICFc2sID2bS8f/UQT/5b80k00DXpj0kIkmj6K5O4B5pWvkVvFlGBcgFJC5nmL/Jfq3b
	Ws=
X-Gm-Gg: AZFdTZdsgUFM/8A5l6GB6K3QXuddMDPVB7T4Xm1xrmxeqv2QUdYULEsLl2Z8GOURL7/
	izYw0JyOFJRHMYgfEyHKGw/0OZtApUYx8PHX5Isz9CaPiUWzDWXYuKfZiMlb3IXlufHr3s4olQu
	FEZBs+iKlXuVv7IKaKdkKIH1IQx0E9sqsswYqGe9JsDdDtcKCUDFTD5kVTQhv+awDOodrRclMjD
	fl7gX+DmLaVSOuZhBJlutNUscLOyfmfK3/GDEnbnxGySmraZLpar5Dz6Rs478tY/JzDiZ0PlAiZ
	kr7ZDbOptrX017nmcuzs1j1oWsirZBRYyYRcxWjMm7tJhGn1hpjYwqDxcGo4miNuDS8uC9vL22F
	8RyDh7DDiz78uU+Ys6Wg1npGPmP9ipo4dFIYX56fCbVyG6cx+GxQkqjFR9zv9t/htNMl/e+waz3
	kDjIEURbx1GvXlPKVKQc530gZoukGOtQNaZs4pQziACnuVmuN5wdsDoj1O/uwtufTxWYW1j0fRh
	T+GRSDuAPH+K4TV6raK8SL7qUkx7VhFcs+yVTg+vLcl7Dkjfs2Z67QAejx3vkXKiwTScI1i9t8x
	mbPNFN5flGQa75PXy13PLvXCH5MSmTG30+5LabFEtAcNP+JvMwmg2qaAplpZcYndS1SEu4uc8rc
	Mh/zAkiep
X-Received: by 2002:a05:6000:26cc:b0:4f1:593c:5dbe with SMTP id ffacd0b85a97d-4f1593c5fedmr24416567f8f.37.1798546209427;
        Tue, 29 Dec 2026 04:10:09 -0800 (PST)
Return-Path: <antoine.lubineau@easymile.com>
Received: from fr001036.intrad.rvs.em.corp ([90.83.88.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm69249310f8f.53.2026.12.29.04.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:10:09 -0800 (PST)
From: Antoine Lubineau <antoine.lubineau@tld-robotics.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Peter Marko <peter.marko@siemens.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [meta-lts-mixins][wrynose/go][PATCH] go: upgrade 1.27.4 -> 1.27.5
Date: Tue, 29 Dec 2026 13:10:04 +0100
Message-ID: <20261229121004.26893-1-antoine.lubineau@tld-robotics.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="ISO-8859-1"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 12:10:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5852

From: Peter Marko <peter.marko@siemens.com>

Upgrade to latest 1.27.x release [1]:

$ git --no-pager log --oneline go1.25.4..go1.27.5
f5502b774a (tag: go1.27.5) [release-branch.go1.27] go1.27.5
5c615f1922 [release-branch.go1.27] encoding/json: avoid repeated error allo=
cation with legacy error semantics
745455bd57 [release-branch.go1.27] mime/multipart: don't pin a large conten=
t-disposition header
8a8c5db08a [release-branch.go1.27] all: avoid excessive allocations in MIME=
 media type decoding
43b35d771f [release-branch.go1.27] crypto/tls: add tlskex and tlsauth GODEB=
UG settings
6990a1564e [release-branch.go1.27] cmd/go: require ML-DSA signature alongsi=
de Ed25519 for sum.golang.org
7ca1705cc7 [release-branch.go1.27] all: update to x/mod@32bf2f0c693c
4effeb71df [release-branch.go1.27] crypto/tls: send P-384 as the 2nd defaul=
t key share
bab3014a73 [release-branch.go1.27] cmd/compile: mark the x86 SBB carry-mask=
 ops as clobbering flags
70aa2e61ab [release-branch.go1.27] net/http/internal/http2: avoid O(N^2) in=
 trailer deduplication
024d24088d [release-branch.go1.27] all: update x/net
bd387375b4 [release-branch.go1.27] cmd/compile: don't lift unsafe.Pointer a=
rithmetic out of loops
5338398826 [release-branch.go1.27] cmd/compile: preserve loop-carried boole=
ans in phiopt
7d1fe13ff3 [release-branch.go1.27] cmd/go/internal/work: allow embedded LLV=
M bitcode sections and honor CGO_LDFLAGS_ALLOW
d1ec018352 [release-branch.go1.27] cmd/compile: don't mark type:.* helper s=
ymbols as used in interfaces
aa590a2a20 [release-branch.go1.27] net/http: avoid using HTTP/2 for proxy c=
onnections
7c2c79927e [release-branch.go1.27] lib/fips140: re-seal v1.26.0
e6b4b0d25d [release-branch.go1.27] time: use the real year length when exte=
nding past the last transition
349bfcba78 [release-branch.go1.27] internal/poll: fix synchronous WSASendMs=
g byte counts on Windows
5ba25b2833 [release-branch.go1.27] runtime: crash if a Windows exception is=
 dispatched below the goroutine stack
d7bf4a44ab [release-branch.go1.27] runtime: fix g0 check in racecallbackthu=
nk on amd64
ca44beb398 [release-branch.go1.27] net: preserve IPv6 zone in Resolver.Look=
upNetIP
43abad21ac [release-branch.go1.27] encoding/json: fix UnsupportedValueError=
.Value for cycles
92cafb7c53 [release-branch.go1.27] encoding/json: fix Indent with a non-spa=
ce prefix or indent
78eb63f21c [release-branch.go1.27] encoding/json: document `embed` tag opti=
on
1239208fcd [release-branch.go1.27] html/template: document safe uses of JS =
interpolation
a2b694624a [release-branch.go1.27] cmd/internal/fuzztest: limit GOMAXPROCS =
for 386 subtests

Fixes CVE-2026-97053, CVE-2026-97044, CVE-2026-97050, CVE-2026-97049,
      CVE-2026-97048 and CVE-2026-97047.

Release information: [2]

[1] https://github.com/golang/go/compare/go1.26.11...go1.26.12
[2] https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
Signed-off-by: Antoine Lubineau <antoine.lubineau@tld-robotics.com>
---
 recipes-devtools/go/{go-1.27.4.inc =3D> go-1.27.5.inc}        | 2 +-
 ...o-binary-native_1.27.4.bb =3D> go-binary-native_1.27.5.bb} | 6 +++---
 ...cross-canadian_1.27.4.bb =3D> go-cross-canadian_1.27.5.bb} | 0
 .../go/{go-cross_1.27.4.bb =3D> go-cross_1.27.5.bb}           | 0
 .../go/{go-crosssdk_1.27.4.bb =3D> go-crosssdk_1.27.5.bb}     | 0
 .../go/{go-runtime_1.27.4.bb =3D> go-runtime_1.27.5.bb}       | 0
 recipes-devtools/go/{go_1.27.4.bb =3D> go_1.27.5.bb}          | 0
 7 files changed, 4 insertions(+), 4 deletions(-)
 rename recipes-devtools/go/{go-1.27.4.inc =3D> go-1.27.5.inc} (91%)
 rename recipes-devtools/go/{go-binary-native_1.27.4.bb =3D> go-binary-nati=
ve_1.27.5.bb} (80%)
 rename recipes-devtools/go/{go-cross-canadian_1.27.4.bb =3D> go-cross-cana=
dian_1.27.5.bb} (100%)
 rename recipes-devtools/go/{go-cross_1.27.4.bb =3D> go-cross_1.27.5.bb} (1=
00%)
 rename recipes-devtools/go/{go-crosssdk_1.27.4.bb =3D> go-crosssdk_1.27.5.=
bb} (100%)
 rename recipes-devtools/go/{go-runtime_1.27.4.bb =3D> go-runtime_1.27.5.bb=
} (100%)
 rename recipes-devtools/go/{go_1.27.4.bb =3D> go_1.27.5.bb} (100%)

diff --git a/recipes-devtools/go/go-1.27.4.inc b/recipes-devtools/go/go-1.2=
7.5.inc
similarity index 91%
rename from recipes-devtools/go/go-1.27.4.inc
rename to recipes-devtools/go/go-1.27.5.inc
index 3e987ea..e5cd3e9 100644
--- a/recipes-devtools/go/go-1.27.4.inc
+++ b/recipes-devtools/go/go-1.27.5.inc
@@ -17,4 +17,4 @@ SRC_URI +=3D "\
     file://0010-cmd-go-clear-GOROOT-for-func-ldShared-when-trimpath-.patch=
 \
     file://0011-internal-cgrouptest-skip-when-cpu.max-is-not-availab.patch=
 \
 "
-SRC_URI[main.sha256sum] =3D "73cfb8571aec0c01177687db87163d46aa20e97796727=
72891aa17654d9a6099"
+SRC_URI[main.sha256sum] =3D "72b8bac669666b1a72706f0703babf8936f316183afd4=
cdc479adb2a59b34779"
diff --git a/recipes-devtools/go/go-binary-native_1.27.4.bb b/recipes-devto=
ols/go/go-binary-native_1.27.5.bb
similarity index 80%
rename from recipes-devtools/go/go-binary-native_1.27.4.bb
rename to recipes-devtools/go/go-binary-native_1.27.5.bb
index 699f984..2f86e3d 100644
--- a/recipes-devtools/go/go-binary-native_1.27.4.bb
+++ b/recipes-devtools/go/go-binary-native_1.27.5.bb
@@ -9,9 +9,9 @@ PROVIDES =3D "go-native"
=20
 # Checksums available at https://go.dev/dl/
 SRC_URI =3D "https://dl.google.com/go/go${PV}.${BUILD_GOOS}-${BUILD_GOARCH=
}.tar.gz;name=3Dgo_${BUILD_GOTUPLE}"
-SRC_URI[go_linux_amd64.sha256sum] =3D "7226736c2339719cda28fbf3a54d71aa63b=
cefe376e98cef00034268dab24840"
-SRC_URI[go_linux_arm64.sha256sum] =3D "3392582988a273a87ab5043ee1b2c9c17a2=
c3c00580bf9326c47a2e0aaaeac92"
-SRC_URI[go_linux_ppc64le.sha256sum] =3D "f508314644fa6f466d1935f8a34f01e79=
80092a4730bfb9d7fa3ffde81910d20"
+SRC_URI[go_linux_amd64.sha256sum] =3D "174b28eaedab04ef98bf14ee72d24122d14=
f66fcde618c76028b61d9f88fff91"
+SRC_URI[go_linux_arm64.sha256sum] =3D "6646f0fca41f88090aef3ebbfc2b93a80b3=
3c329f16f8a140302809eea0ebbdb"
+SRC_URI[go_linux_ppc64le.sha256sum] =3D "2583e61e6f328806a95eada232b016ef8=
45e8ee0623c71d796873a6da2fe4085"
=20
 UPSTREAM_CHECK_URI =3D "https://golang.org/dl/"
 UPSTREAM_CHECK_REGEX =3D "go(?P<pver>\d+(\.\d+)+)\.linux"
diff --git a/recipes-devtools/go/go-cross-canadian_1.27.4.bb b/recipes-devt=
ools/go/go-cross-canadian_1.27.5.bb
similarity index 100%
rename from recipes-devtools/go/go-cross-canadian_1.27.4.bb
rename to recipes-devtools/go/go-cross-canadian_1.27.5.bb
diff --git a/recipes-devtools/go/go-cross_1.27.4.bb b/recipes-devtools/go/g=
o-cross_1.27.5.bb
similarity index 100%
rename from recipes-devtools/go/go-cross_1.27.4.bb
rename to recipes-devtools/go/go-cross_1.27.5.bb
diff --git a/recipes-devtools/go/go-crosssdk_1.27.4.bb b/recipes-devtools/g=
o/go-crosssdk_1.27.5.bb
similarity index 100%
rename from recipes-devtools/go/go-crosssdk_1.27.4.bb
rename to recipes-devtools/go/go-crosssdk_1.27.5.bb
diff --git a/recipes-devtools/go/go-runtime_1.27.4.bb b/recipes-devtools/go=
/go-runtime_1.27.5.bb
similarity index 100%
rename from recipes-devtools/go/go-runtime_1.27.4.bb
rename to recipes-devtools/go/go-runtime_1.27.5.bb
diff --git a/recipes-devtools/go/go_1.27.4.bb b/recipes-devtools/go/go_1.27=
.5.bb
similarity index 100%
rename from recipes-devtools/go/go_1.27.4.bb
rename to recipes-devtools/go/go_1.27.5.bb
--=20
2.55.0


--=20


*This email and any attachment contains EasyMile's confidential=20
information, and must not be modified or circulated without EasyMile's=20
prior written consent. It is intended exclusively for their recipient.s. If=
=20
you received this message by mistake, please notify us promptly and=20
immediately delete this email and any of its attachments.*

*As data=20
controller, EasyMile processes personal data, in compliance with the=20
European GDPR (EU) 2016/679 of 27 April 2016. To exercise your rights, you=
=20
can contact EasyMile at privacy@easymile.com, and if necessary, you may=20
contact the local competent supervisory authority."*

*Cet e-mail et toute=20
pi=E8ce jointe contiennent des informations confidentielles d'EasyMile et n=
e=20
doivent pas =EAtre modifi=E9s ou diffus=E9s sans le consentement =E9crit pr=
=E9alable=20
d'EasyMile. Ils sont destin=E9s exclusivement =E0 leur destinataire.s. Si v=
ous=20
avez re=E7u ce message par erreur, veuillez nous en informer rapidement et=
=20
supprimer imm=E9diatement cet e-mail et toutes ses pi=E8ces jointes.  *

*En=20
tant que responsable de traitement, EasyMile traite des donn=E9es=20
personnelles, conform=E9ment au RGPD europ=E9en (UE) 2016/679 du 27 avril 2=
016.=20
Pour exercer vos droits, vous pouvez contacter EasyMile =E0=20
privacy@easymile.com <mailto:privacy@easymile.com>, et si n=E9cessaire, vou=
s=20
pouvez contacter l'autorit=E9 de contr=F4le locale comp=E9tente.*
