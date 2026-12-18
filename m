Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9560.1797597544972237921
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 04:39:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Ws1STVeN;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 99BAB1476;
	Fri, 18 Dec 2026 04:39:01 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D6D173F86F;
	Fri, 18 Dec 2026 04:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797597544; bh=BQLAMXo6KuoMiRyhwVHGRAlS2Y4yu+JahAyraiakoyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ws1STVeNNrQ/pQNZf15RSxfDGPP9yrH6IZ7Ew+unfGS5X9wh4oomnzb8IaGnwD3eP
	 bVR0De+z6QgLRUX7wke5Eu+V6zFG70B7mSZIfgszEUBrD5RKKldGZ9NwHe4cWB35+Q
	 C1rz8T8KvITqkWHMq2CryLKmVyFrXY0H6AgHN85c=
From: Ross Burton <ross.burton@arm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: twoerner@gmail.com
Subject: [wic][PATCH 2/3] plugins: use to_boolean when interpreting INITRAMFS_IMAGE_BUNDLE
Date: Fri, 18 Dec 2026 12:38:55 +0000
Message-ID: <20261218123856.3020100-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218123856.3020100-1-ross.burton@arm.com>
References: <20261218123856.3020100-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:39:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5779
Content-Type: text/plain; charset="utf-8"

INITRAMFS_IMAGE_BUNDLE is now a bool type. The wicenv file previously
wrote "1" or "0" for this variable, but it will now write "True" or
"False".

Handle all potential forms by using to_boolean to parse the value.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 src/wic/plugins/source/bootimg_efi.py        | 7 ++++---
 src/wic/plugins/source/bootimg_pcbios.py     | 3 ++-
 src/wic/plugins/source/isoimage_isohybrid.py | 7 ++++---
 3 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/src/wic/plugins/source/bootimg_efi.py b/src/wic/plugins/sour=
ce/bootimg_efi.py
index fe6c222..4cf0a6e 100644
--- a/src/wic/plugins/source/bootimg_efi.py
+++ b/src/wic/plugins/source/bootimg_efi.py
@@ -23,6 +23,7 @@ from wic.engine import get_custom_config
 from wic.pluginbase import SourcePlugin
 from wic.misc import (exec_cmd, exec_native_cmd,
                       get_bitbake_var, BOOTDD_EXTRA_SPACE)
+from wic.bb.utils import to_boolean
=20
 logger =3D logging.getLogger('wic')
=20
@@ -91,7 +92,7 @@ class BootimgEFIPlugin(SourcePlugin):
             grubefi_conf +=3D "menuentry '%s'{\n" % (title if title else=
 "boot")
=20
             kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-            if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+            if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
                 if get_bitbake_var("INITRAMFS_IMAGE"):
                     kernel =3D "%s-%s.bin" % \
                         (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbak=
e_var("INITRAMFS_LINK_NAME"))
@@ -175,7 +176,7 @@ class BootimgEFIPlugin(SourcePlugin):
         else:
             # Create systemd-boot configuration using parameters from wk=
s file
             kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-            if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+            if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
                 if get_bitbake_var("INITRAMFS_IMAGE"):
                     kernel =3D "%s-%s.bin" % \
                         (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbak=
e_var("INITRAMFS_LINK_NAME"))
@@ -306,7 +307,7 @@ class BootimgEFIPlugin(SourcePlugin):
         hdddir =3D "%s/hdd/boot" % cr_workdir
=20
         kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+        if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
             if get_bitbake_var("INITRAMFS_IMAGE"):
                 kernel =3D "%s-%s.bin" % \
                     (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbake_va=
r("INITRAMFS_LINK_NAME"))
diff --git a/src/wic/plugins/source/bootimg_pcbios.py b/src/wic/plugins/s=
ource/bootimg_pcbios.py
index f87c337..deb6aed 100644
--- a/src/wic/plugins/source/bootimg_pcbios.py
+++ b/src/wic/plugins/source/bootimg_pcbios.py
@@ -21,6 +21,7 @@ from wic.engine import get_custom_config
 from wic.pluginbase import SourcePlugin
 from wic.misc import (exec_cmd, exec_native_cmd,
                       get_bitbake_var, BOOTDD_EXTRA_SPACE)
+from wic.bb.utils import to_boolean
=20
 logger =3D logging.getLogger('wic')
=20
@@ -260,7 +261,7 @@ class BootimgPcbiosPlugin(SourcePlugin):
         hdddir =3D "%s/hdd/boot" % cr_workdir
=20
         kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+        if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
             if get_bitbake_var("INITRAMFS_IMAGE"):
                 kernel =3D "%s-%s.bin" % \
                     (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbake_va=
r("INITRAMFS_LINK_NAME"))
diff --git a/src/wic/plugins/source/isoimage_isohybrid.py b/src/wic/plugi=
ns/source/isoimage_isohybrid.py
index 0a3ecd3..14dd887 100644
--- a/src/wic/plugins/source/isoimage_isohybrid.py
+++ b/src/wic/plugins/source/isoimage_isohybrid.py
@@ -19,6 +19,7 @@ from wic import WicError
 from wic.engine import get_custom_config
 from wic.pluginbase import SourcePlugin
 from wic.misc import exec_cmd, exec_native_cmd, get_bitbake_var
+from wic.bb.utils import to_boolean
=20
 logger =3D logging.getLogger('wic')
=20
@@ -73,7 +74,7 @@ class IsoImagePlugin(SourcePlugin):
         syslinux_conf +=3D "LABEL boot\n"
=20
         kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+        if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
             if get_bitbake_var("INITRAMFS_IMAGE"):
                 kernel =3D "%s-%s.bin" % \
                     (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbake_va=
r("INITRAMFS_LINK_NAME"))
@@ -122,7 +123,7 @@ class IsoImagePlugin(SourcePlugin):
             grubefi_conf +=3D "menuentry 'boot'{\n"
=20
             kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-            if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+            if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
                 if get_bitbake_var("INITRAMFS_IMAGE"):
                     kernel =3D "%s-%s.bin" % \
                         (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbak=
e_var("INITRAMFS_LINK_NAME"))
@@ -294,7 +295,7 @@ class IsoImagePlugin(SourcePlugin):
             os.remove("%s/initrd.cpio.gz" % cr_workdir)
=20
         kernel =3D get_bitbake_var("KERNEL_IMAGETYPE")
-        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") =3D=3D "1":
+        if to_boolean(get_bitbake_var("INITRAMFS_IMAGE_BUNDLE")):
             if get_bitbake_var("INITRAMFS_IMAGE"):
                 kernel =3D "%s-%s.bin" % \
                     (get_bitbake_var("KERNEL_IMAGETYPE"), get_bitbake_va=
r("INITRAMFS_LINK_NAME"))
--=20
2.43.0

