Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14743.1797486345493107408
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 21:45:46 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wC30PhadiNrxNsAAA--.5710S3;
	Thu, 17 Dec 2026 13:42:50 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAB3q9b6diNrwqkAAA--.858S3;
	Thu, 17 Dec 2026 13:45:34 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH 2/2] base-files: drop the /var/volatile tuning
Date: Thu, 17 Dec 2026 13:45:22 +0800
Message-ID: <20261217054522.23205-2-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217054522.23205-1-chenqi_hycx@cetc.com.cn>
References: <20261217054522.23205-1-chenqi_hycx@cetc.com.cn>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAB3q9b6diNrwqkAAA--.858S3
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYECmsij40SvAAAsv
X-CM-DELIVERINFO: =?B?DUISQ6c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoONOOlSXnzWkWJT1vdC8mV3OLNm2twnCn3avuX3uZwE8j0WDSgdMNJ2/5TzVyno4fGPf1
	EPTKyKrjx70T2rpf5fXfzloXwqvoUsXHKotwaRPUK5Tsyp/UzlT6q7lLGRa8aw==
X-Coremail-Antispam: 1Uk129KBj93XoW7KrW8Ar43tr1ktw4xGry5KFX_yoW8ZF4rpF
	yYkFsxGryxX3WxJrnrAFyaqFyaqF12y34UurnxWa10yrWDZw1DJa13KrZ5GryxXr92grZa
	qr47XFy5Z34j93cCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUY77kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUGVWUXwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_
	JrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8vzuJUUUUU==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:45:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5772
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

The /var/volatile tmpfs is a tmpfs and should keep the tmpfs_t label
rather than forcing rootcontext=var_t on it.  Any access problems
caused by that label belong in the policy, not in base-files.

In other words, we should use semantics recognized by most people,
a tmpfs should be using tmpfs_t. If this caused some problem, we write
Yocto specific policy patches to fix them.

AI-Generated: Uses Deepseek Flash
Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 recipes-core/base-files/base-files_%.bbappend  |  1 -
 recipes-core/base-files/base-files_selinux.inc | 13 -------------
 2 files changed, 14 deletions(-)
 delete mode 100644 recipes-core/base-files/base-files_%.bbappend
 delete mode 100644 recipes-core/base-files/base-files_selinux.inc

diff --git a/recipes-core/base-files/base-files_%.bbappend b/recipes-core/base-files/base-files_%.bbappend
deleted file mode 100644
index f167033..0000000
--- a/recipes-core/base-files/base-files_%.bbappend
+++ /dev/null
@@ -1 +0,0 @@
-require ${@bb.utils.contains('DISTRO_FEATURES', 'selinux', 'base-files_selinux.inc', '', d)}
diff --git a/recipes-core/base-files/base-files_selinux.inc b/recipes-core/base-files/base-files_selinux.inc
deleted file mode 100644
index f2373aa..0000000
--- a/recipes-core/base-files/base-files_selinux.inc
+++ /dev/null
@@ -1,13 +0,0 @@
-REFPOLICY_TYPE = "${@d.getVar('PREFERRED_PROVIDER_virtual/refpolicy').split('-')[1] or ''}"
-
-do_install:append () {
-    if [ -n "${REFPOLICY_TYPE}" ]; then
-        if [ "${REFPOLICY_TYPE}" = "standard" ]; then
-            sed -i 's/\s*\/var\/volatile\s*tmpfs\s*defaults/&,rootcontext=system_u:object_r:var_t/' \
-                ${D}${sysconfdir}/fstab
-        else
-            sed -i 's/\s*\/var\/volatile\s*tmpfs\s*defaults/&,rootcontext=system_u:object_r:var_t:s0/' \
-                ${D}${sysconfdir}/fstab
-        fi
-    fi
-}
-- 
2.43.0

