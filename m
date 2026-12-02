Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26508.1796173045401379767
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 16:57:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=qSQ/mjaN;
 spf=pass (domain: konsulko.com, ip: 209.85.219.52, mailfrom: scott.murray@konsulko.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9217fbf97fbso65996106d6.2
        for <yocto-patches@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796173044; x=1796777844; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBlYPV+MCyyDBGgsUZq9XrgeBCoJa2nOU6QAEYZZVuc=;
        b=qSQ/mjaN0xyw4714QECm1I0jPH8VthLCt5uvXv6CeqOyykZIlXuwoj+WsRtPWkMDME
         EcAVS2ftKVOsku7bSetLkvbIj1DWYsvsUwRieHHvWP+jJL7+/IxlGA49TW4gRHQIIBe/
         L3OlsBCVmJpCYwiXzU4B/h/X6n33CyMSAJXxc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173044; x=1796777844;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBlYPV+MCyyDBGgsUZq9XrgeBCoJa2nOU6QAEYZZVuc=;
        b=V/+1HQ6Lc7SyiBh7LVTU2WR8wwRh0HMun8E9jJtinQhw5F2aKxkaFS6A1i0y0tcpHI
         533n3HLvADY170XucfgZhOxxECXjrEMkHbgNjzt61NrLVVPEXXGmmSkrzFcVFQGDdeGr
         6DT83h39E0iXAJ5rpJYhpOqE9v3us46oqzOc9SPcGtWI7/NW+bD6/cPM+ZJq5q8o1cDb
         7LyX8fJEn4B036xte3BxJsBfTlCYT+hx4yXP58tJDdOYLUj5lQjdK4Fw94xQS9BFcs1g
         YiQ2mi/DV/9zeyUk2Ows/AELaKFPMF3p7ZJti7PdDFIP6b50PUW/okJd+mqGt2N/RCgo
         bRDA==
X-Gm-Message-State: APuU4Z8IPK2zC8dDNmSn4tSUruoYYEmjw2CLi/kEtja1PGgIH505qxBV
	6d9wH1jMH1iD4b4awFBIGRqZbsNhSGQMECdXrqy8c+M3YVgWPFHlNuB2fvBNjU8dsDnj/5nOXYV
	UZXNL
X-Gm-Gg: AZFdTZcRfPk4/fo5GhzeY8VM0OPRIIiyPPgF5KyxfXLroDRZdcH6haqly0DNKDeiTiN
	ySB8NSZDXlWCaikeEBoCr5dLpdZWbkR8wbAhxPNRFVBzU4Mq2iCDU8Kezzux9cb8UYoa7uhTzdu
	gcbMZc63Emi1qiJmNu0pLtZF3R9Q4sTd+8OPeDB/sxWnl9qoEB5eQrVo8QbazlJ+ge5Zkn9haXX
	APOCzufzqeYg4peNvPSR8OV4Uf61dGnGwOxFemYUwY1v1iALspYCJ0kc+OEmlHZxLmcwUnXigTf
	JRiPzng1eInJyRxhJUFEgkrWNwUwKUrPtltTw39xfVaBAsef0pZcVkMSG+nn0oJkI9qX1UrrRQf
	qui5B/uZJocGNz3ktMrptgWxhhqjTLpefWjO5aJQefEZKi2iSSGsLp7kd9maKrNsExGYv4I+P/t
	Ythhz217un3/mwGUXiXLEr25uBygD2z/ZsNU0eXuqjyNNh6Y1m33TOKpceYHovtsXuCNHvSkC8x
	U46HLztlMfT6Zqqv4LIZDeb2HAEY2bXod0GGk7SSWb0zuOYscrK3R4u9iT5va+0a9Rx/T/NMCAB
	0sOngpttHRamdCEdRF95RU01xPzmUnHIwOSFDdvefcam3seZViK8GkBmz9zItsaH69B8qFn1Xv0
	jxJy+HI3znhEz9OT9F61eAWnstkNgSLtlhH4R4+VZG6vqVlebTc9quR4=
X-Received: by 2002:ad4:5767:0:b0:91e:7d3b:4dc7 with SMTP id 6a1803df08f44-92134b59de6mr700653046d6.58.1796173044247;
        Tue, 01 Dec 2026 16:57:24 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d0e35sm336575696d6.20.2026.12.01.16.57.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:57:23 -0800 (PST)
Date: Tue, 1 Dec 2026 19:57:23 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
cc: rybczynska@gmail.com
Subject: Re: [yocto-patches] [meta-security][wrynose][PATCH 00/14] Assorted
 updates 11/28
In-Reply-To: <18EC43CAB7B63E65.2026940@lists.yoctoproject.org>
Message-ID: <8e32735d-c478-9e41-4634-4f72cc07e127@konsulko.com>
References: <18EC43CAB7B63E65.2026940@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 00:57:34 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5645

On Sat, 28 Nov 2026, Scott Murray via yocto-patches wrote:

> This series backports recent contributions along with a handful of
> package updates and build fixes from myself.  I have pushed them
> to wrynose-next, and plan to merge them sometime on Tuesday, Dec. 1,
> if there are no objections.

These changes have now been merged to wrynose branch.

Scott


> Some notes:
> - The upgrade of python3-tpm2-pytss to work with tpm2-tss 4.2.0 is
>   not feasible in wrynose due to latest python-tpm2-pytss needing
>   a newer python3-cryptography.  I have upgraded tpm2-tss to the
>   latest 4.1.x release, 4.1.6, instead.
> - Some modules in the dependencies of crowdsec 1.8.2 need Go 1.27.x,
>   ruling it out for wrynose without using the Go mixin layer.
> - The oe_cargo_build removal in the suricata recipe has been tested
>   with both wrynose's default Rust, 1.94.1, and 1.99.1 from the
>   Rust mixin.
> - The parsec-tool fix for Rust 1.100 has been backported to cover
>   the Rust mixin upgrading to that version in the near future.
>
> Scott
>
>
> Changes:
>
> Francesco Dolcini (1):
>   systemd: do not enable efi for tpm2
>
> Niranjan Reddy Mekala (2):
>   swtpm: upgrade 0.10.0 -> 0.10.2
>   swtpm: backport sysusers and tmpfiles support
>
> Scott Murray (11):
>   glome: update branch name
>   ding-libs: update to 0.7.0
>   swtpm: Add missing useradd inherit
>   dm-verity-image-initramfs: Fix IMAGE_PREPROCESS_COMMAND
>   parsec-tool: Fix building with Rust 1.100
>   suricata: drop oe_cargo_build usage
>   suricata: Upgrade 8.0.6 -> 8.0.8
>   python3-suricata-update: Upgrade 1.3.6 -> 1.3.8
>   tpm2-tss: Upgrade 4.1.3 -> 4.1.6
>   aide: Upgrade 0.19.4 -> 0.19.5
>   sssd: Upgrade 2.13.1 -> 2.13.2
>
>  .../sssd/{sssd_2.13.1.bb => sssd_2.13.2.bb}   |   2 +-
>  .../0001-Update-picky-asn1-x509-version.patch |  47 ++++++++
>  .../parsec-tool/parsec-tool-crates.inc        |   4 +-
>  .../parsec-tool/parsec-tool_0.7.0.bb          |   1 +
>  .../recipes-core/systemd/systemd_%.bbappend   |   2 +-
>  ...ll-sysusers.d-and-tmpfiles.d-configs.patch |  86 +++++++++++++++
>  ...2-swtpm-sync-sysuser.d-with-tpm2-tss.patch |  29 +++++
>  .../{swtpm_0.10.0.bb => swtpm_0.10.2.bb}      |  13 ++-
>  .../{tpm2-tss_4.1.3.bb => tpm2-tss_4.1.6.bb}  |   2 +-
>  .../images/dm-verity-image-initramfs.bb       |   2 +-
>  .../aide/{aide_0.19.4.bb => aide_0.19.5.bb}   |   2 +-
>  ....6.bb => python3-suricata-update_1.3.8.bb} |   2 +-
>  recipes-ids/suricata/suricata-crates.inc      | 101 +++++++++---------
>  .../{suricata_8.0.6.bb => suricata_8.0.8.bb}  |  13 ++-
>  recipes-security/ding-libs/ding-libs_0.7.0.bb |  12 +++
>  recipes-security/glome/glome_git.bb           |   2 +-
>  recipes-security/libdhash/ding-libs_0.6.1.bb  |  12 ---
>  17 files changed, 253 insertions(+), 79 deletions(-)
>  rename dynamic-layers/networking-layer/recipes-security/sssd/{sssd_2.13.1.bb => sssd_2.13.2.bb} (98%)
>  create mode 100644 meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch
>  create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0001-swtpm-install-sysusers.d-and-tmpfiles.d-configs.patch
>  create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0002-swtpm-sync-sysuser.d-with-tpm2-tss.patch
>  rename meta-tpm/recipes-tpm/swtpm/{swtpm_0.10.0.bb => swtpm_0.10.2.bb} (82%)
>  rename meta-tpm/recipes-tpm2/tpm2-tss/{tpm2-tss_4.1.3.bb => tpm2-tss_4.1.6.bb} (97%)
>  rename recipes-ids/aide/{aide_0.19.4.bb => aide_0.19.5.bb} (96%)
>  rename recipes-ids/suricata/{python3-suricata-update_1.3.6.bb => python3-suricata-update_1.3.8.bb} (90%)
>  rename recipes-ids/suricata/{suricata_8.0.6.bb => suricata_8.0.8.bb} (92%)
>  create mode 100644 recipes-security/ding-libs/ding-libs_0.7.0.bb
>  delete mode 100644 recipes-security/libdhash/ding-libs_0.6.1.bb
>
>
