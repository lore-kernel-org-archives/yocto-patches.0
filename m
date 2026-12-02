Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26185.1796172835138974291
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 16:53:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NQc5n3QS;
 spf=pass (domain: konsulko.com, ip: 209.85.160.172, mailfrom: scott.murray@konsulko.com)
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55ade1de0b4so139458611cf.3
        for <yocto-patches@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796172834; x=1796777634; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/gLcvrcOOJrLED/43KE2AEZXqMpdORzuff7jxQCMuA=;
        b=NQc5n3QSR9bsaaGy89vMyo2f2OTEjpCb45GljeYGFgM5u41f6VViSCaSOl8EzmigAs
         SkUyVmQhGKE4aJG6dBvjgIvRVn7pnKS9kZr7uHpcfpMtxl0YKpk1pL+KaNDlRJbfBlVI
         pRby1SosuIvSXgYzkBvH6O0eyoSDcQPBZ84Vg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172834; x=1796777634;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/gLcvrcOOJrLED/43KE2AEZXqMpdORzuff7jxQCMuA=;
        b=ntVbRy5iTvWeo6kErrE6DTJdszbOvtVvOrNFg9oapHLu4ssjrOrtP36fArqkdTXfAK
         upJ4h0ciESL0szfEytMz5ojsLZ62ebCaP+ikLPhUl1nTRr0vVG9av0ze760JauveN+lE
         RoQzNZpEmilV7goFthH83eU/ThD3vEV9YWadwlAJjH87BIIqwJWMCWgDFXBGLRTRccho
         J55yiSNNt+uZeEBO+UhRKO795K5MwNkhV6YBFBOvW/HcHeliFsYGSx1thndJRRi8zhRh
         xEFKFcQ7V6oIMPNjqjiMhjRW8uP8hYO9ARhIkn8v/0bknBJFMNilhMRWS6ONqpZj6RcB
         VxyQ==
X-Gm-Message-State: APuU4Z9rHnx2JuNpIt+kc7hcXM8s2Tc6XzJZg9GETQ/U+pjWt0eEmeMZ
	+zYWvJg6ODs0ZZRVN5EWhuOD0XfzFJQR01r0YhRvMHCvyN/0xBpLI8TCYrOUFUZ3zot4f5Z6jdR
	At4KZ
X-Gm-Gg: AZFdTZfI++kFSmpbCU8zD+fW/XscC/RFEJoTsUKo5SOKg++0SMXfWqmRdLTv7dpLcya
	PsmH0TiU4qih89Y+Nwz5dxMZJbKgJfP7bppRKSkCGZLM/PuYxfu8XMFI145GGpoImOZopJUZbMH
	UTYvAfl0SPFB3CFSkbEO1IfatD7J5AZ6n75nWMFO+89DGwhCshjRHLbLKM3Hnb1wWaE9bjHIjHg
	6211zaWIJ6f2F20hD2OnREiDBqQ1zdLTQjBRo3+qMdI6nzHFEc81ZU78D8tCAFTTg1a+HbmwN8V
	cerSD9tFs9wj8NtVdIm7vOlHi6FJSp23eZUEiiAlCDZ7rsrE3apHcMIxwWUkxZHmuHym3UtupYT
	tk5qwOPhkwzVYInmBwbpcP9rYX2BucUITM2JQoA2awxecwCxNgUiijG84DOdEYQvSek71CWvXcG
	+jS098cvslHvfRAp3/Zpzn/ft1jF5yWTn8NZLruth41ntND9UXkHZEzJG3t68jTJMGmTHDWZWLo
	SSQeIhEIJEcla0Qpcl4d/6K6c+8iGHShMANWH7BqCAR03eyQmOPQTYYIdzzORmBvfppCU/6NOzf
	WC4p0tc6TGsYAMthZzt/2s9tNeaCQF3sc24PXOTYD/GbCKSIv5oEKT5MiAZ3qN7bzKnUn4AspwV
	hqStDCRq4oqdHNbQfc016gEh2VanI4CuDKl5xrb9Xr+/q/m2mSHUev5Q=
X-Received: by 2002:a05:622a:514a:b0:536:61d4:cc6d with SMTP id d75a77b69052e-55d76af2778mr775422671cf.53.1796172833984;
        Tue, 01 Dec 2026 16:53:53 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm327634121cf.2.2026.12.01.16.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:53:53 -0800 (PST)
