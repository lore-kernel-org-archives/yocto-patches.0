Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14517.1797486342379972690
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 21:45:42 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wD3EPlZdiNrw9sAAA--.5550S3;
	Thu, 17 Dec 2026 13:42:50 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAB3q9b6diNrwqkAAA--.858S2;
	Thu, 17 Dec 2026 13:45:30 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: yocto-patches@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-selinux][PATCH 1/2] refpolicy: update to latest git rev
Date: Thu, 17 Dec 2026 13:45:21 +0800
Message-ID: <20261217054522.23205-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAB3q9b6diNrwqkAAA--.858S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYECmsikFARvQABst
X-CM-DELIVERINFO: =?B?p0crk6c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoODkXvEA96EkWVMgXpQVgXWbJjSaaY9PL01ksC+K23MDekxHWEPFy28xVP07tKR72uGlF
	Bw4dvPfNLgqvQ4jw2ELfzloXwqvoUsXHKotwaRPUtw5ffSK4EpnUeRHbuOPlJw==
X-Coremail-Antispam: 1Uk129KBj93XoWxZw18Zr4xZF4xGF1DtrW8uFX_yoW5XF1fpr
	4UCasxCF48Xa18Xrn7CF4Uur1agFy3J3yUX3y3ua12y3yDuFyDuw48KFy7Wr4rZw13Jryq
	yr9xAFWaqayUAFgCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUY77kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_
	Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8Odb5UUUUU==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 17 Dec 2026 05:45:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5771
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

Bump SRCREV to c39e3ae62 to pick up the following changes:

* domain: let every domain inspect its own state, and drop the
  redundant per-module self:process get* grants (PR #1290)
* miscfiles: add miscfiles_map_man_pages interface
* userdomain: allow mmap on man_t for login users
* Fix /proc/net and /proc/sys/net denials
* container: label /run/cdi as container_runtime_t
* virt: allow swtpm and /dev unmount in QEMU namespaces
* wm: add xdg cache, config and data types and transitions

Refresh 0030: upstream dropped getcap from audisp_remote_t
self:process, which changes the context of the third hunk.

AI-Generated: Uses Deepseek Flash
Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 ...0-policy-modules-system-logging-fix-auditd-startup-fai.patch | 2 +-
 recipes-security/refpolicy/refpolicy_git.inc                    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-security/refpolicy/refpolicy/0030-policy-modules-system-logging-fix-auditd-startup-fai.patch b/recipes-security/refpolicy/refpolicy/0030-policy-modules-system-logging-fix-auditd-startup-fai.patch
index da1bd03..229e3b4 100644
--- a/recipes-security/refpolicy/refpolicy/0030-policy-modules-system-logging-fix-auditd-startup-fai.patch
+++ b/recipes-security/refpolicy/refpolicy/0030-policy-modules-system-logging-fix-auditd-startup-fai.patch
@@ -38,7 +38,7 @@ index 5d1930a58..90797d54f 100644
  manage_dirs_pattern(auditd_t, auditd_runtime_t, auditd_runtime_t)
 @@ -310,6 +312,7 @@ optional_policy(`
  allow audisp_remote_t self:capability { setpcap setuid };
- allow audisp_remote_t self:process { getcap setcap };
+ allow audisp_remote_t self:process { setcap };
  allow audisp_remote_t self:tcp_socket create_socket_perms;
 +allow audisp_remote_t var_log_t:lnk_file read_lnk_file_perms;
  allow audisp_remote_t var_log_t:dir search_dir_perms;
diff --git a/recipes-security/refpolicy/refpolicy_git.inc b/recipes-security/refpolicy/refpolicy_git.inc
index 06b5b62..eb0f4ba 100644
--- a/recipes-security/refpolicy/refpolicy_git.inc
+++ b/recipes-security/refpolicy/refpolicy_git.inc
@@ -2,7 +2,7 @@ PV = "2.20260922+git"
 
 SRC_URI = "git://github.com/SELinuxProject/refpolicy.git;protocol=https;branch=main;name=refpolicy;destsuffix=refpolicy"
 
-SRCREV_refpolicy = "c89bd1537a63c4a332945897fa34bed81f2921a3"
+SRCREV_refpolicy = "c39e3ae626f06585b390aa0ba546583cec38df81"
 
 UPSTREAM_CHECK_GITTAGREGEX = "RELEASE_(?P<pver>\d+_\d+)"
 
-- 
2.43.0

