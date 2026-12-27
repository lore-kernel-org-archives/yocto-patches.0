Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9544.1798356554972352516
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 26 Dec 2026 23:29:15 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [183.241.245.52])
	by mtasvr (Coremail) with SMTP id _____wB3YauUvTBrdJwAAA--.2913S3;
	Sun, 27 Dec 2026 15:26:12 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [183.241.245.52])
	by front01 (Coremail) with SMTP id C6CowABnOtwzvjBrB98GAA--.16691S3;
	Sun, 27 Dec 2026 15:29:09 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH 2/2] refpolicy: DIRECT_INITRC should be 'n' in case of systemd
Date: Sun, 27 Dec 2026 15:28:51 +0800
Message-ID: <20261227072851.2417046-2-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227072851.2417046-1-chenqi_hycx@cetc.com.cn>
References: <20261227072851.2417046-1-chenqi_hycx@cetc.com.cn>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowABnOtwzvjBrB98GAA--.16691S3
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYOCmsvvpMEUAAAs9
X-CM-DELIVERINFO: =?B?uhaJnac9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOF0BZZGk50lASsqm66SY1oevIaO0Y0BvHSIGseQDNyRtG5GsNntvBsA8ZsBkbcvx6EGE
	8XooSuHvB3zwwpPVFCNFv4YCV435T/X+nVyDRYNXVViANv7tICnKnM6qKowTQQ==
X-Coremail-Antispam: 1Uk129KBj93XoW7KrWUAw4xKryxKw48ZryktFc_yoW8XF4Up3
	yYya4jyF93XFy0gwsFkFyfuF17Kas5Aw47u3yUGFs8Aws8t3W8Cw4rtr92qF48Zr43J3s7
	Jr1ayw47Ga1DCagCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GF7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYT7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUGVWUXwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8JVW8Jr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_
	Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j
	6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr
	0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIY
	CTnIWIevJa73UjIFyTuYvjxUcoq2DUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 27 Dec 2026 07:29:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5813
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

The DIRECT_INITRC build-time switch is used to control whether
sysadm could run initrc scripts directly. Its purpose is for
SysV compatible init scripts, not systemd units.

systemd runs in init_t and sysadm uses dbus/varlink to talk to
systemd to manage units. So this is a totally different mechanism
than the tranditional SysV init scripts.

In fact, the refpolicy upstream's github CI disables the combination
of 'direct_initrc=y && systemd=y'[1].

[1] https://github.com/SELinuxProject/refpolicy/blob/main/.github/workflows/global-vars.yml#L91

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 recipes-security/refpolicy/refpolicy_common.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
index 3762048..f79a1e9 100644
--- a/recipes-security/refpolicy/refpolicy_common.inc
+++ b/recipes-security/refpolicy/refpolicy_common.inc
@@ -110,7 +110,7 @@ POLICY_NAME ?= "${POLICY_TYPE}"
 POLICY_DISTRO ?= "debian"
 POLICY_UBAC ?= "n"
 POLICY_UNK_PERMS ?= "deny"
-POLICY_DIRECT_INITRC ?= "y"
+POLICY_DIRECT_INITRC ?= "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'n', 'y', d)}"
 POLICY_SYSTEMD ?= "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'y', 'n', d)}"
 POLICY_MONOLITHIC ?= "n"
 POLICY_CUSTOM_BUILDOPT ?= ""
-- 
2.43.0