Date: Tue, 1 Dec 2026 19:53:52 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
cc: rybczynska@gmail.com
Subject: Re: [yocto-patches] [meta-security][PATCH 00/10] Assorted updates
 11/28
In-Reply-To: <18EC424CC638E5FD.2062609@lists.yoctoproject.org>
Message-ID: <e3744916-e979-cf92-0540-7dce960e2c97@konsulko.com>
References: <18EC424CC638E5FD.2062609@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 00:54:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5644

On Sat, 28 Nov 2026, Scott Murray via yocto-patches wrote:

> This series rolls up recent contributions along with a handful of
> package updates and a build fix from myself.  I have pushed them
> to master-next, and plan to merge them sometime on Tuesday, Dec. 1,
> if there are no objections.

These changes have now been merged to master branch.

Scott


> Changes:
>
> Francesco Dolcini (1):
>   systemd: do not enable efi for tpm2
>
> Niranjan Reddy Mekala (2):
>   swtpm: upgrade 0.10.0 -> 0.10.2
>   swtpm: backport sysusers and tmpfiles support
>
> Scott Murray (7):
>   parsec-tool: Fix building with Rust 1.100
>   suricata: Upgrade 8.0.6 -> 8.0.8
>   python3-suricata-update: Upgrade 1.3.6 -> 1.3.8
>   crowdsec: Upgrade 1.8.1 -> 1.8.2
>   aide: Upgrade 0.19.4 -> 0.19.5
>   sssd: Upgrade 2.13.1 -> 2.13.2
>   ding-libs: Update LIC_FILES_CHKSUM
>
>  .../sssd/{sssd_2.13.1.bb => sssd_2.13.2.bb}   |   2 +-
>  .../0001-Update-picky-asn1-x509-version.patch |  47 +++++
>  .../parsec-tool/parsec-tool-crates.inc        |   4 +-
>  .../parsec-tool/parsec-tool_0.7.0.bb          |   1 +
>  .../recipes-core/systemd/systemd_%.bbappend   |   2 +-
>  ...ll-sysusers.d-and-tmpfiles.d-configs.patch |  86 ++++++++
>  ...2-swtpm-sync-sysuser.d-with-tpm2-tss.patch |  29 +++
>  .../{swtpm_0.10.0.bb => swtpm_0.10.2.bb}      |  11 +-
>  .../aide/{aide_0.19.4.bb => aide_0.19.5.bb}   |   2 +-
>  recipes-ids/crowdsec/crowdsec-go-mods.inc     | 185 +++++++++--------
>  recipes-ids/crowdsec/crowdsec-licenses.inc    | 194 +++++++++---------
>  .../{crowdsec_1.8.1.bb => crowdsec_1.8.2.bb}  |   2 +-
>  ....6.bb => python3-suricata-update_1.3.8.bb} |   2 +-
>  recipes-ids/suricata/suricata-crates.inc      | 101 +++++----
>  .../{suricata_8.0.6.bb => suricata_8.0.8.bb}  |   2 +-
>  recipes-security/ding-libs/ding-libs_0.7.0.bb |   3 +-
>  16 files changed, 423 insertions(+), 250 deletions(-)
>  rename dynamic-layers/networking-layer/recipes-security/sssd/{sssd_2.13.1.bb => sssd_2.13.2.bb} (98%)
>  create mode 100644 meta-parsec/recipes-parsec/parsec-tool/files/0001-Update-picky-asn1-x509-version.patch
>  create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0001-swtpm-install-sysusers.d-and-tmpfiles.d-configs.patch
>  create mode 100644 meta-tpm/recipes-tpm/swtpm/swtpm/0002-swtpm-sync-sysuser.d-with-tpm2-tss.patch
>  rename meta-tpm/recipes-tpm/swtpm/{swtpm_0.10.0.bb => swtpm_0.10.2.bb} (84%)
>  rename recipes-ids/aide/{aide_0.19.4.bb => aide_0.19.5.bb} (96%)
>  rename recipes-ids/crowdsec/{crowdsec_1.8.1.bb => crowdsec_1.8.2.bb} (96%)
>  rename recipes-ids/suricata/{python3-suricata-update_1.3.6.bb => python3-suricata-update_1.3.8.bb} (90%)
>  rename recipes-ids/suricata/{suricata_8.0.6.bb => suricata_8.0.8.bb} (98%)
>
>
