Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1477.1796782719195947277
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 18:18:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lFxMInr/;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: rybczynska@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0414c1062so3049105ad.2
        for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 18:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782718; x=1797387518; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PMhYQiVAsf8guKuqYTtfbi29u/At1465YRR8sVMCYmU=;
        b=lFxMInr/jx+4OAnOlQC8L6IAJTB+wRSzR6H6OVN7kGYH3O4QfTYPCQJMe0Pl/cp/Cp
         P4pAS4Zi9728GMl3KslL74U9swLHB8BhV6QSNdreHFQTa1zq3BH5KiUe9To8732FF7Od
         82YkSvlAlVepArEbukEdOE05I8r7sPXBwBE7hZGoYinYqCJPueVMroHUsXwgaKq4ChoE
         Eo+I9sKGuXqsltNtbZehD2LLkAfoJn/+3at4lv5QHMAaW5PVLNlDdIfl75s3eJvk+zBG
         x0INbMheZcA9/0dj5UQvA680q/HY+/5UhKT3ImlVtcwDCZcmhNN4oDIboi4b2bykarXz
         jR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782718; x=1797387518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMhYQiVAsf8guKuqYTtfbi29u/At1465YRR8sVMCYmU=;
        b=W4pyyC7NA5wFwfQ7KAE2VMuO+eA1WBZcWs2B4+cOemrHgufrpOlR9vbLynamkIZOZb
         LR3Q/ClT3I1m7M9uSxTEsKroKylsrk6OzNTfN0muho3WJ34gpf+HxIq7UqvQD2l/UOE+
         60pmlhz4Y6CWzIBifPWpEh4fRCgVjiBjJGzR39Wx4bMJJP5XhocaiknwaS1V2LDiVXDL
         E7KD21znvS1SKI3aIX+w3CbxdiMNzWSgXUhqoDED5J+pOssUjFVTcdww7I8Kdj0BSEww
         1x1VfHA8dC5wCqeA1H6acl5Trf6zAHvmRcOqooqfIBg87a+9xi8eN0Fdj7fZpf/PmdyZ
         hxZQ==
X-Gm-Message-State: AB4q+uHl41uXLedJQS/wz7ygFYetcOUiZsgdICmLwFYYLjft9p2xltza
	3mHhiosUCs9mhhCEUxJ1cBqSS3syi+ooJrvzrNrTZJn4+97IeNXK8OhSq6Kux58a
X-Gm-Gg: AZFdTZdHWt92q+0y7IzO3m1F7/4CXcNrWwYtnD70UkuxJqtxqzp2UYKH6TKovXSRJA+
	HRoQdEB+lhjfAVZvEeEmia2tz5a92oE497FqidPjgVjFU4o09dGl4J/JLy1wsUAxPQytvVpWJNX
	PE6ASampWyGWusSOXdXylB9ht5UBFqVBuXk+gwdYxfokSJPddQb7Y7l7DpaNMn9Dvu77O9H8Gui
	UAW/JzCWPOXept769xzSJTGGeG0lYSulplxjat6j3rSwXqu2DfgHA/z5Hx9GyLmwegRNZD2KfG5
	k08KwMpeXAjgO0PuBXFgWxlnP73gABq/uZ/9MHp9Cgv+XH5ox/N2AIoZm045IT3Rg7gcl5nGYYQ
	fjm51lP5RCZSQ8EGUmPoxcfp+3slHTb4oXMLeXrNnDY/FzFKRQkIhA4Dw5wrLfLvRVciZYMmSIJ
	pxTgfyGJFCTk93MRib0qqYQVBt8BSkFBMRp57bj/7e066SEZzZeU5Xlb23e2JauSQLQJY0vvMTJ
	ruidZ16EY0mww5I0LfVy4+X7Vgt4z5ExbjCBUdOrBUpL0qbQjwM0ClMZnkzvQ2PTbtSP3HKlIi5
	akC6qYdP4a1ctsXN/ezaXWqBCnGvwAm/V0pwEwUOrB9MtT+wbGeHXh9Thfy5Gz9u3uTMoG1LhWV
	KEYj56ZQacASF7BDkAL6ZAyX/yXpsNRzjzpOPRue2eQPgd92AX1im+bgfJzfzPV9VXLb3jiTknE
	wc4A==
X-Received: by 2002:a17:903:2c8:b0:2ef:f432:3fab with SMTP id d9443c01a7336-2f42c438a90mr12414495ad.43.1796782718408;
        Tue, 08 Dec 2026 18:18:38 -0800 (PST)
