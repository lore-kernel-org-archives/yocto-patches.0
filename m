Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8149.1796277846331822587
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 22:04:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ZQ0MYTeA;
 spf=pass (domain: konsulko.com, ip: 209.85.128.53, mailfrom: scott.murray@konsulko.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so115103305e9.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 22:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796277845; x=1796882645; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6SVT1YX+LJ3An4EXXxNvqpoOo/Bj4ExFXGeF47CCXY=;
        b=ZQ0MYTeA3Sz7hy4dDglzsUSKaiGnVupVWRArs+xvKR4qfEcJPvoMJFYhdGte4GxayL
         F0x/fy8UejG3cJ6BCRj60BMlevwAeMaGQRF3MjRUT4WXi0bmDjoPReb9DBWIBDxiIVgT
         U6+mCdyPC9QzYS01pP8CdLWNWlM/6dmQwrIP8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277845; x=1796882645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J6SVT1YX+LJ3An4EXXxNvqpoOo/Bj4ExFXGeF47CCXY=;
        b=EnAcpv1/VSMU4N8xVcjBipKXtB9sO2m/JAVblFNObMCLKIn4dD3MLA+TE3jqETy8UH
         ZnYCreuAKzf89ZjNhfmnJNYY8wMj2UYMdjKSf7CtzATolD2PGXlFBHmPnLlxV0loLjUx
         uui5zplqR0d0yVEP9cnUWrms7PZ6rkC7POAruw7zvhQhNc8kT00Z/9tQ3DyYAY5/6zN4
         SDr3Dp/6zpLhe+Bp9DPlkYP9zQOrPdi6n7kp+INb5uF7UoDM//DZhgnfsZzhs3GvGBa1
         BoI52ax7YZ8bpF/IraUmKfIh8J0+/OOXLdN01vf/LHNPZemOC/qif7WoxC7bL4tJHnUA
         eNKw==
X-Gm-Message-State: APuU4Z+Xr9HzCSiuGyzqmVkGtp8tp2q/2OjimuYYStef60myw37+POOc
	dGbO/1lHnYKWAe6LguqbZMjpx07SFgrBCrRIvoM/y3lNPTFxvOpN/GiNhtRlGGMav123PMYVOuf
	bk6tGmXs=
X-Gm-Gg: AZFdTZd2vdzRJx31itMYhCtKlrirFQqzSQtaJ/fZNE4j5SpjQaJ/PcqOsfHEi36859D
	p6hakHLX0T/MPnQ94qk9dnQZqviGMFTp8Lx9hvwjYpBhg/bWkb2TGnFVZrwiHk19nu+sC85IdJa
	uswPyjRkrMGI0jcmXspHkMoYYIIk4fH4mORYYTM4sJYSU7+XqxDyecBW5ko+1vaJshC++3DzJZE
	SS1jhMbLm9C0aRH/zqJxiQ3YIpamMmHnCs7uJ960QSgCaQyzv25yJSp1C+zrmlJEdbkmoFJXV8X
	kR55Ed1PE5yQDtxNsapByc72uNNUrLxrqi2aoowkgyaCR7UJb6sdAxpVWRIfamCosnnBdiEHXW3
	o1ovN0ggLEqZe1cJM49mJPcc7Pb9ajYpMmTYKu2kxLkDByAUffMXhQMO0j0BE5oSuc7fW5kBJY6
	LoIamsY0VQqGkc3tcOLy8FFUSm6xdBpGficEpvFZd3Pm3FOyylBgy89hJ5lfSibQvFLRy34geqq
	b438NzOANEGHtjkGnpYDWV/gVfWdBjxesKojZHkwNmZMBVABT1ADqXGWKUNHAAMJXhMvNAuRI4E
	Jkm2HUpxIXKt5w5ezXzUVACJWt7nsRd+PrvcIN4bIfG7oXpFkx3cqUSE+B6eyZPF412VTONSzLC
	wGxpKg2cjw1/b9DYewb7tyUWFmkwT2Q==
X-Received: by 2002:a05:600c:4fc1:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bb88820741mr904102275e9.30.1796277844331;
        Wed, 02 Dec 2026 22:04:04 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm36481365e9.11.2026.12.02.22.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:04:03 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>,
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][RFC][PATCH 3/3] RFC: Updates for new layer format
Date: Thu,  3 Dec 2026 08:03:43 +0200
Message-ID: <49a6885877299919baa3c4a1fa656a31ca93f28d.1796276284.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796276284.git.scott.murray@konsulko.com>
References: <cover.1796276284.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 06:04:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5651
Content-Type: text/plain; charset="utf-8"

