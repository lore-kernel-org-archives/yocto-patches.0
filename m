Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8201.1796278223004984005
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 22:10:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=FzIfAFPu;
 spf=pass (domain: konsulko.com, ip: 209.85.222.49, mailfrom: scott.murray@konsulko.com)
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-98301b325c4so4230980241.1
        for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 22:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796278222; x=1796883022; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSs38bnoapbkLn2Nop8HDmubzFsti9uS09aQxr6iAt0=;
        b=FzIfAFPu1Za53GY239nPQlY/JatMmwCchTybmzEFLJhCRvR+FHcIhTZN1tNWbJSVBW
         O4S++F6wzUwMhjqpk1Zo/23xMzL8KwSgaptpZ2Zv1X9GXiPlwnME0+VPWIhMokw6PefA
         xeJ1Ah5L1rlJ0gC6YbIbTSkEPkr/QUbaR3JyE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278222; x=1796883022;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FSs38bnoapbkLn2Nop8HDmubzFsti9uS09aQxr6iAt0=;
        b=yAdX9q+lZd3TNYTykvLsEfXly5pXBlq+eHRjQvYsMlygv8zC2LHshRzLUQeFdpY7Q7
         sYFXkyFnNSvKwvCioxG/gFnxDJP/na+wm1CAZYc8g6+HvWn6hu9AQ6n1hS83Z7Ssa0t4
         P24wol5dNiORkE/qAvJ42d4xkaUxoRrcaJo5EKhrDtdISkffeFEW9vTp8TAVyqGKEMof
         oEmhwOsQCxICFQtRBUfnK5qjHi79in2VzHmvUs5FCeIjzi9AlHPA0/MGLaWv2LM2eR/W
         p9MAwEerGVtIHK6AqiT3E5z1cHIMhhLdf+wByh6Ve4bJKWfjnDJPuwWBf44fRqRTEF1a
         +a/A==
X-Gm-Message-State: APuU4Z+zIHbHVq633/dRstCKr9ArKnd09cjbiezsGZDlJ7BjDogsU8GS
	+ZAbVeSwfHn9NaIyk/i2CGKXFn3t2IA7+wfJJe39QsplUxyMnGjQVRqJQiZHo3CMlRtBgoqLhGw
	QAZx94W0Tpw==
X-Gm-Gg: AZFdTZdmO+EoaGrAM/MQX867ln7XleyUqo2wSpITHJce7J2ysCemP2DQrBB8hrHcWDx
	iTYi2AFGQL1N1EIGuFTIG5zUSLhVu48hROo4F1rF1U+ybdRPbg3rg+3G0k4MY0piy+Kqwwff2f4
	xangU9aNsRUlXs9TArhZkbjiPoWz+8za8NhNHEMamFobLLgqxegpcisGJhkpO3tWw53T+KOT4kz
	oNjN3VyhKdU2qn5Ununt4R9V5df1Q+3+5jcpyN5lxxZhWpuquiwqgJ2EzZ8f48INiSXcFKFHQGz
	3OG6J2hQd6klU/r7pSGVd7LlbHtqaHvL6Hljqs/ZqyZ5JGyZpLZsHaQFeiZmtjcIWBBvxu3t1cl
	Tw+213wvJsURvf2B6qCbSDoM8+Uoclamgm2+vVGt08oq4j2TifguBf8eiznVOaaX+XlvfAfWaMD
	vBewYd170epPMcPEecLWNhWDyGvCd6+kInEdvvHg1IP5cV0QCG46O4qeqCB0KGDDLusNYMMna4+
	r6cl1k+dGRdhTXbn+4lEwdcelpwsq3JulQMepJjf3T9fFSIPCfW+Ty9FJn8U+FlIxbf6qTCmG6e
	qDL9/6LaDlUBjGVmFeWJmkLzzagrAhJIXPWRMecOC5xNQWSZUTrh6ddv8iKfRrTzmxrRNuqUO72
	mnr6YIXMiiH/C1TF1aVUMkS+JlFiE6O61hl1imy3shig/JeMuuNqdibg=
X-Received: by 2002:a05:6122:338d:b0:5ea:bfba:f540 with SMTP id 71dfb90a1353d-5ee8adf0e25mr30951677e0c.1.1796278221316;
        Wed, 02 Dec 2026 22:10:21 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99ef5ab0a98sm8332416241.0.2026.12.02.22.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:10:20 -0800 (PST)
Date: Thu, 3 Dec 2026 01:10:20 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>, 
    Marta Rybczynska <marta.rybczynska@ygreky.com>
Subject: Re: [yocto-patches] [meta-security][RFC][PATCH 0/3] Updates for new
 layer format
