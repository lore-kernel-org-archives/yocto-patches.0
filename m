Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27378.1796021007825790505
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ONDGRtW7;
 spf=pass (domain: konsulko.com, ip: 209.85.221.43, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5439236f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021006; x=1796625806; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWoGadUyeWa+QCNxqVglN0Jq2yp448q/qaRyeGNUApM=;
        b=ONDGRtW7S9LVZmkQqtugda4HeLMJsdLyDkV3hTSGRb69LuqfCl79I6UJNic+IEMqIO
         bM4SOy/5WuK9xB9ZLigiQkEsXSlvXHq5GIzDgWLe3TqWVIjJnVugvyh5nlg/zK+ucmrm
         gKlikoToJsWzoBo5c0twkkImww4+/MDnnrZu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021006; x=1796625806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LWoGadUyeWa+QCNxqVglN0Jq2yp448q/qaRyeGNUApM=;
        b=D8e80eKrcDUrMH4i+rDHqHKnPOLbRTSQghUI4REmU86U6FLehkuLKTyDdVZloDmLj6
         rpnCax6D2Up3ChlPxt6noTNQnvQUHeiAPL5mzxQlBDuGw68gG9w96hIktpwgx8+0hRGD
         o/mkKynK7SIltoREIXgX9KbKWvpVvK8OqAIPg1Z7Vl2pedPNLMaFYAwKTSGm/AoZ2PyF
         SsZUnLc90gkD7D9bMYlcBTO8RGgRogJ8z2qRds55OaviIudoQ9dndGbj/yvFIgDZOAZ3
         f7TO8TDpvh2iZ4f7XGegYhUY6O+C5mb3Ijdo79K4ikCA0Vv2yHToscIrntU7HWW25WpY
         lRmA==
X-Gm-Message-State: APuU4Z9fnayd4sqKGWMyl7oUP7E+pba97on0qJ8popcWOtU+W/igQY4K
	++16eSy6kwF7COQAvKi17WPMCf/99O0Xji3nc2QpapTW/Xrv4vQY6cUXBwpbuzHCK4+n12jqxaH
	BGz54Nck=
X-Gm-Gg: AZFdTZehkfLQJSQB2mYY/hjVdSaJ8S10d7zv5yr54AlicKgBbnEQSNXzUj777yhJ2Mv
	Gr4nK/BEwpqJXuz+grfN20+vyYiLJe8djyC1rBZA+1/MJs7I30rERwY6JQOnaompKJeWXcR51Ye
	e1BmY9bM/4gOhdZEwdkz5spEVWSLy+zC5Q+ota8rfWqz2iF36KCKbNx0fU7HXsI5eDMTyfG6JNK
	Wz0VpKA5ZqjNsJ8b65FVl2NI+3vCkNXFlAoXEjFkZNjQYP1JDZ9g+Ev2SFKYF23Vzo4cUBJi9ej
	zR8AhJxjSmlzFkLy40luX1mT8RxTmoojbk3z37Rz60jlVcwyM1C2R17dBZtuVkUl4KiXzO+RDiy
	Kn4u65TEWyeCCgaHA3ONnwN1lup0+5GnKq8wv62hKGZYh90DsnsiV4Gg5wp7/RbixYyCRrB+EIr
	msuamKkrCrhKa2czSJJBpZEYbKX387EQqeUou3kWxjG0NQsFTbaqRCZBBMbmegys54jL4Jb3pkI
	SHwAyKZdmARkRMlycgDsKcYCs6yeZZuDMzdlwYOKo+UfeaxyPDbVCH2r/kFxF4V4Namhn5cSnYc
	ZeP6sZaEa5LJ8zByYyaxHN7Htu8IDXn9KmANtdoFsQTkV+P7AhQrYrHRpUFRSRG5zzz6eIZkcod
	WkKpRqEA8ipIwOpbsDZ8BMhuAf1ix5hOzsp22f1vGWezffoQmT2I=
X-Received: by 2002:a05:6000:2501:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4ac45921a1cmr58760446f8f.18.1796021005393;
        Sun, 29 Nov 2026 22:43:25 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.24
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:24 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 00/27] Assorted updates 11/30
Date: Mon, 30 Nov 2026 08:42:45 +0200
Message-ID: <cover.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:28 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5600
Content-Type: text/plain; charset="utf-8"

This series is a mix of backports of package upgrades and build
fixes.  I believe the upgrades of sssd and suricata cover what a
couple of recent(ish) contributions were aiming for.  I have pushed
these changes to scarthgap-next, and plan to merge them by Wednesday,
Dec. 2, if there are no objections.

Some notes:
- I've mostly focused on actively maintained packages that are
  relatively self-contained and/or that people have been steadily
  contributing changes for.  This does result in a bit of leaning
  towards intrusion detection / scanning tools.
- crowdsec is a bit of an exception.  The recipe was broken for
  a while before scarthgap was released, and the newer fixed recipes
  in wrynose and later are not a clean backport due to differences
  in Go support.  No one has yet contributed or asked for fixing
  it in scarthgap, if you happen to absolutely need it, or have a
  working scarthgap level recipe for it, please reach out.
- I bumped swtpm to latest 0.8.x in addition to backporting a
  couple of contributed recipe fixes that were requested.
  There look to be some non-trivial functional/API changes in
  0.9.x/0.10.x.  If you happen to have a strong need for 0.10.x
  on scarthgap, please speak up.
- I have not touched tpm2-tss or the associated tpm2-pytss Python
  module in this go around, as things get messy with dependencies
  quickly.  If you have a strong need for a newer version on scarthgap
  and are in a position to assist, please reach out.
- I did squash some updates from myself to reduce the number of
  patches, but have for the most part kept contributions from
  others as their own patches to hopefully give a more readable
  commit history.

