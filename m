Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2925.1796347302516095773
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 17:21:43 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wCn0NUMFRJrnJIAAA--.3921S3;
	Fri, 04 Dec 2026 09:19:09 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowACXKWqCFRJrMEtJAA--.52234S2;
	Fri, 04 Dec 2026 09:21:36 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH] packagegroups: install selinux-labeldev only in sysvinit
Date: Fri,  4 Dec 2026 09:21:06 +0800
Message-ID: <20261204012106.3372175-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowACXKWqCFRJrMEtJAA--.52234S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYLCmsRcB4FHwACsJ
X-CM-DELIVERINFO: =?B?m8PBcqc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoONyJppz01RY+hyxLKDryEEhEYDgW+0kebU+eKapNq1nX6JAY1rRNbuBmAzoSeLKSD5Lv
	scP8H1ImMNT4R06VqLUiNOAwNoErfPlDzAEd6pLu3WkQHwcljwwJVwDKRP2zAA==
X-Coremail-Antispam: 1Uk129KBj93XoW7KrWUXry5XF4UZr4xCF1xWFX_yoW8CF1xpF
	sFyF1UJr10qFy8Jrnruay2ga1FvFW5C347A343GayrtF1DZr18XayDGFZ8GFZrX3W3Z3Wx
	A3WY9rWDK3ykXrXCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3qc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_KbIjqfuFe4nv
	WSU5nxnvy29KBjDU0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20V
	C2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	JVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7V
	AKI48JM4kE6xkIj40Ew7xC0wCY02Avz4vE14v_KwCF04k20xvY0x0EwIxGrwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
	1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU81SoJUUUUU==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 04 Dec 2026 01:21:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5668
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

selinux-labeldev is not needed for systemd based systems. Because
systemd itself will do /dev labeling at boot. The log is like below:

  [    1.359630] systemd[1]: Relabeled /dev/, /dev/shm/, /run/ in 1.868ms.

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 recipes-security/packagegroups/packagegroup-core-selinux.bb    | 2 +-
 recipes-security/packagegroups/packagegroup-selinux-minimal.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-security/packagegroups/packagegroup-core-selinux.bb b/recipes-security/packagegroups/packagegroup-core-selinux.bb
index b5dc1e4..a081bf6 100644
--- a/recipes-security/packagegroups/packagegroup-core-selinux.bb
+++ b/recipes-security/packagegroups/packagegroup-core-selinux.bb
@@ -21,7 +21,7 @@ RDEPENDS:${PN} = " \
 	setools-console \
 	selinux-autorelabel \
 	${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', 'selinux-init', '', d)} \
-	selinux-labeldev \
+	${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', 'selinux-labeldev', '', d)} \
 	refpolicy \
 	coreutils \
 	auditd \
diff --git a/recipes-security/packagegroups/packagegroup-selinux-minimal.bb b/recipes-security/packagegroups/packagegroup-selinux-minimal.bb
index b8e2825..734751d 100644
--- a/recipes-security/packagegroups/packagegroup-selinux-minimal.bb
+++ b/recipes-security/packagegroups/packagegroup-selinux-minimal.bb
@@ -21,6 +21,6 @@ RDEPENDS:${PN} = "\
 	policycoreutils-setfiles \
 	selinux-autorelabel \
 	${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', 'selinux-init', '', d)} \
-	selinux-labeldev \
+	${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', 'selinux-labeldev', '', d)} \
 	refpolicy \
 "
-- 
2.43.0

