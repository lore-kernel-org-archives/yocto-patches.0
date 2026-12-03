Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8341.1796278571754703302
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 22:16:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=f6oKzuV0;
 spf=pass (domain: konsulko.com, ip: 209.85.221.180, mailfrom: scott.murray@konsulko.com)
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5edf97136aaso8207498e0c.2
        for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 22:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796278571; x=1796883371; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rI8eW8Zvr+PuIZxNDOkctvkm4ElYjjOjFcd4av7pm8k=;
        b=f6oKzuV0bF7TVX8SO0NtkceTmFYtaEmOUnxV9DOZfAX+7ib5EBcVsE+Yk5Fasphf08
         0whxJCB9MpwEAeg1JO2PQ985gHhz2HeapjiaAaVHHEly3ymfmMsVbtA3bhvQi6qIPqja
         eLB2iUVdKZdVD1JHnmM0Lx5jr/hGIVsBncc9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278571; x=1796883371;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rI8eW8Zvr+PuIZxNDOkctvkm4ElYjjOjFcd4av7pm8k=;
        b=JypevBapMQxy+wiAE+RsvmQf9kJUr4QtbJNTHVtxKb7JOkLeM9Hmka9uuhgpFJU3YT
         np7LdPBDLcv5YpFaYlIypc8lpAS0U6TeX5Ij2SFlRl8hli/B0VzCbryI0w4nPtl1FkOF
         g83BAsvPIrQyCqFv75YFqOCNtgEq33NTq1Qe1KaEcnq3v/dZ9DiHOp5ieGd8OI/lcoTX
         5egpDR3KYJa84EIZsZUEGgG2vvtsoOke6gFWl7R3WnE5SXH/LYdfVe1rt26NJZn9pNpc
         Lkvwofj91KWZdzCjTFmXqiaWM0BS5F0XopzDIoPqR32INr/lNp0Bfm5Va+sLdad0cAf3
         BhGg==
X-Gm-Message-State: APuU4Z+mvYQyytnzXhzJR0xHfxNtFTyFfMRDJymPEIv9co7APO5dxRUB
	sooOH2HNfYNx7/zNzSLhdcXtm0lsrPsz0D6gkFlIDjqHfz/lL/qOJnCaM+ZrBxcMr2tNU6Tp7i7
	fyMbe1sL8BQ==
X-Gm-Gg: AZFdTZeLIxCnVRc8UwqMlZMzpL3ygAGM0//yqO6dv17ubMj4Yoi2AQTmWGZDpupe/Fi
	OJRLQ4xzfHEdKmkPFQYe7YUQPrfJK2wOloeCzjn4tfKE3+IScIeDBuKHEK1bAWlrB1qzrVHCJSm
	ez1UbqIaLHZPoidbXvC4BsN1v+9vmC39XmicKc5X5TWUC0GASSEOrmZDq5/pNVphFiES7BzAkc1
	sS1yQCFUH4AxeW+qZt0Ulip/6pWNJ82vDkbekH4KK1gdFn2SUG2AxSqbsA7BK2YXROHqByDxxWN
	udqbcOVay6oAakMEUthRoyC8QqpyNarNgJUfhMMYNWjn2Pz4fr2IBMph4N0xMroKGAJKRVEtLEE
	ZZgurvJPyPukRxVvRAvUm0teDF4kK40OXojrIhX6BgR4jWtH2n1gnPH/4NAbBECSmBU/qT1cIwZ
	GZghi1i5YIyMIllHuig+BplCIb5UFf8NtVVMnG/vRlNIADyVvr5IAz1rK+35ZWBqijQxMWSTzsS
	a2KuFjOwSmyZeVV9l8ZrRIq9UMoTZJBQd2GP1JO7tsGG2Oz38sbk2R1jIagUYBqwiOfHXgvkB6/
	IhAWZR0EU6UYJKRPOI3d4o0aqQddLlQt3sxOEnim9VKkOCYgvBSMFKbByOjAWMg9Ocw2gTD7Oeh
	JHJTd6iyvBbDvDxPDOSoLXmZwDb5gWVt772PFt+mpad2VqZJA9wooNNw=
