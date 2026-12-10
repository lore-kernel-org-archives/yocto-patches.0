Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13383.1796873343009706095
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 19:29:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=E2Kr7BNs;
 spf=pass (domain: konsulko.com, ip: 209.85.221.170, mailfrom: scott.murray@konsulko.com)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so61963e0c.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 19:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796873342; x=1797478142; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXjb+guJRKBvs5myMPa8AX4yoDmfBga4leughG7ETM8=;
        b=E2Kr7BNsUiLtzjnrnKC2hRZEjRH2EPM013hOMFmAz7o+Da512cCnunozwiYogiGoBm
         dq0TF5V/XCTddoA6Ep3putxS1EE62Y5wdrG146kuUsAlWKACHUtFbYoYxfDYA4dskqjB
         1g4an5AWFrRBDs2MmKF+uXleCcnw+sSJG5Qc4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873342; x=1797478142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QXjb+guJRKBvs5myMPa8AX4yoDmfBga4leughG7ETM8=;
        b=hT/MlfFllnUFk+1cCtnyjv9C8h7rLkMg9r5GZqgJDM09OWLjpwZwPcPln30RuR6xqq
         EC2rUcoAlgJz7DMeAslb+I19wBiX9bmiNs9AJqJRfrT6swsOFWm9pd7pBaQnQWMfXPKK
         x/jCUEG9/EyPuSrGqAA/bwcCUHx6trOQpoKAEYKGZr8hRUeLkPObt7X+hPF7+/gTSTNi
         Lip3oyM6ZQmjNLI0qQhJJFnU+EYn9T71vt0wS9kuo++n7JLGYvc814IH5TjHTaEcmPUR
         dgnk42uGN8Q1exoqxEpPV7YgInDuUBB9Rl83zvbXKHt5V2u8XZXe+8iJv4OoZHgF0lyF
         TLuQ==
X-Gm-Message-State: AB4q+uFuY8KYl2jaWNpgDXdb1MzuTh9EY3+tB7c1ezTlT9HzPnkgFuq+
	ISygcpyuxwVCzhRgjKlskzihsgwclAAMw37r45wGmMZ/8ZgpYb4XWxhUhPQ2pQkAoMROmXXIlqY
	LxtCe
X-Gm-Gg: AZFdTZcXgJT1J+jd001cWDv7BHtid+AZ/fCfKd0xRAsIMsRqa94nskNNevKFNnarJMR
	rdQqtciFBBriIZ3Tk0UhvTJ4hf+XbS9XPfIBY6Cqcc3Pcx4PR4ivqGlSPXO4AAh+F2t5Cmm5/S1
	ELqzvS5nMoB1sueh6J75O9+Skajqki0fZrM/QWKbxJpTCG5l0fovY5xsBME9cCPSZqwZPGENi7f
	76cq63bmp7aDMuHC6Tv2Lx6+8u4IGRHJq+/J6vtYcbV0A1jhxBKTKPep0Fyfm8Ssmj0i/wtLrMn
	3LgaKqHuMNNXeEmiTH6R2eMgA47vur3HJFXjbCvysQO9yyWpZFcw43yj7PcQZMx9bEEHQkjQuz+
	hMh3JKDJYRvgbbgAIX/jGNcnKb8cpFXIgvyZezA7r/7GqKedjgMzaIFuLP56O+MTT9fx2KCU3LK
	Fg2jrsZm8LRPTkhhUrAgICm2OVy9sLAcPxzWHssLPx0P9pd5nEIpyqBDja7nxJfUH9/3tgN1xIu
	su1eQfms0j3fOKwUcrQcOCUrDE+bQ+ztMqvDtbJkQCcZHkl3jf1dDcsTm0HNkL/YoiAZyxc+LuT
	LdmoUGz83YeDVrGda5OAI/eGKcRUlxA66tZBJPhfwCkFhGJ44vC/3KTO75QpPTBwb8z/lJP7Hz0
	uoBiuS31kIsw6vxuLJM34/C9sK4Uvd/dBSps=
X-Received: by 2002:a05:6122:1d4c:b0:5f0:3a4c:dc1a with SMTP id 71dfb90a1353d-5f053323fc1mr1877677e0c.17.1796873341122;
        Wed, 09 Dec 2026 19:29:01 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053047748sm1525933e0c.9.2026.12.09.19.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:29:00 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>,
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][PATCH 3/4] Updates for new layer format
Date: Wed,  9 Dec 2026 22:28:39 -0500
Message-ID: <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796870940.git.scott.murray@konsulko.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 03:29:11 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5724
Content-Type: text/plain; charset="utf-8"

Changes:
- layer.conf files updated to new format.
- The nagging for setting DISTRO_FEATURES has been migrated over to
  recommending configuration fragments that set the distro features
  using the new LAYER_FRAGMENT_RECOMMENDS_ANY mechanism, and the
  affected layers' documentation has been updated to indicate how
  the fragments can be configured, or alternatively the warning
  silenced.
- As part of the above, the "integrity" distro feature has been
  dropped, as it was only being used in one place versus several for
  the "ima" feature, and "ima" actually makes more sense for the one
  use in the linux-yocto bbappend.
- A configuration fragment has been added to meta-integrity for
  adding "modsign" to DISTRO_FEATURES, but the fragment is not being
  recommended by default to keep to previous behavior.
- meta-integrity bbclasses reworked to replace its INTEGRITY_BASE
  variable with LAYERDIR_meta-integrity.
