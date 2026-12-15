Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.96058.1797323458344675191
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 00:31:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=g1LZRJgm;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-256628-202612150830558b965be112000207c0-mwpafo@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612150830558b965be112000207c0
        for <yocto-patches@lists.yoctoproject.org>;
        Tue, 15 Dec 2026 09:30:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=rvpuMffnxCBsha+jte4bmlpxbwjAeKNTR9pUgxF8+a8=;
 b=g1LZRJgm7z+M0KbI28DWCikgzPRaj+wpsIG1o/H0yKT6B16m4qLdynd1clyEh9m/TlM2hF
 zu2198UK/7+7ALBmgXZAIpGYvsytxQP3xeIrduo72a9qVnR+fWiY6U1GMG/5DjgS240ni9Au
 DTxzET87OCAYZJ3Wfgo3L1DR2rqlNiTusyFPOl+O0sJUaTuwDPRyTILQlrSoQAU/+0Nkd9wr
 hEGYLmyEWzpDfYdiRuDAxGhbYqJLW2yDJs00ltWd/LXv7TWhwsuCvzflNERUdVifVVNqnMyw
 PSnG6rxf+7PCzgfZd8HLSmaHZl0NIfl1Ykwoye4TnArtM2P9h6CbQWWA==;
From: Peter Marko <peter.marko@siemens.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Peter Marko <peter.marko@siemens.com>
Subject: [yocto-autobuilder-helper][PATCH] config: migrate SBOM_CVE_CHECK_SHOW_WARNINGS to boolean
Date: Tue, 15 Dec 2026 09:30:40 +0100
Message-ID: <20261215083040.1876941-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 08:31:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5754
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

OE-core has migrated this variable to boolean, so currenty metrics job
if failing with:
Exception: bb.data_smart.BoolValueError: Variable SBOM_CVE_CHECK_SHOW_WARNINGS should hold a boolean value and must be set to True or False, it is set to '0'

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 config.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/config.json b/config.json
index df14083..e30ae75 100644
--- a/config.json
+++ b/config.json
@@ -1344,7 +1344,7 @@
             "extravars" : [
                 "OE_FRAGMENTS += 'oe-core/yocto/sbom-cve-check'",
                 "INHERIT += 'sbom-cve-check-recipe'",
-                "SBOM_CVE_CHECK_SHOW_WARNINGS = '0'",
+                "SBOM_CVE_CHECK_SHOW_WARNINGS = False",
                 "BB_DISKMON_DIRS = ''",
                 "LICENSE_FLAGS_ACCEPTED = 'commercial'",
                 "BB_SERVER_TIMEOUT = '0'"
