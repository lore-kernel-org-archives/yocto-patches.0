Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9796.1798562627823614714
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 29 Dec 2026 08:43:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iruYRCr8;
 spf=pass (domain: gmail.com, ip: 209.85.222.173, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9543c361cb3so783854585a.3
        for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562627; x=1799167427; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFB4Ntpha/7oP0xCOFIihvSVZVyEZ6j46ZWBp7WergE=;
        b=iruYRCr8d8Z5rjcmbkgNK0lM0kexrmxvOkvTEn+nIsMAhaBb1L9QO4T8mMQv24py73
         382io3niGHlZ8LaavNIR46t3haDjPNcs6Y0oC5mSoW3+yjHUXSFWrfuHoTtLN50Q5SxT
         nODLEiEyYMpNEF10xclkOvre2qKeAf4pLtHP/ZnVtzs3V9clROJLrQ0ledbgL2qStE5i
         tttb0epvqM3IRMVOQcikcvdQaGZfcqBSzYyTNkThWyAYpmpajTycPbEll6SWH80p9MY9
         0oFkneMvpLdFCiJ0KCW6yQdl7F3GwmVF6JAJLw3OwAgm0m0SsXmSlw4W69up0Lj1vr0i
         fc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562627; x=1799167427;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lFB4Ntpha/7oP0xCOFIihvSVZVyEZ6j46ZWBp7WergE=;
        b=hFBm32EWaDmK4oGujrqC7NTuQ+5tMPnoXyqvh7sPbv3KMjOguYePQAMGBHVq5yCUWW
         ZlSSg8zm+P6/SFX6jqBsL8qpWhvTz2CaHc+IeZ2QpjbTBdtrcXUyZH8VP/sIYltGuNeu
         zOQrOumQuRuCZ9yq6va9Gp6xbny0WSa9g+348K+7Ih6K5HUXntxGyvGehS6+3JVCk576
         UBWcFjycF/SP/ibb4OAi/7iSRLlR0j0oPx6sKnQzberlFUMC2k2/af+ZhFerqM3EsP9l
         Vt7gG0tVVAVgWzdRMQJFg/JjEgyAob6YiXjKpYvl9rjvZ7SxHXSt1E8t5PkAb7PZaSCU
         d0LQ==
X-Gm-Message-State: AB4q+uFNShmVQ6QR+Hkwnt9Sbwb9CKoW76qq7AHopqPmtKfSkGekUyxu
	T4DjIQhHNWFt/H1Bg8d6JR9bsqe8A9b2WRPde4P1n1iVNJtIQEU5UPO366qnf6Hn
X-Gm-Gg: AZFdTZfa4D9rnX7zyifVRlj6ohbsqJZ8B+LS09WSQ7OMOghE4LwsMq9nznGTFQDqu0I
	5vi4f+ry+Iz1X5Oe/OxWcEl4wOiaZLu1grlGiN28TD1RcQOBFDJ/W5XW37+LYN20R6AJxxs3Ch1
	3wEJmM8Qc/C3yWZ+Av/jw12YChf0eMliBG84fp7cCbcANOLcFv3Pc7dDES+7xEjIfQfYhzwJYZQ
	RuenstC3aWUMKyOQBcZBh/QnyDpS6JgLEzTUM57qKJ7yzVrk/S953beFjiHxEokV3idbv1qCVix
	MucF5gKqsWUUd0NX5ibBaqSHVIuSwq65xV8mxW12zr+s0Nqwm7mKPyhLzXciuYUYJd1FeFyNvc5
	hTvZX+HnZ1ulVxBkplfdoPf2ihkuWocxdhcGg1ed9Utb3n33NTyjJeH0lyguITnJAYZKWxieFUI
	Pr57PccvWT0svsBw+zMOcjlbWyWlxhl766D+YsEh3TQsCOWFEE+yhPbcU7uWS/cK0RlW9en5erO
	uk+TCDpbhIxFV5UN6Ce5ujk+QuQIpI2QMbqqNhZSvhr8vAvIx8nT3GyR4ZsQ/S0cN2sJ22ixZ1L
	0qe7zMhw9XAfb5rnv3RGgN8DS1ed4iiWN0UNhWwoM40yH9a5aZL8mQEwy8wzOOnHDmpksebLeKk
	JYV6mkl2BbqGo0Pe2LoCNj6Zg5TjC7IK+stdi7Z9n3oRhLrg4s2QO
X-Received: by 2002:a05:620a:440c:b0:94a:fa41:bb3 with SMTP id af79cd13be357-9562c002df4mr4499346985a.21.1798562626694;
        Tue, 29 Dec 2026 08:43:46 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2285591285a.40.2026.12.29.08.43.45
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:43:45 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH] SECURITY.md: add file
Date: Tue, 29 Dec 2026 11:43:42 -0500
Message-ID: <20261229164342.4148342-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 29 Dec 2026 16:43:48 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5853
Content-Type: text/plain; charset="utf-8"

The file gives users and security researchers one place to learn how
to report a vulnerability in this layer, including privately before it
is public, what the layer covers, and which branches receive fixes.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 SECURITY.md | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 SECURITY.md

diff --git a/SECURITY.md b/SECURITY.md
new file mode 100644
index 000000000000..7413e74421d7
--- /dev/null
+++ b/SECURITY.md
@@ -0,0 +1,31 @@
+How to Report a Potential Vulnerability
+=======================================
+
+If you would like to report a public issue in this layer (for example,
+one with a released CVE number), please send it to the yocto-patches
+mailing list (yocto-patches@lists.yoctoproject.org) with
+"[meta-rockchip]" in the subject, copying the maintainer listed in the
+README.
+
+If you are dealing with a not-yet-released or urgent issue, please send
+it privately to the maintainer listed in the README, copying the Yocto
+Project Security team at security@yoctoproject.org. Include as many
+details as possible: the machine, the recipe and its version, the
+layer's revision, and any example code, if available.
+
+Scope
+-----
+
+This covers the layer's own metadata: its recipes, classes, machine
+configurations, kernel configuration fragments, and patches. Issues in
+the software it builds, such as the Linux kernel, U-Boot, Trusted
+Firmware-A, or Rockchip's binary firmware, belong with those projects,
+and issues in another layer's recipes belong with that layer.
+
+Branches maintained with security fixes
+---------------------------------------
+
+Fixes are made on master first, and backported to a release branch on
+request while the corresponding Yocto Project release is maintained.
+The [Releases page](https://www.yoctoproject.org/development/releases/)
+lists which releases those are.
-- 
2.50.0.173.g8b6f19ccfc3a

