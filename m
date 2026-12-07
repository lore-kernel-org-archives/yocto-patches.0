Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13163.1796637315426717910
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 01:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=CarHNQMr;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F0AD84E418EE
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C0A36602E2
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1485411EA1BFB;
	Mon, 07 Dec 2026 10:55:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796637313; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=cEFQfoArStoJKLWcFlpj0zlIRe5JjqHTc1jkmnItklI=;
	b=CarHNQMrHdZOBPcUPn7zONPHNElDi3R1ZqpEAimJnCM2dciA+fGhfWXUc7qoBEB0233kdG
	P6EAMb9Ok1p2ZPI0OzH4duqpzzZwoaWNF4kU6tZXTewWarq9S2kwsuJcYsF2cl8Wf/MGJo
	oNckXNlULDi+yIG7FrkQkDMKZQS4OGHf6+UBVyGmWqmwDmE/MuGIIsPCJVqOQnJEHB0M/4
	cn2Y5XLKJp+XRxWQUfncDwUgbU5x+I3/516BgGPvWjOMQNymF9YpJJD4639Oh/ZEfWP6PF
	5Enc368nwtV3tIWhMys+7f+iLGI9AuI9mOFLh0y4HUrwtRb3wWfLH99ae6416Q==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Mon, 07 Dec 2026 10:55:02 +0100
Subject: [PATCH yocto-autobuilder2 1/3] releaseselector: Add diagnostic
 logs
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mathieu-release-selector-logs-v1-1-481c5e256824@bootlin.com>
References: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
In-Reply-To: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637311; l=1832;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=ZHGwYOjgCd/2HcFD94FTaRiPXfhOvqVJWjFDG6KJYPA=;
 b=1old2uX4Xdh6HxNBY+sl/zf7Z8vkpneKSPhCAGDIJM/GkQZzWWZ/WUYijy3AA1YviyabfEg/G
 /Hbqixzxq9cBsuw9Kka3rLO20OgtpPRd3iFMx7ukDoQmiPw4aloCpkU
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 07 Dec 2026 09:55:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5684

Sometimes selecting a release leaves the fields untouched, with no
message in the console. Add some logs for next time.
---
 yocto_console_view/src/releaseselectorfield.ts | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/yocto_console_view/src/releaseselectorfield.ts b/yocto_console_view/src/releaseselectorfield.ts
index c5c681a51e29..b762f8dff963 100644
--- a/yocto_console_view/src/releaseselectorfield.ts
+++ b/yocto_console_view/src/releaseselectorfield.ts
@@ -4,6 +4,7 @@ buildbotSetupPlugin((reg, config) => {
 	let selectListName = null;
 	let inputRefs = null;
 	let selectors = new Map();
+	let selectorsLoad = 'pending';
 	let lastName = null;
 
 	function selectedName() {
@@ -22,11 +23,16 @@ buildbotSetupPlugin((reg, config) => {
 				for (const field of sched.all_fields) {
 					if (field.selectors) {
 						selectors = new Map(Object.entries(field.selectors));
+						selectorsLoad = 'ok';
+						console.info('releaseselector: shortcuts loaded (' + selectors.size + ' releases)');
 						return;
 					}
 				}
 			}
+			selectorsLoad = 'ok';
+			console.warn('releaseselector: no release shortcuts found');
 		} catch (e) {
+			selectorsLoad = 'failed';
 			console.error('releaseselector: failed to load release shortcuts:', e);
 		}
 	}
@@ -80,8 +86,15 @@ buildbotSetupPlugin((reg, config) => {
 
 	function applySelectorByName(name) {
 		const selector = selectors.get(name);
+		console.info('releaseselector: picked', name, {
+			shortcutsReady: selectorsLoad,
+			known: !!selector,
+			fields: selector ? Object.keys(selector).length : 0
+		});
 		if (selector) {
 			applySelector(selector, name).catch(e => console.error(e));
+		} else {
+			console.warn('releaseselector: no shortcuts for "' + name + '"');
 		}
 	}
 

-- 
2.47.3

