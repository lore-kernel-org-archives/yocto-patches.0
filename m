Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14241.1797484693857629133
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 21:18:14 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wCnwPjsbyNr+dgAAA--.5647S3;
	Thu, 17 Dec 2026 13:15:24 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAAnXNeJcCNrSqMAAA--.974S3;
	Thu, 17 Dec 2026 13:18:06 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH 2/2] recipes: use boolean values and getBool()
Date: Thu, 17 Dec 2026 13:17:53 +0800
Message-ID: <20261217051753.4144204-2-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217051753.4144204-1-chenqi_hycx@cetc.com.cn>
References: <20261217051753.4144204-1-chenqi_hycx@cetc.com.cn>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAAnXNeJcCNrSqMAAA--.974S3
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYECmsij40RgwAAsT
X-CM-DELIVERINFO: =?B?8EUg66c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoONOOlSXnzWkWJT1vdC8mV3MQ4lKMnkb8SP2KLmnaXhs1cRmyY2ftkYPrrf5lqqIpE7od
	WoyE/JHU6da7QrS2kUHODlWXe0UopJpzSIxTdUzhh3XnJafezxFSugLbI1FlgQ==
X-Coremail-Antispam: 1Uk129KBj93XoWxXF4kGw47KFWUGF17Ww4UGFX_yoWrKw4kpr
	sI9F17Xw18KFy8Jrn7ua129a1FqrZ5Cay8Z3yfGa48Kr15Ar18XFWDXFy3WF9xXa43X3W8
	XF1Yvan8JaykX3gCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUY77kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUGVWUXwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_
	JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8wmRUUUUUU==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:18:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5770
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

Bitbake now supports native booleans and d.getBool() raises an error
when a variable is not a boolean. Switch ALLOW_EMPTY and
FIRST_BOOT_RELABEL to True/False, read FIRST_BOOT_RELABEL with
d.getBool() in selinux-image.bbclass, and update the README example.

AI-Generated: Uses Deepseek Flash
Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 README                                                        | 4 ++--
 classes/selinux-image.bbclass                                 | 4 ++--
 conf/fragments/enable.conf                                    | 2 +-
 recipes-security/packagegroups/packagegroup-core-selinux.bb   | 2 +-
 .../packagegroups/packagegroup-selinux-minimal.bb             | 2 +-
 .../packagegroups/packagegroup-selinux-policycoreutils.bb     | 2 +-
 recipes-security/selinux/policycoreutils_3.11.bb              | 2 +-
 7 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/README b/README
index 4a13669..a333dda 100644
--- a/README
+++ b/README
@@ -71,9 +71,9 @@ INIT_MANAGER = "systemd"
 Enable labeling on first boot
 ----------------------------
 By default, the system will label selinux contexts during build. To enable
-labeling on first boot. Set FIRST_BOOT_RELABEL to 1 in local.conf:
+labeling on first boot. Set FIRST_BOOT_RELABEL to True in local.conf:
 
-FIRST_BOOT_RELABEL = "1"
+FIRST_BOOT_RELABEL = True
 
 
 Starting up the system
diff --git a/classes/selinux-image.bbclass b/classes/selinux-image.bbclass
index 2b3fab8..808d0aa 100644
--- a/classes/selinux-image.bbclass
+++ b/classes/selinux-image.bbclass
@@ -1,5 +1,5 @@
 selinux_set_labels() {
-    if ${@oe.utils.vartrue('FIRST_BOOT_RELABEL', 'true', 'false', d)}; then
+    if ${@'true' if d.getBool('FIRST_BOOT_RELABEL') else 'false'}; then
 	bbnote "Forcing first boot relabel"
 	echo "# first boot relabelling" > ${IMAGE_ROOTFS}/.autorelabel
     elif [ -f ${IMAGE_ROOTFS}/${sysconfdir}/selinux/config ]; then
@@ -22,7 +22,7 @@ python selinux_setlabels_handler() {
 
     d.prependVar('IMAGE_PREPROCESS_COMMAND', ' selinux_set_labels ')
 
-    if not d.getVar('FIRST_BOOT_RELABEL') == '1':
+    if not d.getBool('FIRST_BOOT_RELABEL'):
         d.appendVarFlag('do_image', 'depends', ' policycoreutils-native:do_populate_sysroot')
 }
 
diff --git a/conf/fragments/enable.conf b/conf/fragments/enable.conf
index 12abc74..8ad9e80 100644
--- a/conf/fragments/enable.conf
+++ b/conf/fragments/enable.conf
@@ -14,7 +14,7 @@ PREFERRED_PROVIDER_virtual/refpolicy ?= "refpolicy-mcs"
 
 # Label the rootfs at image build time instead of relabelling on first boot.
 IMAGE_CLASSES:append = " selinux-image"
-FIRST_BOOT_RELABEL ?= "0"
+FIRST_BOOT_RELABEL ?= False
 
 IMAGE_INSTALL:append = " packagegroup-core-selinux auditd policycoreutils"
 
diff --git a/recipes-security/packagegroups/packagegroup-core-selinux.bb b/recipes-security/packagegroups/packagegroup-core-selinux.bb
index a081bf6..072e14c 100644
--- a/recipes-security/packagegroups/packagegroup-core-selinux.bb
+++ b/recipes-security/packagegroups/packagegroup-core-selinux.bb
@@ -6,7 +6,7 @@ PACKAGES = "\
     ${PN} \
     "
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RDEPENDS:${PN} = " \
 	libsepol \
diff --git a/recipes-security/packagegroups/packagegroup-selinux-minimal.bb b/recipes-security/packagegroups/packagegroup-selinux-minimal.bb
index 734751d..f0a3ce7 100644
--- a/recipes-security/packagegroups/packagegroup-selinux-minimal.bb
+++ b/recipes-security/packagegroups/packagegroup-selinux-minimal.bb
@@ -6,7 +6,7 @@ PACKAGES = "\
 	${PN} \
 "
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RDEPENDS:${PN} = "\
 	coreutils \
diff --git a/recipes-security/packagegroups/packagegroup-selinux-policycoreutils.bb b/recipes-security/packagegroups/packagegroup-selinux-policycoreutils.bb
index 2654701..4bdca3b 100644
--- a/recipes-security/packagegroups/packagegroup-selinux-policycoreutils.bb
+++ b/recipes-security/packagegroups/packagegroup-selinux-policycoreutils.bb
@@ -6,7 +6,7 @@ PACKAGES = "\
     ${PN} \
 "
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RDEPENDS:${PN} = "\
 	policycoreutils \
diff --git a/recipes-security/selinux/policycoreutils_3.11.bb b/recipes-security/selinux/policycoreutils_3.11.bb
index 64b8049..c87db10 100644
--- a/recipes-security/selinux/policycoreutils_3.11.bb
+++ b/recipes-security/selinux/policycoreutils_3.11.bb
@@ -75,7 +75,7 @@ POLICYCOREUTILS_PACKAGES = "\
     ${PN}-unsetfiles \
 "
 PACKAGES =+ "${POLICYCOREUTILS_PACKAGES}"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RDEPENDS:${PN} += "${POLICYCOREUTILS_PACKAGES}"
 
 FILES:${PN}-fixfiles = "${base_sbindir}/fixfiles"
-- 
2.43.0

