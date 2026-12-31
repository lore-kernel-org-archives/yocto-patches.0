Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1573.1798760498235998311
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SNOVACkP;
 spf=pass (domain: gmail.com, ip: 209.85.160.177, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55fc7e8596fso90591931cf.0
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760497; x=1799365297; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l1mzmED4ZotCtpFr2aRkzs0WCkXvSBwEwlJlFMxyHIk=;
        b=SNOVACkP5CwZcCu5NN3qbslsrrZkymWFrr2PZfKuvW10whiSdQJ2547U2QqnJ82+GH
         s8Hdnqrnnk9vBpmipCJFZdawf2vOm+ak/vD1ia327ohUtpy73S3jNBtsPT5DL1tGxRFS
         XG6Ja9Jv+r7d24wlOl/wS3+nDb91TDHUsT67wzFDpVCRXLTMA37sKME0KoYtq+7JQyv0
         /jK8Q5ctSiu5nPweBni3oOnyYckOv6TbdrQf/UovZzXSgC5Xh2+zJrgGU0c79piFWllt
         30pCvNXg2g9ogC65MkANG1viQ6yMaFz2ogkhEsJP3fJlLonmwOSxLePgYNcrvRiRHjj/
         VEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760497; x=1799365297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l1mzmED4ZotCtpFr2aRkzs0WCkXvSBwEwlJlFMxyHIk=;
        b=cZylUuh2MP+oJYQZk708hW2UW1d0c15Pdyyb6veNSbIJx0RMyZQjllLM0RG5yOEvdH
         hZe4c2rMbWGvE06dAgUgZXkEfBJPkTRPsqwIYzRNnJA6pu8pnD6WnzyIIGIqgkCQEQl6
         zbGTaOXCw9MluylzjC7eGESaedBmU68Wozto5YP64xAUYinNmKMFsyg2wAByUfk53s0d
         ZXU45rK5P3fQKZkd/V3f9XQ73+8bKX/HJ9MGre7bPkZqCdZZ2KdihNaPNUqmPgrJVpqU
         tAtBCueBoWo+XmxCeffbEvrjOEX7O+lb/hXhBb+frJHWNsUcZEfga92YvSLXkj9OiYV5
         34Kg==
X-Gm-Message-State: AB4q+uG/0MS4PXux6b3GwArGfUteMrWT9xjHCqh68YrFgCD2GKhrL7+M
	dbEh8C/zbEfaTmvLQj4S+x2x2p75+SdzVl9fkzlpM0HFKOy/ccb+NiC8XcyCm/Dn
X-Gm-Gg: AZFdTZdhxUIA81mTEY0jOZSR0LcOHJDj0uSEC3wvlK2QP3q2E3RUMNvjJM/y2cJFlEF
	61EXZfL36clOBUUky7ttkj1+n3tTsum0GhqqK9gZxVV1kbJnI0cmoGO7nWY5Dhx6FwOiYbhVySF
	6C+HnS3ad6iSjwVy5wGmPBHGwdmXuMUylDVNmgcl85KuklMCB7qZSOVuXMWEeKP2AKGTFkAcfF6
	/EcAQXP98r0BttbqlUNjLmTbqw/xfunI3B5Lv/9K93ORsyheHLAEpE3GwvRrA0cV3Euz+rsJnNb
	+W4zyFdmqAPpZbPNgbSePBAa4md9ax0EeVYWCNCQCOjJRN3JqVnN43sL3Ew5EWxnO8niwjzYXnf
	2+q5pvd+EEeovPXoyawipG5Uh9fzobl3JhTg+thijnhbivw21QBEIILHDV1CtLurodm7CUlzoru
	m7jDxBG3O2OVKzNXSk/YUe3zCli+k8w9cAbIUZlow6bZ9gJk9DUprGNJUWtV42U59GuF1T7LI6Q
	n4HonzecwJ6W80sfvfQdv2HZF/BLmqQNHqPDpu9GaI7dA6zqBZO7uZ42uzYRTejq7wuV+d1yI4I
	XfXIVz7/ey4Fcs6RGddVC4fWL7ruPhR/xMTvbz4OWZS3fux0v6xvKtqdE+nDDkNX0QihWhlwKUr
	otXk+Vu+05kDg4XHuMpMW0jNtZvPYXG9/unaYcgGlr0Ixqq+7AuCG
X-Received: by 2002:a05:622a:60a:b0:560:7d5f:240 with SMTP id d75a77b69052e-5608f4d4e08mr509064151cf.28.1798760497383;
        Thu, 31 Dec 2026 15:41:37 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.34
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:35 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 1/8] kernel: apply the linux-yocto settings to linux-yocto-dev
Date: Thu, 31 Dec 2026 18:41:22 -0500
Message-ID: <20261231234129.1310423-2-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5867
Content-Type: text/plain; charset="utf-8"

linux-yocto-dev is built from the same kind of kernel metadata as
linux-yocto, so it gets the same machine compatibility, kernel metadata
and configuration fragments.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 recipes-kernel/linux/linux-yocto-dev.bbappend | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 recipes-kernel/linux/linux-yocto-dev.bbappend

diff --git a/recipes-kernel/linux/linux-yocto-dev.bbappend b/recipes-kernel/linux/linux-yocto-dev.bbappend
new file mode 100644
index 000000000000..34bf335d0b10
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-dev.bbappend
@@ -0,0 +1 @@
+require linux-rockchip.inc
-- 
2.50.0.173.g8b6f19ccfc3a

