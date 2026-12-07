Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13166.1796637316499060041
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 01:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=UiXbrlE9;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0A4CA4E418F1
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D34C2602E2
	for <yocto-patches@lists.yoctoproject.org>; Mon,  7 Dec 2026 09:55:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4B13A11EA1C65;
	Mon, 07 Dec 2026 10:55:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796637314; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2rzep0CPP6OUeSfX9x4hWmazyd4bw8wM6z+56z8/jiY=;
	b=UiXbrlE9kCrrindzpholXY9ayDlH1SAtdDzQ5kMMw61KuAl+7qvQFxA7pQXi6m11INZjF1
	cA1FB/4JPRBKbWhwbHeo8md1Sd4Dcn1peRWrQjHLDKxM6zeiIC2ODGR8BZ2aneIh14WBFK
	x9snzP7HAkzJyihwx3cv4zR9y+sYcT1Kf9prgj2MRS14S5bLmii/oYasTX5C+cnqS/LSxA
	Ur2Az07gmvh4rFVg42xCu7vkT3zplGNqCCa1jQcH3Pu+wS9isuZM1jIQrgtBiPnvbe/Zeq
	cUdbyIjdEFxF+iuaEjy5aNoHD9bYA1Vh3O7RlAqsesqc7FcBzlouSt8ByPAZsQ==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Mon, 07 Dec 2026 10:55:04 +0100
Subject: [PATCH yocto-autobuilder2 3/3] releaseselector: Fetch only the
 current force scheduler
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mathieu-release-selector-logs-v1-3-481c5e256824@bootlin.com>
References: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
In-Reply-To: <20261207-mathieu-release-selector-logs-v1-0-481c5e256824@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637311; l=1240;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=90VuCnqRxPdwDbVdIbObdflDAYbkfegdtpA4IvOw8uY=;
 b=h7ZmdgEj5gvxed6ta2NmA6vDFTi06jM8Y/6NpqZoJA0X3SuO6EEnE6OGn4yX5OL3xO3Of5icX
 W/eDLnNtHJcD0W8OQNkVcPJ531iH3clVDzb0PcxpcqtAI66FX+MUw7H
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 07 Dec 2026 09:55:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5687

The plugin used to download the full force scheduler list (~2 MB for
all schedulers) and keep just the one with release shortcuts. Instead,
retrieve the scheduler name so we can fetch the corresponding list.
---
 yocto_console_view/src/releaseselectorfield.ts | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/yocto_console_view/src/releaseselectorfield.ts b/yocto_console_view/src/releaseselectorfield.ts
index 2b16ee562b50..ba40e4d1debd 100644
--- a/yocto_console_view/src/releaseselectorfield.ts
+++ b/yocto_console_view/src/releaseselectorfield.ts
@@ -15,7 +15,11 @@ buildbotSetupPlugin((reg, config) => {
 
 	async function loadSelectors() {
 		try {
-			const res = await fetch(config.buildbotURL + 'api/v2/forceschedulers', {
+			/* Retrieve scheduler name, so we can retrieve the forceschedulers data.
+			 */
+			const match = (window.location.pathname + window.location.hash).match(/\/force\/([^/]+)/);
+			const forceschedulers_url = config.buildbotURL + (match ? 'api/v2/forceschedulers/' + match[1] : 'api/v2/forceschedulers');
+			const res = await fetch(forceschedulers_url, {
 				headers: {accept: 'application/json'}
 			});
 			const data = await res.json();

-- 
2.47.3

