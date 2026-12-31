Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1542.1798760518052829591
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NaCbdZTk;
 spf=pass (domain: gmail.com, ip: 209.85.160.172, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5624511ebc5so54305671cf.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760517; x=1799365317; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L9Up1xkwe4DeJIclc5vRLMc+78qEBwUcaXIeCthKq1M=;
        b=NaCbdZTkm5gR5MQQubK0KlEt9o37sy7AhAsWHYDW50oKZ64yQickXpxP6u07JQoUC7
         Voq98bLH2a/RkvN+nVmVLIR9KPDIp0K02bb0CN7WQQe1SCpPbiwCzSkGvweVj5fRj+Lw
         HE8b9MTzD01Vph1Z87IQU78q1iwCAfWT+uw2dY+JcWaawl3CKFHNJteGM5stSnvzaq57
         ofXEgB8iwFu5mOjyn02NUJLD8CdjFISa64nSiaqEOYATy+lTb1KEj4IBEMbZkVIkl1vu
         tTSv+62Q/tJlS7dPAEXPNw86rFg0RmptM38Im9r2SdlQK3aRlv80lR4xS1k8mrTIv/Tb
         b6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760517; x=1799365317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L9Up1xkwe4DeJIclc5vRLMc+78qEBwUcaXIeCthKq1M=;
        b=e7mRyMckq6I3+aYJW4O1/oocTnNRe/pUb2XhEgPYLAGdXQJVgGEhJLvDhgQUC5QAzg
         /8yUUS/w03pdXn6owq6UAgKpTqtiejdsG4nWxo+2HFFLXYQbJMGcpSlp4cj/+oaQhnJF
         z98l6SqttSpGePWo7rjNpP7RFbvu5+8e5MFAoc6sOzc0Z1nXWs/xkcTZciiq4FkRa+Zh
         fBF/kTbv0tvmWlwgUOFlMy9Bpdyu5o/KzQ+NjRgyeI9ICCS2TnSEEZpyD5ZUd89EKj2W
         4a3xLjR5F32/BP5uRfjZZErLT70KnUig0XtNfewQj8TFjxr8dJFG0vC76rdwBApfhZ6Y
         UaUA==
X-Gm-Message-State: AB4q+uFZ1Z0ATqEcNPCYGyfjyU9prbwh4IlwN1SPpcaJO1hqlmWkKR13
	KMiZEUX7/inR/zdJxkvSg7WW3Iy1U3M7UhpON5sYlEhkSgVOyhiW30t8SMQdyT8/
X-Gm-Gg: AZFdTZdnppc1G3gVYl8foqP+Nu1GCWBx/cDuFXxNxV93Q9JVDZDChGyRu6NspCaXmlI
	r7YcdFeGGIZipBPut2zNmyGTL4lCxsbi/Ntl8IW8+rpeTiBxMx599LE2zrfb37bUvejfJDCUC9d
	AU3ZhP9/Jcs3Vtfto97VEnFzjG8J+BribAEJE2F5Rl/ZY3KOy1wp6CewnOJXKNlUjKkLh6vGqca
	U68a+dZ64KRu2+Qd6PMOtBixd8Tgja0K7XCJEgQQ39XsZEy7SOkzNDSdD31Cc64M8FQypUk+MO/
	bcbhjcsv3ncbJPCustpnnhWY3FjugAAtlHvn4YrZuqG4mICw1TocXyysHedyuzzoh2qPOkAeYcr
	A7ao//VfbRbmD7kNaN22g6DN1CPZUPRR2kRRoxgt0wv2Sr9YuW3cMLxLGyKmRlMyXG2ndU76MRk
	AYpnhNJVfVSe86I8N/kKiovLH1q5VYtQJjft4ZCBSW+lWiOtz5az/vrAr7wE9uJmGVuHNiHGAkw
	kI9NYtVKWjqXsWitr4BylpUC4uXbxJ1K+dQSUz8lpmb+epO/kDCqzqte9nIqppE90nrUCfON8PO
	1otySWWd95OmUvWPEiWLUzVIXzRGVfGLovyslmiOuBIsfQD5PMGtUVzKQBRkV9q5uy8E/TBZjEJ
	4ZHrA7H/tyslGAnuCCOVkcdZw17U9vGBO+riBg3BI1ED6OdBKoevh
X-Received: by 2002:ac8:5992:0:b0:560:8147:230c with SMTP id d75a77b69052e-5608f42ee03mr495268481cf.4.1798760517056;
        Thu, 31 Dec 2026 15:41:57 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm217668841cf.16.2026.12.31.15.41.54
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:55 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 8/8] README: describe using a kernel type from another layer
Date: Thu, 31 Dec 2026 18:41:29 -0500
Message-ID: <20261231234129.1310423-9-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234129.1310423-1-twoerner@gmail.com>
References: <20261231234129.1310423-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:42:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5874
Content-Type: text/plain; charset="utf-8"

