Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23231.1795999963953112000
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 16:52:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jwFNHu8c;
 spf=pass (domain: konsulko.com, ip: 209.85.160.170, mailfrom: scott.murray@konsulko.com)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55b8cd4e2abso102238381cf.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 16:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795999963; x=1796604763; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3RNbtYz3Giz1tZmEcDwp4o+QIdRJl4D9pjH33zCBOU=;
        b=jwFNHu8cPq5Uvv7LOTCst3TrAtg0rRynQojF5STyA6iyr4L3fPN5KvRXSSvlhwroAH
         hF3FnLYxfPtk7wdyna3RZ8JS0oyTXJfQbGa7hN+l3QN4dVaEBm0jcs0NFxe3IHUY2hUV
         iEJcginB098hOqarI/Jkr/k6Vjr+aeMYxfL0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999963; x=1796604763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/3RNbtYz3Giz1tZmEcDwp4o+QIdRJl4D9pjH33zCBOU=;
        b=0KS4j35Ht55nuqKxrkAUDMbTAthqLE84IJkT4uuO8RzjlvgaDQgv8M8LE6KQZ+D2Zi
         WRUuLLgbtRlQ7AQ9eKLtWelterOm2Aq1WFp+G6CTF1YD0vqhtep6nS2QNnP9z0b8LPda
         lliO5RW5Sp8R60/hjPYk1Ru83nWFQh7dLXIOCbvMv3kXNRqZxDV2P7tLtMgxOwgTApn9
         fNuFMxHWBBSwz4/sihy8Txget/Wy/lMMeq3zbLM5gv/GVUESgSApeuHdbylMoCK6prPz
         6xk2Vt1TA4AwvzOm7Erfa8Z779lN0g3yBgHTv+DXGZqXeEoxYvgmUj57PH4aCsTfQbHm
         SxCw==
X-Gm-Message-State: APuU4Z/8OvyyKhjKAA+X79uZVjtpSKn7UOIPWiCk6zlX6O6PikLIKLQa
	2LJcp7oJggUwulFFrdbh+3GkG5xWfYkwLvSXauLgwmf/iLJjEEE5WHolwc3vEixPe79hOqst9ws
	4ltJv
X-Gm-Gg: AZFdTZcc2PKJDHEqLRLHSmByscbjbc94huqgNiS4AwIeyc75GeCT0XR5b9HnC0f4Ih5
	OZ/9P5Y3/yRfQhS8AIkiBDisxPdEUUUt1mmS8pih9TvH38tkDhHEIVgPy1Bi+gt90Q+7TM2CjbO
	uflwAfLvQF4bUt4p9ZVaI9dwR8p6UkpAHscF0s7UC1Zn7NJUSrbcAZGjA08PfSHqq+aCbu619Ry
	1Lc1g8/U92WVNqjul82+Anm01updGBQdYcs/jlqHlfsrCjT+pSGxu2LrxLj6wAPmCnyTXXlWiK0
	hkqMtK0bn8XRXOqYkNhmhat1gm012/Nl+urjFAXOb068VyLtcMSvRQtw0TwaXUqAv5pk9w0qqVY
	4iiXPeO9ilUQzcTzJRAB4uQss/RgMPdk1FaW73dTQYetk8KqUSSiPScrM/oMq73AWbacVWexqrz
	fOKLa5XP7QxSdGFCvwdaNcu37slFnD4eNhvo+R2pwUBzZTrsW09fTTnv3cVVYMBeXLt2EQwOo26
	+WF9z7P1jdsf+n6gKZOvYf3PEuQoPA5009FRVHz7ZxmXWFtbrA0nPnkVpqTDDnwlUPjyML0+3T1
	WAU+iOhoO9bPvZu+M8wlduLoOWEUria10IP+brVhazqxSP0QS+t1PkhKikn3cgbrUNlYl6lpaTZ
	4HGDt70CwbhVxBdFKuXKdNIbuDJsV9I2HhbFbGZ0/RX+lDNxE4JQxLop2J7csT+gF9w==
