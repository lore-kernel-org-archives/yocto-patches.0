Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14242.1797484693858205280
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 21:18:14 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wD3EPnpbyNr9tgAAA--.5463S3;
	Thu, 17 Dec 2026 13:15:22 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAAnXNeJcCNrSqMAAA--.974S2;
	Thu, 17 Dec 2026 13:18:01 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH 1/2] conf: migrate to the new layer.conf format
Date: Thu, 17 Dec 2026 13:17:52 +0800
Message-ID: <20261217051753.4144204-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAAnXNeJcCNrSqMAAA--.974S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYECmsikFAP9gABs4
X-CM-DELIVERINFO: =?B?zFhFhKc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoODkXvEA96EkWVMgXpQVgXWalIdKduUd4guDkkbpLd8wdzSa/5VSxPe6Jinj6NtS31XSD
	Chw8vvCnW3N5w7ileb/ODlWXe0UopJpzSIxTdUzhPxSpQTmW6Z5HhjY1Venzog==
X-Coremail-Antispam: 1Uk129KBj93XoWxCw48Gw1fGrWfWrW3Gr1rAFc_yoWrKw1rpF
	4FyF4rKrWxtFy8W3WDZw4fXw15ZFWFkFWDCF45Jw4xZry5AFs0qan7Ja1fuas5ta4kJa43
	ZF45XrZxZws2yrXCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYf7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_
	Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j
	6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr
	0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU8Odb5UUUUU==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:18:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5769
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

Bitbake now requires LAYERNAME and derives BBPATH and BBFILES from
LAYERDEPENDS. Drop the removed BBPATH, BBFILES, BBFILES_DYNAMIC and
BBFILE_* variables, rename the layer-specific LAYER* variables, and
depend on the new layer names oe-core and meta-oe-python.

Move dynamic-layers/networking-layer to
dynamic-recipes/meta-oe-networking so bitbake picks up the bbappends
when the meta-oe-networking layer is present.

Drop the PREFERRED_PROVIDER_virtual/refpolicy weak default. Variables
from layer.conf are now merged into the global datastore as plain
assignments, so the default would override both the enable fragment
and local.conf ?= settings. The README already asks the user to choose
the policy provider.

AI-Generated: Uses Deepseek Flash
Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 MAINTAINERS                                   |  2 +-
 conf/layer.conf                               | 26 +++----------------
 .../iscsi-initiator-utils/files/initd.debian  |  0
 .../iscsi-initiator-utils_%.bbappend          |  0
 .../iscsi-initiator-utils_selinux.inc         |  0
 5 files changed, 5 insertions(+), 23 deletions(-)
 rename {dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-daemons/iscsi-initiator-utils/files/initd.debian (100%)
 rename {dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_%.bbappend (100%)
 rename {dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_selinux.inc (100%)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2933168..a707fac 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -32,7 +32,7 @@ Q:	https://patchwork.yoctoproject.org/project/yocto/
 S:	Maintained
 F:	conf
 F:	classes
-F:	dynamic-layers
+F:	dynamic-recipes
 F:	recipes-*
 
 COMMON
diff --git a/conf/layer.conf b/conf/layer.conf
index f11510a..308b6bc 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -1,29 +1,11 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
-
-# We have a packages directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILES_DYNAMIC += "networking-layer:${LAYERDIR}/dynamic-layers/networking-layer/*/*/*.bb \
-                    networking-layer:${LAYERDIR}/dynamic-layers/networking-layer/*/*/*.bbappend \
-                   "
-
-BBFILE_COLLECTIONS += "selinux"
-BBFILE_PATTERN_selinux = "^${LAYERDIR}/"
-BBFILE_PRIORITY_selinux = "5"
+LAYERNAME = "meta-selinux"
 
 # This should only be incremented on significant changes that will
 # cause compatibility issues with other layers
-LAYERVERSION_selinux = "1"
-
-LAYERSERIES_COMPAT_selinux = "blacksail"
+LAYERVERSION = "1"
 
-LAYERDEPENDS_selinux = " \
-    core \
-    meta-python \
-"
+LAYERSERIES_COMPAT = "garburn"
 
-PREFERRED_PROVIDER_virtual/refpolicy ??= "refpolicy-targeted"
+LAYERDEPENDS = "oe-core meta-oe-python"
 
 DISTRO_FEATURES_FILTER_NATIVE:append = " selinux"
diff --git a/dynamic-layers/networking-layer/recipes-daemons/iscsi-initiator-utils/files/initd.debian b/dynamic-recipes/meta-oe-networking/recipes-daemons/iscsi-initiator-utils/files/initd.debian
similarity index 100%
rename from dynamic-layers/networking-layer/recipes-daemons/iscsi-initiator-utils/files/initd.debian
rename to dynamic-recipes/meta-oe-networking/recipes-daemons/iscsi-initiator-utils/files/initd.debian
diff --git a/dynamic-layers/networking-layer/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_%.bbappend b/dynamic-recipes/meta-oe-networking/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_%.bbappend
similarity index 100%
rename from dynamic-layers/networking-layer/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_%.bbappend
rename to dynamic-recipes/meta-oe-networking/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_%.bbappend
diff --git a/dynamic-layers/networking-layer/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_selinux.inc b/dynamic-recipes/meta-oe-networking/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_selinux.inc
similarity index 100%
rename from dynamic-layers/networking-layer/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_selinux.inc
rename to dynamic-recipes/meta-oe-networking/recipes-daemons/iscsi-initiator-utils/iscsi-initiator-utils_selinux.inc
-- 
2.43.0

