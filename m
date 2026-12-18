Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1477.1797619655866641833
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 10:47:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=m9thy5VZ;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f22a8515eso182861285a.2
        for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 10:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619655; x=1798224455; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pc/inK8aFtTScmdAE71MmH9ZKq0Dq3XoAgpttrl3EQo=;
        b=m9thy5VZpEaJ2MP1vSwHjS6eiQyarldcqMFx1mYJL1WNP6cLgHR305eYatHxQeYfJJ
         wYGXY4l/a4ghgx/SOWcNlAajOf33Ur4LNIdTsZXE9tjS/DPVP/q+uWxzTk3y8Bn2Tqe3
         KZaYGuI1T/dGeMmoNKhVrDpE07h3iDIQMo+4eNO1uNJVPhwW4fEtGr7wrDAEhMZGTfU9
         BvX3InEp4/Yir+SLO6krA4A3VbNTpWnxAso+H0cf8nAzFwWR94yvZ3uxERlzNURJNNMl
         m1pCtI+g9B0oICcgDyGzG4FMJOrnimvhfCdwiofeTdjaSva7hlOybGv0ofd7a8yCF4Pg
         g2Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619655; x=1798224455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Pc/inK8aFtTScmdAE71MmH9ZKq0Dq3XoAgpttrl3EQo=;
        b=yVFbhsGGOVpcL1KUIC6xX4q9bR7LHi/A196CYC3E8jWed8H4V60UQeh10GvZnavvD9
         dVNYcoDcl3uOGatvF0TOpBRqVsFnIUjaBx+5GUb4f8wTJD50/kGpmI+AOttmn3BETkm+
         Sg+hAuVHDFbim9TNWyKobybIqFtVir6vp1bPKUVeXz2i3+R5ftipEmU47Wegos5FjaWW
         0nHTZSY4xGSSqYgfs2jBj++15iZkxsjOuSxq/Bhjks4ntxtQ9kQV/wWtf07E1gjLSLTh
         lJ6DdYhbT5xpxn7k7tAD3mToux09++/clW7YI60YBCH9Vzdkr93MJexS24oKIRnt9s1k
         DbzA==
X-Gm-Message-State: AB4q+uH9dvVnEIr1asqOVsvwxao/BDc5v8c33CiUS4PpskXM9qIEIWRe
	8GNNa2hD3abRpO6bPbyw4ly922nwKJcP3WHCjuCp+Qh46u7/5MAzF/UB2QGkX+H6
X-Gm-Gg: AZFdTZdv68pe00uegpYnbpAnmC4MJMItN3i/YXLbhxvmk6s6DrSQ3KvL8yDF7RFO+pg
	YmG1bmg79sebTOXeRqcyDU0zTjHnNsrg90ORASF92KEWTBU4YhMa9TX6W2PowgO7+fs5MvECSyo
	A/7CLQuaOVR1Uy2OiL6WqrgfsCcC60xh1+2ZFSk+YZ7IHV3GSo0/bPMEbOX/AFooh14uCOgkKyl
	ceq1k7O8y7Ya5fbMr4bqZBjloY2SVCr37KpGjhFU9OXAB7Biojv2fZFvkys7zv1o+x4WZMsnuL2
	E5gextGpe0XQIxnmGoQn3RClx032lC0ZAYc6v7q/sB5YzmIp+gqa6oHI69cACdtXuU8JgIBGUHZ
	HiZ7td/j0ioL3rmrYbSKrvwW6zjK+piD7/zscg3s7BaHM8YxI9q5QEqhRHsqiehDCS+EYCBZH7G
	ZQogdas2wPUh6pvWHi1Fzj1TsmXXcCP273O8SI72K2xafxlnssU+2NeIZnr37GNU9tlX7iApSe9
	zPYaQ9zyZPgfhH+8V5xyG0msLQQZf8V5tDq9rWyT/RRCO5eHpcuq8/s5bHgxPQCwma9H86N+ccC
	VSWHfTxuFbtx5CbOBdNXKe9+TrdPxce5Jxzzp/dVIxm7pXtoauqVgED2pwoTH4ob+brijqC6MyC
	u3I/TMm3ZPrhngdGNS0FHXaFHzeGMup/2QODspd7+NughQXHUck4t
X-Received: by 2002:a05:620a:458b:b0:94a:7b5d:a285 with SMTP id af79cd13be357-9504ed4eb87mr639497285a.75.1797619654774;
        Fri, 18 Dec 2026 10:47:34 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb7c1c6sm725715085a.30.2026.12.18.10.47.33
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:47:34 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH] bsp: rkbin: use a boolean for INHIBIT_DEFAULT_DEPS
Date: Fri, 18 Dec 2026 13:47:22 -0500
Message-ID: <20261218184722.2932862-1-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 18:47:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5783
Content-Type: text/plain; charset="utf-8"

OE-Core now reads INHIBIT_DEFAULT_DEPS with getBool(), which accepts
only True or False. The string "1" makes parsing of the rkbin recipes
fail with a BoolValueError on every machine with which they are
compatible.

References: oe-core f3c00fda2399 ("classes/recipes: Use a boolean for INHIBIT_DEFAULT_DEPS")

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 recipes-bsp/rkbin/rockchip-rkbin.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-bsp/rkbin/rockchip-rkbin.inc b/recipes-bsp/rkbin/rockchip-rkbin.inc
index d715b44f7361..6d44b7096195 100644
--- a/recipes-bsp/rkbin/rockchip-rkbin.inc
+++ b/recipes-bsp/rkbin/rockchip-rkbin.inc
@@ -6,7 +6,7 @@ NO_GENERIC_LICENSE[Rockchip-rkbin] = "LICENSE"
 
 inherit bin_package deploy
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 COMPATIBLE_MACHINE = "^$"
 COMPATIBLE_MACHINE:rk3308 = "rk3308"
-- 
2.50.0.173.g8b6f19ccfc3a