- Top-level README.md moved to meta-security, as the content in it
  makes more sense there.  A new minimal README.md along the lines
  of meta-openembedded's has been added at the top-level.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 README.md                                     |  99 +---------------
 kas/kas-security-base.yml                     |   3 +-
 meta-hardening/conf/layer.conf                |  18 +--
 meta-hardening/conf/layervars.conf            |   3 +
 meta-integrity/README.md                      |  54 ++++-----
 meta-integrity/classes/ima-evm-rootfs.bbclass |   2 +-
 meta-integrity/classes/kernel-modsign.bbclass |   2 +-
 .../classes/sanity-meta-integrity.bbclass     |  10 --
 meta-integrity/conf/fragments/ima.conf        |   6 +
 meta-integrity/conf/fragments/modsign.conf    |   6 +
 meta-integrity/conf/layer.conf                |  40 ++-----
 meta-integrity/conf/layervars.conf            |   3 +
 meta-integrity/lib/oeqa/runtime/cases/ima.py  |   2 +-
 .../linux/linux-yocto%.bbappend               |   2 +-
 meta-parsec/conf/layer.conf                   |  19 +---
 meta-parsec/conf/layervars.conf               |   3 +
 meta-security/README.md                       | 106 ++++++++++++++++++
 .../classes/sanity-meta-security.bbclass      |  10 --
 meta-security/conf/fragments/security.conf    |   6 +
 meta-security/conf/layer.conf                 |  32 ++----
 meta-security/conf/layervars.conf             |   3 +
 .../packagegroup-core-security.bbappend       |   0
 .../sssd/files/drop_ntpdate_chk.patch         |   0
 .../sssd/files/fix-ldblibdir.patch            |   0
 .../recipes-security/sssd/files/fix_gid.patch |   0
 .../sssd/files/musl_fixup.patch               |   0
 .../recipes-security/sssd/files/no_gen.patch  |   0
 .../recipes-security/sssd/files/sssd.conf     |   0
 .../recipes-security/sssd/sssd_2.13.2.bb      |   0
 .../packagegroup-core-security.bbappend       |   0
 .../checksecurity/checksecurity_2.0.16.bb     |   0
 ...k-setuid-use-more-portable-find-args.patch |   0
 .../bastille/bastille_3.2.1.bb                |   0
 .../recipes-security/bastille/files/API.pm    |   0
 .../bastille/files/AccountPermission.pm       |   0
 .../bastille/files/FileContent.pm             |   0
 .../bastille/files/HPSpecific.pm              |   0
 .../bastille/files/Miscellaneous.pm           |   0
 .../bastille/files/ServiceAdmin.pm            |   0
 .../files/accept_os_flag_in_backend.patch     |   0
 .../bastille/files/allow_os_with_assess.patch |   0
 .../bastille/files/call_output_config.patch   |   0
 .../recipes-security/bastille/files/config    |   0
 .../bastille/files/do_not_apply_config.patch  |   0
 .../bastille/files/edit_usage_message.patch   |   0
 .../bastille/files/find_existing_config.patch |   0
 .../files/fix_missing_use_directives.patch    |   0
 .../files/fix_number_of_modules.patch         |   0
 .../bastille/files/fix_version_parse.patch    |   0
 .../files/fixed_defined_warnings.patch        |   0
 .../files/organize_distro_discovery.patch     |   0
 ...emove_questions_text_file_references.patch |   0
 .../bastille/files/set_required_questions.py  |   0
 .../bastille/files/simplify_B_place.patch     |   0
 .../files/upgrade_options_processing.patch    |   0
 .../nikto/files/location.patch                |   0
 .../recipes-security/nikto/nikto_2.1.6.bb     |   0
 .../packagegroup-core-security.bbappend       |   0
 .../python/python3-flask-script_2.0.6.bb      |   0
 .../python/python3-json2html_1.3.0.bb         |   0
 ...yncore-support-optional-for-Python-3.patch |   0
 .../python/python3-pyinotify_0.9.6.bb         |   0
 .../python/python3-segno_1.5.2.bb             |   0
 .../python/python3-xmldiff_2.7.0.bb           |   0
 .../python/python3-yamlpath_3.8.2.bb          |   0
 ...ao.unittest.TestRunner-for-ptest-out.patch |   0
 .../recipes-security/fail2ban/files/initd     |   0
 .../recipes-security/fail2ban/files/run-ptest |   0
 .../fail2ban/python3-fail2ban_git.bb          |   0
 .../mfa/python3-privacyidea_3.9.1.bb          |   0
 .../python/python3-oauth2client_4.1.3.bb      |   0
 meta-tpm/README.md                            |  34 ++++--
 meta-tpm/classes/sanity-meta-tpm.bbclass      |  12 --
 meta-tpm/conf/fragments/tpm.conf              |   6 +
 meta-tpm/conf/fragments/tpm2.conf             |   6 +
 meta-tpm/conf/layer.conf                      |  31 ++---
 meta-tpm/conf/layervars.conf                  |   3 +
 77 files changed, 247 insertions(+), 274 deletions(-)
 create mode 100644 meta-hardening/conf/layervars.conf
 delete mode 100644 meta-integrity/classes/sanity-meta-integrity.bbclass
 create mode 100644 meta-integrity/conf/fragments/ima.conf
 create mode 100644 meta-integrity/conf/fragments/modsign.conf
 create mode 100644 meta-integrity/conf/layervars.conf
 create mode 100644 meta-parsec/conf/layervars.conf
 create mode 100644 meta-security/README.md
 delete mode 100644 meta-security/classes/sanity-meta-security.bbclass
 create mode 100644 meta-security/conf/fragments/security.conf
 create mode 100644 meta-security/conf/layervars.conf
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/drop_ntpdate_chk.patch (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/fix-ldblibdir.patch (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/fix_gid.patch (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/musl_fixup.patch (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/no_gen.patch (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/sssd.conf (100%)
 rename meta-security/{dynamic-layers/networking-layer => dynamic-recipes/meta-oe-networking}/recipes-security/sssd/sssd_2.13.2.bb (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-scanners/checksecurity/checksecurity_2.0.16.bb (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/bastille_3.2.1.bb (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/API.pm (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/AccountPermission.pm (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/FileContent.pm (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/HPSpecific.pm (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/Miscellaneous.pm (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/ServiceAdmin.pm (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/accept_os_flag_in_backend.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/allow_os_with_assess.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/call_output_config.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/config (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/do_not_apply_config.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/edit_usage_message.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/find_existing_config.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_missing_use_directives.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_number_of_modules.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_version_parse.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fixed_defined_warnings.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/organize_distro_discovery.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/remove_questions_text_file_references.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/set_required_questions.py (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/simplify_B_place.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/upgrade_options_processing.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/nikto/files/location.patch (100%)
 rename meta-security/{dynamic-layers/meta-perl => dynamic-recipes/meta-oe-perl}/recipes-security/nikto/nikto_2.1.6.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-flask-script_2.0.6.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-json2html_1.3.0.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-pyinotify_0.9.6.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-segno_1.5.2.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-xmldiff_2.7.0.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-yamlpath_3.8.2.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/initd (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/run-ptest (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/python3-fail2ban_git.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-security/mfa/python3-privacyidea_3.9.1.bb (100%)
 rename meta-security/{dynamic-layers/meta-python => dynamic-recipes/meta-oe-python}/recipes-security/python/python3-oauth2client_4.1.3.bb (100%)
 delete mode 100644 meta-tpm/classes/sanity-meta-tpm.bbclass
 create mode 100644 meta-tpm/conf/fragments/tpm.conf
 create mode 100644 meta-tpm/conf/fragments/tpm2.conf
 create mode 100644 meta-tpm/conf/layervars.conf

diff --git a/README.md b/README.md
index 3a916ba..47dc75f 100644
--- a/README.md
+++ b/README.md
@@ -1,99 +1,10 @@
-Master-next: [pipeline status](https://gitlab.com/ygreky/meta-security/-/pipelines)
-Master: [pipeline status](https://gitlab.com/ygreky/meta-security/-/pipelines)
-
-Meta-security
-=============
-
-The bbappend files for some recipes (e.g. linux-yocto) in this layer need
-to have 'security' in DISTRO_FEATURES to have effect.
-To enable them, add in configuration file the following line.
-
-  DISTRO_FEATURES:append = " security"
-
-If meta-security is included, but security  is not enabled as a
-distro feature a warning is printed at parse time:
-
-    You have included the meta-security layer, but
-    'security' has not been enabled in your DISTRO_FEATURES. Some bbappend files
-    and preferred version setting may not take effect.
-
-If you know what you are doing, this warning can be disabled by setting the following
-variable in your configuration:
-
-  SKIP_META_SECURITY_SANITY_CHECK = 1
-
-This layer provides security tools, hardening tools for Linux kernels
-and libraries for implementing security mechanisms.
-
-Dependencies
-============
-
-This layer depends on:
-
-  URI: https://git.openembedded.org/openembedded-core
-  branch: [same one as checked out for this layer]
-
-  URI: https://git.openembedded.org/meta-openembedded
-  branch: [same one as checked out for this layer]
-
-Adding the security layer to your build
-========================================
-
-In order to use this layer, you need to make the build system aware of
-it.
-
-Assuming the security layer exists at the top-level of your
-yocto build tree, you can add it to the build system by adding the
-location of the security layer to bblayers.conf, along with any
-other layers needed. e.g.:
-
-  BBLAYERS ?= " \
-    /path/to/oe-core/meta \
-    /path/to/meta-openembedded/meta-oe \
-    /path/to/layer/meta-security/meta-security"
-
-Optional Dynamic layer dependancy
-======================================
-
-  URI: https://git.openembedded.org/meta-openembedded/meta-oe
-
-  URI: https://git.openembedded.org/meta-openembedded/meta-perl
-
-  URI: https://git.openembedded.org/meta-openembedded/meta-python
-
-  BBLAYERS += "/path/to/layer/meta-openembedded/meta-oe"
-  BBLAYERS += "/path/to/layer/meta-openembedded/meta-perl"
-  BBLAYERS += "/path/to/layer/meta-openembedded/meta-python"
-
-This will activate the dynamic-layer mechanism.
-
-
-
-Maintenance
-======================================
-
-Send pull requests, patches, comments or questions to yocto-patches@lists.yoctoproject.org  
-
-When sending single patches, please using something like:
-'git send-email -1 --to yocto-patches@lists.yoctoproject.org --subject-prefix=meta-security][PATCH'
-
-These values can be set as defaults for this repository:
-
-$ git config sendemail.to yocto-patches@lists.yoctoproject.org
-$ git config format.subjectPrefix meta-security][PATCH
-
-Now you can just do 'git send-email origin/master' to send all local patches.
-
-For pull requests, please use create-pull-request and send-pull-request. 
+Collection of security tool layers for OpenEmbedded/Yocto Project
 
 Maintainers:
 Scott Murray <scott.murray@konsulko.com>
 Marta Rybczynska <rybczynska@gmail.com>
 
-
-License
-=======
-
-All metadata is MIT licensed unless otherwise stated. Source code included
-in tree for individual recipes is under the LICENSE stated in each recipe
-(.bb file) unless otherwise stated.
+This repository is a collection of layers to supplement OE-Core
+with additional packages or functionality.
+Please see the respective READMEs in the layer subdirectories
+for more information.
diff --git a/kas/kas-security-base.yml b/kas/kas-security-base.yml
index 064f3a8..ab5c3f9 100644
--- a/kas/kas-security-base.yml
+++ b/kas/kas-security-base.yml
@@ -56,7 +56,8 @@ local_conf_header:
     TEST_QEMUBOOT_TIMEOUT = "1500"
     PACKAGE_CLASSES = "package_ipk"
 
-    DISTRO_FEATURES:append = " security pam apparmor smack ima tpm tpm2"
+    DISTRO_FEATURES:append = " pam apparmor smack"
+    OE_FRAGMENTS += "meta-security/security meta-integrity/ima meta-tpm/tpm meta-tpm/tpm2"
     DISTRO_FEATURES:remove = "ptest"
     MACHINE_FEATURES:append = " tpm tpm2"
 
diff --git a/meta-hardening/conf/layer.conf b/meta-hardening/conf/layer.conf
index ef61466..fd4038b 100644
--- a/meta-hardening/conf/layer.conf
+++ b/meta-hardening/conf/layer.conf
@@ -1,15 +1,9 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-hardening"
 
-# We have a recipes directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes*/*/*.bb ${LAYERDIR}/recipes*/*/*.bbappend"
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "1"
 
-BBFILE_COLLECTIONS += "harden-layer"
-BBFILE_PATTERN_harden-layer = "^${LAYERDIR}/"
-BBFILE_PRIORITY_harden-layer = "6"
+LAYERSERIES_COMPAT = "garburn"
 
-LAYERSERIES_COMPAT_harden-layer = "blacksail"
-
-LAYERDEPENDS_harden-layer = "core openembedded-layer"
-
-WARN_QA:append:harden-layer = " patch-status missing-metadata"
+LAYERDEPENDS = "oe-core meta-oe"
diff --git a/meta-hardening/conf/layervars.conf b/meta-hardening/conf/layervars.conf
new file mode 100644
index 0000000..8b570fa
--- /dev/null
+++ b/meta-hardening/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+WARN_QA:append = " missing-metadata"
diff --git a/meta-integrity/README.md b/meta-integrity/README.md
index 9dcd518..52d9348 100644
--- a/meta-integrity/README.md
+++ b/meta-integrity/README.md
@@ -3,22 +3,30 @@ integrity layer.
 
 
 The bbappend files for some recipes (e.g. linux-yocto) in this layer need
-to have 'integrity' in DISTRO_FEATURES to have effect.
-To enable them, add in configuration file the following line.
+to have 'ima' in DISTRO_FEATURES to have effect.
+To enable them, you can select the 'meta-integrity/ima' configuration
+fragment with 'bitbake-config-build enable-fragment' if using
+bitbake-setup.  Otherwise, you can add the fragment to your local
+configuration with the line:
 
-  DISTRO_FEATURES:append = " integrity"
+  OE_FRAGMENTS += "meta-integrity/ima"
 
-If meta-integrity is included, but integrity is not enabled as a
-distro feature a warning is printed at parse time:
+If for some reason you cannot use the configuration fragment, you can fall
+back to adding the distro feature directly in your local configuration:
 
-    You have included the meta-integritry layer, but
-    'integrity' has not been enabled in your DISTRO_FEATURES. Some bbappend files
-    and preferred version setting may not take effect.
+  DISTRO_FEATURES:append = " ima"
 
-If you know what you are doing, this warning can be disabled by setting the following
-variable in your configuration:
+If meta-integrity is included, but the 'ima' fragment is not enabled, a
+warning is printed at parse time:
+
+  WARNING: Layer meta-integrity recommends one of the fragments
+    {'meta-integrity/ima'} to be enabled but none are
+
+If you know what you are doing, this warning can be disabled by setting the
+following variable in your configuration:
+
+  LAYER_FRAGMENTS_OPTED_OUT = "meta-integrity/ima"
 
-  SKIP_META_INTEGRITY_SANITY_CHECK = 1
 
 Dependencies
 ============
@@ -32,10 +40,6 @@ This layer depends on:
     layers: meta
     branch: master
 
-    URI: git://github.com/01org/meta-security/meta-integrate
-    layers: security-framework
-    branch: master
-
 
 Patches
 =======
@@ -91,11 +95,11 @@ Adding the layer only enables IMA (see below regarding EVM) during
 compilation of the Linux kernel. To also activate it when building
 the image, enable image signing in the local.conf like this:
 
-    DISTRO_FEATURES:append = " integrity ima"
+    OE_FRAGMENTS += "meta-integrity/ima"
 
     IMAGE_CLASSES += "ima-evm-rootfs"
 
-    IMA_EVM_KEY_DIR = "${INTEGRITY_BASE}/data/debug-keys"
+    IMA_EVM_KEY_DIR = "${LAYERDIR_meta-integrity}/data/debug-keys"
     IMA_EVM_PRIVKEY = "${IMA_EVM_KEY_DIR}/privkey_ima.pem"
     IMA_EVM_EVMCTL_KEY_PASSWORD = "<optional private key password>"
     IMA_EVM_PRIVKEY_KEYID_OPT = "<options to use while signing>"
@@ -104,7 +108,7 @@ the image, enable image signing in the local.conf like this:
     IMA_EVM_ROOT_CA = "${IMA_EVM_KEY_DIR}/ima-local-ca.pem"
 
     # The following policy enforces IMA & EVM signatures
-    IMA_EVM_POLICY = "${INTEGRITY_BASE}/recipes-security/ima_policy_appraise_all/files/ima_policy_appraise_all"
+    IMA_EVM_POLICY = "${LAYERDIR_meta-integrity}/recipes-security/ima_policy_appraise_all/files/ima_policy_appraise_all"
 
 This uses the default keys provided in the "data" directory of the layer.
 Because everyone has access to these private keys, such an image
@@ -131,11 +135,11 @@ for that are included in the layer. This is also how the
     # only creating new certificates does. Most likely the default
     # attributes for these certificates need to be adapted; modify
     # the scripts as needed.
-    # $INTEGRITY_BASE/scripts/ima-gen-local-ca.sh
-    # $INTEGRITY_BASE/scripts/ima-gen-CA-signed.sh
+    # meta-integrity/scripts/ima-gen-local-ca.sh
+    # meta-integrity/scripts/ima-gen-CA-signed.sh
 
     # 2. Keys signed by an existing CA.
-    # $INTEGRITY_BASE/scripts/ima-gen-CA-signed.sh <CA.pem> <CA.priv>
+    # meta-integrity/scripts/ima-gen-CA-signed.sh <CA.pem> <CA.priv>
     exit
 
 The ``ima-gen-local-ca.sh`` and ``ima-gen.sh`` scripts create a root CA
@@ -148,9 +152,6 @@ into the kernel explicitly in a local.conf with:
 
     IMA_EVM_ROOT_CA = "<path to .x509 file, for example the ima-local-ca.x509 created by ima-gen-local-ca.sh>"
 
-
-
-
 To use the personal keys, override the default IMA_EVM_KEY_DIR in your
 local.conf and/or override the individual variables from
 ima-evm-rootfs.bbclass:
@@ -160,6 +161,7 @@ ima-evm-rootfs.bbclass:
 
 By default, the entire file system gets signed.
 
+
 2. Usage
 ========
 
@@ -189,7 +191,7 @@ IMA policy loading became broken in systemd 2.18. The modified systemd
 changes. To activate policy loading via systemd, place a policy file
 in `/etc/ima/ima-policy`, for example with:
 
-    IMA_EVM_POLICY = "${INTEGRITY_BASE}/data/ima_policy_simple"
+    IMA_EVM_POLICY = "${LAYERDIR_meta-integrity}/data/ima_policy_simple"
 
 To check that measuring works, look at `/sys/kernel/security/ima/ascii_runtime_measurements`
 
@@ -221,12 +223,14 @@ executing the file is no longer allowed:
 Enabling the audit kernel subsystem may help to debug appraisal
 issues. Enable it by adding a kernel configuration fragment and
 changing your local.conf:
+
     SRC_URI:append:pn-linux-yocto = " file://audit.cfg"
     CORE_IMAGE_EXTRA_INSTALL += "auditd"
 
 Then boot with "ima_appraise=log ima_appraise_tcb integrity_audit=1".
 For example, for QEMU by changing variable QB_KERNEL_CMDLINE_APPEND
 in your local.conf:
+
     QB_KERNEL_CMDLINE_APPEND:remove:pn-integrity-image-minimal = "ima_policy=tcb ima_appraise=fix"
     QB_KERNEL_CMDLINE_APPEND:append:pn-integrity-image-minimal = " ima_appraise=log ima_appraise_tcb integrity_audit=1"
 
diff --git a/meta-integrity/classes/ima-evm-rootfs.bbclass b/meta-integrity/classes/ima-evm-rootfs.bbclass
index 14639cf..df15351 100644
--- a/meta-integrity/classes/ima-evm-rootfs.bbclass
+++ b/meta-integrity/classes/ima-evm-rootfs.bbclass
@@ -1,7 +1,7 @@
 # No default! Either this or IMA_EVM_PRIVKEY/IMA_EVM_X509 have to be
 # set explicitly in a local.conf before activating ima-evm-rootfs.
 # To use the insecure (because public) example keys, use
-# IMA_EVM_KEY_DIR = "${INTEGRITY_BASE}/data/debug-keys"
+# IMA_EVM_KEY_DIR = "${LAYERDIR_meta-integrity}/data/debug-keys"
 IMA_EVM_KEY_DIR ?= "IMA_EVM_KEY_DIR_NOT_SET"
 
 # Private key for IMA signing. The default is okay when
diff --git a/meta-integrity/classes/kernel-modsign.bbclass b/meta-integrity/classes/kernel-modsign.bbclass
index d3aa7fb..f542ec1 100644
--- a/meta-integrity/classes/kernel-modsign.bbclass
+++ b/meta-integrity/classes/kernel-modsign.bbclass
@@ -1,7 +1,7 @@
 # No default! Either this or MODSIGN_PRIVKEY/MODSIGN_X509 have to be
 # set explicitly in a local.conf before activating kernel-modsign.
 # To use the insecure (because public) example keys, use
-# MODSIGN_KEY_DIR = "${INTEGRITY_BASE}/data/debug-keys"
+# MODSIGN_KEY_DIR = "${LAYERDIR_meta-integrity}/data/debug-keys"
 MODSIGN_KEY_DIR ??= "MODSIGN_KEY_DIR_NOT_SET"
 
 # Private key for modules signing. The default is okay when
diff --git a/meta-integrity/classes/sanity-meta-integrity.bbclass b/meta-integrity/classes/sanity-meta-integrity.bbclass
deleted file mode 100644
index 6ba7e3f..0000000
--- a/meta-integrity/classes/sanity-meta-integrity.bbclass
+++ /dev/null
@@ -1,10 +0,0 @@
-addhandler integrity_bbappend_distrocheck
-integrity_bbappend_distrocheck[eventmask] = "bb.event.SanityCheck"
-python integrity_bbappend_distrocheck() {
-    skip_check = e.data.getVar('SKIP_META_INTEGRITY_SANITY_CHECK') == "1"
-    if 'integrity' not in e.data.getVar('DISTRO_FEATURES').split() and not skip_check:
-        bb.warn("You have included the meta-integrity layer, but \
-'integrity' has not been enabled in your DISTRO_FEATURES. Some bbappend files \
-and preferred version setting may not take effect. See the meta-integrity README \
-for details on enabling integrity support.")
-}
diff --git a/meta-integrity/conf/fragments/ima.conf b/meta-integrity/conf/fragments/ima.conf
new file mode 100644
index 0000000..4655795
--- /dev/null
+++ b/meta-integrity/conf/fragments/ima.conf
@@ -0,0 +1,6 @@
+BB_CONF_FRAGMENT_SUMMARY = "IMA support"
+BB_CONF_FRAGMENT_DESCRIPTION = "Adds the ima DISTRO_FEATURE."
+
+# Enable with OE_FRAGMENTS += "meta-integrity/ima".
+
+DISTRO_FEATURES:append = " ima"
diff --git a/meta-integrity/conf/fragments/modsign.conf b/meta-integrity/conf/fragments/modsign.conf
new file mode 100644
index 0000000..de9cef6
--- /dev/null
+++ b/meta-integrity/conf/fragments/modsign.conf
@@ -0,0 +1,6 @@
+BB_CONF_FRAGMENT_SUMMARY = "Kernel module signing support"
+BB_CONF_FRAGMENT_DESCRIPTION = "Adds the modsign DISTRO_FEATURE."
+
+# Enable with OE_FRAGMENTS += "meta-integrity/modsign".
+
+DISTRO_FEATURES:append = " modsign"
diff --git a/meta-integrity/conf/layer.conf b/meta-integrity/conf/layer.conf
index e5bdc89..1412608 100644
--- a/meta-integrity/conf/layer.conf
+++ b/meta-integrity/conf/layer.conf
@@ -1,39 +1,13 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH =. "${LAYERDIR}:"
+LAYERNAME = "meta-integrity"
 
-# We have a packages directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "1"
 
-BBFILE_COLLECTIONS += "integrity"
-BBFILE_PATTERN_integrity := "^${LAYERDIR}/"
-BBFILE_PRIORITY_integrity = "6"
+LAYERSERIES_COMPAT = "garburn"
 
-# Set a variable to get to the top of the metadata location. Needed
-# for finding scripts (when following the README.md instructions) and
-# default debug keys (in ima-evm-rootfs.bbclass).
-INTEGRITY_BASE := '${LAYERDIR}'
+LAYERDEPENDS = "oe-core meta-oe"
 
-# We must not export this path to all shell scripts (as in "export
-# INTEGRITY_BASE"), because that causes problems with sstate (becames
-# dependent on location of the layer). Exporting it to just the
-# interactive shell is enough.
-OE_TERMINAL_EXPORTS += "INTEGRITY_BASE"
-
-LAYERSERIES_COMPAT_integrity = "blacksail"
-# ima-evm-utils depends on keyutils from meta-oe
-LAYERDEPENDS_integrity = "core openembedded-layer"
-
-BBLAYERS_LAYERINDEX_NAME_integrity = "meta-integrity"
-
-# Sanity check for meta-integrity layer.
-# Setting SKIP_META_INTEGRITY_SANITY_CHECK to "1" would skip the bbappend files check.
-INHERIT += "sanity-meta-integrity"
-
-BBFILES_DYNAMIC += " \
-networking-layer:${LAYERDIR}/dynamic-layers/meta-networking/recipes-*/*/*.bbappend \
-"
+LAYER_FRAGMENT_RECOMMENDS_ANY = "meta-integrity/ima"
 
 addpylib ${LAYERDIR}/lib oeqa
-
-WARN_QA:append:integrity = " patch-status missing-metadata"
diff --git a/meta-integrity/conf/layervars.conf b/meta-integrity/conf/layervars.conf
new file mode 100644
index 0000000..8b570fa
--- /dev/null
+++ b/meta-integrity/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+WARN_QA:append = " missing-metadata"
diff --git a/meta-integrity/lib/oeqa/runtime/cases/ima.py b/meta-integrity/lib/oeqa/runtime/cases/ima.py
index 23d9b6a..3660b74 100644
--- a/meta-integrity/lib/oeqa/runtime/cases/ima.py
+++ b/meta-integrity/lib/oeqa/runtime/cases/ima.py
@@ -27,7 +27,7 @@ class IMACheck(OERuntimeTestCase):
 
 
     @OETestDepends(['ssh.SSHTest.test_ssh'])
-    @skipIfNotFeature('integrity','Test requires "integrity" in DISTRO_FEATURES')
+    @skipIfNotFeature('ima','Test requires "ima" in DISTRO_FEATURES')
     def test_ima_enabled(self):
         ''' Test if IMA policy is loaded before systemd starts'''
 
diff --git a/meta-integrity/recipes-kernel/linux/linux-yocto%.bbappend b/meta-integrity/recipes-kernel/linux/linux-yocto%.bbappend
index 9c599aa..b566301 100644
--- a/meta-integrity/recipes-kernel/linux/linux-yocto%.bbappend
+++ b/meta-integrity/recipes-kernel/linux/linux-yocto%.bbappend
@@ -1,3 +1,3 @@
 FILESEXTRAPATHS:prepend := "${THISDIR}/linux:"
 
-require ${@bb.utils.contains_any('DISTRO_FEATURES', 'integrity ', 'linux_ima.inc', '', d)}
+require ${@bb.utils.contains_any('DISTRO_FEATURES', 'ima', 'linux_ima.inc', '', d)}
diff --git a/meta-parsec/conf/layer.conf b/meta-parsec/conf/layer.conf
index 994cae4..95ff191 100644
--- a/meta-parsec/conf/layer.conf
+++ b/meta-parsec/conf/layer.conf
@@ -1,18 +1,11 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-parsec"
 
-# We have a recipes directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes*/*/*.bb ${LAYERDIR}/recipes*/*/*.bbappend"
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "1"
 
-BBFILE_COLLECTIONS += "parsec-layer"
-BBFILE_PATTERN_parsec-layer = "^${LAYERDIR}/"
-BBFILE_PRIORITY_parsec-layer = "5"
+LAYERSERIES_COMPAT = "garburn"
 
-LAYERSERIES_COMPAT_parsec-layer = "blacksail"
-
-LAYERDEPENDS_parsec-layer = "core"
-BBLAYERS_LAYERINDEX_NAME_parsec-layer = "meta-parsec"
+LAYERDEPENDS = "oe-core"
 
 addpylib ${LAYERDIR}/lib oeqa
-
-WARN_QA:append:parsec-layer = " patch-status missing-metadata"
diff --git a/meta-parsec/conf/layervars.conf b/meta-parsec/conf/layervars.conf
new file mode 100644
index 0000000..8b570fa
--- /dev/null
+++ b/meta-parsec/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+WARN_QA:append = " missing-metadata"
diff --git a/meta-security/README.md b/meta-security/README.md
new file mode 100644
index 0000000..26c9f5f
--- /dev/null
+++ b/meta-security/README.md
@@ -0,0 +1,106 @@
+Master-next: [pipeline status](https://gitlab.com/ygreky/meta-security/-/pipelines)
+Master: [pipeline status](https://gitlab.com/ygreky/meta-security/-/pipelines)
+
+Meta-security
+=============
+
+The bbappend files for some recipes (e.g. linux-yocto) in this layer need
+to have 'security' in DISTRO_FEATURES to have effect.
+To enable them, you can select the 'meta-security/security' configuration
+fragment with 'bitbake-config-build enable-fragment' if using
+bitbake-setup.  Otherwise, you can add the fragment to your local
+configuration with the line:
+
+  OE_FRAGMENTS += "meta-security/security"
+
+If for some reason you cannot use the configuration fragment, you can fall
+back to adding the distro feature directly in your local configuration:
+
+  DISTRO_FEATURES:append = " security"
+
+If meta-security is included, but the 'security' fragment is not enabled,
+a warning is printed at parse time:
+
+  WARNING: Layer meta-security recommends one of the fragments
+    {'meta-security/security'} to be enabled but none are
+
+If you know what you are doing, this warning can be disabled by setting the
+following variable in your configuration:
+
+  LAYER_FRAGMENTS_OPTED_OUT = "meta-security/security"
+
+This layer provides security tools, hardening tools for Linux kernels
+and libraries for implementing security mechanisms.
+
+Dependencies
+============
+
+This layer depends on:
+
+  URI: https://git.openembedded.org/openembedded-core
+  branch: [same one as checked out for this layer]
+
+  URI: https://git.openembedded.org/meta-openembedded
+  branch: [same one as checked out for this layer]
+
+Adding the security layer to your build
+========================================
+
+In order to use this layer, you need to make the build system aware of
+it.
+
+Assuming the security layer exists at the top-level of your
+yocto build tree, you can add it to the build system by adding the
+location of the security layer to bblayers.conf, along with any
+other layers needed. e.g.:
+
+  BBLAYERS ?= " \
+    /path/to/oe-core/meta \
+    /path/to/meta-openembedded/meta-oe \
+    /path/to/layer/meta-security/meta-security"
+
+Optional Dynamic layer dependancy
+======================================
+
+  URI: https://git.openembedded.org/meta-openembedded/meta-oe
+
+  URI: https://git.openembedded.org/meta-openembedded/meta-perl
+
+  URI: https://git.openembedded.org/meta-openembedded/meta-python
+
+  BBLAYERS += "/path/to/layer/meta-openembedded/meta-oe"
+  BBLAYERS += "/path/to/layer/meta-openembedded/meta-perl"
+  BBLAYERS += "/path/to/layer/meta-openembedded/meta-python"
+
+This will activate the dynamic-layer mechanism.
+
+
+
+Maintenance
+======================================
+
+Send pull requests, patches, comments or questions to yocto-patches@lists.yoctoproject.org  
+
+When sending single patches, please using something like:
+'git send-email -1 --to yocto-patches@lists.yoctoproject.org --subject-prefix=meta-security][PATCH'
+
+These values can be set as defaults for this repository:
+
+$ git config sendemail.to yocto-patches@lists.yoctoproject.org
+$ git config format.subjectPrefix meta-security][PATCH
+
+Now you can just do 'git send-email origin/master' to send all local patches.
+
+For pull requests, please use create-pull-request and send-pull-request. 
+
+Maintainers:
+Scott Murray <scott.murray@konsulko.com>
+Marta Rybczynska <rybczynska@gmail.com>
+
+
+License
+=======
+
+All metadata is MIT licensed unless otherwise stated. Source code included
+in tree for individual recipes is under the LICENSE stated in each recipe
+(.bb file) unless otherwise stated.
diff --git a/meta-security/classes/sanity-meta-security.bbclass b/meta-security/classes/sanity-meta-security.bbclass
deleted file mode 100644
index f9e2698..0000000
--- a/meta-security/classes/sanity-meta-security.bbclass
+++ /dev/null
@@ -1,10 +0,0 @@
-addhandler security_bbappend_distrocheck
-security_bbappend_distrocheck[eventmask] = "bb.event.SanityCheck"
-python security_bbappend_distrocheck() {
-    skip_check = e.data.getVar('SKIP_META_SECURITY_SANITY_CHECK') == "1"
-    if 'security' not in e.data.getVar('DISTRO_FEATURES').split() and not skip_check:
-        bb.warn("You have included the meta-security layer, but \
-'security' has not been enabled in your DISTRO_FEATURES. Some bbappend files \
-and preferred version setting may not take effect. See the meta-security README \
-for details on enabling security support.")
-}
diff --git a/meta-security/conf/fragments/security.conf b/meta-security/conf/fragments/security.conf
new file mode 100644
index 0000000..4afc1f1
--- /dev/null
+++ b/meta-security/conf/fragments/security.conf
@@ -0,0 +1,6 @@
+BB_CONF_FRAGMENT_SUMMARY = "Security support"
+BB_CONF_FRAGMENT_DESCRIPTION = "Adds the security DISTRO_FEATURE."
+
+# Enable with OE_FRAGMENTS += "meta-security/meta-security".
+
+DISTRO_FEATURES:append = " security"
diff --git a/meta-security/conf/layer.conf b/meta-security/conf/layer.conf
index af9b105..b4ad19a 100644
--- a/meta-security/conf/layer.conf
+++ b/meta-security/conf/layer.conf
@@ -1,31 +1,13 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-security"
 
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-	${LAYERDIR}/recipes-*/*/*.bbappend"
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "1"
 
-BBFILE_COLLECTIONS += "security"
-BBFILE_PATTERN_security = "^${LAYERDIR}/"
-BBFILE_PRIORITY_security = "8"
+LAYERSERIES_COMPAT = "garburn"
 
-LAYERSERIES_COMPAT_security = "blacksail"
+LAYERDEPENDS = "oe-core meta-oe"
 
-LAYERDEPENDS_security = "core openembedded-layer"
-
-BBFILES_DYNAMIC += " \
-  perl-layer:${LAYERDIR}/dynamic-layers/meta-perl/recipes-*/*/*.bb \
-  perl-layer:${LAYERDIR}/dynamic-layers/meta-perl/recipes-*/*/*.bbappend \
-  meta-python:${LAYERDIR}/dynamic-layers/meta-python/recipes-*/*/*.bb \
-  meta-python:${LAYERDIR}/dynamic-layers/meta-python/recipes-*/*/*.bbappend \
-  networking-layer:${LAYERDIR}/dynamic-layers/networking-layer/recipes-*/*/*.bb \
-  networking-layer:${LAYERDIR}/dynamic-layers/networking-layer/recipes-*/*/*.bbappend \
-"
-
-# Sanity check for meta-security layer.
-# Setting SKIP_META_SECURITY_SANITY_CHECK to "1" would skip the bbappend files check.
-INHERIT += "sanity-meta-security"
+LAYER_FRAGMENT_RECOMMENDS_ANY = "meta-security/security"
 
 addpylib ${LAYERDIR}/lib oeqa
-
-WARN_QA:append:security = " patch-status missing-metadata"
diff --git a/meta-security/conf/layervars.conf b/meta-security/conf/layervars.conf
new file mode 100644
index 0000000..8b570fa
--- /dev/null
+++ b/meta-security/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+WARN_QA:append = " missing-metadata"
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-core/packagegroup/packagegroup-core-security.bbappend b/meta-security/dynamic-recipes/meta-oe-networking/recipes-core/packagegroup/packagegroup-core-security.bbappend
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-core/packagegroup/packagegroup-core-security.bbappend
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-core/packagegroup/packagegroup-core-security.bbappend
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/drop_ntpdate_chk.patch b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/drop_ntpdate_chk.patch
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/drop_ntpdate_chk.patch
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/drop_ntpdate_chk.patch
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/fix-ldblibdir.patch b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/fix-ldblibdir.patch
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/fix-ldblibdir.patch
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/fix-ldblibdir.patch
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/fix_gid.patch b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/fix_gid.patch
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/fix_gid.patch
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/fix_gid.patch
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/musl_fixup.patch b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/musl_fixup.patch
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/musl_fixup.patch
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/musl_fixup.patch
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/no_gen.patch b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/no_gen.patch
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/no_gen.patch
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/no_gen.patch
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/sssd.conf b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/sssd.conf
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/files/sssd.conf
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/files/sssd.conf
diff --git a/meta-security/dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.13.2.bb b/meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/sssd_2.13.2.bb
similarity index 100%
rename from meta-security/dynamic-layers/networking-layer/recipes-security/sssd/sssd_2.13.2.bb
rename to meta-security/dynamic-recipes/meta-oe-networking/recipes-security/sssd/sssd_2.13.2.bb
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-core/packagegroup/packagegroup-core-security.bbappend b/meta-security/dynamic-recipes/meta-oe-perl/recipes-core/packagegroup/packagegroup-core-security.bbappend
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-core/packagegroup/packagegroup-core-security.bbappend
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-core/packagegroup/packagegroup-core-security.bbappend
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-scanners/checksecurity/checksecurity_2.0.16.bb b/meta-security/dynamic-recipes/meta-oe-perl/recipes-scanners/checksecurity/checksecurity_2.0.16.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-scanners/checksecurity/checksecurity_2.0.16.bb
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-scanners/checksecurity/checksecurity_2.0.16.bb
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/bastille_3.2.1.bb b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/bastille_3.2.1.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/bastille_3.2.1.bb
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/bastille_3.2.1.bb
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/API.pm b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/API.pm
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/API.pm
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/API.pm
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/AccountPermission.pm b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/AccountPermission.pm
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/AccountPermission.pm
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/AccountPermission.pm
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/FileContent.pm b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/FileContent.pm
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/FileContent.pm
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/FileContent.pm
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/HPSpecific.pm b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/HPSpecific.pm
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/HPSpecific.pm
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/HPSpecific.pm
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/Miscellaneous.pm b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/Miscellaneous.pm
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/Miscellaneous.pm
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/Miscellaneous.pm
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/ServiceAdmin.pm b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/ServiceAdmin.pm
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/ServiceAdmin.pm
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/ServiceAdmin.pm
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/accept_os_flag_in_backend.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/accept_os_flag_in_backend.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/accept_os_flag_in_backend.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/accept_os_flag_in_backend.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/allow_os_with_assess.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/allow_os_with_assess.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/allow_os_with_assess.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/allow_os_with_assess.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/call_output_config.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/call_output_config.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/call_output_config.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/call_output_config.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/config b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/config
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/config
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/config
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/do_not_apply_config.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/do_not_apply_config.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/do_not_apply_config.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/do_not_apply_config.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/edit_usage_message.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/edit_usage_message.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/edit_usage_message.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/edit_usage_message.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/find_existing_config.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/find_existing_config.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/find_existing_config.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/find_existing_config.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fix_missing_use_directives.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fix_missing_use_directives.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fix_missing_use_directives.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fix_missing_use_directives.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fix_number_of_modules.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fix_number_of_modules.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fix_number_of_modules.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fix_number_of_modules.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fix_version_parse.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fix_version_parse.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fix_version_parse.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fix_version_parse.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fixed_defined_warnings.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fixed_defined_warnings.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/fixed_defined_warnings.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/fixed_defined_warnings.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/organize_distro_discovery.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/organize_distro_discovery.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/organize_distro_discovery.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/organize_distro_discovery.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/remove_questions_text_file_references.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/remove_questions_text_file_references.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/remove_questions_text_file_references.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/remove_questions_text_file_references.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/set_required_questions.py b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/set_required_questions.py
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/set_required_questions.py
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/set_required_questions.py
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/simplify_B_place.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/simplify_B_place.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/simplify_B_place.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/simplify_B_place.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/upgrade_options_processing.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/upgrade_options_processing.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/bastille/files/upgrade_options_processing.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/bastille/files/upgrade_options_processing.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/nikto/files/location.patch b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/nikto/files/location.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/nikto/files/location.patch
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/nikto/files/location.patch
diff --git a/meta-security/dynamic-layers/meta-perl/recipes-security/nikto/nikto_2.1.6.bb b/meta-security/dynamic-recipes/meta-oe-perl/recipes-security/nikto/nikto_2.1.6.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-perl/recipes-security/nikto/nikto_2.1.6.bb
rename to meta-security/dynamic-recipes/meta-oe-perl/recipes-security/nikto/nikto_2.1.6.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-core/packagegroup/packagegroup-core-security.bbappend b/meta-security/dynamic-recipes/meta-oe-python/recipes-core/packagegroup/packagegroup-core-security.bbappend
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-core/packagegroup/packagegroup-core-security.bbappend
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-core/packagegroup/packagegroup-core-security.bbappend
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-flask-script_2.0.6.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-flask-script_2.0.6.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-flask-script_2.0.6.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-flask-script_2.0.6.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-json2html_1.3.0.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-json2html_1.3.0.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-json2html_1.3.0.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-json2html_1.3.0.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-pyinotify_0.9.6.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-pyinotify_0.9.6.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-pyinotify_0.9.6.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-pyinotify_0.9.6.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-segno_1.5.2.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-segno_1.5.2.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-segno_1.5.2.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-segno_1.5.2.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-xmldiff_2.7.0.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-xmldiff_2.7.0.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-xmldiff_2.7.0.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-xmldiff_2.7.0.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-yamlpath_3.8.2.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-yamlpath_3.8.2.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-devtools/python/python3-yamlpath_3.8.2.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-devtools/python/python3-yamlpath_3.8.2.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch b/meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch
diff --git a/meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/files/initd b/meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/files/initd
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/files/initd
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/files/initd
diff --git a/meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/files/run-ptest b/meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/files/run-ptest
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/files/run-ptest
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/files/run-ptest
diff --git a/meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/python3-fail2ban_git.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/python3-fail2ban_git.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-security/fail2ban/python3-fail2ban_git.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-security/fail2ban/python3-fail2ban_git.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-security/mfa/python3-privacyidea_3.9.1.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-security/mfa/python3-privacyidea_3.9.1.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-security/mfa/python3-privacyidea_3.9.1.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-security/mfa/python3-privacyidea_3.9.1.bb
diff --git a/meta-security/dynamic-layers/meta-python/recipes-security/python/python3-oauth2client_4.1.3.bb b/meta-security/dynamic-recipes/meta-oe-python/recipes-security/python/python3-oauth2client_4.1.3.bb
similarity index 100%
rename from meta-security/dynamic-layers/meta-python/recipes-security/python/python3-oauth2client_4.1.3.bb
rename to meta-security/dynamic-recipes/meta-oe-python/recipes-security/python/python3-oauth2client_4.1.3.bb
diff --git a/meta-tpm/README.md b/meta-tpm/README.md
index 523b284..f52d5af 100644
--- a/meta-tpm/README.md
+++ b/meta-tpm/README.md
@@ -2,22 +2,34 @@ meta-tpm layer
 ==============
 
 The bbappend files for some recipes (e.g. linux-yocto) in this layer need
-to have 'tpm' in DISTRO_FEATURES to have effect.
-To enable them, add in configuration file the following line.
+to have 'tpm' or 'tpm2' in DISTRO_FEATURES to have effect.  In general, it
+is likely that you want 'tpm2' for newer TPM 2.0 support.
+To enable them, you can select either the 'meta-tpm/tpm' or 'meta-tpm/tpm2'
+configuration fragments (or both) with 'bitbake-config-build enable-fragment'
+if using bitbake-setup.  Otherwise, you can add the fragments to your local
+configuration with the line:
 
-  DISTRO_FEATURES:append = " tpm"
+  OE_FRAGMENTS += "meta-tpm/tpm"
 
-If meta-tpm is included, but tpm is not enabled as a
-distro feature a warning is printed at parse time:
+or:
 
-    You have included the meta-tpm layer, but
-    'tpm' has not been enabled in your DISTRO_FEATURES. Some bbappend files
-    and preferred version setting may not take effect.
+  OE_FRAGMENTS += "meta-tpm/tpm2"
 
-If you know what you are doing, this warning can be disabled by setting the following
-variable in your configuration:
+If for some reason you cannot use the configuration fragments, you can fall
+back to adding the distro features directly in your local configuration, e.g.:
 
-  SKIP_META_TPM_SANITY_CHECK = 1
+  DISTRO_FEATURES:append = " tpm2"
+
+If meta-tpm is included, but neither fragment is enabled, a warning is printed
+at parse time:
+
+  WARNING: Layer meta-tpm recommends one of the fragments
+    {'meta-tpm/tpm2', 'meta-tpm/tpm'} to be enabled but none are
+
+If you know what you are doing, this warning can be disabled by setting the
+following variable in your configuration:
+
+  LAYER_FRAGMENTS_OPTED_OUT = "meta-tpm/tpm meta-tpm/tpm2"
 
 
 This layer contains base TPM recipes.
diff --git a/meta-tpm/classes/sanity-meta-tpm.bbclass b/meta-tpm/classes/sanity-meta-tpm.bbclass
deleted file mode 100644
index 1ab03c8..0000000
--- a/meta-tpm/classes/sanity-meta-tpm.bbclass
+++ /dev/null
@@ -1,12 +0,0 @@
-addhandler tpm_machinecheck
-tpm_machinecheck[eventmask] = "bb.event.SanityCheck"
-python tpm_machinecheck() {
-    skip_check = e.data.getVar('SKIP_META_TPM_SANITY_CHECK') == "1"
-    if 'tpm' not in e.data.getVar('DISTRO_FEATURES').split() and \
-       'tpm2' not in e.data.getVar('DISTRO_FEATURES').split() and \
-       not skip_check:
-        bb.warn("You have included the meta-tpm layer, but \
-'tpm or tpm2' has not been enabled in your DISTRO_FEATURES. Some bbappend files \
-and preferred version setting may not take effect. See the meta-tpm README \
-for details on enabling tpm support.")
-}
diff --git a/meta-tpm/conf/fragments/tpm.conf b/meta-tpm/conf/fragments/tpm.conf
new file mode 100644
index 0000000..23c0efd
--- /dev/null
+++ b/meta-tpm/conf/fragments/tpm.conf
@@ -0,0 +1,6 @@
+BB_CONF_FRAGMENT_SUMMARY = "TPM support"
+BB_CONF_FRAGMENT_DESCRIPTION = "Adds the tpm DISTRO_FEATURE."
+
+# Enable with OE_FRAGMENTS += "meta-tpm/tpm".
+
+DISTRO_FEATURES:append = " tpm"
diff --git a/meta-tpm/conf/fragments/tpm2.conf b/meta-tpm/conf/fragments/tpm2.conf
new file mode 100644
index 0000000..306d563
--- /dev/null
+++ b/meta-tpm/conf/fragments/tpm2.conf
@@ -0,0 +1,6 @@
+BB_CONF_FRAGMENT_SUMMARY = "TPM 2.0 support"
+BB_CONF_FRAGMENT_DESCRIPTION = "Adds the tpm2 DISTRO_FEATURE."
+
+# Enable with OE_FRAGMENTS += "meta-tpm/tpm2".
+
+DISTRO_FEATURES:append = " tpm2"
diff --git a/meta-tpm/conf/layer.conf b/meta-tpm/conf/layer.conf
index b376a93..43dc94b 100644
--- a/meta-tpm/conf/layer.conf
+++ b/meta-tpm/conf/layer.conf
@@ -1,30 +1,13 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-tpm"
 
-# We have a recipes directory, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes*/*/*.bb ${LAYERDIR}/recipes*/*/*.bbappend"
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "1"
 
-BBFILE_COLLECTIONS += "tpm-layer"
-BBFILE_PATTERN_tpm-layer = "^${LAYERDIR}/"
-BBFILE_PRIORITY_tpm-layer = "6"
+LAYERSERIES_COMPAT = "garburn"
 
-LAYERSERIES_COMPAT_tpm-layer = "blacksail"
+LAYERDEPENDS = "oe-core meta-oe meta-oe-python"
 
-LAYERDEPENDS_tpm-layer = " \
-    core \
-    openembedded-layer \
-    meta-python \
-"
-BBLAYERS_LAYERINDEX_NAME_tpm-layer = "meta-tpm"
-
-# Sanity check for meta-integrity layer.
-# Setting SKIP_META_TPM_SANITY_CHECK to "1" would skip the bbappend files check.
-INHERIT += "sanity-meta-tpm"
-
-BBFILES_DYNAMIC += " \
-networking-layer:${LAYERDIR}/dynamic-layers/meta-networking/recipes-*/*/*.bbappend \
-"
+LAYER_FRAGMENT_RECOMMENDS_ANY = "meta-tpm/tpm meta-tpm/tpm2"
 
 addpylib ${LAYERDIR}/lib oeqa
-
-WARN_QA:append:layer-tpm-layer = " patch-status missing-metadata"
diff --git a/meta-tpm/conf/layervars.conf b/meta-tpm/conf/layervars.conf
new file mode 100644
index 0000000..8b570fa
--- /dev/null
+++ b/meta-tpm/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+WARN_QA:append = " missing-metadata"
-- 
2.56.1

