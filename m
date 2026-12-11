Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8852.1796984410808062877
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 02:20:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=XCEhDBCm;
 spf=pass (domain: snap.com, ip: 209.85.221.54, mailfrom: gergely-szalay-git-mail-send@snap.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so414515f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 02:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796984409; x=1797589209; darn=lists.yoctoproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tdNhP4R5gseSNBKwP+J2FofmWp4KWbogsdYIUIjmDhA=;
        b=XCEhDBCml+KVTwOEx7K2fvOPK52Znlh4imgqYdNrRQkr/ZDkus/LxzPvEVHgVHcStX
         UTZwYX1OZdIAOKOR2nhnw8xD4bgEh8Cedd6rSMhmPU/HFvup7Crqo19JnQIjI/ZbZs97
         nCN78nSP9xoj3C1GCXF21KiNYtTpcdMve8EaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984409; x=1797589209;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tdNhP4R5gseSNBKwP+J2FofmWp4KWbogsdYIUIjmDhA=;
        b=nmVNAEkqHqz7I+QFhFBmCBUAj7byWwgDWdX1hdVWM/0TQfVogCsebBOytg6iq+BVpN
         jGfk6lsB2n2BASU6J8c4TbmcOxvEcC3M9dUTA4AXuTNVaAOP23Bgx1zfEkbOw5rShI8g
         q8RexYXBkkCEkCzxSKZa7C/TI4d/h8IR3dUNgzvGWHmTmBuV/gG0PS/KBaNHv3vYGsas
         nRPEVc9NQ9W0k89XmliMfQS2Ki0jZCKzKPK8RyCtMMpzI9ZtSJ77MrtE/6o6rmQtUkBt
         N7KHS/5d0Y0msrDrYoGllKoBreX7nYlTS4caKjEIj3eUs3/s/x+RDWir5J44dlOXisQd
         7Wyg==
X-Gm-Message-State: AB4q+uEIToq6GU7WsEFsjOZdJXc26RBRoiG/MfN1HA0IqLhv1KzuNfKQ
	VaSMDSd3LpV2v29TCVGNn8iaH0uW8V/aZJK5Px3SU9wxYwj8UhY6JfwFcfWORQU1m1o=
X-Gm-Gg: AZFdTZcrAN8/bn5Ai4H0vfVG8DzhgLRn2cMtng2iQFoUNcsAnZgo7PxNHKh7PbDiL1C
	/CE7Y7W7oORimJuAP3viCP/0vnAaIVKsNoJKBQuDiLfe4rHHd2T4hM/iNyBYgi+coGWtQwj6CJc
	61mBatddSWm8wcx0fnEWG1IgzHbo+TmcErGfVIrsC4CrhQmuBIS2QosHtJGgliCd9PywIxKghoh
	3BU7eycXXdctDQIG7N5nZcUFNSR2f5jjz/gG3PlBRUPl3CAlmcqe4a6mJlDkEecvFnQAIkYJF7f
	MrlPph0AzCV70qMZnlfJQ6spdPL2tTt4oFQo8N8V7jyFoM9GRG6jsmWzwTLH/uankDy7O+88wGF
	Lymd1kz6yVr5qe4PXCnmmj7cMI0VQQvLb9dBkIRKekk/oGHdPS4aWt+ickUHlOmOewy4yotDSMY
	xmGy/e2l5mAw5RO3Mbp85RtFqWhA4zkme8J7OU3qDeSo8vze7T8fpHgL0Z1lIH7VTOfcCFVB5V+
	hmhSEipQNNQZAlQlTvSssHfKwnhMFAXi7MlhVqRjfk5PatsqyqWZChwOHHDF+dFL1N0XuFaT4HG
	6BUKujAfMaZu9D7ZzNnm4OnYvMAtp2bG/a1ZzlErQ15MzfIdQEU=
X-Received: by 2002:a05:6000:2482:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4e33abe66d3mr3593754f8f.3.1796984409202;
        Fri, 11 Dec 2026 02:20:09 -0800 (PST)
Return-Path: <gergely-szalay-git-mail-send@snap.com>
Received: from [127.0.1.1] ([213.249.125.50])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm4618752f8f.10.2026.12.11.02.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:20:08 -0800 (PST)
From: Gergely Szalay <gergely-szalay-git-mail-send@snap.com>
Date: Fri, 11 Dec 2026 11:20:00 +0100
Subject: [PATCH meta-selinux] refpolicy: build file_contexts.bin without
 precompiled regexes
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-lazy-regex-v1-1-2312d8ebd9cb@snap.com>
X-B4-Tracking: v=1; b=H4sIAE/OG2sC/yWMwQ6CMBAFf4Xs2U3cxiDxV4yHgq+4BqvpgikQ/
 t2qx8lkZiVDUhidqpUS3mr6jAVkV1F387EH67Uwub2rxYnw4JeZE3pkllAffBOOAU2gErwSgub
 f7EwPjJ4Ng8Yp0+VvbWrv6Mbvj7btAy4+VPV8AAAA
X-Change-ID: 20261211-lazy-regex-1f64a8f7fe8f
To: yocto-patches@lists.yoctoproject.org
Cc: ecordonnier@snap.com, joe.macdonald@siemens.com, yi.zhao@windriver.com, 
 chenqi_hycx@cetc.com.cn, Gergely Szalay <gszalay@snap.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984408; l=3209;
 i=gszalay@snap.com; s=20261211; h=from:subject:message-id;
 bh=nxsK8kxGmkRIMOwYoboc5ktoZs7CmtgbTAyim5FWVgU=;
 b=0swwYgBlY0bJ7QegI/IdwRg6nKqFLGbHF7lsvvfxb0KilGOLc736cEB6G9XfaxTX8dFov7ddG
 9ozii+WRpqJDvGOxWMZ74GpXHlTa55jIqc8BgKpGeMRgawmXdUAyPBl
X-Developer-Key: i=gszalay@snap.com; a=ed25519;
 pk=ro8WnFKFpeRwFVruXSI09/B9P4LG6aXAC8cFzK4oPO0=
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 10:20:11 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5741

From: Gergely Szalay <gszalay@snap.com>

By default sefcontext_compile stores a precompiled PCRE2 regex for
every pattern in file_contexts.bin. When a process opens a file
labeling handle, libselinux deserializes all of them into private
heap memory up front, including the patterns that process never
matches against.

Pass -r to sefcontext_compile in the generated semanage.conf so that
the file context binaries are written without precompiled regexes.
libselinux then compiles each regex lazily, the first time a lookup
tests it. A daemon typically uses a small fraction of the patterns,
and compiling those few is cheaper than decoding all up front.

A malformed expression in an .fc file still fails the build: the
setfiles -q -c validation step that semodule -B runs inside
rebuild_policy compiles every regex before sefcontext_compile is
called.

Example from an aarch64 systemd image with libselinux 3.10 and an MLS
policy with 3977 file context patterns:

Anonymous memory per labeling process (private, from smaps):

  process           before     after      saved
  systemd (PID 1)   15.74 MB   13.91 MB   -1.83 MB
  systemd-udevd      8.29 MB    5.76 MB   -2.53 MB
  systemd-logind     4.94 MB    1.97 MB   -2.97 MB
  total             28.97 MB   21.64 MB   -7.33 MB

File context binaries (shared between processes, counted once):

  file                         before    after    saved
  file_contexts.bin            2.49 MB   254 KB   -2.24 MB
  file_contexts.homedirs.bin    229 KB    13 KB   - 216 KB
  total                        2.71 MB   267 KB   -2.45 MB

The trade-off is that regexes are compiled at runtime instead of at
build time. CPU cost measured on the same system (Cortex-A55 at
2 GHz, pinned to one core, 7 interleaved runs):

  workload                          before     after      delta
  selabel_open()                     8.7 ms     3.3 ms    -5.4 ms
  daemon-like, 1900 lookups         92.3 ms    82.2 ms   -10.1 ms
  bulk relabel-like, 30k lookups    2620 ms    2610 ms     -10 ms

Compiling one regex takes about 7.25 us, so the worst case, a process
that ends up compiling all 3977 patterns, is bounded at about 29 ms
once per process, against about 5 ms of decoding saved at open. On
the image above systemd-udevd used about 172 of the 3977 patterns.

AI-Generated: Uses Claude Code (claude-fable-5-2)
Signed-off-by: Gergely Szalay <gszalay@snap.com>
Reviewed-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 recipes-security/refpolicy/refpolicy_common.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
index c9d752b..4bc03a7 100644
--- a/recipes-security/refpolicy/refpolicy_common.inc
+++ b/recipes-security/refpolicy/refpolicy_common.inc
@@ -254,7 +254,7 @@ args = -q -c \$@ \$<
 [end]
 [sefcontext_compile]
 path = ${STAGING_DIR_NATIVE}${sbindir_native}/sefcontext_compile
-args = \$@
+args = -r \$@
 [end]
 
 policy-version = ${POLICY_VERSION}

---
base-commit: 185de71bd59bf38e7d822e146536a992aa261032
change-id: 20261211-lazy-regex-1f64a8f7fe8f

Best regards,
--  
Gergely Szalay <gszalay@snap.com>

