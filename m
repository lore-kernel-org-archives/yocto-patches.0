Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9558.1797597544277550562
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 04:39:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=uGIfCmfh;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D757A143D;
	Fri, 18 Dec 2026 04:39:00 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 217363F86F;
	Fri, 18 Dec 2026 04:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797597543; bh=ocllnRtj30IcIEGIkUV9FJzXQSl90xDeF4WgGJTSf3k=;
	h=From:To:Cc:Subject:Date:From;
	b=uGIfCmfhTABrEfbbLGe7AMHmOFQffbnJeNBpJGubvhl4MzxGnHrJFjb2tHTD2kkdn
	 YzUOHym9VtU9K5basB2EcZ65fbRDSgzMtX14b2FI8sGG/IvvymNKNHzVBDH84W90U3
	 /EyDKG2YFvRUiH0m9MCIAY0FqUNJ8IGI2bRkE644=
From: Ross Burton <ross.burton@arm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: twoerner@gmail.com
Subject: [wic][PATCH 1/3] wic/bb: add to_boolean()
Date: Fri, 18 Dec 2026 12:38:54 +0000
Message-ID: <20261218123856.3020100-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:39:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5778
Content-Type: text/plain; charset="utf-8"

Add bb.utils.to_boolean() so that we can use it to parse boolean values.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 src/wic/bb/utils.py | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/src/wic/bb/utils.py b/src/wic/bb/utils.py
index 0b40dd0..d3bf97d 100644
--- a/src/wic/bb/utils.py
+++ b/src/wic/bb/utils.py
@@ -22,3 +22,38 @@ def mkdirhier(directory):
     except OSError as e:
         if e.errno !=3D errno.EEXIST or not os.path.isdir(directory):
             raise e
+
+def to_boolean(string, default=3DNone):
+    """
+    Check input string and return boolean value True/False/None
+    depending upon the checks.
+
+    Arguments:
+
+    -  ``string``: input string.
+    -  ``default``: default return value if the input ``string`` is ``No=
ne``,
+       ``0``, ``False`` or an empty string.
+
+    If ``string`` is already a boolean (e.g. a variable assigned with an
+    unquoted ``True`` or ``False`` in metadata), it is returned unchange=
d.
+
+    Returns ``True`` if the string is one of "y", "yes", "1", "true", ``=
False``
+    if the string is one of "n", "no", "0", or "false". Return ``default=
`` if
+    the input ``string`` is ``None``, ``0``, ``False`` or an empty strin=
g.
+    """
+    if isinstance(string, bool):
+        return string
+
+    if not string:
+        return default
+
+    if isinstance(string, int):
+        return string !=3D 0
+
+    normalized =3D string.lower()
+    if normalized in ("y", "yes", "1", "true"):
+        return True
+    elif normalized in ("n", "no", "0", "false"):
+        return False
+    else:
+        raise ValueError("Invalid value for to_boolean: %s" % string)
--=20
2.43.0

