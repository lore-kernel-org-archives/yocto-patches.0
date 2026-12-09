Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9509.1796821942710083137
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 05:12:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=WZoPIXHf;
 spf=pass (domain: konsulko.com, ip: 209.85.221.51, mailfrom: mporter@konsulko.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so634310f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 05:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796821941; x=1797426741; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GiVw/kx1YW3qRW3UY/x/GXrZTNyxZadB8TS6YJ916nc=;
        b=WZoPIXHfSjJDStahdMZzN04ymGvvyF+yXnQol8d/5bTf5c/q9DfwX5j61bHs5aWd4c
         j58PcCjH1NjPwObwojekD/tAujF/wyb16JDCUQYILQXYhQCdWNFny0/ahvgmWs4DS4E8
         2T0jwV0nvl5nKAsX1f3bmXCjG87Mn6im/lKug=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821941; x=1797426741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GiVw/kx1YW3qRW3UY/x/GXrZTNyxZadB8TS6YJ916nc=;
        b=HmBR8wXFa43rh2QKCJh6kAoFf3S1NH1o9EgrDrf5F55l5w7YD4g2fkapwg6av2M4K2
         EoyCRzmVHJ/f2nmhC0FAfzoj/wRKwLLrQuNiSXaiykndJdVq3W5g/n8ragWdB3MqWQ6e
         30tnPAY+bR7qOz7uaPJPHTtZYYJ5IhoJlwypO2nhgPtPCxKxOaWkWADd/cKQnvKIdr9W
         nCj3s9yNcIJwQI6OSjNO9OyaqPDYU47DLrDjXQ2YgNYUZnDWx/PMzhYpWzCpJVH4N+Me
         SWSRnag1XQeiM+OyPP14dBL8Oeugua/9OESqQp7p8fZz5RqMo9xIOVGtaCTixYa6PqAr
         AxHA==
X-Gm-Message-State: AB4q+uEcrSStFr2PvHHvNJGOzkqFj+fjN6KNjCFH2bzV+FPh4sz49FyP
	nAaDEyJesn6yFxlQg7knRVfsFOp+FMOs0fC9/ZH/lcOxp7B+fzkUnIc/W62grBrybR7Dw7KAlNq
	6V4hsR7g=
X-Gm-Gg: AZFdTZf/3q6eIEBMbXofz49vOq6A1M5SOZaBzYFzpAQ3qdTbxRNpezoMUadDTKjpNzP
	lVNw25/JvUe891OxDRI/TjDgC75FbxBmk7oJ2FapDkrkisflEObNLUX8gCUdPb5uRia5zb4+tQn
	j3f3c03+62/wiTi17cBITXeBx7sUO8xv9M0HMSspo7GKjjDMjn0H7r3BkTtdIjmn2MNuHz2CYbk
	J9F0T6hm9ojJ8MtzLrh1stfUI6Ux7AkgKizbPAqqbKJjhx/CBpPhxyzq2YgKa14863qs02z9hx+
	j1JjjBnnzi5juxk04xZ2yLEH3EsanpJmjwMp83mNGxX5u6caXrrEU5WFcjOj6qjMZ/JzGEA320O
	XtutkRjZYAHW1lw/cZXiVBVXVSklbyiH7d9sWzBSQg/tMPPct5bE0UasSUhxH3tHEQlbcs1Tu00
	YeUYRzxymF6efsiVtLESYsH+DLoheqkZpPlf+Si62GK+nSy3EGAHkFWCoGiF2aqkoTu3y9IBWRR
	m1hXPsDPUmvfh7y3jcrxxKRiS44CNQ/fZ3W+5Zl3taZKaR5djZPMQC8LnUeD/e8jjEsZt9MFRb5
	9e2X1Nqq6zlC2LVLW89ungicldFdnR325GkY3LisfA==
X-Received: by 2002:a05:6000:2307:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e047286712mr5969913f8f.35.1796821941103;
        Wed, 09 Dec 2026 05:12:21 -0800 (PST)
Return-Path: <mporter@konsulko.com>
Received: from surge.ohporter.com ([2603:6011:6f03:530:316d:f614:be26:b44f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm6205861f8f.45.2026.12.09.05.12.20
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:12:20 -0800 (PST)
From: Matt Porter <mporter@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][PATCH] systemd-measure-native: add recipe
Date: Wed,  9 Dec 2026 08:12:10 -0500
Message-ID: <20261209131210.1595411-1-mporter@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 13:12:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5714
Content-Type: text/plain; charset="utf-8"

Add a native package for systemd-measure. ukify may run it to calculate
and sign the PCR 11 values of a unified kernel image (--measure and
--pcr-private-key). It calculates in software and does not need a TPM.

The recipe uses systemd.inc from oe-core, so its file name must follow
the systemd version of oe-core. When oe-core upgrades systemd, rename
the file to the new version.

AI-Generated: Claude Code, Claude Opus 5.5
Signed-off-by: Matt Porter <mporter@konsulko.com>
---
 .../systemd/systemd-measure-native_262.2.bb      | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 meta-tpm/recipes-core/systemd/systemd-measure-native_262.2.bb

diff --git a/meta-tpm/recipes-core/systemd/systemd-measure-native_262.2.bb b/meta-tpm/recipes-core/systemd/systemd-measure-native_262.2.bb
new file mode 100644
index 0000000..04df662
--- /dev/null
+++ b/meta-tpm/recipes-core/systemd/systemd-measure-native_262.2.bb
@@ -0,0 +1,16 @@
+require recipes-core/systemd/systemd.inc
+
+SUMMARY = "systemd-measure"
+DESCRIPTION = "systemd-measure pre-calculates and signs the expected TPM2 PCR 11 values that should be seen when a unified kernel image (UKI) is booted up."
+
+DEPENDS = "gperf-native python3-jinja2-native util-linux-native openssl-native tpm2-tss-native"
+
+inherit pkgconfig meson native
+
+EXTRA_OEMESON += "--auto-features disabled -Dblkid=enabled -Dopenssl=enabled -Dtpm2=enabled"
+
+MESON_TARGET = "systemd-measure.standalone"
+
+do_install() {
+    install -D -m 0755 ${B}/systemd-measure.standalone ${D}${nonarch_libdir}/systemd/tools/systemd-measure
+}
-- 
2.47.3