In-Reply-To: <18EDA92E95600242.2376827@lists.yoctoproject.org>
Message-ID: <3ed2d2c2-6289-25ad-8ce0-a97830687d5e@konsulko.com>
References: <18EDA92E95600242.2376827@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 06:10:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5652

On Thu, 3 Dec 2026, Scott Murray via yocto-patches wrote:

> I have done an initial attempt at updating things for the new
> layer format on top of initial work by Jose and Marta, and am
> sending this out in advance of getting it fully through CI as
> there are a couple of things that may be contentious that I
> would like input on.

I just realized I forgot to mention, these are also on the
master-next branch in meta-security if you want to grab them
to look at / test that way.

> They are mentioned in the description of
> my RFC patch, but I will mention them here:
> - Layer names for the layers other than meta-security have
>   been changed to meta-security-* (e.g. meta-security-tpm) to
>   match what has been done in meta-openembedded.  This seems
>   reasonable to me since LAYERDEPENDS will already need
>   updating everywhere, and it aligns with the expectations
>   that have been set by meta-openembedded.
> - The nagging for setting DISTRO_FEATURES has not been
>   reimplemented (yet).  Richard has outlined how this can now
>   be done by recommending a configuration fragment, but I have
>   not yet done so since I'm curious if people actually find
>   the behavior useful or not...
>
> Please weigh in on those if you have an opinion, or if you see
> something else in the RFC change that does not seem correct.
> If you are a meta-integrity user and want to get it fixed up
> quicker, help there would be appreciated.  As well, please
> note that I am in Japan nominally on vacation until Monday,
> and I believe Marta is either in transit to Japan, or shortly
> will be, so replies from us might arrive at odd hours until
> after OSS Japan next week.
>
> Thanks,
>
> Scott
>
>
> Changes:
>
> Jose Quaresma (1):
>   Move meta-security main layer into a sub-layer
>
> Marta Rybczynska (1):
>   README.md: update links
>
> Scott Murray (1):
>   RFC: Updates for new layer format
>
>  README.md                                     | 12 +++----
>  conf/layer.conf                               | 31 ----------------
>  kas/kas-security-base.yml                     |  2 +-
>  meta-hardening/conf/layer.conf                | 18 ++++------
>  meta-hardening/conf/layervars.conf            |  3 ++
>  meta-integrity/conf/layer.conf                | 35 ++++++-------------
>  meta-integrity/conf/layervars.conf            |  3 ++
>  meta-parsec/conf/layer.conf                   | 19 ++++------
>  meta-parsec/conf/layervars.conf               |  3 ++
>  .../classes}/aide-base.bbclass                |  0
>  .../classes}/aide-db-init.bbclass             |  0
>  .../classes}/check_security.bbclass           |  0
>  .../classes}/dm-verity-img.bbclass            |  0
>  .../classes}/sanity-meta-security.bbclass     |  0
>  .../include/maintainers-meta-security.inc     |  0
>  meta-security/conf/layer.conf                 | 11 ++++++
>  meta-security/conf/layervars.conf             |  3 ++
>  .../packagegroup-core-security.bbappend       |  0
>  .../sssd/files/drop_ntpdate_chk.patch         |  0
>  .../sssd/files/fix-ldblibdir.patch            |  0
>  .../recipes-security/sssd/files/fix_gid.patch |  0
>  .../sssd/files/musl_fixup.patch               |  0
>  .../recipes-security/sssd/files/no_gen.patch  |  0
>  .../recipes-security/sssd/files/sssd.conf     |  0
>  .../recipes-security/sssd/sssd_2.13.2.bb      |  0
>  .../packagegroup-core-security.bbappend       |  0
>  .../checksecurity/checksecurity_2.0.16.bb     |  0
>  ...k-setuid-use-more-portable-find-args.patch |  0
>  .../bastille/bastille_3.2.1.bb                |  0
>  .../recipes-security/bastille/files/API.pm    |  0
>  .../bastille/files/AccountPermission.pm       |  0
>  .../bastille/files/FileContent.pm             |  0
>  .../bastille/files/HPSpecific.pm              |  0
>  .../bastille/files/Miscellaneous.pm           |  0
>  .../bastille/files/ServiceAdmin.pm            |  0
>  .../files/accept_os_flag_in_backend.patch     |  0
>  .../bastille/files/allow_os_with_assess.patch |  0
>  .../bastille/files/call_output_config.patch   |  0
>  .../recipes-security/bastille/files/config    |  0
>  .../bastille/files/do_not_apply_config.patch  |  0
>  .../bastille/files/edit_usage_message.patch   |  0
>  .../bastille/files/find_existing_config.patch |  0
>  .../files/fix_missing_use_directives.patch    |  0
>  .../files/fix_number_of_modules.patch         |  0
>  .../bastille/files/fix_version_parse.patch    |  0
>  .../files/fixed_defined_warnings.patch        |  0
>  .../files/organize_distro_discovery.patch     |  0
>  ...emove_questions_text_file_references.patch |  0
>  .../bastille/files/set_required_questions.py  |  0
>  .../bastille/files/simplify_B_place.patch     |  0
>  .../files/upgrade_options_processing.patch    |  0
>  .../nikto/files/location.patch                |  0
>  .../recipes-security/nikto/nikto_2.1.6.bb     |  0
>  .../packagegroup-core-security.bbappend       |  0
>  .../python/python3-flask-script_2.0.6.bb      |  0
>  .../python/python3-json2html_1.3.0.bb         |  0
>  ...yncore-support-optional-for-Python-3.patch |  0
>  .../python/python3-pyinotify_0.9.6.bb         |  0
>  .../python/python3-segno_1.5.2.bb             |  0
>  .../python/python3-xmldiff_2.7.0.bb           |  0
>  .../python/python3-yamlpath_3.8.2.bb          |  0
>  ...ao.unittest.TestRunner-for-ptest-out.patch |  0
>  .../recipes-security/fail2ban/files/initd     |  0
>  .../recipes-security/fail2ban/files/run-ptest |  0
>  .../fail2ban/python3-fail2ban_git.bb          |  0
>  .../mfa/python3-privacyidea_3.9.1.bb          |  0
>  .../python/python3-oauth2client_4.1.3.bb      |  0
>  .../files}/wic/beaglebone-yocto-verity.wks.in |  0
>  .../wic/systemd-bootdisk-dmverity-hash.wks.in |  0
>  .../wic/systemd-bootdisk-dmverity.wks.in      |  0
>  .../lib}/oeqa/runtime/cases/aide.py           |  0
>  .../lib}/oeqa/runtime/cases/apparmor.py       |  0
>  .../lib}/oeqa/runtime/cases/checksec.py       |  0
>  .../lib}/oeqa/runtime/cases/clamav.py         |  0
>  .../lib}/oeqa/runtime/cases/firejail.py       |  0
>  .../lib}/oeqa/runtime/cases/openscap.py       |  0
>  .../lib}/oeqa/runtime/cases/samhain.py        |  0
>  .../lib}/oeqa/runtime/cases/smack.py          |  0
>  .../lib}/oeqa/runtime/cases/sssd.py           |  0
>  .../lib}/oeqa/runtime/cases/suricata.py       |  0
>  .../lib}/oeqa/selftest/cases/cvechecker.py    |  0
>  .../recipes-compliance}/lynis/lynis_3.1.7.bb  |  0
>  ...ix-installation-directory-for-system.patch |  0
>  ...Python-2-C-API-macros-for-SWIG-4.5.0.patch |  0
>  .../openscap/openscap_1.4.4.bb                |  0
>  .../scap-security-guide/files/run_eval.sh     |  0
>  .../scap-security-guide_0.1.81.bb             |  0
>  .../images/dm-verity-image-initramfs.bb       |  0
>  .../images/security-build-image.bb            |  0
>  .../images/security-client-image.bb           |  0
>  .../images/security-server-image.bb           |  0
>  .../images/security-test-image.bb             |  0
>  .../initramfs-framework-dm/dmverity           |  0
>  .../initrdscripts/initramfs-framework.inc     |  0
>  .../initramfs-framework_1.0.bbappend          |  0
>  .../packagegroup-core-security.bb             |  0
>  .../aide/aide/0001-Fixes-build-issues.patch   |  0
>  .../recipes-ids}/aide/aide/aide.conf          |  0
>  .../recipes-ids}/aide/aide_0.19.5.bb          |  0
>  .../crowdsec/crowdsec-go-mods.inc             |  0
>  .../crowdsec/crowdsec-licenses.inc            |  0
>  .../recipes-ids}/crowdsec/crowdsec_1.8.2.bb   |  0
>  ...Makefile-drop-running-scrips-install.patch |  0
>  .../0002-Makefile-don-t-set-uid-gid.patch     |  0
>  .../files/0003-Add-OpenSSL-4.0-support.patch  |  0
>  .../recipes-ids}/ossec/ossec-hids_4.3.0.bb    |  0
>  ...t-output-to-match-Automake-standards.patch |  0
>  ...0001-Hash-fix-for-MIPS64-and-AARCH64.patch |  0
>  .../0002-Make-samhainrc-OE-friendly.patch     |  0
>  ...03-fix-real-path-for-some-files-dirs.patch |  0
>  ...et-the-PID-Lock-path-for-samhain.pid.patch |  0
>  ...5-Fix-sha256-for-big-endian-machines.patch |  0
>  .../0006-configure-add-option-for-ps.patch    |  0
>  ...-avoid-searching-host-for-postgresql.patch |  0
>  ...ariable-for-compiling-samhain_setpwd.patch |  0
>  ...0009-fix-build-with-new-version-attr.patch |  0
>  ...-initializer-element-is-not-constant.patch |  0
>  ...host-since-we-are-doing-cross-compil.patch |  0
>  .../0012-Don-t-expose-configure-args.patch    |  0
>  ...-set-SetLockfilePath-to-run-yule.pid.patch |  0
>  .../recipes-ids}/samhain/files/run-ptest      |  0
>  .../samhain/files/samhain-client.default      |  0
>  .../samhain/files/samhain-client.init         |  0
>  .../samhain/files/samhain-server-volatiles    |  0
>  .../files/samhain-server-volatiles.conf       |  0
>  .../samhain/files/samhain-server.default      |  0
>  .../samhain/files/samhain-server.init         |  0
>  .../samhain/files/samhain-standalone.default  |  0
>  .../samhain/files/samhain-standalone.init     |  0
>  .../samhain/files/samhain.service             |  0
>  .../recipes-ids}/samhain/samhain-client.bb    |  0
>  .../recipes-ids}/samhain/samhain-server.bb    |  0
>  .../samhain/samhain-standalone.bb             |  0
>  .../recipes-ids}/samhain/samhain.inc          |  0
>  ...kefile-from-using-its-own-rust-steps.patch |  0
>  .../recipes-ids}/suricata/files/run-ptest     |  0
>  .../suricata/files/suricata.service           |  0
>  .../recipes-ids}/suricata/files/suricata.yaml |  0
>  .../suricata/files/tmpfiles.suricata          |  0
>  .../suricata/files/volatiles.03_suricata      |  0
>  .../suricata/python3-suricata-update_1.3.8.bb |  0
>  .../recipes-ids}/suricata/suricata-crates.inc |  0
>  .../recipes-ids}/suricata/suricata.inc        |  0
>  .../recipes-ids}/suricata/suricata_8.0.8.bb   |  0
>  .../recipes-kernel}/linux/files/lkrg.cfg      |  0
>  .../recipes-kernel}/linux/files/lkrg.scc      |  0
>  .../linux/linux-yocto-rt_%.bbappend           |  0
>  .../linux/linux-yocto_%.bbappend              |  0
>  .../linux/linux-yocto_security.inc            |  0
>  .../recipes-kernel}/lkrg/lkrg-module_0.9.7.bb |  0
>  .../recipes-mac}/AppArmor/apparmor_4.0.3.bb   |  0
>  ...x-hardcoded-installation-directories.patch |  0
>  ...1-Makefile.am-suppress-perllocal.pod.patch |  0
>  .../0001-fail.py-handle-missing-cgitb.patch   |  0
>  .../files/crosscompile_perl_bindings.patch    |  0
>  .../recipes-mac}/AppArmor/files/run-ptest     |  0
>  .../recipes-mac}/ccs-tools/README             |  0
>  .../ccs-tools/ccs-tools_1.8.14.bb             |  0
>  .../recipes-mac}/smack/mmap-smack-test/mmap.c |  0
>  .../recipes-mac}/smack/mmap-smack-test_1.0.bb |  0
>  .../recipes-mac}/smack/smack-test/notroot.py  |  0
>  .../smack-test/smack_test_file_access.sh      |  0
>  .../test_privileged_change_self_label.sh      |  0
>  .../smack/smack-test/test_smack_onlycap.sh    |  0
>  .../recipes-mac}/smack/smack-test_1.0.bb      |  0
>  .../recipes-mac}/smack/smack/run-ptest        |  0
>  .../smack/smack_generator_make_fixup.patch    |  0
>  .../recipes-mac}/smack/smack_1.3.1.bb         |  0
>  .../smack/tcp-smack-test/tcp_client.c         |  0
>  .../smack/tcp-smack-test/tcp_server.c         |  0
>  .../tcp-smack-test/test_smack_tcp_sockets.sh  |  0
>  .../recipes-mac}/smack/tcp-smack-test_1.0.bb  |  0
>  .../udp-smack-test/test_smack_udp_sockets.sh  |  0
>  .../smack/udp-smack-test/udp_client.c         |  0
>  .../smack/udp-smack-test/udp_server.c         |  0
>  .../recipes-mac}/smack/udp-smack-test_1.0.bb  |  0
>  .../perl/files/libwhisker2.patch              |  0
>  .../recipes-perl}/perl/lib-perl_0.63.bb       |  0
>  .../perl/libwhisker2-perl_2.5.bb              |  0
>  .../arpwatch/arpwatch_3.3.bb                  |  0
>  .../arpwatch/files/arpwatch.conf              |  0
>  .../arpwatch/files/arpwatch.default           |  0
>  .../arpwatch/files/arpwatch_init              |  0
>  .../arpwatch/files/host_contam_fix.patch      |  0
>  .../buck-security/buck-security_0.7.bb        |  0
>  .../checksec/checksec_2.6.0.bb                |  0
>  .../clamav/clamav-crates.inc                  |  0
>  .../clamav/clamav-git-crates.inc              |  0
>  .../recipes-scanners}/clamav/clamav_1.5.4.bb  |  0
>  ...ed-OpenSSL-accessors-for-ASN1_STRING.patch |  0
>  .../clamav/files/clamav-freshclam.service     |  0
>  .../clamav/files/clamav-milter.conf.sample    |  0
>  .../clamav/files/clamav.service               |  0
>  .../recipes-scanners}/clamav/files/clamd.conf |  0
>  .../clamav/files/freshclam-native.conf        |  0
>  .../clamav/files/freshclam.conf               |  0
>  .../clamav/files/tmpfiles.clamav              |  0
>  .../clamav/files/volatiles.03_clamav          |  0
>  .../rootkits/chkrootkit_0.58b.bb              |  0
>  .../files/0001-Fix-building-with-gcc-15.patch |  0
>  .../rootkits/files/musl_fix.patch             |  0
>  .../exclude_seccomp_util_compiles.patch       |  0
>  .../Firejail/firejail_0.9.72.bb               |  0
>  ...001-Remove-build-directory-reference.patch |  0
>  .../aircrack-ng/aircrack-ng_1.7.bb            |  0
>  .../chipsec/chipsec_1.13.16.bb                |  0
>  .../cryptmount/cryptmount_6.2.0.bb            |  0
>  .../ding-libs/ding-libs_0.7.0.bb              |  0
>  .../ecryptfs-utils/ecryptfs-utils_111.bb      |  0
>  .../files/0001-avoid-race-condition.patch     |  0
>  .../files/define_musl_sword_type.patch        |  0
>  .../files/ecryptfs-utils-CVE-2016-6224.patch  |  0
>  .../ecryptfs-utils/files/ecryptfs.service     |  0
>  .../fscrypt/fscrypt_1.1.0.bb                  |  0
>  .../fscryptctl/fscryptctl_1.1.0.bb            |  0
>  .../recipes-security}/glome/glome_git.bb      |  0
>  .../google-authenticator-libpam_1.11.bb       |  0
>  .../isic/files/configure_fix.patch            |  0
>  .../isic/files/isic-0.07-make.patch           |  0
>  .../isic/files/isic-0.07-netinet.patch        |  0
>  .../recipes-security}/isic/isic_0.07.bb       |  0
>  .../files/0001-Disable-abort-on-panic.patch   |  0
>  .../0002-Update-crate-dependencies.patch      |  0
>  .../recipes-security}/krill/krill-crates.inc  |  0
>  .../recipes-security}/krill/krill_0.16.0.bb   |  0
>  .../libgssglue/files/run-ptest                |  0
>  .../libgssglue/libgssglue_0.9.bb              |  0
>  .../0001-fix-ftbfs-with-OpenSSL-4.patch       |  0
>  .../recipes-security}/ncrack/ncrack_0.7.bb    |  0
>  ...1-Fix-implicit-function-declarations.patch |  0
>  .../files/0001-include-utilities.h.patch      |  0
>  ...rder-header-files-and-include-time.h.patch |  0
>  .../opendnssec/files/libdns_conf_fix.patch    |  0
>  .../opendnssec/files/libxml2_conf.patch       |  0
>  .../opendnssec/opendnssec_2.1.14.bb           |  0
>  .../redhat-security/files/find-chroot-py.sh   |  0
>  .../redhat-security/files/find-chroot.sh      |  0
>  .../redhat-security/files/find-elf4tmp.sh     |  0
>  .../redhat-security/files/find-execstack.sh   |  0
>  .../redhat-security/files/find-hidden-exec.sh |  0
>  .../files/find-nodrop-groups.sh               |  0
>  .../redhat-security/files/find-sh4errors.sh   |  0
>  .../redhat-security/files/find-sh4tmp.sh      |  0
>  .../redhat-security/files/lib-bin-check.sh    |  0
>  .../redhat-security/files/rpm-chksec.sh       |  0
>  .../redhat-security/files/rpm-drop-groups.sh  |  0
>  .../files/selinux-check-devices.sh            |  0
>  .../files/selinux-ls-unconfined.sh            |  0
>  .../redhat-security/redhat-security_1.0.bb    |  0
>  .../sshguard/sshguard_2.5.1.bb                |  0
>  .../scripts}/ci-cleanup.sh                    |  0
>  .../scripts}/upload-error-report              |  0
>  meta-tpm/conf/layer.conf                      | 31 ++++------------
>  meta-tpm/conf/layervars.conf                  |  3 ++
>  254 files changed, 64 insertions(+), 110 deletions(-)
>  delete mode 100644 conf/layer.conf
>  create mode 100644 meta-hardening/conf/layervars.conf
>  create mode 100644 meta-integrity/conf/layervars.conf
>  create mode 100644 meta-parsec/conf/layervars.conf
>  rename {classes => meta-security/classes}/aide-base.bbclass (100%)
>  rename {classes => meta-security/classes}/aide-db-init.bbclass (100%)
>  rename {classes => meta-security/classes}/check_security.bbclass (100%)
>  rename {classes => meta-security/classes}/dm-verity-img.bbclass (100%)
>  rename {classes => meta-security/classes}/sanity-meta-security.bbclass (100%)
>  rename {conf => meta-security/conf}/distro/include/maintainers-meta-security.inc (100%)
>  create mode 100644 meta-security/conf/layer.conf
>  create mode 100644 meta-security/conf/layervars.conf
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/drop_ntpdate_chk.patch (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/fix-ldblibdir.patch (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/fix_gid.patch (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/musl_fixup.patch (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/no_gen.patch (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/files/sssd.conf (100%)
>  rename {dynamic-layers/networking-layer => meta-security/dynamic-recipes/meta-oe-networking}/recipes-security/sssd/sssd_2.13.2.bb (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-scanners/checksecurity/checksecurity_2.0.16.bb (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-scanners/checksecurity/files/check-setuid-use-more-portable-find-args.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/bastille_3.2.1.bb (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/API.pm (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/AccountPermission.pm (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/FileContent.pm (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/HPSpecific.pm (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/Miscellaneous.pm (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/ServiceAdmin.pm (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/accept_os_flag_in_backend.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/allow_os_with_assess.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/call_output_config.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/config (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/do_not_apply_config.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/edit_usage_message.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/find_existing_config.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_missing_use_directives.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_number_of_modules.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fix_version_parse.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/fixed_defined_warnings.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/organize_distro_discovery.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/remove_questions_text_file_references.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/set_required_questions.py (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/simplify_B_place.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/bastille/files/upgrade_options_processing.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/nikto/files/location.patch (100%)
>  rename {dynamic-layers/meta-perl => meta-security/dynamic-recipes/meta-oe-perl}/recipes-security/nikto/nikto_2.1.6.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-core/packagegroup/packagegroup-core-security.bbappend (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-flask-script_2.0.6.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-json2html_1.3.0.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-pyinotify/0001-Make-asyncore-support-optional-for-Python-3.patch (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-pyinotify_0.9.6.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-segno_1.5.2.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-xmldiff_2.7.0.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-devtools/python/python3-yamlpath_3.8.2.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/0001-fail2ban-use-putao.unittest.TestRunner-for-ptest-out.patch (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/initd (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/files/run-ptest (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/fail2ban/python3-fail2ban_git.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/mfa/python3-privacyidea_3.9.1.bb (100%)
>  rename {dynamic-layers/meta-python => meta-security/dynamic-recipes/meta-oe-python}/recipes-security/python/python3-oauth2client_4.1.3.bb (100%)
>  rename {files => meta-security/files}/wic/beaglebone-yocto-verity.wks.in (100%)
>  rename {files => meta-security/files}/wic/systemd-bootdisk-dmverity-hash.wks.in (100%)
>  rename {files => meta-security/files}/wic/systemd-bootdisk-dmverity.wks.in (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/aide.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/apparmor.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/checksec.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/clamav.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/firejail.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/openscap.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/samhain.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/smack.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/sssd.py (100%)
>  rename {lib => meta-security/lib}/oeqa/runtime/cases/suricata.py (100%)
>  rename {lib => meta-security/lib}/oeqa/selftest/cases/cvechecker.py (100%)
>  rename {recipes-compliance => meta-security/recipes-compliance}/lynis/lynis_3.1.7.bb (100%)
>  rename {recipes-compliance => meta-security/recipes-compliance}/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch (100%)
>  rename {recipes-compliance => meta-security/recipes-compliance}/openscap/files/0002-Replace-removed-Python-2-C-API-macros-for-SWIG-4.5.0.patch (100%)
>  rename {recipes-compliance => meta-security/recipes-compliance}/openscap/openscap_1.4.4.bb (100%)
>  rename {recipes-compliance => meta-security/recipes-compliance}/scap-security-guide/files/run_eval.sh (100%)
>  rename {recipes-compliance => meta-security/recipes-compliance}/scap-security-guide/scap-security-guide_0.1.81.bb (100%)
>  rename {recipes-core => meta-security/recipes-core}/images/dm-verity-image-initramfs.bb (100%)
>  rename {recipes-core => meta-security/recipes-core}/images/security-build-image.bb (100%)
>  rename {recipes-core => meta-security/recipes-core}/images/security-client-image.bb (100%)
>  rename {recipes-core => meta-security/recipes-core}/images/security-server-image.bb (100%)
>  rename {recipes-core => meta-security/recipes-core}/images/security-test-image.bb (100%)
>  rename {recipes-core => meta-security/recipes-core}/initrdscripts/initramfs-framework-dm/dmverity (100%)
>  rename {recipes-core => meta-security/recipes-core}/initrdscripts/initramfs-framework.inc (100%)
>  rename {recipes-core => meta-security/recipes-core}/initrdscripts/initramfs-framework_1.0.bbappend (100%)
>  rename {recipes-core => meta-security/recipes-core}/packagegroup/packagegroup-core-security.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/aide/aide/0001-Fixes-build-issues.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/aide/aide/aide.conf (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/aide/aide_0.19.5.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/crowdsec/crowdsec-go-mods.inc (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/crowdsec/crowdsec-licenses.inc (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/crowdsec/crowdsec_1.8.2.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/ossec/files/0001-Makefile-drop-running-scrips-install.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/ossec/files/0002-Makefile-don-t-set-uid-gid.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/ossec/files/0003-Add-OpenSSL-4.0-support.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/ossec/ossec-hids_4.3.0.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0001-Format-test-output-to-match-Automake-standards.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0001-Hash-fix-for-MIPS64-and-AARCH64.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0002-Make-samhainrc-OE-friendly.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0003-fix-real-path-for-some-files-dirs.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0004-Set-the-PID-Lock-path-for-samhain.pid.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0005-Fix-sha256-for-big-endian-machines.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0006-configure-add-option-for-ps.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0007-configure.ac-avoid-searching-host-for-postgresql.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0008-Add-LDFLAGS-variable-for-compiling-samhain_setpwd.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0009-fix-build-with-new-version-attr.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0010-Fix-initializer-element-is-not-constant.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0011-not-run-test-on-host-since-we-are-doing-cross-compil.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0012-Don-t-expose-configure-args.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/0013-yulerc-set-SetLockfilePath-to-run-yule.pid.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/run-ptest (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-client.default (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-client.init (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server-volatiles (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server-volatiles.conf (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server.default (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-server.init (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-standalone.default (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain-standalone.init (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/files/samhain.service (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain-client.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain-server.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain-standalone.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/samhain/samhain.inc (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/files/0001-Skip-pkg-Makefile-from-using-its-own-rust-steps.patch (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/files/run-ptest (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/files/suricata.service (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/files/suricata.yaml (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/files/tmpfiles.suricata (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/files/volatiles.03_suricata (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/python3-suricata-update_1.3.8.bb (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/suricata-crates.inc (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/suricata.inc (100%)
>  rename {recipes-ids => meta-security/recipes-ids}/suricata/suricata_8.0.8.bb (100%)
>  rename {recipes-kernel => meta-security/recipes-kernel}/linux/files/lkrg.cfg (100%)
>  rename {recipes-kernel => meta-security/recipes-kernel}/linux/files/lkrg.scc (100%)
>  rename {recipes-kernel => meta-security/recipes-kernel}/linux/linux-yocto-rt_%.bbappend (100%)
>  rename {recipes-kernel => meta-security/recipes-kernel}/linux/linux-yocto_%.bbappend (100%)
>  rename {recipes-kernel => meta-security/recipes-kernel}/linux/linux-yocto_security.inc (100%)
>  rename {recipes-kernel => meta-security/recipes-kernel}/lkrg/lkrg-module_0.9.7.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/AppArmor/apparmor_4.0.3.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/0001-Makefile-fix-hardcoded-installation-directories.patch (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/0001-Makefile.am-suppress-perllocal.pod.patch (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/0001-fail.py-handle-missing-cgitb.patch (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/crosscompile_perl_bindings.patch (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/AppArmor/files/run-ptest (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/ccs-tools/README (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/ccs-tools/ccs-tools_1.8.14.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/mmap-smack-test/mmap.c (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/mmap-smack-test_1.0.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/notroot.py (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/smack_test_file_access.sh (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/test_privileged_change_self_label.sh (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test/test_smack_onlycap.sh (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack-test_1.0.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack/run-ptest (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack/smack_generator_make_fixup.patch (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/smack_1.3.1.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test/tcp_client.c (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test/tcp_server.c (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test/test_smack_tcp_sockets.sh (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/tcp-smack-test_1.0.bb (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test/test_smack_udp_sockets.sh (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test/udp_client.c (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test/udp_server.c (100%)
>  rename {recipes-mac => meta-security/recipes-mac}/smack/udp-smack-test_1.0.bb (100%)
>  rename {recipes-perl => meta-security/recipes-perl}/perl/files/libwhisker2.patch (100%)
>  rename {recipes-perl => meta-security/recipes-perl}/perl/lib-perl_0.63.bb (100%)
>  rename {recipes-perl => meta-security/recipes-perl}/perl/libwhisker2-perl_2.5.bb (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/arpwatch_3.3.bb (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/arpwatch.conf (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/arpwatch.default (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/arpwatch_init (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/arpwatch/files/host_contam_fix.patch (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/buck-security/buck-security_0.7.bb (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/checksec/checksec_2.6.0.bb (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/clamav-crates.inc (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/clamav-git-crates.inc (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/clamav_1.5.4.bb (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/0001-Use-non-deprecated-OpenSSL-accessors-for-ASN1_STRING.patch (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamav-freshclam.service (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamav-milter.conf.sample (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamav.service (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/clamd.conf (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/freshclam-native.conf (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/freshclam.conf (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/tmpfiles.clamav (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/clamav/files/volatiles.03_clamav (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/rootkits/chkrootkit_0.58b.bb (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/rootkits/files/0001-Fix-building-with-gcc-15.patch (100%)
>  rename {recipes-scanners => meta-security/recipes-scanners}/rootkits/files/musl_fix.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/Firejail/firejail/exclude_seccomp_util_compiles.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/Firejail/firejail_0.9.72.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/aircrack-ng/aircrack-ng/0001-Remove-build-directory-reference.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/aircrack-ng/aircrack-ng_1.7.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/chipsec/chipsec_1.13.16.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/cryptmount/cryptmount_6.2.0.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/ding-libs/ding-libs_0.7.0.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/ecryptfs-utils_111.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/0001-avoid-race-condition.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/define_musl_sword_type.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/ecryptfs-utils-CVE-2016-6224.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/ecryptfs-utils/files/ecryptfs.service (100%)
>  rename {recipes-security => meta-security/recipes-security}/fscrypt/fscrypt_1.1.0.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/fscryptctl/fscryptctl_1.1.0.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/glome/glome_git.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/google-authenticator-libpam/google-authenticator-libpam_1.11.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/isic/files/configure_fix.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/isic/files/isic-0.07-make.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/isic/files/isic-0.07-netinet.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/isic/isic_0.07.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/krill/files/0001-Disable-abort-on-panic.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/krill/files/0002-Update-crate-dependencies.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/krill/krill-crates.inc (100%)
>  rename {recipes-security => meta-security/recipes-security}/krill/krill_0.16.0.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/libgssglue/files/run-ptest (100%)
>  rename {recipes-security => meta-security/recipes-security}/libgssglue/libgssglue_0.9.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/ncrack/ncrack/0001-fix-ftbfs-with-OpenSSL-4.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/ncrack/ncrack_0.7.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/opendnssec/files/0001-Fix-implicit-function-declarations.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/opendnssec/files/0001-include-utilities.h.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/opendnssec/files/0002-reorder-header-files-and-include-time.h.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/opendnssec/files/libdns_conf_fix.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/opendnssec/files/libxml2_conf.patch (100%)
>  rename {recipes-security => meta-security/recipes-security}/opendnssec/opendnssec_2.1.14.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-chroot-py.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-chroot.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-elf4tmp.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-execstack.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-hidden-exec.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-nodrop-groups.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-sh4errors.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/find-sh4tmp.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/lib-bin-check.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/rpm-chksec.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/rpm-drop-groups.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/selinux-check-devices.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/files/selinux-ls-unconfined.sh (100%)
>  rename {recipes-security => meta-security/recipes-security}/redhat-security/redhat-security_1.0.bb (100%)
>  rename {recipes-security => meta-security/recipes-security}/sshguard/sshguard_2.5.1.bb (100%)
>  rename {scripts => meta-security/scripts}/ci-cleanup.sh (100%)
>  rename {scripts => meta-security/scripts}/upload-error-report (100%)
>  create mode 100644 meta-tpm/conf/layervars.conf
>
>
