Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9588.1798356556281401688
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 23:29:16 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [183.241.245.52])
	by mtasvr (Coremail) with SMTP id _____wAnJLCTvTBrc5wAAA--.2963S3;
	Sun, 27 Dec 2026 15:26:12 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [183.241.245.52])
	by front01 (Coremail) with SMTP id C6CowABnOtwzvjBrB98GAA--.16691S2;
	Sun, 27 Dec 2026 15:29:09 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH 1/2] conf/fragments/enable.conf: add bash to image
Date: Sun, 27 Dec 2026 15:28:50 +0800
Message-ID: <20261227072851.2417046-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowABnOtwzvjBrB98GAA--.16691S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYOCmsvv1cEIAAAsL
X-CM-DELIVERINFO: =?B?1aPX0Kc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOLy7F2L/bYVz82xzNKeppBj+VvypskVDn1MOI3W7MKe2GlKC21S984mZaO+yh5pP8PJr
	UmcIZvGLReZtaTj+q9RFv4YCV435T/X+nVyDRYNXje6NDLE2ffipDU71WOusLQ==
X-Coremail-Antispam: 1Uk129KBj93XoW7KrWUCF18JFy3GrWDuw1ruFX_yoW8AF15pr
	1fWF4DJr1IqFyakwnxua10gw48ArW5Wr45ursI9340ya1Yvr1vgrsFya13KF42v3ySk34a
	v393tas8Jay0v3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GF7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYz7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8JVW8Jr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_
	JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIF
	yTuYvjxUzUUUUUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 27 Dec 2026 07:29:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5814
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

To make things work under SELinux, busybox was modified to use
/usr/bin/<app> -> /usr/lib/busybox/usr/bin/<app> with the latter
labeled with correct context so that then executing <app>, the process
can enter the correct domain.

This solution solves most of the problems but not *all* problems. This
is because with '#!/usr/bin/busybox.nosuid' as the shebang, there are
cases requiring extra bin_t permissions.

The 'newrole + busybox sh' is such an example:
```
~ # newrole -r sysadm_r -t sysadm_t -- -c 'cat /proc/self/attr/current'
failed to exec shell
: Permission denied
~ # journalctl -b | grep -i avc
Dec 27 06:21:07 qemux86-64 audit[342]: AVC avc:  denied  { execute } for  pid=342 comm="newrole" name="busybox.nosuid" dev="vda" in
o=557 scontext=root:sysadm_r:newrole_t:s0-s0:c0.c1023 tcontext=system_u:object_r:bin_t:s0 tclass=file permissive=0
~ # ls -l /bin/sh
lrwxrwxrwx. 1 root root 27 Mar  9  2018 /bin/sh -> /usr/lib/busybox/usr/bin/sh
```

Install bash by default to avoid functionality breakage.

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 conf/fragments/enable.conf | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/conf/fragments/enable.conf b/conf/fragments/enable.conf
index 8ad9e80..5942776 100644
--- a/conf/fragments/enable.conf
+++ b/conf/fragments/enable.conf
@@ -18,5 +18,8 @@ FIRST_BOOT_RELABEL ?= False
 
 IMAGE_INSTALL:append = " packagegroup-core-selinux auditd policycoreutils"
 
+# busybox's sh has bin_t permission issue
+IMAGE_INSTALL:append = " bash"
+
 # Use a standalone syslog rather than busybox-syslog.
 VIRTUAL-RUNTIME_base-utils-syslog ?= "sysklogd"
-- 
2.43.0

