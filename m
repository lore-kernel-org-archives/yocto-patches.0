Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15189.1798638059276735776
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 05:41:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=07ke1amO;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E648B4E41B4A;
	Wed, 30 Dec 2026 13:40:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AD3B6604C9;
	Wed, 30 Dec 2026 13:40:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4CAFD1155006D;
	Wed, 30 Dec 2026 14:40:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798638052; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hxIVP9HU+kqQkxdMWyoUA2Slipop0pxSN0bn4GScu5Q=;
	b=07ke1amOrOjvZPnL5ktMSZXsyMRAbYReKQNssXfzX4vWr6G9yacUrm77+DXtIZWCb8cO05
	jdPfkKuHBl/l+kElXFPMNlFx8JIanrVt6wMumeO6+G0artabb7fvZB/uPwCCNZLsQvmm/X
	0zKqcZo5qFhqsI4n4I7M2Mn7juQYZOUgxpeXZMJgrPVogPaO+kiC1q/kRWBdX84s4LNlOU
	n+XJdrWzija6o7tMIbYP2k37cDnz128D+Bi5//hJJrEBV6OiIE30zdZ7cAnoWZVkL+Jp9o
	/hpR3SQX0Q4v80kqOi/YaDiasYloArrIvjT42XqTgGWhYanDBEsMClj1RJ6j6w==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 30 Dec 2026 14:40:06 +0100
Subject: [PATCH meta-mingw 1/3] b4: Add configuration file
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mathieu-layer-migration-v1-1-e73ae9aae3e9@bootlin.com>
References: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
In-Reply-To: <20261230-mathieu-layer-migration-v1-0-e73ae9aae3e9@bootlin.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, jpewhacker@gmail.com, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798638045; l=513;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=A1uYuBEEKfjjcvT+p7goesoPD9dXVcQrmiD4ZyJmnMs=;
 b=FkqU6ghKPjLT8Z0VgqvMeNjK1ziZvjJHAyjbxhTMLG1zTlvXcviek+BiKo+D8Ex1N/b0PRkSo
 atRtj/oGbELBQX7iv+z41L6EfvJsqxKX2vVWNVIRmN/8EYSlX86eH1h
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 13:41:08 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5857

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 .b4-config | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.b4-config b/.b4-config
new file mode 100644
index 000000000000..b4c808c00cd5
--- /dev/null
+++ b/.b4-config
@@ -0,0 +1,5 @@
+[b4]
+  send-series-to = yocto-patches@lists.yoctoproject.org
+  send-series-cc = jpewhacker@gmail.com
+  prep-pre-flight-checks = disable-needs-auto-to-cc, disable-needs-checking
+  send-prefixes = meta-mingw

-- 
2.47.3