Return-Path: <rybczynska@gmail.com>
Received: from penguin.lxd (fs98a57d9c.tkyc007.ap.nuro.jp. [152.165.125.156])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm5046645ad.74.2026.12.08.18.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:18:37 -0800 (PST)
From: Marta Rybczynska <rybczynska@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: scott.murray@konsulko.com,
	Marta Rybczynska <rybczynska@gmail.com>
Subject: [meta-security][master-next][PATCH] meta-security: re-add README.md
Date: Wed,  9 Dec 2026 03:18:32 +0100
Message-Id: <20261209021832.3142-1-rybczynska@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 02:18:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5711
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Marta Rybczynska <rybczynska@gmail.com>
---
 meta-security/README.md | 99 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 meta-security/README.md

diff --git a/meta-security/README.md b/meta-security/README.md
new file mode 100644
index 0000000..3a916ba
--- /dev/null
+++ b/meta-security/README.md
@@ -0,0 +1,99 @@
+Master-next: [pipeline status](https://gitlab.com/ygreky/meta-security/-/pipelines)
+Master: [pipeline status](https://gitlab.com/ygreky/meta-security/-/pipelines)
+
+Meta-security
+=============
+
+The bbappend files for some recipes (e.g. linux-yocto) in this layer need
+to have 'security' in DISTRO_FEATURES to have effect.
+To enable them, add in configuration file the following line.
+
+  DISTRO_FEATURES:append = " security"
+
+If meta-security is included, but security  is not enabled as a
+distro feature a warning is printed at parse time:
+
+    You have included the meta-security layer, but
+    'security' has not been enabled in your DISTRO_FEATURES. Some bbappend files
+    and preferred version setting may not take effect.
+
+If you know what you are doing, this warning can be disabled by setting the following
+variable in your configuration:
+
+  SKIP_META_SECURITY_SANITY_CHECK = 1
+
+This layer provides security tools, hardening tools for Linux kernels
+and libraries for implementing security mechanisms.
+
+Dependencies
+============
+
+This layer depends on:
+
+  URI: https://git.openembedded.org/openembedded-core
+  branch: [same one as checked out for this layer]
+
+  URI: https://git.openembedded.org/meta-openembedded
+  branch: [same one as checked out for this layer]
+
+Adding the security layer to your build
+========================================
+
+In order to use this layer, you need to make the build system aware of
+it.
+
+Assuming the security layer exists at the top-level of your
+yocto build tree, you can add it to the build system by adding the
+location of the security layer to bblayers.conf, along with any
+other layers needed. e.g.:
+
+  BBLAYERS ?= " \
+    /path/to/oe-core/meta \
+    /path/to/meta-openembedded/meta-oe \
+    /path/to/layer/meta-security/meta-security"
+
+Optional Dynamic layer dependancy
+======================================
+
+  URI: https://git.openembedded.org/meta-openembedded/meta-oe
+
+  URI: https://git.openembedded.org/meta-openembedded/meta-perl
+
+  URI: https://git.openembedded.org/meta-openembedded/meta-python
+
+  BBLAYERS += "/path/to/layer/meta-openembedded/meta-oe"
+  BBLAYERS += "/path/to/layer/meta-openembedded/meta-perl"
+  BBLAYERS += "/path/to/layer/meta-openembedded/meta-python"
+
+This will activate the dynamic-layer mechanism.
+
+
+
+Maintenance
+======================================
+
+Send pull requests, patches, comments or questions to yocto-patches@lists.yoctoproject.org  
+
+When sending single patches, please using something like:
+'git send-email -1 --to yocto-patches@lists.yoctoproject.org --subject-prefix=meta-security][PATCH'
+
+These values can be set as defaults for this repository:
+
+$ git config sendemail.to yocto-patches@lists.yoctoproject.org
+$ git config format.subjectPrefix meta-security][PATCH
+
+Now you can just do 'git send-email origin/master' to send all local patches.
+
+For pull requests, please use create-pull-request and send-pull-request. 
+
+Maintainers:
+Scott Murray <scott.murray@konsulko.com>
+Marta Rybczynska <rybczynska@gmail.com>
+
+
+License
+=======
+
+All metadata is MIT licensed unless otherwise stated. Source code included
+in tree for individual recipes is under the LICENSE stated in each recipe
+(.bb file) unless otherwise stated.
-- 
2.39.5

