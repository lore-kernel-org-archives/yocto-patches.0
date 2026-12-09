Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [208.88.110.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6.1796833370756476457
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:22:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@savoirfairelinux.com header.s=DFC430D2-D198-11EC-948E-34200CB392D2 header.b=a/s0AXMQ;
 spf=pass (domain: savoirfairelinux.com, ip: 208.88.110.44, mailfrom: tanguy.raufflet@savoirfairelinux.com)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id B120E3D815DB
	for <yocto-patches@lists.yoctoproject.org>; Wed,  9 Dec 2026 11:22:49 -0500 (EST)
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10032)
 with ESMTP id sUapwZdnGC15; Wed,  9 Dec 2026 11:22:49 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id E1DF93D81784;
	Wed,  9 Dec 2026 11:22:48 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.savoirfairelinux.com E1DF93D81784
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=savoirfairelinux.com; s=DFC430D2-D198-11EC-948E-34200CB392D2;
	t=1796833368; bh=JH7XoBpsFBXu4anHO6iEM/nBBnMVTNJpvw8cRFwp2L8=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=a/s0AXMQSDmMmF39A0dkySVA6BQyy1Uzh12WdlwiRtNvT24snIA7Ep/PmAJat1Slv
	 YcwCvmvPhKnSkqmrHkWZSiUR+Yj3gah+zU5c2MBjo2fgup2RwBOKe40cZ3ZsCrdIC4
	 oyNK63gnzQNFUy0CDlF9gaJKmi/FjJB+h087azjDEndgFkpOs+nknBXrdqJuEzenyG
	 jbj7TJmpakh9kqwHHc+zQW+NJuTa0eC7zOmvW8DJr6H2T8RKLt4noQzVjF4YEyRKSX
	 S7eFQxmv6mqJuSgik5Eiu1sewwHn7Y4N8fNgLp1xHoSyQYi5+hJp7gEjUKklK+hY1b
	 b69Tv63I5uX6A==
X-Virus-Scanned: amavis at mail.savoirfairelinux.com
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10026)
 with ESMTP id 7lECKZJbPB-e; Wed,  9 Dec 2026 11:22:48 -0500 (EST)
Received: from traufflet-desktop.rennes.sfl (80-15-101-118.ftth.fr.orangecustomers.net [80.15.101.118])
	by mail.savoirfairelinux.com (Postfix) with ESMTPSA id 5D4123D815DB;
	Wed,  9 Dec 2026 11:22:48 -0500 (EST)
From: "Tanguy Raufflet" <tanguy.raufflet@savoirfairelinux.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Subject: [PATCH 0/4] recipes-scanners: bump checksec to 3.2.0
Date: Wed,  9 Dec 2026 17:22:40 +0100
Message-ID: <20261209162244.158034-1-tanguy.raufflet@savoirfairelinux.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 20:56:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5715
Content-Type: text/plain; charset="utf-8"

This series replaces the checksec 2.6.0 recipe, which packages the
old shell-script implementation, with checksec 3.2.0 built from the
Go-based implementation. According to the upstream documentation, the
Go version is almost 15 times faster than the shell script version.

The recipe was generated with devtool and then completed by hand:
- checksec-licenses.inc lists the licenses of the Go module dependencies
- checksec-go-mods.inc lists the Go module dependencies (go-mod class)
- go-mod-update-modules is not inherited because some licenses are not
  detected properly and need manual adjustment

Tanguy Raufflet (4):
  recipes-scanners: package checksec 3.2.0
  checksec: complete the recipe generated with devtool
  checksec: add native build support
  checksec: adapt runtime tests to the Go implementation

 lib/oeqa/runtime/cases/checksec.py            |  6 +--
 .../checksec/checksec-go-mods.inc             | 54 +++++++++++++++++++
 .../checksec/checksec-licenses.inc            | 19 +++++++
 recipes-scanners/checksec/checksec_2.6.0.bb   | 19 -------
 recipes-scanners/checksec/checksec_3.2.0.bb   | 19 +++++++
 5 files changed, 95 insertions(+), 22 deletions(-)
 create mode 100644 recipes-scanners/checksec/checksec-go-mods.inc
 create mode 100644 recipes-scanners/checksec/checksec-licenses.inc
 delete mode 100644 recipes-scanners/checksec/checksec_2.6.0.bb
 create mode 100644 recipes-scanners/checksec/checksec_3.2.0.bb

--=20
2.56.1