Changes:
- layer.conf files updated to new format.
- Layer names for the layers other than meta-security have been
  changed to meta-security-* (e.g. meta-security-tpm) to match what
  has been done in meta-openembedded.
- The nagging for setting DISTRO_FEATURES has not been reimplemented.
- meta-integrity needs further rework to replace its INTEGRITY_BASE
  variable (e.g. with LAYERDIR) and ensuring the bbclasses still work.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 meta-hardening/conf/layer.conf                | 18 ++++------
 meta-hardening/conf/layervars.conf            |  3 ++
 meta-integrity/conf/layer.conf                | 35 ++++++-------------
 meta-integrity/conf/layervars.conf            |  3 ++
 meta-parsec/conf/layer.conf                   | 19 ++++------
 meta-parsec/conf/layervars.conf               |  3 ++
 meta-security/conf/layer.conf                 | 32 ++++-------------
 meta-security/conf/layervars.conf             |  3 ++
 .../packagegroup-core-security.bbappend       |  0
 .../sssd/files/drop_ntpdate_chk.patch         |  0
 .../sssd/files/fix-ldblibdir.patch            |  0
 .../recipes-security/sssd/files/fix_gid.patch |  0
 .../sssd/files/musl_fixup.patch               |  0
 .../recipes-security/sssd/files/no_gen.patch  |  0
 .../recipes-security/sssd/files/sssd.conf     |  0
 .../recipes-security/sssd/sssd_2.13.2.bb      |  0
 .../packagegroup-core-security.bbappend       |  0
 .../checksecurity/checksecurity_2.0.16.bb     |  0
 ...k-setuid-use-more-portable-find-args.patch |  0
 .../bastille/bastille_3.2.1.bb                |  0
 .../recipes-security/bastille/files/API.pm    |  0
 .../bastille/files/AccountPermission.pm       |  0
 .../bastille/files/FileContent.pm             |  0
 .../bastille/files/HPSpecific.pm              |  0
 .../bastille/files/Miscellaneous.pm           |  0
 .../bastille/files/ServiceAdmin.pm            |  0
 .../files/accept_os_flag_in_backend.patch     |  0
 .../bastille/files/allow_os_with_assess.patch |  0
 .../bastille/files/call_output_config.patch   |  0
 .../recipes-security/bastille/files/config    |  0
 .../bastille/files/do_not_apply_config.patch  |  0
 .../bastille/files/edit_usage_message.patch   |  0
 .../bastille/files/find_existing_config.patch |  0
 .../files/fix_missing_use_directives.patch    |  0
 .../files/fix_number_of_modules.patch         |  0
 .../bastille/files/fix_version_parse.patch    |  0
 .../files/fixed_defined_warnings.patch        |  0
 .../files/organize_distro_discovery.patch     |  0
 ...emove_questions_text_file_references.patch |  0
 .../bastille/files/set_required_questions.py  |  0
 .../bastille/files/simplify_B_place.patch     |  0
 .../files/upgrade_options_processing.patch    |  0
 .../nikto/files/location.patch                |  0
 .../recipes-security/nikto/nikto_2.1.6.bb     |  0
 .../packagegroup-core-security.bbappend       |  0
 .../python/python3-flask-script_2.0.6.bb      |  0
 .../python/python3-json2html_1.3.0.bb         |  0
 ...yncore-support-optional-for-Python-3.patch |  0
 .../python/python3-pyinotify_0.9.6.bb         |  0
 .../python/python3-segno_1.5.2.bb             |  0
 .../python/python3-xmldiff_2.7.0.bb           |  0
 .../python/python3-yamlpath_3.8.2.bb          |  0
 ...ao.unittest.TestRunner-for-ptest-out.patch |  0
 .../recipes-security/fail2ban/files/initd     |  0
 .../recipes-security/fail2ban/files/run-ptest |  0
 .../fail2ban/python3-fail2ban_git.bb          |  0
 .../mfa/python3-privacyidea_3.9.1.bb          |  0
 .../python/python3-oauth2client_4.1.3.bb      |  0
 meta-tpm/conf/layer.conf                      | 31 ++++------------
 meta-tpm/conf/layervars.conf                  |  3 ++
 60 files changed, 52 insertions(+), 98 deletions(-)
 create mode 100644 meta-hardening/conf/layervars.conf
 create mode 100644 meta-integrity/conf/layervars.conf
 create mode 100644 meta-parsec/conf/layervars.conf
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
 create mode 100644 meta-tpm/conf/layervars.conf

