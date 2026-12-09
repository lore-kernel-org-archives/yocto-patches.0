Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [208.88.110.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11.1796833377518999458
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:22:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@savoirfairelinux.com header.s=DFC430D2-D198-11EC-948E-34200CB392D2 header.b=hdDAfV8s;
 spf=pass (domain: savoirfairelinux.com, ip: 208.88.110.44, mailfrom: tanguy.raufflet@savoirfairelinux.com)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id D874B3D815DB
	for <yocto-patches@lists.yoctoproject.org>; Wed,  9 Dec 2026 11:22:56 -0500 (EST)
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10032)
 with ESMTP id QPptvpv2iGYN; Wed,  9 Dec 2026 11:22:56 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 45A283D81784;
	Wed,  9 Dec 2026 11:22:56 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.savoirfairelinux.com 45A283D81784
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=savoirfairelinux.com; s=DFC430D2-D198-11EC-948E-34200CB392D2;
	t=1796833376; bh=P2hkaRh9z4r+MuzWhApNKjXdtJ+tZ5TrSP5PO4vSrsI=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=hdDAfV8smV0ujNOoCLDf1u+HoLujse08KyiJF15eAQKmYG2zx2JTcfaUMBELjcLSE
	 h96SY5ii0aJpQryVTE1szECe4ttpDHhps/sXBWKyxnSAwrvlMvXSN/DQvFKl/Gimc3
	 Lmw9NdBIwNRH9vaAPcTAoodut7l+3PpBhnifuCWsjsxQrLoerYNSncTn6mz0/TJAVM
	 yM7dNEYgHNpt8dWWTBjA7vTrlkXsUupk0aa/KgaS2tuor1FefGJKKRVBXHk/gOMBuf
	 Pys7P3OMfbr1GRWjeDay+qfU6G2soVgUtDmmA6FUZktlWVY+B4mK1mMCcIUoqQ4Nqw
	 GR4Nz2DND8+lQ==
X-Virus-Scanned: amavis at mail.savoirfairelinux.com
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10026)
 with ESMTP id WOlzBOG-Obhn; Wed,  9 Dec 2026 11:22:56 -0500 (EST)
Received: from traufflet-desktop.rennes.sfl (80-15-101-118.ftth.fr.orangecustomers.net [80.15.101.118])
	by mail.savoirfairelinux.com (Postfix) with ESMTPSA id BE70D3D815DB;
	Wed,  9 Dec 2026 11:22:55 -0500 (EST)
From: "Tanguy Raufflet" <tanguy.raufflet@savoirfairelinux.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Subject: [PATCH 3/4] checksec: add native build support
Date: Wed,  9 Dec 2026 17:22:43 +0100
Message-ID: <20261209162244.158034-4-tanguy.raufflet@savoirfairelinux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
References: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 20:56:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5718
Content-Type: text/plain; charset="utf-8"

A typical use case for this tool is to perform QA checks on binaries to
ensure that security hardening features are properly enabled. Add the
native build support to allow it to run on the host system during the
build process.

Signed-off-by: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
---
 recipes-scanners/checksec/checksec_3.2.0.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/recipes-scanners/checksec/checksec_3.2.0.bb b/recipes-scanne=
rs/checksec/checksec_3.2.0.bb
index b61cf23..fe4c32e 100644
--- a/recipes-scanners/checksec/checksec_3.2.0.bb
+++ b/recipes-scanners/checksec/checksec_3.2.0.bb
@@ -15,3 +15,5 @@ require ${BPN}-go-mods.inc
 GO_IMPORT =3D "github.com/slimm609/checksec"
=20
 inherit go-mod
+
+BBCLASSEXTEND =3D "native"
--=20
2.56.1

