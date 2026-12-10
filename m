Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13327.1796873343362536179
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 19:29:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=VsHmlJGj;
 spf=pass (domain: konsulko.com, ip: 209.85.221.174, mailfrom: scott.murray@konsulko.com)
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so570623e0c.3
        for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 19:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796873342; x=1797478142; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kVFjjhrLWBO9oiSf5n0PCo8BaqZ5QpP/dduWjrYRiOU=;
        b=VsHmlJGjL0LZG6Bw7gDl4qHJX6H/1L5MhXbc8Xar6uUVO5xF1cQUfl24huQBTawQ1y
         nF5VJum1mjxcqhnTFXzHyCdpfwPAODzlEqxUr0Ip265zTPH+JlFQJQlcGuNeSVVBywU5
         ++rSiujZutEfusnOQkUG5yrNDFscO7d+yXnPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873342; x=1797478142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kVFjjhrLWBO9oiSf5n0PCo8BaqZ5QpP/dduWjrYRiOU=;
        b=bFnBBoIJDyE8yuCu4CYt6mLyzSRUdIl42Yb3t+B+NHtWIz2anBJXvIyX8LWil0NyBT
         tlPAmn//MjsAz3XpUst6dtpsNQ6CGLs73NWT87OMzMll3qV92Vx3P7bmaKdqJZGp1bfN
         yv/VULO85xhY2gGExktygYjkuZyP4spBFbgeT32+ugOuGGhPtksVlSjGTCN4x620YdRZ
         6LdIksznKfxb6FbOo6zxkRWui6sXx8Y6G0eBoI0MhKld12sDW4EnRSn8D/6SnDyrPnz3
         IPpmbyWoHdzGyqmhO0PNhL48jtaRiUxRNPaDymyr7jsAAElHLj6pCHmtp8grbVc7Puyz
         DpZA==
X-Gm-Message-State: AB4q+uHLwkH4+uBj+1a9GcxfUFh9Qn66mpcGXEfYbNWurCLGAFePn21K
	oxQTM4YUhMxb5yg96+dcvSOskTwKin6cjTivO777OtlP8sJ85uHrUByYAiMPJQKA4AVpZjxU6Km
	kvQm9
X-Gm-Gg: AZFdTZeN5vURXknr5DN3GjBW7lOOWvb30gnaqEFsd/EICFKZHEgowag/aFnZjws8to2
	yOk0QlA6UWym0nUjmnjWIjdXZ4ZuuwNcXqYPIuVce5RV8f87EOO2fNpiPzdxcd22OVv5BQuThFa
	/keHEiTFT0KYPU7nFAdmBhjumfXbk4DQiUAhA9FLwErWt+yP1+mkH8gQez1Zi41X9PKu3HHsaD1
	7fIoMcvhYdRXrozDev5L+4Q0Oms50r8BC9OktCHTtGru8HSNdX9JYiJnB2OPuRZoE/GlGn0nS7R
	G/CLvAq/NHaOt9m9U6VSnED8yDvfIUIc+1KWsa7ZHQTtlvJ0FCrWlIwEG0CF/bVdPCPeOxexPCA
	W3DIul0ltznIKrWm74YIbeUf7oLFzikTx9aclqywVpFjaWKSUYkDZdWyItKrjDZHBsZcifDIRXF
	uRm7xO6fiEtkjsqUiSa6MzGl4QdXsPYYmIVwVlzDd936AjBXyjf+5K7+0CgV06v/sJWD5R4L+77
	1YWa51omPxBOd7pzPCiXOtZpKNGlDjsXUH4YOI8MJ7J6iOUIEiXrBDNHl5JimKpMZXoZlnZqcYD
	Bp1yMDaC0nb+PyimRT+YwlBo/nEmnF4r8+mPKI878bfrHR/WbZKNUIMcez9ZUhuByID7soT2a+s
	nlwKNod4KAEldCukCuz+Cmhx4JyekNb1e0gQ=
X-Received: by 2002:a05:6122:e247:b0:5f0:4690:dcda with SMTP id 71dfb90a1353d-5f053270125mr2263516e0c.10.1796873341982;
        Wed, 09 Dec 2026 19:29:01 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053047748sm1525933e0c.9.2026.12.09.19.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:29:01 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>,
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][PATCH 4/4] Add SECURITY.md
Date: Wed,  9 Dec 2026 22:28:40 -0500
Message-ID: <87ab111e8139c903a0db2131dba2d854d74aa81a.1796870940.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796870940.git.scott.murray@konsulko.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 03:29:11 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5725
Content-Type: text/plain; charset="utf-8"

From: Marta Rybczynska <rybczynska@gmail.com>

Add SECURITY.md in all sub-layers.

Signed-off-by: Marta Rybczynska <rybczynska@gmail.com>
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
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
index 0000000..2124877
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
index 0000000..2124877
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
index 0000000..2124877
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
index 0000000..2124877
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
index 0000000..2124877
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
index 0000000..2124877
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
2.56.1

