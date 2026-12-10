Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13323.1796873339778950067
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 19:29:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=IppNUC9l;
 spf=pass (domain: konsulko.com, ip: 209.85.221.171, mailfrom: scott.murray@konsulko.com)
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f02e836727so982307e0c.2
        for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 19:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796873339; x=1797478139; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xaS67V+aTs3uIgNPWYH9bD5Op4qSgsngsIQbyO55wEY=;
        b=IppNUC9l7g2acSIk0ZyZpHA2kNGej/TkCwi7BKw32WqZlKEWbT4LYhsGjEDWsvScbs
         NA6Di/GBSEHTXhV4Ig/zMyzFuwRc7BWflJAbO6SzFwOeDR4cyevWdbo0+D08ypRPLrFO
         R6Kq68XCased5QWphTmGXfbmedo48YyKKeR5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873339; x=1797478139;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xaS67V+aTs3uIgNPWYH9bD5Op4qSgsngsIQbyO55wEY=;
        b=FignKAX6FmFIooNKyFLWdQZD+1QID+DcssXZvqUIogE75xwVg1yqT3NG7cE2XaPD2s
         kmtVux59iKgozr/+vR7y+BGXwajpia9S/LlweogiaMaffhKUDra8yLMNMm3SReOE0HX2
         6bV5mJhjfIEhfAaGhpl0rYWoglMIkM2B6tPrtEDr6K34U+kIm9EHKp9nTm+JaWEUy6wG
         qjHAvGZ4FOPcN4/tTnA6791+zr/85dANDp9hmdpV26Bh2on8ltPodyBBqRh3TGAcjcMl
         Jppxt9vbPn+x0chmtZUhyEMOIO+p8ZNAStZmMT7gmze0f6ja5H+0gFEn+0ND5K2lEP4n
         MC5w==
X-Gm-Message-State: AB4q+uGrTdMBfq1JmlZrmo+Fs5ely3SSZEWdE/z0+OCS7jEI6IrN6b07
	b2YvKVRUVIQI3rMuettyO/wdEvoh84L7LJMhsYyDB6ReWZS0paR8SaS+5oMmys0296v1QJFsk+C
	gZ4rd
X-Gm-Gg: AZFdTZfFCDKDn5R1x3xHYXlwciUoxqPVUkFdkzDM8n8pN6v8RGRpwhRGFhdgz5yR6Ol
	GvI0HinwhphUttZLMQPmAhGXlavxM7pCoGKpfor1lOrj5NzgjDdtW6DAOCKgjBVLwG9rtyFAUHV
	Eam4YS3cAy/m3oAdWldhSZzXltShtKLvHhfsXKC/N14Vcju3d7czjNXEnVSUV6y+v7PkZ+D2eKM
	k+8qz3cuJuWzSA0wyCtVAZ6P1s3Bi/pRFCL6AE13jJnkPKS6NG9ad9PhK++vP3wQ/ubz94aB1v8
	6hr61CM5s0isWntmj6S5rFdDHv2vnd/1Dc4pYpPwokhPsYXMQyJYQFjMPG3hUlmOZ0Zd2x507Wl
	/zn8Hj/oOidNI0Fvgyla6Lac1XCYBgvXP5gLQ7jcSmXZNSOjKdsyoqXM+0KhiMIOiKCdDMrdmcz
	6GKd+PZyNOMmbXW6LRAX7S2wJdAbrQumrVUU7bhXpIblgCaeYYdKR8VBYgogf2Kf3iAljtbN59r
	Vi1kZ/RrkIzSQnltKB5+kbh0dIdC8ze08DkcAl4uuDVa/X7UAG3VNHwmd6MvUMFbB/EVTYHbyjO
	hxKxkstiG/R+YuCwWvOl6QGzlIgxTrwyJTEBBVgbB3ydMAie/rQx101KhHsuH8aBlDt0oae2HVw
	2AYJtrvqVhZtvdKTwFj/BXhRqEidxN8M5HbI=
X-Received: by 2002:a05:6122:8b8e:b0:5eb:7686:48f5 with SMTP id 71dfb90a1353d-5f05329b38emr2389449e0c.8.1796873338334;
        Wed, 09 Dec 2026 19:28:58 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053047748sm1525933e0c.9.2026.12.09.19.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:28:57 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>,
	Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: [meta-security][PATCH 0/4] Updates for new layer format (merged)