Boards with one BSP .scc description for every kernel type can be built
with a kernel type defined in another layer, so a distro or policy layer
can set the policy for every board while this layer supplies only the
hardware. The README now shows how (with the outline of such a type).

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 README | 47 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/README b/README
index 6b33507ceec5..b0997d3e643a 100644
--- a/README
+++ b/README
@@ -252,8 +252,9 @@ Notes:
 
 	The types are yocto-kernel-cache's: "standard", "developer" (standard
 	plus kernel debugging), "preempt-rt" (PREEMPT_RT), and "tiny"
-	(minimal, without cgroups, so not for systemd images).
-	LINUX_KERNEL_TYPE does nothing without RK_KERNEL_KMETA.
+	(minimal, without cgroups, so not for systemd images). A layer of
+	your own can add more, as described below. LINUX_KERNEL_TYPE does
+	nothing without RK_KERNEL_KMETA.
 
 	There are two ways to build a real-time (PREEMPT_RT) kernel. Both
 	need RK_KERNEL_KMETA, so both work only on machines with a BSP .scc
@@ -296,10 +297,44 @@ Notes:
 
 		KERNEL_FEATURES:append:pn-linux-yocto = " cfg/fs/vfat.scc"
 
-	To replace the policy, add your own kernel metadata to linux-yocto's
-	SRC_URI (type=kmeta) with a BSP .scc description of your own, which
-	includes the machine's hardware file (bsp/rockchip/<machine>.scc)
-	after your policy, and point the machine at it:
+	To replace the policy, define a kernel type of your own in your own
+	layer (a distro layer, for example) and select it with
+	LINUX_KERNEL_TYPE. A kernel type is a file named
+	ktypes/<type>/<type>.scc in kernel metadata on the kernel recipe's
+	SRC_URI. This layer composes each board's BSP .scc description for
+	whichever type is selected, without naming your type, and adds only
+	the hardware after it. For example, the outline of a smaller type,
+	built on yocto-kernel-cache's base type:
+
+		# <your layer>/recipes-kernel/linux/linux-yocto_%.bbappend
+		FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
+		SRC_URI:append = " file://my-kmeta;type=kmeta;name=my-kmeta;destsuffix=my-kmeta"
+
+		# <your layer>/recipes-kernel/linux/files/my-kmeta/ktypes/embedded/embedded.scc
+		include ktypes/base/base.scc
+		include cfg/systemd.scc
+		include features/cgroups/cgroups.scc
+		include cfg/fs/devtmpfs.scc
+		include features/tmpfs/tmpfs-posix-acl.scc
+		include cfg/fs/ext4.scc
+		kconf non-hardware embedded.cfg
+
+		# conf/local.conf, or your distro configuration
+		RK_KERNEL_KMETA = True
+		LINUX_KERNEL_TYPE = "embedded"
+
+	embedded.cfg, beside embedded.scc, holds the type's own options, and
+	the features to include depend on what your images run. A type that
+	uses only kernel-cache features needing no linux-yocto patches, as
+	this one does, also suits linux-yocto-upstream:
+
+		PREFERRED_PROVIDER_virtual/kernel = "linux-yocto-upstream"
+
+	To replace the policy for one machine only, add your own kernel
+	metadata to linux-yocto's SRC_URI (type=kmeta) with a BSP .scc
+	description of your own, which includes the machine's hardware file
+	(bsp/rockchip/<machine>.scc) after your policy, and point the machine
+	at it:
 
 		KMACHINE:<machine> = "<your BSP .scc description's KMACHINE>"
 
-- 
2.50.0.173.g8b6f19ccfc3a

