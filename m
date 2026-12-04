Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5.1796399728208217664
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 07:55:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=aecOyqs6;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EBD345183;
	Fri,  4 Dec 2026 15:55:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796399727;
	b=ObEfLY2/6EFj2OKXgz0or6w104DYZ+Xmfc8tyH7Zt/I+X0AP1UnAsSeSVcXMkE39+sUw
	 +UQcCZLFmHsQGnia8jpA5ffjgQ+DYrHNIPey4I8xqBN2TMo7lACaHPVfbrvUWaz7y/hdI
	 hU/eQUYvs4oSdOBxnSYUdXIOv0DmplkyAeNuDQ8CEI8zCpuxbGA7zWKDaVnxoaOgLD25a
	 GtoGYZHaLiXMSDuemoJCCMuegqFoPx2RJkSWK+DsroD9f60s61TWSKxeEexQ607mvUFgy
	 SnpL6JhNpGp3EbgQkHyGb5Jd2kC0n18nz0tqKMFrXCKFL9WVDIsM2gTuppoBb4LiPgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796399727;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4V+UEifBsRmyZxpMLVmG+uiRwTa8ZG3hNJQo4fJk0UE=;
	b=mc9lEQ0tnKwRuJmx1tIAlazqmJoAGg8pCefvts+d9d03WnMiZ536LlKh+l3hujJmsjue
	 89FWmfQfa2aSV7mx0+autdYTkPEOu813tjYJWMwa8uq4UUPN40Vhu9A3C//tfA81ZkRE8
	 zew9FrnR4vWC7CryE/QaniHLd6eJH5nwv1z8joYCxXr8vJ9reL6BYedOdrJNH/2vhnhdD
	 TPPH7glBCyh5EvMOLAHwP73lrTxbcIS0yecwEwmCCA9JXlrNQztvvKW0nbQ77ULzqyvEd
	 IUBrsHAJnGACTp4El3cs/SuItq85wkWcryguOm8cP+62Cf5vAwMIjLN8rathXKs0BTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFA311F000CE;
	Fri,  4 Dec 2026 15:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399727;
	bh=4V+UEifBsRmyZxpMLVmG+uiRwTa8ZG3hNJQo4fJk0UE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aecOyqs6AqUgxq4/3gX12hSMAAEuRfP9fpWuWN9Wqec5TggMeJ7nydAKpRn6vlVfO
	 FN4PIhU5TZ1EMb2hZkDowvIv9iJR0qTI2pzcYLyHXy/+l/5KPjPp4kIA3/feVvU54i
	 XXITZlwuv2qTAZm0mGUhBpQGGm6TdE6vYERymBQAm4V46XxAaZTrXEEJgqxT7oJEUK
	 hEwlL+dbRTdYQIRnCEK3mzNmj0dyiQ6gcprL3nfbGYVHY7B2Cfq/f6X/BXNr1ZesYb
	 h3fcQzau7qSDFJBF/hrn0FKQCf5SujBgmCCOtqT6oL9bQbrRAx3ib2WQAKofM0ZqZ/
	 59e2dhLvQR8+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D33C4DB9A;
	Fri,  4 Dec 2026 15:55:26 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Fri, 04 Dec 2026 15:55:17 +0000
Subject: [auh][PATCH] b4-config: Add basic b4 config file
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4config-v1-1-82d0bd19e36d@ericsson.com>
X-B4-Tracking: v=1; b=H4sIAGTiEmsC/yXMQQ5AMBCF4avIrDVpqxVxFbGoMRiLkhaRiLsrl
 l/yv3dBpMAUoc4uCHRw5MUnqDwDnJwfSXCfDFrqUmlpRGdw8QOPQktbUYHWqR4h5Wuggc/vqml
 /x72bCbd337h9auG+H+PLGX5xAAAA
X-Change-ID: 20261204-b4config-2058e3c5a1dc
To: yocto-patches@lists.yoctoproject.org
Cc: alex.kanavin@gmail.com, Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796399726; l=994;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=9b0juF27+EgwVvicHOAL/nn+Rl7iFPjPjDS6URTfwSs=;
 b=RhrDolPdH0K0dEsF5GPUVMhz8fXdNdv984H/KEtZTq4bDG8ezt+gsswRENBJ/XbP+K8EQxFJs
 f2hQcYC/ypHC+qpPiStZghGSAXTpaJIdlhvgI7zbHxNs6x+6kMKkDnH
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 15:55:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5677

From: Daniel Turull <daniel.turull@ericsson.com>

b4[1] is a very nice tool for mail-based contribution. A config[2] file
exists to set up a few defaults. We can use it to set the Cc recipients
to always add, in our case the mailing list.

Default configuration taken from oe-core and adapted to AUH.

[1] https://pypi.org/project/b4/
[2] https://b4.docs.kernel.org/en/latest/config.html

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .b4-config | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.b4-config b/.b4-config
new file mode 100644
index 0000000..fc26dcf
--- /dev/null
+++ b/.b4-config
@@ -0,0 +1,5 @@
+[b4]
+  send-series-to = yocto-patches@lists.yoctoproject.org
+  send-series-cc = alex.kanavin@gmail.com
+  prep-pre-flight-checks = disable-needs-auto-to-cc, disable-needs-checking
+  send-presubject = "[auh]"

---
base-commit: 190d56344e6f633714c83802ef7b0b22c660c161
change-id: 20261204-b4config-2058e3c5a1dc

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