X-Received: by 2002:a05:620a:1a25:b0:946:1219:89ee with SMTP id af79cd13be357-949ba9c12camr5740339885a.45.1795999962548;
        Sun, 29 Nov 2026 16:52:42 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from ghidorah.spiteful.org (107-179-213-3.cpe.teksavvy.com. [107.179.213.3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921787fd72asm141946796d6.12.2026.11.29.16.52.41
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:52:42 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-lts-mixins][wrynose/rust][PATCH 00/10] Update to 1.100.0
Date: Sun, 29 Nov 2026 19:52:18 -0500
Message-ID: <cover.1795997683.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 00:52:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5587
Content-Type: text/plain; charset="utf-8"

This patch series for the wrynose/rust mixin layer backports the
recent Rust toolchain changes in oe-core master branch to pull in
the 1.99.1 -> 1.100.0 update and other fixes.

I intend to merge this series to wrynose/rust by end of day Tuesday,
Dec. 1 (EST), unless an issue is pointed out.

Scott


Changes:

Benhur Tessele (1):
  rust: add rust-analyzer to the SDK behind a PACKAGECONFIG

Deepesh Varatharajan (1):
  rust: Fix intermittent test failure

Hemanth Kumar M D (2):
  rust: Upgrade 1.99.1 -> 1.100.0
  rust: drop native libLLVM path for non-host architectures

Michal Sieron (2):
  rust-target-config.bbclass: Add i128:128 to mips64 data layouts
  rust-target-config.bbclass: Set llvm-abiname for mips64 targets

Trevor Gamblin (4):
  rust-target-config.bbclass: pass on all RISC-V extensions to LLVM
  ptest-cargo.bbclass: run do_install_ptest_cargo as a postfunc
  librsvg: make ptest symlink creation idempotent
  ptest-cargo.bbclass: don't follow symlinks when chowning

 classes-recipe/ptest-cargo.bbclass            |  25 +-
 classes-recipe/rust-target-config.bbclass     |  42 +--
 conf/layer.conf                               |   4 +-
 lib/oeqa/selftest/cases/rust_mixin.py         |   1 +
 .../{cargo_1.99.1.bb => cargo_1.100.0.bb}     |   0
 ...teps-tool.rs-switch-off-lto-for-rust.patch |  27 +-
 ...ip-StdarchVerify-when-remote-testing.patch |  30 --
 ...host-triple-from-unit-metadata-hash.patch} |   0
 ...ess-tests-adjust-for-new-Cargo-lints.patch | 287 ++++++++++++++++++
 ...hygiene-encoding-order-deterministic.patch |  59 ----
 ...native-sysroot-L-when-cross-building.patch |  49 +++
 ...se-thread-local-in-c_str_alloc_error.patch |  64 ++++
 ...bject-names-relative-to-source-roots.patch |  40 ++-
 ...bstd-rs_1.99.1.bb => libstd-rs_1.100.0.bb} |  10 +-
 ...99.1.bb => rust-cross-canadian_1.100.0.bb} |   0
 recipes-devtools/rust/rust-snapshot.inc       | 104 +++----
 recipes-devtools/rust/rust-source.inc         |   9 +-
 ...ource_1.99.1.bb => rust-source_1.100.0.bb} |   0
 .../rust/{rust_1.99.1.bb => rust_1.100.0.bb}  |  18 ++
 recipes-gnome/librsvg/librsvg_2.63.4.bb       |   2 +-
 20 files changed, 544 insertions(+), 227 deletions(-)
 rename recipes-devtools/rust/{cargo_1.99.1.bb => cargo_1.100.0.bb} (100%)
 delete mode 100644 recipes-devtools/rust/files/0003-bootstrap-skip-StdarchVerify-when-remote-testing.patch
 rename recipes-devtools/rust/files/{0004-cargo-omit-host-triple-from-unit-metadata-hash.patch => 0003-cargo-omit-host-triple-from-unit-metadata-hash.patch} (100%)
 create mode 100644 recipes-devtools/rust/files/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
 delete mode 100644 recipes-devtools/rust/files/0005-rustc-span-make-hygiene-encoding-order-deterministic.patch
 create mode 100644 recipes-devtools/rust/files/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
 create mode 100644 recipes-devtools/rust/files/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
 rename recipes-devtools/rust/{libstd-rs_1.99.1.bb => libstd-rs_1.100.0.bb} (77%)
 rename recipes-devtools/rust/{rust-cross-canadian_1.99.1.bb => rust-cross-canadian_1.100.0.bb} (100%)
 rename recipes-devtools/rust/{rust-source_1.99.1.bb => rust-source_1.100.0.bb} (100%)
 rename recipes-devtools/rust/{rust_1.99.1.bb => rust_1.100.0.bb} (92%)

-- 
2.56.1

