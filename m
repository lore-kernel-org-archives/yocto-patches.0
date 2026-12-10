Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [208.88.110.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16649.1796891599838613916
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 00:33:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@savoirfairelinux.com header.s=DFC430D2-D198-11EC-948E-34200CB392D2 header.b=Yx/AWaWF;
 spf=pass (domain: savoirfairelinux.com, ip: 208.88.110.44, mailfrom: tanguy.raufflet@savoirfairelinux.com)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 9D4403D81820
	for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 03:33:18 -0500 (EST)
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10032)
 with ESMTP id TrsdHPhK_79Y; Thu, 10 Dec 2026 03:33:15 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 4DF7F3D81839;
	Thu, 10 Dec 2026 03:33:15 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.savoirfairelinux.com 4DF7F3D81839
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=savoirfairelinux.com; s=DFC430D2-D198-11EC-948E-34200CB392D2;
	t=1796891595; bh=/uyD7HS0wSBzhZmRDT5A3RXk+K7GUsrgrCvGUbLqc+o=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=Yx/AWaWFdz2ayaNZzOHD8PlHg2WwwcR+RZeu6jqBXpYOcb3oalrUJJa9Q7xo46j5I
	 2g0aOK+IMijv/bErNsp9KN84u6/L14CPbWORufXnJ5QVRj6VhPFXNWlDhmQd81Lh0t
	 CcuQ3L4lZntzKL/fRpu2o5i+qfRYE48XenMAysJh6j4Q48tSN7TH5msLcF3wKRuUau
	 zo5WCnLR1iWN4V088CJ+K6Z28VICzxL9xFsuZbzrXLAwMCFrXscnH47I0xROt1DCCY
	 JS5gGP2869dLK85PW4VriEhSkBfUhZNACs8hoWgU4WmrDTkFef11hL3S25wAwbd2qA
	 FtKkDAhGMnkCg==
X-Virus-Scanned: amavis at mail.savoirfairelinux.com
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10026)
 with ESMTP id xdf6xlerL-nx; Thu, 10 Dec 2026 03:33:15 -0500 (EST)
Received: from traufflet-desktop.rennes.sfl (80-15-101-118.ftth.fr.orangecustomers.net [80.15.101.118])
	by mail.savoirfairelinux.com (Postfix) with ESMTPSA id B9F593D81820;
	Thu, 10 Dec 2026 03:33:14 -0500 (EST)
From: "Tanguy Raufflet" <tanguy.raufflet@savoirfairelinux.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Subject: [meta-security][PATCH v2] recipes-scanners: bump checksec to 3.2.0
Date: Thu, 10 Dec 2026 09:33:11 +0100
Message-ID: <20261210083311.35894-1-tanguy.raufflet@savoirfairelinux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d58d49db-c013-c93f-141d-11c1414c5983@konsulko.com>
References: <d58d49db-c013-c93f-141d-11c1414c5983@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 09:52:30 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5730
Content-Type: text/plain; charset="utf-8"

Replace the checksec 2.6.0 recipe, which uses the old shell-script
implementation, with checksec 3.2.0 which uses the Go-based
implementation. According to the upstream documentation, the Go version
is almost 15 times faster than the shell script version.

The recipe was generated with devtool and then completed by hand:
- checksec-licenses.inc lists the licenses of the Go module dependencies
- checksec-go-mods.inc lists the Go module dependencies (go-mod class)

A typical use case for this tool is to perform QA checks on binaries to
ensure that security hardening features are properly enabled. Add the
native build support to allow it to run on the host system during the
build process.

The runtime tests have been adapted to use the Go-based subcommands
because checksec 3.x no longer accepts the shell script options.

