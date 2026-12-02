Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26588.1796173334954048851
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 17:02:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NUa+GSn7;
 spf=pass (domain: konsulko.com, ip: 209.85.160.171, mailfrom: scott.murray@konsulko.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5366ae57896so125647481cf.3
        for <yocto-patches@lists.yoctoproject.org>; Tue, 01 Dec 2026 17:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796173334; x=1796778134; darn=lists.yoctoproject.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=corSgBsuUT0D/osBhdIT5rNv6jDUrtNSKsPMQecpF0s=;
        b=NUa+GSn7867OqzoNocRf+bHrFF3U8hO53ewW1H74Kfa/SWmKU9fkB6veKXLyORVTtP
         k7BlJFt3P3S+XbnQfN1P0F+ojXK/qU/fXHt6stl9LkQpo0cJPl3tsUGY444HRNzg7eOp
         X0KI0MwPZ74NOvhjzG6LQXFEcGvH6h+X4EyGo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173334; x=1796778134;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=corSgBsuUT0D/osBhdIT5rNv6jDUrtNSKsPMQecpF0s=;
        b=qG1HoUQWg2fU2uCz6i9ZsR+bffe1/D6PU5QKp+OrySeFd/yvH4BVwj4EWLcjjAbHlA
         A+i8Aus9DIr5aO1+F7YX+fxsU6Mxa7Prt3Cv15G3xRw0sfsQhtAFdXqWbIBGSDDVeyL3
         uFx1b92FQwhdngMBb0etvo/XU2MyO40GCV67INeESmzPGglP88fvjulR1m5R8kSuNSqh
         OOREhdEbVbFeTfYFU2Ejwxr5ZD8qqGMa5YPInOYnhUCQTBEUnoqwlq14edlmz65SmwJt
         E/JCp4rhQoUlMmTQwdWuOKLhCgNWPYY5/Gml8SA9A0yRpLaIflTUTb2lQJzr0xQy/7n6
         uFHQ==
X-Gm-Message-State: APuU4Z/5/T/iAWEGhFbYcCVtzatN6D+5zNCl58orcvpe0JKFvWYLkZMw
	hNsN1On9X8suU3y1ZrG6+W7hbZbNtExzWXL3F11PXrdoXjJKQC0UM4Tt9h4xnkV4Q+rGiVmmRW0
	j8iHl
X-Gm-Gg: AZFdTZc3eIHLMaqJ5U9LtZI+HRUxXE8N+kJ7XnI8dq+kgO+9w8AEzTqPkxfEIyxkahU
	NAJiI9NpMXKeNeZivcalzJS8VR2kRTn35L4nBM7rtkjwUnKQRKNBgEjZlvIHQbXNw6UC/JmuDe6
	xvTgih4cD+EEu7zJ+7WLHCnAandeSS9I2zBIUBSIVVwBiMm1CpIJdVLbw90x7Qm00EgK7dK9xbV
	FUzdjpHFVDYH8k8l7E+WWmnxMWNYxNj+46v2uA2NsQq68oYa2jiXS//ReZdwIwpCzyyzyj4IjWD
	vB6baIE9Eb7e+rX4R+g7HLS/WC+5oFYz1H4gN5GsVyNOYm/Zj7XeuzMEB9uKAjAZSRAo1Jm3Uuc
	SA4098drP6tKyB7EmZmusvjK7mx1UBIEWZIyGj2PkeVtz4jdOoj1G2sE/nampoLimnHTHrnR5U3
	m/Hfr0vsWawHg7khCu2R8j6nYAiFXjT7y4/Ry56URxzNcJcyxpkcGwiI4Igbf4UnFF54NgEmxmi
	o/e+gJ3xxhEEfEneGOqtSTTmpK0JezQv8mgBHL8SzvfTxRmCI2IfCq0quDqQCq7sVG+4+XrYEGN
	SyrH3Y+axDYa/U/3yqBlWGDIa4ysc7lZmxS+tgraSvJyVKcPMmRN1d3/ZM5hhsjdqm1ieh54rVK
	/HynD0Xi57KhYptF04MvB7+XPnu2QkmXPYAuHyeihDpDodFPy8JpMTcQ=
X-Received: by 2002:a05:622a:5a19:b0:536:5e62:4647 with SMTP id d75a77b69052e-55d76a27b59mr788606261cf.16.1796173333779;
        Tue, 01 Dec 2026 17:02:13 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788ae02fsm318691771cf.29.2026.12.01.17.02.13
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:02:13 -0800 (PST)
Date: Tue, 1 Dec 2026 20:02:12 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: Re: [yocto-patches] [meta-lts-mixins][wrynose/rust][PATCH 00/10]
 Update to 1.100.0
In-Reply-To: <18ECAC73AD520653.2105781@lists.yoctoproject.org>
Message-ID: <36cbddd4-0c24-095b-96d5-6377fc835681@konsulko.com>
References: <18ECAC73AD520653.2105781@lists.yoctoproject.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 02 Dec 2026 01:02:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5646

On Sun, 29 Nov 2026, Scott Murray via yocto-patches wrote:

> This patch series for the wrynose/rust mixin layer backports the
> recent Rust toolchain changes in oe-core master branch to pull in
> the 1.99.1 -> 1.100.0 update and other fixes.
>
> I intend to merge this series to wrynose/rust by end of day Tuesday,
> Dec. 1 (EST), unless an issue is pointed out.

These changes have now been merged to wrynose/rust.  I have started
on the scarthgap/rust update, but some work is needed to handle the
changes to rustc bootstrapping that I did not have time to get into
before traveling this week.  I hope to get something out next week.

Scott


> Changes:
>
> Benhur Tessele (1):
>   rust: add rust-analyzer to the SDK behind a PACKAGECONFIG
>
> Deepesh Varatharajan (1):
>   rust: Fix intermittent test failure
>
> Hemanth Kumar M D (2):
>   rust: Upgrade 1.99.1 -> 1.100.0
>   rust: drop native libLLVM path for non-host architectures
>
> Michal Sieron (2):
>   rust-target-config.bbclass: Add i128:128 to mips64 data layouts
>   rust-target-config.bbclass: Set llvm-abiname for mips64 targets
>
> Trevor Gamblin (4):
>   rust-target-config.bbclass: pass on all RISC-V extensions to LLVM
>   ptest-cargo.bbclass: run do_install_ptest_cargo as a postfunc
>   librsvg: make ptest symlink creation idempotent
>   ptest-cargo.bbclass: don't follow symlinks when chowning
>
>  classes-recipe/ptest-cargo.bbclass            |  25 +-
>  classes-recipe/rust-target-config.bbclass     |  42 +--
>  conf/layer.conf                               |   4 +-
>  lib/oeqa/selftest/cases/rust_mixin.py         |   1 +
>  .../{cargo_1.99.1.bb => cargo_1.100.0.bb}     |   0
>  ...teps-tool.rs-switch-off-lto-for-rust.patch |  27 +-
>  ...ip-StdarchVerify-when-remote-testing.patch |  30 --
>  ...host-triple-from-unit-metadata-hash.patch} |   0
>  ...ess-tests-adjust-for-new-Cargo-lints.patch | 287 ++++++++++++++++++
>  ...hygiene-encoding-order-deterministic.patch |  59 ----
>  ...native-sysroot-L-when-cross-building.patch |  49 +++
>  ...se-thread-local-in-c_str_alloc_error.patch |  64 ++++
>  ...bject-names-relative-to-source-roots.patch |  40 ++-
>  ...bstd-rs_1.99.1.bb => libstd-rs_1.100.0.bb} |  10 +-
>  ...99.1.bb => rust-cross-canadian_1.100.0.bb} |   0
>  recipes-devtools/rust/rust-snapshot.inc       | 104 +++----
>  recipes-devtools/rust/rust-source.inc         |   9 +-
>  ...ource_1.99.1.bb => rust-source_1.100.0.bb} |   0
>  .../rust/{rust_1.99.1.bb => rust_1.100.0.bb}  |  18 ++
>  recipes-gnome/librsvg/librsvg_2.63.4.bb       |   2 +-
>  20 files changed, 544 insertions(+), 227 deletions(-)
>  rename recipes-devtools/rust/{cargo_1.99.1.bb => cargo_1.100.0.bb} (100%)
>  delete mode 100644 recipes-devtools/rust/files/0003-bootstrap-skip-StdarchVerify-when-remote-testing.patch
>  rename recipes-devtools/rust/files/{0004-cargo-omit-host-triple-from-unit-metadata-hash.patch => 0003-cargo-omit-host-triple-from-unit-metadata-hash.patch} (100%)
>  create mode 100644 recipes-devtools/rust/files/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
>  delete mode 100644 recipes-devtools/rust/files/0005-rustc-span-make-hygiene-encoding-order-deterministic.patch
>  create mode 100644 recipes-devtools/rust/files/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
>  create mode 100644 recipes-devtools/rust/files/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
>  rename recipes-devtools/rust/{libstd-rs_1.99.1.bb => libstd-rs_1.100.0.bb} (77%)
>  rename recipes-devtools/rust/{rust-cross-canadian_1.99.1.bb => rust-cross-canadian_1.100.0.bb} (100%)
>  rename recipes-devtools/rust/{rust-source_1.99.1.bb => rust-source_1.100.0.bb} (100%)
>  rename recipes-devtools/rust/{rust_1.99.1.bb => rust_1.100.0.bb} (92%)
>
>
