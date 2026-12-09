Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1478.1796782427431815422
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 18:13:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sBlKwGj7;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: rybczynska@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so399678c88.0
        for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 18:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782427; x=1797387227; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zVrI8XZVufUXrhL3rwE8/kHMvmcfp3GJrJ/flDmZcs=;
        b=sBlKwGj7aQ4SFwIYwXoKowg7w+iT0jiRHwvLcfwJxUgskeetFnBIYZ4JuIkE4kove6
         dvzj+u5rU6Ffj3DXl31CS5UfxTI4xX1pbU7O1AFh5VD25MwFoOi18qzjKzma8eBSk353
         R9/O3yYc9WaQjeZ8NUagQONPGUGAT4RwJjocfYu1p8iH1TH3EtYpOv7Gj2zq60ksessp
         W47y84d6K5IsURVOjr6HiPxnG6HWWT4UcqiWAv8rIlG/I/PpQsk2Zbw1EsMwbTjVnFN0
         irpBZv+HAOvsSTzCHSJSwqRL/V/XAH/u4HyfoEu7ATl8fWDq66I0giNKup8mm0w6h9yh
         FWcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782427; x=1797387227;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zVrI8XZVufUXrhL3rwE8/kHMvmcfp3GJrJ/flDmZcs=;
        b=Yke9cDsyoiaGTEvw5+z9/eyXZTIvzBnNLyF6tCfu8i1CUbXHeWJe917b/eSmZa+E8R
         ByEz2xJ41JGiCIjsWcQvxT3B0CqBCO97jFOwwyh4jIVnuZSBb/dkDdA7k4xsHZIWXaX0
         /LfyFD+cPwWUyJ59+2369WJtAXoWGyCKJNN31iIbfv/CRzq+w4WbSl9pG1icAQa0KqKc
         VAN0YDsVbxpZ4jN76CY0udc9QndbTgyIlyjl3N/8ZuEgZIrNjgVHjQlpvPO/x8EJ4kzI
         Gn4GOGfe9pk0jbe9LYlCJUH+MIajWrp4zWj+m4Yp1XoUT1fhl+FWi4RB1skkuhRz5wB5
         Xr9g==
X-Gm-Message-State: APuU4Z8HJPVszVS+j/elSJtcaCfJ2+S8cx1VUD1ruFpEZtEHNqwK2wyr
	8dxyRY4oDFZtoZvM+nTU8yD6KzPTes5hiEs2o/XJTMIVj4FxdZnndeZJRepwjKqh
X-Gm-Gg: AZFdTZehzDpJ5bdVuSj/dCozL9Ds+mqaG9gATNt9fC9hv1Q3TZ9SqVo+gIfVXGB9g0V
	qHxD5XSNmjxrEGaIAOx10Zp5DgE4oFz0WA/RZRg9WVTpUrPB6K/wYr9FsjQTA9BWCON2D5amxqm
	FXeogzYjrx5v1HWzb7yTND3/BJMunSh4nQ6AaePQPyvsS7jSBcvEkQsTqY3iriOfbJ7HOWNniu4
	7wVlADG5/DRmJCGgm0iSSrqJIAoC8S6lp9gLCjJ4WLc530n10SC2kpIVpPsZoGf9d+PUMuewGBg
	TEOOyCfQwJcNe8xNfaBcbd4ypNx04Pn9p0CyaovRn9yUl+ymSQTR5EEUi9DEOrYTOVvVcSBKAzr
	p7XHLDaVvntIPGAcuxnQhkSeEv46wm9vziHyQa/FyscS62wwYNt8P/wp+lyC8OyyWpk7tgPV7zZ
	BEULOMEA30FnafVv4qK9yMQpT432gqoEJ9r6OolqWVd+33eRvNzowRElsEBLKB5ukBpcll2gm9n
	0E1QW1ATAvZyl1VeZUjBtbfpqQtHjEoqFNYfShH2FooDWu5C8lnwUQcrpV7c6L18AQHPL0WLnwO
	VocRTNKaevx8iUk/f0XTU+0FMui6F/T0AM4KZMOMMCKy99B7PDnv5J4mcsCk8nCivI6erhVQQ9c
	Jz27g2vpyNKC5yoR1UPVf1lyJvHgfdbtPmqtMcZH+7/RJklpXiMARQkDSsTErm80kJ06yf412CH
	Orhw==