Signed-off-by: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
---
Changes in v2:
- Squash the series into a single patch
- Re-introduce the go-mod-update-modules inherit in the recipe

 lib/oeqa/runtime/cases/checksec.py            |  6 +-
 .../checksec/checksec-go-mods.inc             | 60 +++++++++++++++++++
 .../checksec/checksec-licenses.inc            | 25 ++++++++
 recipes-scanners/checksec/checksec_2.6.0.bb   | 19 ------
 recipes-scanners/checksec/checksec_3.2.0.bb   | 19 ++++++
 5 files changed, 107 insertions(+), 22 deletions(-)
 create mode 100644 recipes-scanners/checksec/checksec-go-mods.inc
 create mode 100644 recipes-scanners/checksec/checksec-licenses.inc
 delete mode 100644 recipes-scanners/checksec/checksec_2.6.0.bb
 create mode 100644 recipes-scanners/checksec/checksec_3.2.0.bb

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
diff --git a/recipes-scanners/checksec/checksec-go-mods.inc b/recipes-sca=
nners/checksec/checksec-go-mods.inc
new file mode 100644
index 0000000..fa03180
--- /dev/null
+++ b/recipes-scanners/checksec/checksec-go-mods.inc
@@ -0,0 +1,60 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+SRC_URI +=3D "\
+    gomod://cyphar.com/go-pathrs;version=3Dv0.2.2;mod=3D1;sha256sum=3D77=
eba3c67c7d0691cc969be77dca27d3afbc4fce4933bb459cea8da00b8cdd3a \
+    gomod://github.com/BurntSushi/toml;version=3Dv1.5.0;mod=3D1;sha256su=
m=3D45d78b80571999b6a258da0f21673da39e6b501349c033a4acd169437411d733 \
+    gomod://github.com/cpuguy83/go-md2man/v2;version=3Dv2.0.6;mod=3D1;sh=
a256sum=3Dbb81a9e2d14d9a586f0591853bdaad230d8cdf0d8d6ffa71dddae249ad573cc=
9 \
+    gomod://github.com/cyphar/filepath-securejoin;version=3Dv0.6.1;sha25=
6sum=3Dbb04848c968a45eb74ca7e9236d10579c4612b40cf5cd78203ee3f604b05f9e9 \
+    gomod://github.com/fatih/color;version=3Dv1.19.0;sha256sum=3D694b426=
5dc678e2a65b196371d5a6ec4eed3739f12a16021dcd2f0c1355d0ec6 \
+    gomod://github.com/go-ole/go-ole;version=3Dv1.2.6;mod=3D1;sha256sum=3D=
de7da59858d6121956da002ded711242cc14ecf597e932a8625246418fd3bbaa \
+    gomod://github.com/go-ole/go-ole;version=3Dv1.3.0;mod=3D1;sha256sum=3D=
fcf0840f2ff50fbc3b5a54b9d4cb240c64d47003ab03e420aeff0057015a8953 \
+    gomod://github.com/inconshreveable/mousetrap;version=3Dv1.1.0;mod=3D=
1;sha256sum=3D1c1b15911aa8a0bd5cd0f6670ec23d1086496f3615fdf53306aff2b476c=
e9be1 \
+    gomod://github.com/lorenzosaino/go-sysctl;version=3Dv0.3.1;sha256sum=
=3D77c14fc0aeab01357e01d4d82c6c48c61c1734157806622de5b037995f51c502 \
+    gomod://github.com/lufia/plan9stats;version=3Dv0.0.0-20251013123823-=
9fd1530e3ec3;mod=3D1;sha256sum=3D37a53f16d9ab910339d4395983695afb4490aae0=
1435c0a59980675c45d0bd95 \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.14;sha256sum=3D=
5e0e7925a070bb5bd11b4097e1a7b608167f0217ee83901b44c135f6e5e85c78 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.20;sha256sum=3Df2d=
5f89ca451577e17464b9bb596dc0d0ecececb5eaa63622c41b57cd0b7b8cc \
+    gomod://github.com/opencontainers/selinux;version=3Dv1.15.1;sha256su=
m=3D250e54ef28635521fc3f9682a4f958c6b1e8323318ae3c9c888ce775d43756bd \
+    gomod://github.com/power-devops/perfstat;version=3Dv0.0.0-2024022122=
4432-82ca36839d55;mod=3D1;sha256sum=3D05744a9262bcd294613e65624f3f8bae83d=
79a58aa48b8328c7df91190aa07bf \
+    gomod://github.com/russross/blackfriday/v2;version=3Dv2.1.0;mod=3D1;=
sha256sum=3Dc39547cce6e866e8cfa395d2937bce30801cd07f0b901c2133248f1fba12f=
58d \
+    gomod://github.com/shirou/gopsutil/v3;version=3Dv3.24.5;sha256sum=3D=
95ae6f59bf23d3400d96bdd3b8c84117effbd59cfab6ab37bd667d4b0ed79518 \
+    gomod://github.com/shoenig/go-m1cpu;version=3Dv0.1.7;mod=3D1;sha256s=
um=3Dd2e11dd1ce474094b78b2b33b8cbf00a46392534fac489ecaf9139721ea8f7b0 \
+    gomod://github.com/spf13/cobra;version=3Dv1.10.2;sha256sum=3Da00aae6=
fcd631e0fde52c98604452ff70e1b73c3b8a560d68db15aff5e26872d \
+    gomod://github.com/spf13/pflag;version=3Dv1.0.10;sha256sum=3Da246b8c=
9d3daa87d6c634cdfee1bdf7fa53d5817eeef4fa0c6da43edd12de4ca \
+    gomod://github.com/spf13/pflag;version=3Dv1.0.9;mod=3D1;sha256sum=3D=
16c6dfc0eb58eb3c9113ce197d460c6725c647e4688ac26d31c8ed69f1ebbc68 \
+    gomod://github.com/tklauser/go-sysconf;version=3Dv0.3.16;sha256sum=3D=
d4c896f77e5934f54d772b5f6a8f8043b8d34df189f6581bc2ba84d239a6b643 \
+    gomod://github.com/tklauser/numcpus;version=3Dv0.11.0;sha256sum=3D7a=
7527e1f68059a77189ae875c294e5c310925fbb8ba5a6c794edd2b7e687267 \
+    gomod://github.com/u-root/u-root;version=3Dv0.16.0;sha256sum=3D3c84d=
85161f9950da2cb1023d1044de58ae8e4cebfb832eba2c1e56ec29963d8 \
+    gomod://github.com/yusufpapurcu/wmi;version=3Dv1.2.4;mod=3D1;sha256s=
um=3Dff2a9c8c99aaed6bc6984eae094a9e8cdc36f6ab2ef2c56779dd98ecc583135b \
+    gomod://go.yaml.in/yaml/v2;version=3Dv2.4.3;sha256sum=3Dbacc1ac9ed60=
0be2df58f88b88d5c1b6f6473526fa4069f61549f64b81b09f41 \
+    gomod://go.yaml.in/yaml/v3;version=3Dv3.0.4;mod=3D1;sha256sum=3D2989=
f8b800605890ad40cf49109b0b6a972bda79d92df236d40ddb798093127e \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190308221718-c2843e01=
d9a2;mod=3D1;sha256sum=3D33ed070a5a66e0960685ac5386440e1b59899e74d8a38a11=
80685e72a2195ded \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20191011191535-87dc89f0=
1550;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda=
41457c2a276f3be3 \
+    gomod://golang.org/x/exp/typeparams;version=3Dv0.0.0-20251125195548-=
87e1e737ad39;mod=3D1;sha256sum=3D55b580c18fa54ef821e63bf75791ca545cba87c6=
5953510b648ac9c158c9f06c \
+    gomod://golang.org/x/lint;version=3Dv0.0.0-20241112194109-818c5a8040=
67;mod=3D1;sha256sum=3D4be743c2c22d63cc685d604114b0ab9312ab1f1c35266441e5=
03317b78b7cf50 \
+    gomod://golang.org/x/mod;version=3Dv0.1.1-0.20191105210325-c90efee70=
5ee;mod=3D1;sha256sum=3Dd76bbdea81d196d09858967a67ac805dacecdd1fb30c5001a=
187d24c129b1597 \
+    gomod://golang.org/x/mod;version=3Dv0.30.0;mod=3D1;sha256sum=3D8b27e=
c1214a37527158dd20611e4b684081c0b8c6056959b7cc3ecd7b2570674 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190404232315-eb5bcb51f2a=
3;mod=3D1;sha256sum=3Df7046769daac02beb57cbcc481280df59fb403c96fe8262282a=
ba858c7f7fa4d \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190620200207-3b0461eec85=
9;mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f5366=
8eca2b4ab41da \
+    gomod://golang.org/x/sync;version=3Dv0.0.0-20190423024810-112230192c=
58;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225c=
ea52686794161c \
+    gomod://golang.org/x/sync;version=3Dv0.18.0;mod=3D1;sha256sum=3Dd333=
c54b74af8a0b8ec748d37c5972d27b9d088b9e45c8bf5c3ab520d2113090 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190215142949-d0b11bdaac8=
a;mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f80=
57fb50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190412213103-97732733099=
d;mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431=
ece4742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190916202348-b4ddaad3f8a=
3;mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431=
ece4742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20201204225414-ed752295db8=
8;mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431=
ece4742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.1.0;mod=3D1;sha256sum=3Df03333=
3096fe198f3151deed93f2deba74e50bbfe7739134045bc3b7ce4a5024 \
+    gomod://golang.org/x/sys;version=3Dv0.42.0;sha256sum=3D99df0ad90183d=
ebc80aee0b7489648574c6baa0c1cf5da37aaf591cf2e2d426a \
+    gomod://golang.org/x/sys;version=3Dv0.6.0;mod=3D1;sha256sum=3Df03333=
3096fe198f3151deed93f2deba74e50bbfe7739134045bc3b7ce4a5024 \
+    gomod://golang.org/x/text;version=3Dv0.3.0;mod=3D1;sha256sum=3D36879=
d586fd8001e84da8787190a11e4f78749e2a81dfe8b9b6931899fff31cf \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200130002326-2f3ba24bd=
6e7;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda55=
74b26b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.39.0;mod=3D1;sha256sum=3Db47=
9807449df634074dd08e8e15065ed90bb91e123a1664e4ef34ca07fd4c0ac \
+    gomod://golang.org/x/tools/go/expect;version=3Dv0.1.1-deprecated;mod=
=3D1;sha256sum=3D0995d960f35334cd5c1caa9748e280ce531f2e06fe092466c77817ce=
b7a32f08 \
+    gomod://golang.org/x/xerrors;version=3Dv0.0.0-20191011141410-1b5146a=
dd898;mod=3D1;sha256sum=3Daa5e3ec9bb7b9f681609efac019d9de1a7ba7719248ff1e=
aa27e78882db3d7f5 \
+    gomod://gopkg.in/check.v1;version=3Dv0.0.0-20161208181325-20d25e2804=
05;mod=3D1;sha256sum=3D5c306e0d633cd66a11b40e2e5fbbc6da42110db7d72ea3c152=
4ceb45ee40c33f \
+    gomod://honnef.co/go/tools;version=3Dv0.6.1;mod=3D1;sha256sum=3D3edb=
15a24dcd27d361ea646827c71fa485fd06b9c8e514b4a3f029eaeb3e4ea7 \
+    gomod://pgregory.net/rapid;version=3Dv1.3.0;mod=3D1;sha256sum=3De24c=
45f61329f3030d3d6e1fcd213935796cc9d418a1bb474e53fdf5bd4f65f4 \
+    gomod://sigs.k8s.io/yaml;version=3Dv1.6.0;sha256sum=3Dcf88648a471581=
817b00a42ee8d24fd73eb0e3503998cf46d8e63787e11e5052 \
+"
diff --git a/recipes-scanners/checksec/checksec-licenses.inc b/recipes-sc=
anners/checksec/checksec-licenses.inc
new file mode 100644
index 0000000..04cfb09
--- /dev/null
+++ b/recipes-scanners/checksec/checksec-licenses.inc
@@ -0,0 +1,25 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+LICENSE +=3D "& Apache-2.0 & BSD-3-Clause & MIT & MPL-2.0"
+
+LIC_FILES_CHKSUM +=3D "\
+    file://pkg/mod/github.com/cyphar/filepath-securejoin@v0.6.1/COPYING.=
md;md5=3D048cdd67beeeb4338809b85793683c91;spdx=3DBSD-3-Clause%20AND%20MPL=
-2.0 \
+    file://pkg/mod/github.com/fatih/color@v1.19.0/LICENSE.md;md5=3D316e6=
d590bdcde7993fb175662c0dd5a;spdx=3DMIT \
+    file://pkg/mod/github.com/lorenzosaino/go-sysctl@v0.3.1/LICENSE;md5=3D=
bea687ab4b670e2157f5ba2ce1e08dd5;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/mattn/go-colorable@v0.1.14/LICENSE;md5=3D2=
4ce168f90aec2456a73de1839037245;spdx=3DMIT \
+    file://pkg/mod/github.com/mattn/go-isatty@v0.0.20/LICENSE;md5=3Df509=
beadd5a11227c27b5d2ad6c9f2c6;spdx=3DMIT \
+    file://pkg/mod/github.com/opencontainers/selinux@v1.15.1/LICENSE;md5=
=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/shirou/gopsutil/v3@v3.24.5/LICENSE;md5=3Da=
e6de3dee02712a1e55b280671be53bf;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/spf13/cobra@v1.10.2/LICENSE.txt;md5=3D920d=
76114a32b0fb75b3f2718c5a91be;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/spf13/pflag@v1.0.10/LICENSE;md5=3D1e8b7dc8=
b906737639131047a590f21d;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/tklauser/go-sysconf@v0.3.16/LICENSE;md5=3D=
d4eb2084b3083d2c275ec52ef4ba9ac1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/tklauser/numcpus@v0.11.0/LICENSE;md5=3D3b8=
3ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/u-root/u-root@v0.16.0/LICENSE;md5=3Dbf431b=
f303eaf01f17bef6624d9f2208;spdx=3DBSD-3-Clause \
+    file://pkg/mod/go.yaml.in/yaml/v2@v2.4.3/LICENSE;md5=3De3fc50a88d0a3=
64313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/golang.org/x/sys@v0.42.0/LICENSE;md5=3D7998cb338f82d1=
5c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/sigs.k8s.io/yaml@v1.6.0/LICENSE;md5=3Db5d30dd5bc47d1b=
56b678ac06dead1c7;spdx=3DApache-2.0%20AND%20MIT \
+"
diff --git a/recipes-scanners/checksec/checksec_2.6.0.bb b/recipes-scanne=
rs/checksec/checksec_2.6.0.bb
deleted file mode 100644
index 192e249..0000000
--- a/recipes-scanners/checksec/checksec_2.6.0.bb
+++ /dev/null
@@ -1,19 +0,0 @@
-SUMMARY =3D "Linux system security checks"
-DESCRIPTION =3D "The checksec script is designed to test what standard L=
inux OS and PaX security features are being used."
-SECTION =3D "security"
-LICENSE =3D "BSD-3-Clause"
-HOMEPAGE =3D "https://github.com/slimm609/checksec.sh"
-
-LIC_FILES_CHKSUM =3D "file://LICENSE.txt;md5=3D879b2147c754bc040c29e9c3b=
84da836"
-
-SRCREV =3D "2753ebb89fcdc96433ae8a4c4e5a49214a845be2"
-SRC_URI =3D "git://github.com/slimm609/checksec.sh;branch=3Dmain;protoco=
l=3Dhttps"
-
-do_install() {
-    install -d ${D}${bindir}
-    install -m 0755 ${S}/checksec ${D}${bindir}
-}
-
-RDEPENDS:${PN} =3D "bash openssl-bin binutils findutils file procps"
-
-BBCLASSEXTEND =3D "native"
diff --git a/recipes-scanners/checksec/checksec_3.2.0.bb b/recipes-scanne=
rs/checksec/checksec_3.2.0.bb
new file mode 100644
index 0000000..4d91006
--- /dev/null
+++ b/recipes-scanners/checksec/checksec_3.2.0.bb
@@ -0,0 +1,19 @@
+SUMMARY =3D "Tool to check system for binary-hardening"
+DESCRIPTION =3D "Security tool that checks which compiler and OS exploit=
 mitigations are enabled"
+HOMEPAGE =3D "https://github.com/slimm609/checksec"
+SECTION =3D "security"
+LICENSE =3D "BSD-3-Clause"
+LIC_FILES_CHKSUM =3D "file://src/${GO_IMPORT}/LICENSE;md5=3D879b2147c754=
bc040c29e9c3b84da836"
+
+PV =3D "3.2.0+git"
+SRC_URI =3D "git://${GO_IMPORT};protocol=3Dhttps;nobranch=3D1;destsuffix=
=3D${GO_SRCURI_DESTSUFFIX}"
+
+SRCREV =3D "c8afc72b017a693c94a64cde0955b143502c3f40"
+
+require ${BPN}-licenses.inc
+require ${BPN}-go-mods.inc
+GO_IMPORT =3D "github.com/slimm609/checksec"
+
+inherit go-mod go-mod-update-modules
+
+BBCLASSEXTEND =3D "native"
--=20
2.56.1

