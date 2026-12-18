Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6445.1797581935245203038
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 00:18:55 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [101.95.142.114])
	by mtasvr (Coremail) with SMTP id _____wDnwbrB6yRrj2wBAA--.746S3;
	Fri, 18 Dec 2026 16:16:02 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [101.95.142.114])
	by front01 (Coremail) with SMTP id C6CowABHe9ZO7CRrGKQBAA--.3093S2;
	Fri, 18 Dec 2026 16:18:47 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH] refpolicy: bzip2-replacement-native -> bzip2-native
Date: Fri, 18 Dec 2026 16:18:22 +0800
Message-ID: <20261218081822.1267174-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowABHe9ZO7CRrGKQBAA--.3093S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYFCmsj4Q0XGAABsh
X-CM-DELIVERINFO: =?B?pS27fqc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOBuQz3erdT0CfPt0VmEH0CXoiLr/0chrPVoDLgLQq0IP85GEspoW92sh7sUMiMBJIiR2
	ik7ic1/tYQdhntOnUMRhaZ1jUI41aLg6Wocj2+GVZEDbmQIuRAUebZ4x93Y78g==
X-Coremail-Antispam: 1Uk129KBj9xXoW7Jw45tw1fGF48tryrXr17twc_yoWDurXEkr
	4UZw12yF4rAF4rZ3WfAF1rAF4vva40kr4Yg34kKw17u3s8Jw4IkrWqq3WrGrWIqan0qr17
	Ja9rWFyY9r1jvosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjgY5I8CrVACY4xI64kE6c02F40Ex7xfMxkIecxEwVAFwVW8ZbIjqfuFe4nv
	WSU5nxnvy29KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20V
	C2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI4
	8JM4kE6xkIj40Ew7xC0wCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r1Y6r17MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUcNeODUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 08:19:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5777
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

bzip2-naitve is not in ASSUME_PROVIDED any more. We can and should
use bzip2-native directly.

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 recipes-security/refpolicy/refpolicy_common.inc | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
index cb0af1b..3762048 100644
--- a/recipes-security/refpolicy/refpolicy_common.inc
+++ b/recipes-security/refpolicy/refpolicy_common.inc
@@ -93,9 +93,7 @@ FILES:${PN}-dev =+ " \
     ${sysconfdir}/selinux/sepolgen.conf \
     "
 
-EXTRANATIVEPATH += "bzip2-native"
-
-DEPENDS = "bzip2-replacement-native checkpolicy-native policycoreutils-native semodule-utils-native m4-native selint-native"
+DEPENDS = "bzip2-native checkpolicy-native policycoreutils-native semodule-utils-native m4-native selint-native"
 
 RDEPENDS:${PN}-dev = " \
     python3-core \
-- 
2.43.0

