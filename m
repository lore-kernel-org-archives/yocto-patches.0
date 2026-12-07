Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13165.1796637316062379974
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 01:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=lwIgKapo;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 97BE94E418EF
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 67C55602E2
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9074011EA1C5E;
	Mon, 07 Dec 2026 10:55:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796637314; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4MBPJoFCL5Sb5IFVDxtmYb2cSOiyWHk2jco9wpe8008=;
	b=lwIgKapowuYm7IhUmQV2XH1268fDAZH5dWoeeZL5lwxrWh0xoA+3vPxQ12dVMBRM4w33jQ
	Cg0sZjhzRW3HXSq9q6gKe5RtIZyWDjs703mHtZ8S2YnKbKZUIdCyEYNH5MUp7rk0iAcE7o
	EQLOnSBsvCLqhMDoDoKGgi9W0sKH6roImLJqJYhsnvY75pASVOQmW9jlFAT68C05kplXG2
	LjRJZ9/IN46UUP9cXWHq/bxQ2zGyKmcHqBoklNacRytkRWk6t+tdNqLnfCmttURFiGlP9S
	g18lDBfP/Wic6ereLD9ogQW8AR5FoQHx21pE+Dz0w+ZG9NY/94xTIVnlOZqhgg==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Mon, 07 Dec 2026 10:55:03 +0100
Subject: [PATCH yocto-autobuilder2 2/3] releaseselector: Wait for the
 shortcuts to load before applying
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mathieu-release-selector-logs-v1-2-481c5e256824@bootlin.com>
References: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
In-Reply-To: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637311; l=1284;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=s7dOmf6RozsGPdLAjMKWMGsHnpmylKQtjnnGWLlDrCo=;
 b=anh0L3RAMrMQ3ci9iq/++m9k8glktE0C/9xBnUK6zIECvL4YMB9hTCavNvr7wuZsprpsfHIfL
 hxVWE8//hO1BMaMrgQRQi/c/zgmybofCQRaPQ64lcQ3D+SaRdsXGEiV
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 07 Dec 2026 09:55:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5686

When the HTTP communication is slow, the force scheduler list can still
be loading when a release is picked, leading to fields not being
modified. Instead, wait until the fetch is done before trying to apply
anything.
---
 yocto_console_view/src/releaseselectorfield.ts | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/yocto_console_view/src/releaseselectorfield.ts b/yocto_console_view/src/releaseselectorfield.ts
index b762f8dff963..2b16ee562b50 100644
--- a/yocto_console_view/src/releaseselectorfield.ts
+++ b/yocto_console_view/src/releaseselectorfield.ts
@@ -36,7 +36,7 @@ buildbotSetupPlugin((reg, config) => {
 			console.error('releaseselector: failed to load release shortcuts:', e);
 		}
 	}
-	loadSelectors();
+	const selectorsPromise = loadSelectors();
 
 	const onTransitionEndEvent = (event) => {
 		/*
@@ -84,7 +84,8 @@ buildbotSetupPlugin((reg, config) => {
 	}
 	window.addEventListener('transitionend', onTransitionEndEvent);
 
-	function applySelectorByName(name) {
+	async function applySelectorByName(name) {
+		await selectorsPromise.catch(e => console.error(e));
 		const selector = selectors.get(name);
 		console.info('releaseselector: picked', name, {
 			shortcutsReady: selectorsLoad,

-- 
2.47.3