X-Received: by 2002:a05:7022:3a05:b0:1b3:abd2:2eb2 with SMTP id a92af1059eb24-1b5fe81d3c4mr1016701c88.10.1796782426575;
        Tue, 08 Dec 2026 18:13:46 -0800 (PST)
Return-Path: <rybczynska@gmail.com>
Received: from penguin.lxd (fs98a57d9c.tkyc007.ap.nuro.jp. [152.165.125.156])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm2621071c88.9.2026.12.08.18.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:13:46 -0800 (PST)
From: Marta Rybczynska <rybczynska@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: scott.murray@konsulko.com,
	Marta Rybczynska <rybczynska@gmail.com>
Subject: [meta-security][master-next][PATCH] Add SECURITY.md
Date: Wed,  9 Dec 2026 03:13:17 +0100
Message-Id: <20261209021317.3014-1-rybczynska@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 02:13:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5710
Content-Type: text/plain; charset="utf-8"

Add SECURITY.md in all sub-layers.

Signed-off-by: Marta Rybczynska <rybczynska@gmail.com>
---
 SECURITY.md                | 22 ++++++++++++++++++++++
 meta-hardening/SECURITY.md | 22 ++++++++++++++++++++++
 meta-integrity/SECURITY.md | 22 ++++++++++++++++++++++
 meta-parsec/SECURITY.md    | 22 ++++++++++++++++++++++
 meta-security/SECURITY.md  | 22 ++++++++++++++++++++++
 meta-tpm/SECURITY.md       | 22 ++++++++++++++++++++++
 6 files changed, 132 insertions(+)
 create mode 100644 SECURITY.md
 create mode 100644 meta-hardening/SECURITY.md
 create mode 100644 meta-integrity/SECURITY.md
 create mode 100644 meta-parsec/SECURITY.md
 create mode 100644 meta-security/SECURITY.md
 create mode 100644 meta-tpm/SECURITY.md