diff --git a/meta-hardening/conf/layer.conf b/meta-hardening/conf/layer.conf
index ef61466..c5451d7 100644
--- a/meta-hardening/conf/layer.conf
+++ b/meta-hardening/conf/layer.conf
@@ -1,15 +1,11 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-security-hardening"
 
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
+LAYERDEPENDS = "oe-core meta-oe"
 
-LAYERDEPENDS_harden-layer = "core openembedded-layer"
-
-WARN_QA:append:harden-layer = " patch-status missing-metadata"
+BBLAYERS_LAYERINDEX_NAME_meta-security-hardening = "meta-hardening"
diff --git a/meta-hardening/conf/layervars.conf b/meta-hardening/conf/layervars.conf
new file mode 100644
index 0000000..8b570fa
--- /dev/null
+++ b/meta-hardening/conf/layervars.conf
@@ -0,0 +1,3 @@
+# Variables applied to recipes from this layer only.
+
+WARN_QA:append = " missing-metadata"
diff --git a/meta-integrity/conf/layer.conf b/meta-integrity/conf/layer.conf
index e5bdc89..b29ee7c 100644
--- a/meta-integrity/conf/layer.conf
+++ b/meta-integrity/conf/layer.conf
@@ -1,39 +1,24 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH =. "${LAYERDIR}:"
+LAYERNAME = "meta-security-integrity"
 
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
+
+LAYERDEPENDS = "oe-core meta-oe"
 
 # Set a variable to get to the top of the metadata location. Needed
 # for finding scripts (when following the README.md instructions) and
 # default debug keys (in ima-evm-rootfs.bbclass).
-INTEGRITY_BASE := '${LAYERDIR}'
+#INTEGRITY_BASE := '${LAYERDIR}'
 
 # We must not export this path to all shell scripts (as in "export
 # INTEGRITY_BASE"), because that causes problems with sstate (becames
 # dependent on location of the layer). Exporting it to just the
 # interactive shell is enough.
-OE_TERMINAL_EXPORTS += "INTEGRITY_BASE"
-
-LAYERSERIES_COMPAT_integrity = "blacksail"
-# ima-evm-utils depends on keyutils from meta-oe
-LAYERDEPENDS_integrity = "core openembedded-layer"
-
-BBLAYERS_LAYERINDEX_NAME_integrity = "meta-integrity"
+#OE_TERMINAL_EXPORTS += "INTEGRITY_BASE"
 
-# Sanity check for meta-integrity layer.
-# Setting SKIP_META_INTEGRITY_SANITY_CHECK to "1" would skip the bbappend files check.
-INHERIT += "sanity-meta-integrity"
-
-BBFILES_DYNAMIC += " \
-networking-layer:${LAYERDIR}/dynamic-layers/meta-networking/recipes-*/*/*.bbappend \
-"
+BBLAYERS_LAYERINDEX_NAME_meta-security-integrity = "meta-integrity"
 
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
diff --git a/meta-parsec/conf/layer.conf b/meta-parsec/conf/layer.conf
index 994cae4..86f1c65 100644
--- a/meta-parsec/conf/layer.conf
+++ b/meta-parsec/conf/layer.conf
@@ -1,18 +1,13 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-security-parsec"
 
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
+LAYERDEPENDS = "oe-core"
 
-LAYERDEPENDS_parsec-layer = "core"
-BBLAYERS_LAYERINDEX_NAME_parsec-layer = "meta-parsec"
+BBLAYERS_LAYERINDEX_NAME_meta-security-parsec = "meta-parsec"
 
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
diff --git a/meta-security/conf/layer.conf b/meta-security/conf/layer.conf
index af9b105..ed6521d 100644
--- a/meta-security/conf/layer.conf
+++ b/meta-security/conf/layer.conf
@@ -1,31 +1,11 @@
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
-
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
+LAYERDEPENDS = "oe-core meta-oe"
 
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
diff --git a/meta-tpm/conf/layer.conf b/meta-tpm/conf/layer.conf
index b376a93..862a747 100644
--- a/meta-tpm/conf/layer.conf
+++ b/meta-tpm/conf/layer.conf
@@ -1,30 +1,13 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
+LAYERNAME = "meta-security-tpm"
 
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
+BBLAYERS_LAYERINDEX_NAME_meta-security-tpm = "meta-tpm"
 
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
2.47.3