Date: Wed,  9 Dec 2026 22:28:36 -0500
Message-ID: <cover.1796870940.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 03:29:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5721

I have reworked my RFC changes after discussion with Marta at OSSJ,
and have pushed them along with the README.md/SECURITY.md changes to
master branch since they pass CI and there has been no other feedback.
This should unblock anyone needing the layer format changes.

Notes:
- I dropped switching the "meta-security-" prefix for the LAYERNAMES,
  as it did seem more confusing in my testing.  You still will have
  to update LAYERDEPENDS for the new "meta-*" names.
- I did rework the DISTRO_FEATURES nagging to use the new
  LAYER_FRAGMENT_RECOMMENDS_ANY feature with new fragments to set
  the required features for the affected layers.  The README.md files
  have been updated to cover how to use the fragments as well how to
  quiet the nagging if desired.
- As part of the above, the "integrity" distro feature for
  meta-integrity has been fully subsumed into the "ima" one, as it was
  effectively redundant.

Scott


Changes:

Jose Quaresma (1):
  Move meta-security main layer into a sub-layer

Marta Rybczynska (2):
  README.md: update links
  Add SECURITY.md

Scott Murray (1):
  Updates for new layer format

 README.md                                     |  99 +---------------
 SECURITY.md                                   |  22 ++++
 classes/sanity-meta-security.bbclass          |  10 --
 conf/layer.conf                               |  31 -----
 kas/kas-security-base.yml                     |   5 +-
 meta-hardening/SECURITY.md                    |  22 ++++
 meta-hardening/conf/layer.conf                |  18 +--
 meta-hardening/conf/layervars.conf            |   3 +
 meta-integrity/README.md                      |  54 ++++-----
 meta-integrity/SECURITY.md                    |  22 ++++
 meta-integrity/classes/ima-evm-rootfs.bbclass |   2 +-
 meta-integrity/classes/kernel-modsign.bbclass |   2 +-
 .../classes/sanity-meta-integrity.bbclass     |  10 --
 meta-integrity/conf/fragments/ima.conf        |   6 +
 meta-integrity/conf/fragments/modsign.conf    |   6 +
 meta-integrity/conf/layer.conf                |  40 ++-----
 meta-integrity/conf/layervars.conf            |   3 +
 meta-integrity/lib/oeqa/runtime/cases/ima.py  |   2 +-
 .../linux/linux-yocto%.bbappend               |   2 +-
 meta-parsec/SECURITY.md                       |  22 ++++
 meta-parsec/conf/layer.conf                   |  19 +---
 meta-parsec/conf/layervars.conf               |   3 +
 meta-security/README.md                       | 106 ++++++++++++++++++
 meta-security/SECURITY.md                     |  22 ++++
 .../classes}/aide-base.bbclass                |   0
 .../classes}/aide-db-init.bbclass             |   0
 .../classes}/check_security.bbclass           |   0
 .../classes}/dm-verity-img.bbclass            |   0
 .../include/maintainers-meta-security.inc     |   0
 meta-security/conf/fragments/security.conf    |   6 +
 meta-security/conf/layer.conf                 |  13 +++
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
 .../files}/wic/beaglebone-yocto-verity.wks.in |   0
 .../wic/systemd-bootdisk-dmverity-hash.wks.in |   0
 .../wic/systemd-bootdisk-dmverity.wks.in      |   0
 .../lib}/oeqa/runtime/cases/aide.py           |   0
 .../lib}/oeqa/runtime/cases/apparmor.py       |   0
 .../lib}/oeqa/runtime/cases/checksec.py       |   0
 .../lib}/oeqa/runtime/cases/clamav.py         |   0
 .../lib}/oeqa/runtime/cases/firejail.py       |   0
 .../lib}/oeqa/runtime/cases/openscap.py       |   0
 .../lib}/oeqa/runtime/cases/samhain.py        |   0
 .../lib}/oeqa/runtime/cases/smack.py          |   0
 .../lib}/oeqa/runtime/cases/sssd.py           |   0
 .../lib}/oeqa/runtime/cases/suricata.py       |   0
 .../lib}/oeqa/selftest/cases/cvechecker.py    |   0
 .../recipes-compliance}/lynis/lynis_3.1.7.bb  |   0
 ...ix-installation-directory-for-system.patch |   0
 ...Python-2-C-API-macros-for-SWIG-4.5.0.patch |   0
 .../openscap/openscap_1.4.4.bb                |   0
 .../scap-security-guide/files/run_eval.sh     |   0
 .../scap-security-guide_0.1.81.bb             |   0
 .../images/dm-verity-image-initramfs.bb       |   0
 .../images/security-build-image.bb            |   0
 .../images/security-client-image.bb           |   0
 .../images/security-server-image.bb           |   0
 .../images/security-test-image.bb             |   0
 .../initramfs-framework-dm/dmverity           |   0
 .../initrdscripts/initramfs-framework.inc     |   0
 .../initramfs-framework_1.0.bbappend          |   0
 .../packagegroup-core-security.bb             |   0
 .../aide/aide/0001-Fixes-build-issues.patch   |   0
 .../recipes-ids}/aide/aide/aide.conf          |   0
 .../recipes-ids}/aide/aide_0.19.5.bb          |   0
 .../crowdsec/crowdsec-go-mods.inc             |   0
 .../crowdsec/crowdsec-licenses.inc            |   0
 .../recipes-ids}/crowdsec/crowdsec_1.8.2.bb   |   0
 ...Makefile-drop-running-scrips-install.patch |   0
 .../0002-Makefile-don-t-set-uid-gid.patch     |   0
 .../files/0003-Add-OpenSSL-4.0-support.patch  |   0
 .../recipes-ids}/ossec/ossec-hids_4.3.0.bb    |   0
 ...t-output-to-match-Automake-standards.patch |   0
 ...0001-Hash-fix-for-MIPS64-and-AARCH64.patch |   0
 .../0002-Make-samhainrc-OE-friendly.patch     |   0
 ...03-fix-real-path-for-some-files-dirs.patch |   0
 ...et-the-PID-Lock-path-for-samhain.pid.patch |   0
 ...5-Fix-sha256-for-big-endian-machines.patch |   0
 .../0006-configure-add-option-for-ps.patch    |   0
 ...-avoid-searching-host-for-postgresql.patch |   0
 ...ariable-for-compiling-samhain_setpwd.patch |   0
 ...0009-fix-build-with-new-version-attr.patch |   0
 ...-initializer-element-is-not-constant.patch |   0
 ...host-since-we-are-doing-cross-compil.patch |   0
 .../0012-Don-t-expose-configure-args.patch    |   0
 ...-set-SetLockfilePath-to-run-yule.pid.patch |   0
 .../recipes-ids}/samhain/files/run-ptest      |   0
 .../samhain/files/samhain-client.default      |   0
 .../samhain/files/samhain-client.init         |   0
 .../samhain/files/samhain-server-volatiles    |   0
 .../files/samhain-server-volatiles.conf       |   0
 .../samhain/files/samhain-server.default      |   0
 .../samhain/files/samhain-server.init         |   0
 .../samhain/files/samhain-standalone.default  |   0
 .../samhain/files/samhain-standalone.init     |   0
 .../samhain/files/samhain.service             |   0
 .../recipes-ids}/samhain/samhain-client.bb    |   0
 .../recipes-ids}/samhain/samhain-server.bb    |   0
 .../samhain/samhain-standalone.bb             |   0
 .../recipes-ids}/samhain/samhain.inc          |   0
 ...kefile-from-using-its-own-rust-steps.patch |   0
 .../recipes-ids}/suricata/files/run-ptest     |   0
 .../suricata/files/suricata.service           |   0
 .../recipes-ids}/suricata/files/suricata.yaml |   0
 .../suricata/files/tmpfiles.suricata          |   0
 .../suricata/files/volatiles.03_suricata      |   0
 .../suricata/python3-suricata-update_1.3.8.bb |   0
 .../recipes-ids}/suricata/suricata-crates.inc |   0
 .../recipes-ids}/suricata/suricata.inc        |   0
 .../recipes-ids}/suricata/suricata_8.0.8.bb   |   0
 .../recipes-kernel}/linux/files/lkrg.cfg      |   0
 .../recipes-kernel}/linux/files/lkrg.scc      |   0
 .../linux/linux-yocto-rt_%.bbappend           |   0
 .../linux/linux-yocto_%.bbappend              |   0
 .../linux/linux-yocto_security.inc            |   0
 .../recipes-kernel}/lkrg/lkrg-module_0.9.7.bb |   0
 .../recipes-mac}/AppArmor/apparmor_4.0.3.bb   |   0
 ...x-hardcoded-installation-directories.patch |   0
 ...1-Makefile.am-suppress-perllocal.pod.patch |   0
 .../0001-fail.py-handle-missing-cgitb.patch   |   0
 .../files/crosscompile_perl_bindings.patch    |   0
 .../recipes-mac}/AppArmor/files/run-ptest     |   0
 .../recipes-mac}/ccs-tools/README             |   0
 .../ccs-tools/ccs-tools_1.8.14.bb             |   0
 .../recipes-mac}/smack/mmap-smack-test/mmap.c |   0
 .../recipes-mac}/smack/mmap-smack-test_1.0.bb |   0
 .../recipes-mac}/smack/smack-test/notroot.py  |   0
 .../smack-test/smack_test_file_access.sh      |   0
 .../test_privileged_change_self_label.sh      |   0
 .../smack/smack-test/test_smack_onlycap.sh    |   0
 .../recipes-mac}/smack/smack-test_1.0.bb      |   0
 .../recipes-mac}/smack/smack/run-ptest        |   0
 .../smack/smack_generator_make_fixup.patch    |   0
 .../recipes-mac}/smack/smack_1.3.1.bb         |   0
 .../smack/tcp-smack-test/tcp_client.c         |   0
 .../smack/tcp-smack-test/tcp_server.c         |   0
 .../tcp-smack-test/test_smack_tcp_sockets.sh  |   0
 .../recipes-mac}/smack/tcp-smack-test_1.0.bb  |   0
 .../udp-smack-test/test_smack_udp_sockets.sh  |   0
 .../smack/udp-smack-test/udp_client.c         |   0
 .../smack/udp-smack-test/udp_server.c         |   0
 .../recipes-mac}/smack/udp-smack-test_1.0.bb  |   0
 .../perl/files/libwhisker2.patch              |   0
 .../recipes-perl}/perl/lib-perl_0.63.bb       |   0
 .../perl/libwhisker2-perl_2.5.bb              |   0
 .../arpwatch/arpwatch_3.3.bb                  |   0
 .../arpwatch/files/arpwatch.conf              |   0
 .../arpwatch/files/arpwatch.default           |   0
 .../arpwatch/files/arpwatch_init              |   0
 .../arpwatch/files/host_contam_fix.patch      |   0
 .../buck-security/buck-security_0.7.bb        |   0
 .../checksec/checksec_2.6.0.bb                |   0
 .../clamav/clamav-crates.inc                  |   0
 .../clamav/clamav-git-crates.inc              |   0
 .../recipes-scanners}/clamav/clamav_1.5.4.bb  |   0
 ...ed-OpenSSL-accessors-for-ASN1_STRING.patch |   0
 .../clamav/files/clamav-freshclam.service     |   0
 .../clamav/files/clamav-milter.conf.sample    |   0
 .../clamav/files/clamav.service               |   0
 .../recipes-scanners}/clamav/files/clamd.conf |   0
 .../clamav/files/freshclam-native.conf        |   0
 .../clamav/files/freshclam.conf               |   0
 .../clamav/files/tmpfiles.clamav              |   0
 .../clamav/files/volatiles.03_clamav          |   0
 .../rootkits/chkrootkit_0.58b.bb              |   0
 .../files/0001-Fix-building-with-gcc-15.patch |   0
 .../rootkits/files/musl_fix.patch             |   0
 .../exclude_seccomp_util_compiles.patch       |   0
 .../Firejail/firejail_0.9.72.bb               |   0
 ...001-Remove-build-directory-reference.patch |   0
 .../aircrack-ng/aircrack-ng_1.7.bb            |   0
 .../chipsec/chipsec_1.13.16.bb                |   0
 .../cryptmount/cryptmount_6.2.0.bb            |   0
 .../ding-libs/ding-libs_0.7.0.bb              |   0
 .../ecryptfs-utils/ecryptfs-utils_111.bb      |   0
 .../files/0001-avoid-race-condition.patch     |   0
 .../files/define_musl_sword_type.patch        |   0
 .../files/ecryptfs-utils-CVE-2016-6224.patch  |   0
 .../ecryptfs-utils/files/ecryptfs.service     |   0
 .../fscrypt/fscrypt_1.1.0.bb                  |   0
 .../fscryptctl/fscryptctl_1.1.0.bb            |   0
 .../recipes-security}/glome/glome_git.bb      |   0
 .../google-authenticator-libpam_1.11.bb       |   0
 .../isic/files/configure_fix.patch            |   0
 .../isic/files/isic-0.07-make.patch           |   0
 .../isic/files/isic-0.07-netinet.patch        |   0
 .../recipes-security}/isic/isic_0.07.bb       |   0
 .../files/0001-Disable-abort-on-panic.patch   |   0
 .../0002-Update-crate-dependencies.patch      |   0
 .../recipes-security}/krill/krill-crates.inc  |   0
 .../recipes-security}/krill/krill_0.16.0.bb   |   0
 .../libgssglue/files/run-ptest                |   0
 .../libgssglue/libgssglue_0.9.bb              |   0
 .../0001-fix-ftbfs-with-OpenSSL-4.patch       |   0
 .../recipes-security}/ncrack/ncrack_0.7.bb    |   0
 ...1-Fix-implicit-function-declarations.patch |   0
 .../files/0001-include-utilities.h.patch      |   0
 ...rder-header-files-and-include-time.h.patch |   0
 .../opendnssec/files/libdns_conf_fix.patch    |   0
 .../opendnssec/files/libxml2_conf.patch       |   0
 .../opendnssec/opendnssec_2.1.14.bb           |   0
 .../redhat-security/files/find-chroot-py.sh   |   0
 .../redhat-security/files/find-chroot.sh      |   0
 .../redhat-security/files/find-elf4tmp.sh     |   0
 .../redhat-security/files/find-execstack.sh   |   0
 .../redhat-security/files/find-hidden-exec.sh |   0
 .../files/find-nodrop-groups.sh               |   0
 .../redhat-security/files/find-sh4errors.sh   |   0
 .../redhat-security/files/find-sh4tmp.sh      |   0
 .../redhat-security/files/lib-bin-check.sh    |   0
 .../redhat-security/files/rpm-chksec.sh       |   0
 .../redhat-security/files/rpm-drop-groups.sh  |   0
 .../files/selinux-check-devices.sh            |   0
 .../files/selinux-ls-unconfined.sh            |   0
 .../redhat-security/redhat-security_1.0.bb    |   0
 .../sshguard/sshguard_2.5.1.bb                |   0
 .../scripts}/ci-cleanup.sh                    |   0
 .../scripts}/upload-error-report              |   0
 meta-tpm/README.md                            |  34 ++++--
 meta-tpm/SECURITY.md                          |  22 ++++
 meta-tpm/classes/sanity-meta-tpm.bbclass      |  12 --
 meta-tpm/conf/fragments/tpm.conf              |   6 +
 meta-tpm/conf/fragments/tpm2.conf             |   6 +
 meta-tpm/conf/layer.conf                      |  31 ++---
 meta-tpm/conf/layervars.conf                  |   3 +
 274 files changed, 386 insertions(+), 281 deletions(-)
 create mode 100644 SECURITY.md
 delete mode 100644 classes/sanity-meta-security.bbclass
 delete mode 100644 conf/layer.conf
 create mode 100644 meta-hardening/SECURITY.md
 create mode 100644 meta-hardening/conf/layervars.conf
 create mode 100644 meta-integrity/SECURITY.md
 delete mode 100644 meta-integrity/classes/sanity-meta-integrity.bbclass
 create mode 100644 meta-integrity/conf/fragments/ima.conf
 create mode 100644 meta-integrity/conf/fragments/modsign.conf
 create mode 100644 meta-integrity/conf/layervars.conf
 create mode 100644 meta-parsec/SECURITY.md
 create mode 100644 meta-parsec/conf/layervars.conf
 create mode 100644 meta-security/README.md
 create mode 100644 meta-security/SECURITY.md
 rename {classes => meta-security/classes}/aide-base.bbclass (100%)
 rename {classes => meta-security/classes}/aide-db-init.bbclass (100%)
 rename {classes => meta-security/classes}/check_security.bbclass (100%)
 rename {classes => meta-security/classes}/dm-verity-img.bbclass (100%)
 rename {conf => meta-security/conf}/distro/include/maintainers-meta-security.inc (100%)
 create mode 100644 meta-security/conf/fragments/security.conf
 create mode 100644 meta-security/conf/layer.conf
 create mode 100644 meta-security/conf/layervars.conf
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/drop_ntpdate_chk.patch (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/fix-ldblibdir.patch (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/fix_gid.patch (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/musl_fixup.patch (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/no_gen.patch (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/sssd.conf (100%)
 rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/sssd_2.13.2.bb (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-scanners/checksecurity/checksecurity_2.0.16.bb (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/bastille_3.2.1.bb (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/API.pm (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/AccountPermission.pm (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/FileContent.pm (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/HPSpecific.pm (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/Miscellaneous.pm (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/ServiceAdmin.pm (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/accept_os_flag_in_backend.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/allow_os_with_assess.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/call_output_config.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/config (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/do_not_apply_config.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/edit_usage_message.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/find_existing_config.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_missing_use_directives.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_number_of_modules.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_version_parse.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fixed_defined_warnings.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/organize_distro_discovery.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/remove_questions_text_file_references.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/set_required_questions.py (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/simplify_B_place.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/upgrade_options_processing.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/nikto/files/location.patch (100%)
 rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/nikto/nikto_2.1.6.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-flask-script_2.0.6.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-json2html_1.3.0.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-pyinotify_0.9.6.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-segno_1.5.2.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-xmldiff_2.7.0.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-yamlpath_3.8.2.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/initd (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/run-ptest (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/python3-fail2ban_git.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/mfa/python3-privacyidea_3.9.1.bb (100%)
 rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/python/python3-oauth2client_4.1.3.bb (100%)
 rename {files => meta-security/files}/wic/beaglebone-yocto-verity.wks.in (100%)
 rename {files => meta-security/files}/wic/systemd-bootdisk-dmverity-hash.wks.in (100%)
 rename {files => meta-security/files}/wic/systemd-bootdisk-dmverity.wks.in (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/aide.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/apparmor.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/checksec.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/clamav.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/firejail.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/openscap.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/samhain.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/smack.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/sssd.py (100%)
 rename {lib => meta-security/lib}/oeqa/runtime/cases/suricata.py (100%)
 rename {lib => meta-security/lib}/oeqa/selftest/cases/cvechecker.py (100%)
 rename {recipes-compliance => meta-security/recipes-compliance}/lynis/lynis_3.1.7.bb (100%)
 rename {recipes-compliance => meta-security/recipes-compliance}/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch (100%)
 rename {recipes-compliance => meta-security/recipes-compliance}/openscap/files/0002-Replace-removed-Python-2-C-API-macros-for-SWIG-4.5.0.patch (100%)
 rename {recipes-compliance => meta-security/recipes-compliance}/openscap/openscap_1.4.4.bb (100%)
 rename {recipes-compliance => meta-security/recipes-compliance}/scap-security-guide/files/run_eval.sh (100%)
 rename {recipes-compliance => meta-security/recipes-compliance}/scap-security-guide/scap-security-guide_0.1.81.bb (100%)
 rename {recipes-core => meta-security/recipes-core}/images/dm-verity-image-initramfs.bb (100%)
 rename {recipes-core => meta-security/recipes-core}/images/security-build-image.bb (100%)
 rename {recipes-core => meta-security/recipes-core}/images/security-client-image.bb (100%)
 rename {recipes-core => meta-security/recipes-core}/images/security-server-image.bb (100%)
 rename {recipes-core => meta-security/recipes-core}/images/security-test-image.bb (100%)
 rename {recipes-core => meta-security/recipes-core}/initrdscripts/initramfs-framework-dm/dmverity (100%)
 rename {recipes-core => meta-security/recipes-core}/initrdscripts/initramfs-framework.inc (100%)
 rename {recipes-core => meta-security/recipes-core}/initrdscripts/initramfs-framework_1.0.bbappend (100%)
 rename {recipes-core => meta-security/recipes-core}/packagegroup/packagegroup-core-security.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/aide/aide/0001-Fixes-build-issues.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/aide/aide/aide.conf (100%)
 rename {recipes-ids => meta-security/recipes-ids}/aide/aide_0.19.5.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/crowdsec/crowdsec-go-mods.inc (100%)
 rename {recipes-ids => meta-security/recipes-ids}/crowdsec/crowdsec-licenses.inc (100%)
 rename {recipes-ids => meta-security/recipes-ids}/crowdsec/crowdsec_1.8.2.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/ossec/files/0001-Makefile-drop-running-scrips-install.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/ossec/files/0002-Makefile-don-t-set-uid-gid.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/ossec/files/0003-Add-OpenSSL-4.0-support.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/ossec/ossec-hids_4.3.0.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0001-Format-test-output-to-match-Automake-standards.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0001-Hash-fix-for-MIPS64-and-AARCH64.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0002-Make-samhainrc-OE-friendly.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0003-fix-real-path-for-some-files-dirs.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0004-Set-the-PID-Lock-path-for-samhain.pid.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0005-Fix-sha256-for-big-endian-machines.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0006-configure-add-option-for-ps.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0007-configure.ac-avoid-searching-host-for-postgresql.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0008-Add-LDFLAGS-variable-for-compiling-samhain_setpwd.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0009-fix-build-with-new-version-attr.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0010-Fix-initializer-element-is-not-constant.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0011-not-run-test-on-host-since-we-are-doing-cross-compil.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0012-Don-t-expose-configure-args.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0013-yulerc-set-SetLockfilePath-to-run-yule.pid.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/run-ptest (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-client.default (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-client.init (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server-volatiles (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server-volatiles.conf (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server.default (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server.init (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-standalone.default (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-standalone.init (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain.service (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain-client.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain-server.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain-standalone.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain.inc (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/files/0001-Skip-pkg-Makefile-from-using-its-own-rust-steps.patch (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/files/run-ptest (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/files/suricata.service (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/files/suricata.yaml (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/files/tmpfiles.suricata (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/files/volatiles.03_suricata (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/python3-suricata-update_1.3.8.bb (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/suricata-crates.inc (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/suricata.inc (100%)
 rename {recipes-ids => meta-security/recipes-ids}/suricata/suricata_8.0.8.bb (100%)
 rename {recipes-kernel => meta-security/recipes-kernel}/linux/files/lkrg.cfg (100%)
 rename {recipes-kernel => meta-security/recipes-kernel}/linux/files/lkrg.scc (100%)
 rename {recipes-kernel => meta-security/recipes-kernel}/linux/linux-yocto-rt_%.bbappend (100%)
 rename {recipes-kernel => meta-security/recipes-kernel}/linux/linux-yocto_%.bbappend (100%)
 rename {recipes-kernel => meta-security/recipes-kernel}/linux/linux-yocto_security.inc (100%)
 rename {recipes-kernel => meta-security/recipes-kernel}/lkrg/lkrg-module_0.9.7.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/AppArmor/apparmor_4.0.3.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/0001-Makefile-fix-hardcoded-installation-directories.patch (100%)
 rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/0001-Makefile.am-suppress-perllocal.pod.patch (100%)
 rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/0001-fail.py-handle-missing-cgitb.patch (100%)
 rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/crosscompile_perl_bindings.patch (100%)
 rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/run-ptest (100%)
 rename {recipes-mac => meta-security/recipes-mac}/ccs-tools/README (100%)
 rename {recipes-mac => meta-security/recipes-mac}/ccs-tools/ccs-tools_1.8.14.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/mmap-smack-test/mmap.c (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/mmap-smack-test_1.0.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/notroot.py (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/smack_test_file_access.sh (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/test_privileged_change_self_label.sh (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/test_smack_onlycap.sh (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test_1.0.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack/run-ptest (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack/smack_generator_make_fixup.patch (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/smack_1.3.1.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test/tcp_client.c (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test/tcp_server.c (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test/test_smack_tcp_sockets.sh (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test_1.0.bb (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test/test_smack_udp_sockets.sh (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test/udp_client.c (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test/udp_server.c (100%)
 rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test_1.0.bb (100%)
 rename {recipes-perl => meta-security/recipes-perl}/perl/files/libwhisker2.patch (100%)
 rename {recipes-perl => meta-security/recipes-perl}/perl/lib-perl_0.63.bb (100%)
 rename {recipes-perl => meta-security/recipes-perl}/perl/libwhisker2-perl_2.5.bb (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/arpwatch_3.3.bb (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/arpwatch.conf (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/arpwatch.default (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/arpwatch_init (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/host_contam_fix.patch (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/buck-security/buck-security_0.7.bb (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/checksec/checksec_2.6.0.bb (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/clamav-crates.inc (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/clamav-git-crates.inc (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/clamav_1.5.4.bb (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/0001-Use-non-deprecated-OpenSSL-accessors-for-ASN1_STRING.patch (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamav-freshclam.service (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamav-milter.conf.sample (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamav.service (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamd.conf (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/freshclam-native.conf (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/freshclam.conf (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/tmpfiles.clamav (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/volatiles.03_clamav (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/rootkits/chkrootkit_0.58b.bb (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/rootkits/files/0001-Fix-building-with-gcc-15.patch (100%)
 rename {recipes-scanners => meta-security/recipes-scanners}/rootkits/files/musl_fix.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/Firejail/firejail/exclude_seccomp_util_compiles.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/Firejail/firejail_0.9.72.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/aircrack-ng/aircrack-ng/0001-Remove-build-directory-reference.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/aircrack-ng/aircrack-ng_1.7.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/chipsec/chipsec_1.13.16.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/cryptmount/cryptmount_6.2.0.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/ding-libs/ding-libs_0.7.0.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/ecryptfs-utils_111.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/0001-avoid-race-condition.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/define_musl_sword_type.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/ecryptfs-utils-CVE-2016-6224.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/ecryptfs.service (100%)
 rename {recipes-security => meta-security/recipes-security}/fscrypt/fscrypt_1.1.0.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/fscryptctl/fscryptctl_1.1.0.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/glome/glome_git.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/google-authenticator-libpam/google-authenticator-libpam_1.11.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/isic/files/configure_fix.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/isic/files/isic-0.07-make.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/isic/files/isic-0.07-netinet.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/isic/isic_0.07.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/krill/files/0001-Disable-abort-on-panic.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/krill/files/0002-Update-crate-dependencies.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/krill/krill-crates.inc (100%)
 rename {recipes-security => meta-security/recipes-security}/krill/krill_0.16.0.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/libgssglue/files/run-ptest (100%)
 rename {recipes-security => meta-security/recipes-security}/libgssglue/libgssglue_0.9.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/ncrack/ncrack/0001-fix-ftbfs-with-OpenSSL-4.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/ncrack/ncrack_0.7.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/opendnssec/files/0001-Fix-implicit-function-declarations.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/opendnssec/files/0001-include-utilities.h.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/opendnssec/files/0002-reorder-header-files-and-include-time.h.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/opendnssec/files/libdns_conf_fix.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/opendnssec/files/libxml2_conf.patch (100%)
 rename {recipes-security => meta-security/recipes-security}/opendnssec/opendnssec_2.1.14.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-chroot-py.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-chroot.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-elf4tmp.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-execstack.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-hidden-exec.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-nodrop-groups.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-sh4errors.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-sh4tmp.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/lib-bin-check.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/rpm-chksec.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/rpm-drop-groups.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/selinux-check-devices.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/files/selinux-ls-unconfined.sh (100%)
 rename {recipes-security => meta-security/recipes-security}/redhat-security/redhat-security_1.0.bb (100%)
 rename {recipes-security => meta-security/recipes-security}/sshguard/sshguard_2.5.1.bb (100%)
 rename {scripts => meta-security/scripts}/ci-cleanup.sh (100%)
 rename {scripts => meta-security/scripts}/upload-error-report (100%)
 create mode 100644 meta-tpm/SECURITY.md
 delete mode 100644 meta-tpm/classes/sanity-meta-tpm.bbclass
 create mode 100644 meta-tpm/conf/fragments/tpm.conf
 create mode 100644 meta-tpm/conf/fragments/tpm2.conf
 create mode 100644 meta-tpm/conf/layervars.conf

-- 
2.56.1