diff --git a/SECURITY.md b/SECURITY.md
new file mode 100644
index 0000000..ce72f96
--- /dev/null
+++ b/SECURITY.md
@@ -0,0 +1,22 @@
+How to Report a Potential Vulnerability?
+========================================
+
+If you would like to report a public issue (for example, one with a released
+CVE number), please report it to the mailing list:
+
+  yocto-patches@lists.yoctoproject.org  
+
+with the layer name in the title.
+
+If you are dealing with a not-yet released or urgent issue, please send a
+message to one of the maintainers listed in the README. Include as many
+details as possible:
+  - the layer or software module affected
+  - the recipe and its version
+  - any example code, if available
+
+Branches maintained with security fixes
+---------------------------------------
+
+See https://wiki.yoctoproject.org/wiki/Releases for the list of current
+releases.  We only accept patches for the LTS releases and the master branch.
diff --git a/meta-hardening/SECURITY.md b/meta-hardening/SECURITY.md
new file mode 100644
index 0000000..ce72f96
--- /dev/null
+++ b/meta-hardening/SECURITY.md
@@ -0,0 +1,22 @@
+How to Report a Potential Vulnerability?
+========================================
+
+If you would like to report a public issue (for example, one with a released
+CVE number), please report it to the mailing list:
+
+  yocto-patches@lists.yoctoproject.org  
+
+with the layer name in the title.
+
+If you are dealing with a not-yet released or urgent issue, please send a
+message to one of the maintainers listed in the README. Include as many
+details as possible:
+  - the layer or software module affected
+  - the recipe and its version
+  - any example code, if available
+
+Branches maintained with security fixes
+---------------------------------------
+
+See https://wiki.yoctoproject.org/wiki/Releases for the list of current
+releases.  We only accept patches for the LTS releases and the master branch.
diff --git a/meta-integrity/SECURITY.md b/meta-integrity/SECURITY.md
new file mode 100644
index 0000000..ce72f96
--- /dev/null
+++ b/meta-integrity/SECURITY.md
@@ -0,0 +1,22 @@
+How to Report a Potential Vulnerability?
+========================================
+
+If you would like to report a public issue (for example, one with a released
+CVE number), please report it to the mailing list:
+
+  yocto-patches@lists.yoctoproject.org  
+
+with the layer name in the title.
+
+If you are dealing with a not-yet released or urgent issue, please send a
+message to one of the maintainers listed in the README. Include as many
+details as possible:
+  - the layer or software module affected
+  - the recipe and its version
+  - any example code, if available
+
+Branches maintained with security fixes
+---------------------------------------
+
+See https://wiki.yoctoproject.org/wiki/Releases for the list of current
+releases.  We only accept patches for the LTS releases and the master branch.
diff --git a/meta-parsec/SECURITY.md b/meta-parsec/SECURITY.md
new file mode 100644
index 0000000..ce72f96
--- /dev/null
+++ b/meta-parsec/SECURITY.md
@@ -0,0 +1,22 @@
+How to Report a Potential Vulnerability?
+========================================
+
+If you would like to report a public issue (for example, one with a released
+CVE number), please report it to the mailing list:
+
+  yocto-patches@lists.yoctoproject.org  
+
+with the layer name in the title.
+
+If you are dealing with a not-yet released or urgent issue, please send a
+message to one of the maintainers listed in the README. Include as many
+details as possible:
+  - the layer or software module affected
+  - the recipe and its version
+  - any example code, if available
+
+Branches maintained with security fixes
+---------------------------------------
+
+See https://wiki.yoctoproject.org/wiki/Releases for the list of current
+releases.  We only accept patches for the LTS releases and the master branch.
diff --git a/meta-security/SECURITY.md b/meta-security/SECURITY.md
new file mode 100644
index 0000000..ce72f96
--- /dev/null
+++ b/meta-security/SECURITY.md
@@ -0,0 +1,22 @@
+How to Report a Potential Vulnerability?
+========================================
+
+If you would like to report a public issue (for example, one with a released
+CVE number), please report it to the mailing list:
+
+  yocto-patches@lists.yoctoproject.org  
+
+with the layer name in the title.
+
+If you are dealing with a not-yet released or urgent issue, please send a
+message to one of the maintainers listed in the README. Include as many
+details as possible:
+  - the layer or software module affected
+  - the recipe and its version
+  - any example code, if available
+
+Branches maintained with security fixes
+---------------------------------------
+
+See https://wiki.yoctoproject.org/wiki/Releases for the list of current
+releases.  We only accept patches for the LTS releases and the master branch.
diff --git a/meta-tpm/SECURITY.md b/meta-tpm/SECURITY.md
new file mode 100644
index 0000000..ce72f96
--- /dev/null
+++ b/meta-tpm/SECURITY.md
@@ -0,0 +1,22 @@
+How to Report a Potential Vulnerability?
+========================================
+
+If you would like to report a public issue (for example, one with a released
+CVE number), please report it to the mailing list:
+
+  yocto-patches@lists.yoctoproject.org  
+
+with the layer name in the title.
+
+If you are dealing with a not-yet released or urgent issue, please send a
+message to one of the maintainers listed in the README. Include as many
+details as possible:
+  - the layer or software module affected
+  - the recipe and its version
+  - any example code, if available
+
+Branches maintained with security fixes
+---------------------------------------
+
+See https://wiki.yoctoproject.org/wiki/Releases for the list of current
+releases.  We only accept patches for the LTS releases and the master branch.
-- 
2.39.5