Scott


Changes:

Armin Kuster (1):
  aide: update to latest stable.

Clayton Casciato (6):
  suricata: drop deprecated nss, nspr PACKAGECONFIGs
  suricata: drop trailing whitespace
  suricata: update PACKAGECONFIG[jansson] option to required
  suricata: add PACKAGECONFIG[seccomp] - MemoryDenyWriteExecute
  suricata: improve PACKAGECONFIG[unittests] control
  suricata: update 7.0.13 -> 8.0.4

Esa Jaaskela (1):
  aide: Fix unstable install task hash

Niranjan Reddy Mekala (1):
  swtpm: backport sysusers and tmpfiles support

Scott Murray (12):
  glome: update branch name
  swtpm: Add missing useradd inherit
  dm-verity-image-initramfs: Fix IMAGE_PREPROCESS_COMMAND
  parsec-tool: Fix building with Rust 1.100
  suricata: upgrade 8.0.4 -> 8.0.8
  suricata: drop oe_cargo_build usage
  ding-libs: Update SRC_URI
  sssd: Upgrade 2.9.7 -> 2.9.10
  lynis: upgrade 3.1.6 -> 3.1.7
  openscap: Upgrade 1.3.10 -> 1.3.16
  aide: Upgrade to 0.19.3
  aide: upgrade 0.19.3 -> 0.19.5

Tim Orling (1):
  swtpm: upgrade 0.8.1 -> 0.8.2

Yi Zhao (4):
  openscap: upgrade 1.3.9 -> 1.3.10
  openscap: fix PACKAGECONFIG[remediate_service]
  scap-security-guide: Upgrade 0.1.71 -> 0.1.81
  scap-security-guide: disable ptest

jason.lau (1):
  aide: fix pkg_postinst_ontarget shell script

 classes/aide-db-init.bbclass                  |   11 +-
 .../sssd/files/CVE-2025-11561.patch           |   50 -
 .../sssd/{sssd_2.9.7.bb => sssd_2.9.10.bb}    |    3 +-
 .../0001-Update-picky-asn1-x509-version.patch |   47 +
 .../parsec-tool/parsec-tool-crates.inc        |    4 +-
 .../parsec-tool/parsec-tool_0.7.0.bb          |    1 +
 ...ll-sysusers.d-and-tmpfiles.d-configs.patch |   89 +
 ...2-swtpm-sync-sysuser.d-with-tpm2-tss.patch |   29 +
 .../swtpm/{swtpm_0.8.1.bb => swtpm_0.8.2.bb}  |   13 +-
 .../lynis/{lynis_3.1.6.bb => lynis_3.1.7.bb}  |    2 +-
 ...ix-installation-directory-for-system.patch |   29 +
 .../{openscap_1.3.9.bb => openscap_1.3.16.bb} |   19 +-
 .../scap-security-guide/files/run-ptest       |    7 -
 .../scap-security-guide_0.1.71.bb             |   92 -
 .../scap-security-guide_0.1.81.bb             |   48 +
 .../images/dm-verity-image-initramfs.bb       |    2 +-
 .../aide/aide/0001-Fixes-build-issues.patch   |   37 +
 .../aide/{aide_0.17.4.bb => aide_0.19.5.bb}   |   34 +-
 ...kefile-from-using-its-own-rust-steps.patch |   36 +-
 recipes-ids/suricata/files/suricata.service   |    1 +
 recipes-ids/suricata/libhtp_0.5.52.bb         |   27 -
 recipes-ids/suricata/suricata-crates.inc      | 2960 ++++++++++++++---
 .../{suricata_7.0.13.bb => suricata_8.0.8.bb} |   79 +-
 recipes-security/ding-libs/ding-libs_0.6.1.bb |   12 +
 recipes-security/glome/glome_git.bb           |    2 +-
 recipes-security/libdhash/ding-libs_0.6.1.bb  |   12 -
 26 files changed, 2892 insertions(+), 754 deletions(-)
 delete mode 100644 dynamic-layers/networking-layer/recipes-security/sssd/files/CVE-2025-11561.patch
 rename dynamic-layers/networking-layer/recipes-security/sssd/{sssd_2.9.7.bb => sssd_2.9.10.bb} (98%)
 create mode 100644 meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch
 create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0001-swtpm-install-sysusers.d-and-tmpfiles.d-configs.patch
 create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0002-swtpm-sync-sysuser.d-with-tpm2-tss.patch
 rename meta-tpm/recipes-tpm/swtpm/{swtpm_0.8.1.bb => swtpm_0.8.2.bb} (82%)
 rename recipes-compliance/lynis/{lynis_3.1.6.bb => lynis_3.1.7.bb} (96%)
 create mode 100644 recipes-compliance/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch
 rename recipes-compliance/openscap/{openscap_1.3.9.bb => openscap_1.3.16.bb} (84%)
 delete mode 100644 recipes-compliance/scap-security-guide/files/run-ptest
 delete mode 100644 recipes-compliance/scap-security-guide/scap-security-guide_0.1.71.bb
 create mode 100644 recipes-compliance/scap-security-guide/scap-security-guide_0.1.81.bb
 create mode 100644 recipes-ids/aide/aide/0001-Fixes-build-issues.patch
 rename recipes-ids/aide/{aide_0.17.4.bb => aide_0.19.5.bb} (66%)
 delete mode 100644 recipes-ids/suricata/libhtp_0.5.52.bb
 rename recipes-ids/suricata/{suricata_7.0.13.bb => suricata_8.0.8.bb} (64%)
 create mode 100644 recipes-security/ding-libs/ding-libs_0.6.1.bb
 delete mode 100644 recipes-security/libdhash/ding-libs_0.6.1.bb

-- 
2.47.3