X-Received: by 2002:a05:6122:6b1b:b0:5ef:ea37:863f with SMTP id 71dfb90a1353d-5efea37935cmr9848134e0c.21.1796278570560;
        Wed, 02 Dec 2026 22:16:10 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6dfc0b22sm42856626241.6.2026.12.02.22.16.09
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:16:10 -0800 (PST)
Date: Thu, 3 Dec 2026 01:16:09 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-security][scarthgap][PATCH 00/27] Assorted
 updates 11/30
In-Reply-To: <18ECBF975D8BCB4B.2062891@lists.yoctoproject.org>
Message-ID: <57ed38e0-12e6-6cf2-8fe4-22f76181e74c@konsulko.com>
References: <18ECBF975D8BCB4B.2062891@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 06:16:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5653

On Mon, 30 Nov 2026, Scott Murray via yocto-patches wrote:

> This series is a mix of backports of package upgrades and build
> fixes.  I believe the upgrades of sssd and suricata cover what a
> couple of recent(ish) contributions were aiming for.  I have pushed
> these changes to scarthgap-next, and plan to merge them by Wednesday,
> Dec. 2, if there are no objections.

These have noe been merged to scarthgap branch.

Scott


> Some notes:
> - I've mostly focused on actively maintained packages that are
>   relatively self-contained and/or that people have been steadily
>   contributing changes for.  This does result in a bit of leaning
>   towards intrusion detection / scanning tools.
> - crowdsec is a bit of an exception.  The recipe was broken for
>   a while before scarthgap was released, and the newer fixed recipes
>   in wrynose and later are not a clean backport due to differences
>   in Go support.  No one has yet contributed or asked for fixing
>   it in scarthgap, if you happen to absolutely need it, or have a
>   working scarthgap level recipe for it, please reach out.
> - I bumped swtpm to latest 0.8.x in addition to backporting a
>   couple of contributed recipe fixes that were requested.
>   There look to be some non-trivial functional/API changes in
>   0.9.x/0.10.x.  If you happen to have a strong need for 0.10.x
>   on scarthgap, please speak up.
> - I have not touched tpm2-tss or the associated tpm2-pytss Python
>   module in this go around, as things get messy with dependencies
>   quickly.  If you have a strong need for a newer version on scarthgap
>   and are in a position to assist, please reach out.
> - I did squash some updates from myself to reduce the number of
>   patches, but have for the most part kept contributions from
>   others as their own patches to hopefully give a more readable
>   commit history.
>
> Scott
>
>
> Changes:
>
> Armin Kuster (1):
>   aide: update to latest stable.
>
> Clayton Casciato (6):
>   suricata: drop deprecated nss, nspr PACKAGECONFIGs
>   suricata: drop trailing whitespace
>   suricata: update PACKAGECONFIG[jansson] option to required
>   suricata: add PACKAGECONFIG[seccomp] - MemoryDenyWriteExecute
>   suricata: improve PACKAGECONFIG[unittests] control
>   suricata: update 7.0.13 -> 8.0.4
>
> Esa Jaaskela (1):
>   aide: Fix unstable install task hash
>
> Niranjan Reddy Mekala (1):
>   swtpm: backport sysusers and tmpfiles support
>
> Scott Murray (12):
>   glome: update branch name
>   swtpm: Add missing useradd inherit
>   dm-verity-image-initramfs: Fix IMAGE_PREPROCESS_COMMAND
>   parsec-tool: Fix building with Rust 1.100
>   suricata: upgrade 8.0.4 -> 8.0.8
>   suricata: drop oe_cargo_build usage
>   ding-libs: Update SRC_URI
>   sssd: Upgrade 2.9.7 -> 2.9.10
>   lynis: upgrade 3.1.6 -> 3.1.7
>   openscap: Upgrade 1.3.10 -> 1.3.16
>   aide: Upgrade to 0.19.3
>   aide: upgrade 0.19.3 -> 0.19.5
>
> Tim Orling (1):
>   swtpm: upgrade 0.8.1 -> 0.8.2
>
> Yi Zhao (4):
>   openscap: upgrade 1.3.9 -> 1.3.10
>   openscap: fix PACKAGECONFIG[remediate_service]
>   scap-security-guide: Upgrade 0.1.71 -> 0.1.81
>   scap-security-guide: disable ptest
>
> jason.lau (1):
>   aide: fix pkg_postinst_ontarget shell script
>
>  classes/aide-db-init.bbclass                  |   11 +-
>  .../sssd/files/CVE-2025-11561.patch           |   50 -
>  .../sssd/{sssd_2.9.7.bb => sssd_2.9.10.bb}    |    3 +-
>  .../0001-Update-picky-asn1-x509-version.patch |   47 +
>  .../parsec-tool/parsec-tool-crates.inc        |    4 +-
>  .../parsec-tool/parsec-tool_0.7.0.bb          |    1 +
>  ...ll-sysusers.d-and-tmpfiles.d-configs.patch |   89 +
>  ...2-swtpm-sync-sysuser.d-with-tpm2-tss.patch |   29 +
>  .../swtpm/{swtpm_0.8.1.bb => swtpm_0.8.2.bb}  |   13 +-
>  .../lynis/{lynis_3.1.6.bb => lynis_3.1.7.bb}  |    2 +-
>  ...ix-installation-directory-for-system.patch |   29 +
>  .../{openscap_1.3.9.bb => openscap_1.3.16.bb} |   19 +-
>  .../scap-security-guide/files/run-ptest       |    7 -
>  .../scap-security-guide_0.1.71.bb             |   92 -
>  .../scap-security-guide_0.1.81.bb             |   48 +
>  .../images/dm-verity-image-initramfs.bb       |    2 +-
>  .../aide/aide/0001-Fixes-build-issues.patch   |   37 +
>  .../aide/{aide_0.17.4.bb => aide_0.19.5.bb}   |   34 +-
>  ...kefile-from-using-its-own-rust-steps.patch |   36 +-
>  recipes-ids/suricata/files/suricata.service   |    1 +
>  recipes-ids/suricata/libhtp_0.5.52.bb         |   27 -
>  recipes-ids/suricata/suricata-crates.inc      | 2960 ++++++++++++++---
>  .../{suricata_7.0.13.bb => suricata_8.0.8.bb} |   79 +-
>  recipes-security/ding-libs/ding-libs_0.6.1.bb |   12 +
>  recipes-security/glome/glome_git.bb           |    2 +-
>  recipes-security/libdhash/ding-libs_0.6.1.bb  |   12 -
>  26 files changed, 2892 insertions(+), 754 deletions(-)
>  delete mode 100644 dynamic-layers/networking-layer/recipes-security/sssd/files/CVE-2025-11561.patch
>  rename dynamic-layers/networking-layer/recipes-security/sssd/{sssd_2.9.7.bb => sssd_2.9.10.bb} (98%)
>  create mode 100644 meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch
>  create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0001-swtpm-install-sysusers.d-and-tmpfiles.d-configs.patch
>  create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0002-swtpm-sync-sysuser.d-with-tpm2-tss.patch
>  rename meta-tpm/recipes-tpm/swtpm/{swtpm_0.8.1.bb => swtpm_0.8.2.bb} (82%)
>  rename recipes-compliance/lynis/{lynis_3.1.6.bb => lynis_3.1.7.bb} (96%)
>  create mode 100644 recipes-compliance/openscap/files/0001-CMakeLists.txt-fix-installation-directory-for-system.patch
>  rename recipes-compliance/openscap/{openscap_1.3.9.bb => openscap_1.3.16.bb} (84%)
>  delete mode 100644 recipes-compliance/scap-security-guide/files/run-ptest
>  delete mode 100644 recipes-compliance/scap-security-guide/scap-security-guide_0.1.71.bb
>  create mode 100644 recipes-compliance/scap-security-guide/scap-security-guide_0.1.81.bb
>  create mode 100644 recipes-ids/aide/aide/0001-Fixes-build-issues.patch
>  rename recipes-ids/aide/{aide_0.17.4.bb => aide_0.19.5.bb} (66%)
>  delete mode 100644 recipes-ids/suricata/libhtp_0.5.52.bb
>  rename recipes-ids/suricata/{suricata_7.0.13.bb => suricata_8.0.8.bb} (64%)
>  create mode 100644 recipes-security/ding-libs/ding-libs_0.6.1.bb
>  delete mode 100644 recipes-security/libdhash/ding-libs_0.6.1.bb
>
>
