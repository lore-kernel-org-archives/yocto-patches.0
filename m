Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72401.1797934329435565895
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:12:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=z8tUSVsd;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2858D1A1BA8
	for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:12:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E92DF602E5;
	Tue, 22 Dec 2026 10:12:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8ADE4103C1A89;
	Tue, 22 Dec 2026 11:12:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797934326; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=fVUxGoiGIGeffaxiq8j9go2IrafGvUbimhOayQynCmg=;
	b=z8tUSVsdh0izInFqhs5SXpBKVnsEtVNS+o5Ikwaw1gDiHlfOW0i3NUXBqjHZ0qcpNS/MC3
	a2os5uGNCPRGJH4VGKiWT8DB0D8Q51JmVyDU0/Z2PYo+v+mEnQ7RWmPs0aVbZLVIUvOyO5
	ec/lE6gy7PQVOLn6SuPZe+XhSIB5xkuN5nD/m2w2UGgAO2D861MYWCZX1GE5FTV4JlJxBL
	lyLeqtFzN0iSIDW3g1c9aguQMrCJPuqZBJ5ZN5TYkZzuf/SsRzxtEgklDcLBZiO4apz9K8
	CiEx8H/Ab+WDhIpvC/CzVSQcCLacM7CMCO5iG1ao4XT2kOvY4+4l27E+/iYV/Q==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Tue, 22 Dec 2026 11:11:57 +0100
Subject: [PATCH yocto-autobuilder-helper] config: Remove meta-clang
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-mathieu-remove-meta-clang-v1-1-3922c58df0ce@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAOxMKmsC/x2MQQrDIBAAvxL23IVqMYF+pfRgda0LGsOqoSXk7
 5UeB2bmgErCVOE+HSC0c+WyDlCXCVy065uQ/WDQVz0rrTVm2yJTR6FcdsJMzaJLw0Qz+8WGmzJ
 mCTD6TSjw5/9+wLe4VtD2Vl6dkyfBSGkjged5/gD09Wc5hQAAAA==
X-Change-ID: 20261222-mathieu-remove-meta-clang-56d7af31557f
To: yocto-patches@lists.yoctoproject.org
Cc: Khem Raj <raj.khem@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797934324; l=3554;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=OdshRf7ZFPMbhz9yIelyJymPR6dw9TfVLjOXaKq+brE=;
 b=vcFGuUS2JltaDc99hkMGbUEtyzCXlulGMWUFsiihsV9mdiB+H/hQRR8xXQcfdhK1biGHDJQxE
 1pS2JQAGeojDy7iCo5rBL0jRJneDRb7/CAowDG7fo7Nl3CgnYGbuKwm
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:12:11 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5790

Meta-clang is no longer needed with the master branch of
openembedded-core: remove the meta-clang builder configuration and
remove meta-clang from the check-layer-nightly builder.

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 config.json | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/config.json b/config.json
index e30ae754e6c4..ae836adf4e63 100644
--- a/config.json
+++ b/config.json
@@ -1284,7 +1284,7 @@
             }
         },
         "check-layer-nightly" : {
-            "NEEDREPOS" : ["bitbake", "meta-agl", "meta-arm", "meta-aws", "meta-intel", "meta-ti", "meta-openembedded", "meta-virtualization", "meta-clang", "meta-exein", "meta-qcom", "meta-riscv", "meta-mingw"],
+            "NEEDREPOS" : ["bitbake", "meta-agl", "meta-arm", "meta-aws", "meta-intel", "meta-ti", "meta-openembedded", "meta-virtualization", "meta-exein", "meta-qcom", "meta-riscv", "meta-mingw"],
             "step1" : {
                 "shortname" : "Test meta-agl YP Compatibility",
                 "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-agl/meta-agl-core ../meta-agl/meta-netboot --dependency ../meta-openembedded/meta-oe ../meta-openembedded/meta-networking ../meta-openembedded/meta-python --no-auto-dependency"]
@@ -1315,25 +1315,21 @@
                 "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-virtualization --dependency ../meta-openembedded/meta-oe ../meta-openembedded/meta-networking ../meta-openembedded/meta-python ../meta-openembedded/meta-filesystems --no-auto-dependency"]
             },
             "step8" : {
-                "shortname" : "Test meta-clang YP Compatibility",
-                "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-clang --no-auto-dependency"]
-            },
-            "step9" : {
                 "shortname" : "Test meta-exein YP Compatibility",
                 "extravars" : [
                     "HOSTTOOLS:remove = 'clang llvm-strip'"
                 ],
                 "EXTRACMDS" : ["export PATH=$PATH:${SCRIPTSDIR}/exein-path-intercepts; yocto-check-layer-wrapper ../meta-exein --dependency ../meta-openembedded/meta-oe --no-auto-dependency"]
             },
-            "step10" : {
+            "step9" : {
                 "shortname" : "Test meta-qcom YP Compatibility",
                 "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-qcom --no-auto-dependency"]
             },
-            "step11" : {
+            "step10" : {
                 "shortname" : "Test meta-riscv YP Compatibility",
                 "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-riscv --no-auto-dependency"]
             },
-            "step12" : {
+            "step11" : {
                 "shortname" : "Test meta-mingw YP Compatibility",
                 "EXTRACMDS" : ["yocto-check-layer-wrapper ../meta-mingw --no-auto-dependency"]
             }
@@ -2080,11 +2076,6 @@
             "revision" : "HEAD",
             "no-layer-add" : true
         },
-        "meta-clang": {
-            "url" : "https://github.com/kraj/meta-clang.git",
-            "branch" : "master",
-            "revision" : "HEAD"
-        },
         "meta-ti" : {
             "url" : "ssh://git@push.yoctoproject.org/meta-ti",
             "branch" : "master",

---
base-commit: e8616bfe9b139700e2901ff678b81d6b45bd9988
change-id: 20261222-mathieu-remove-meta-clang-56d7af31557f

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

