Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32267.1796045876651368883
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 05:37:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VG2cwI6n;
 spf=pass (domain: gmail.com, ip: 209.85.218.47, mailfrom: mateuszmar2@gmail.com)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso718052366b.3
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 05:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045875; x=1796650675; darn=lists.yoctoproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vaSVqruAbehgRKdoRoTys850nzrBn3Ns8gRwV+Mijok=;
        b=VG2cwI6n9LVHsNJ9HojtT3X/Ek/EuNtQMIe9JPTXSho6eNk7Kt9F0c6nx+MKX0dacA
         9S5Uv3Gox3n0lIGhyZ7DtSJOjBIeUO2mFcMkxiztlABDlOc4IaFmFTuxTRkh+rwxH+Lo
         Ky5DA7u16q7s23Js8cfF1YPB+DpVgENIJtBPANxojiGqq50DxEz3tSq7XBka7FhO9J0W
         GRJb+lcQP7F2PZ4Nfy5IqZoxrs5XWeHr07/bdrJeliiF+KUKavqs2eiBgwPyuhOm+96i
         qlhsziuOzM9PlQRBTLpTKQ6gc0REzSBzFdnSmgwmHg1lIZcBLtLVTPXjj3zmVqcTbp3/
         Ow9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045875; x=1796650675;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vaSVqruAbehgRKdoRoTys850nzrBn3Ns8gRwV+Mijok=;
        b=e390EMD/74HEznx+Tx+/tRD5HFf8rleuXohc6jIPhTECj/vGnUIS9Eh4Z26EoMt1OD
         TYJDjN+xioRpFhwTqW0CFRYkZS9imFHWG2EOO3NAII+6hZOv4BhZgaGt7V+DeYco33uI
         KnQnRqQwy/jrUXyUfA80A5UqQLK5Yn/L7RaypzJ6J8YzQ7DOLjy9QJkciKsaHtrGxQjp
         BnYvSPGbzdxg3dTwOEcflZ/FT66MfoCqZVFxKDHjRdL1XpohHIBaxUnMdf5jzxD2kI6H
         emkhFlyaUsPKPr3BFHuvNPBF0kPBmjJpLU2rrPYD8T2wYP48J6ypL+JCt2D2egeoHSDT
         vuHA==
X-Gm-Message-State: APuU4Z/5f8AHDFbsa8zHewq4bUhKBU7H5/c5+a6eFA3AsbVH9D45TwC1
	jfmcRhC6ZoR9G7z1PgyifC2+KhY7XOg0fTcLTKmw7b/EZy1bJ3hQpzLD
X-Gm-Gg: AZFdTZeEcwhQVZmvVVPiZ8AH8ugWXJknOj1SIhvwHFLmaZCToELVnG6S6ZJLACdVPR+
	F2k8RqB7p+4vurKw8OA3GqvH4XrJ6tiioETTylhhUGcZQRbSFN+DrjtuImZTQcb2aR6xZI9l+H+
	04VrB+n/Sfq/owxQeQeAJrqCBNVUtHdLsV5P+R2jZb0nm6Fuc+jM6NvXhCAGwdXC+ER2bMKLBQA
	ySh6FvHqn7Z4fEevV2RMk/JgqY7vlGuk1NVx0n1x9+gC4A67dVP6ZF1+4T8mecSSyyW3iC61pNQ
	GGIMYCox4+ak5mr6BtQVnW/hznzHFBv/UPX7ER+6phC1TZjMJxNHTDfeetc2LchTOKeELim24sa
	WkCOkjBYMt9MiVbIFJqdXh8JCD+vQrfiFikd0VULzMwCQWJ2fS5rdi6U6Rxw31UsqIz9eSO3I3u
	I7aJDYfyxoOadSOHmL2E+KTk6aBiFOv6syu3pOqWvvRnGXmnIXVhOruOUgJISbVG9BxShnmuxf8
	aV9gqYVmukq3FmLMSrrr8j70xUfSmNQRflWtU46l0yd1dPBfcnKjwpe/Ck0jGy1HEnzhJ/7IrZg
	bjtbLLjF/Kuo0zCMdfBJGnOqOBhiWCMuHAxAYNBV7e5FHTUWhKfBlcpwnn+Zr+cp1o8C6vOLWn7
	BPj42bvXkJkI4G4qTjDmPmUmLOj4EB/c6VC4d53OYMsGl7g==
X-Received: by 2002:a17:907:3e90:b0:c51:898c:ff with SMTP id a640c23a62f3a-c51898c01a9mr1730141466b.12.1796045874834;
        Mon, 30 Nov 2026 05:37:54 -0800 (PST)
Return-Path: <mateuszmar2@gmail.com>
Received: from [127.0.1.1] (93-159-55-135.cgnat.inetia.pl. [93.159.55.135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b02de1dsm1132256066b.85.2026.11.30.05.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:37:54 -0800 (PST)
From: "Mateusz Marciniec" <mateuszmar2@gmail.com>
Date: Mon, 30 Nov 2026 14:37:39 +0100
Subject: [PATCH meta-tensorflow] bazel.bbclass: Properly set interpreter of bazel
MIME-Version: 1.0
Message-Id: <20261130-bazel-set-interpreter-properly-v1-1-6b4a4ee1a3b8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN2wrCMBBEf6XsswtJEyr4K+JDmm41EpOwm3or/
 XejvgwcZpizghAHEjh0KzDdg4ScGuhdB/7i0pkwTI2hV/2gtVE4ujdFFKoYUiUuTC2xcC7E8YX
 Gqr2xg/HeTtBOWj+H509whBtVh5WSZJ5jfsDpP5BlvJKvXw1s2weVTvVkkwAAAA==
X-Change-ID: 20261130-bazel-set-interpreter-properly-34073463cc4d
To: yocto-patches@lists.yoctoproject.org
Cc: Mateusz Marciniec <mateusz.marciniec@nokia.com>, 
 Michal Sieron <michal.sieron@nokia.com>, 
 Mateusz Marciniec <mateuszmar2@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796045874; l=3246;
 i=mateuszmar2@gmail.com; s=20261130; h=from:subject:message-id;
 bh=JkFCIUxLK2sivhWzQKtG5eUTqbXicvywu2bhulKjYUA=;
 b=h5N6cPM5XgGCu6qY7kTgjJu86pI3AoEkyzvNIeDE5zVaxAftN0+ad83s+0bbS3motcKHqQeH+
 YiPIeF+YmlkDogiV/XCZ9rXGAqfPed439W1l9gvvn49UKYxAtpEmiOj
X-Developer-Key: i=mateuszmar2@gmail.com; a=ed25519;
 pk=QYCVT382Ab6lC4F3hm8JDIaBGSAsUL8Et9twnzvyRUc=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 13:40:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5634

From: Mateusz Marciniec <mateusz.marciniec@nokia.com>

UNINATIVE_LOADER is unset in bazel-native because patchelf may break
self-extracting executable archive. In such a case
populate_sysroot_setscene task won't change the interpreter and
sstate-cache artifacts won't work in different workspaces.
For more details see following commits in meta-tensorflow:
  - dd7642b bazel-native: explicitly disable uninative
  - 16f5def bazel-native: Allow build from sstate-cache
  - f3c18c0 bazel-native: disable uninative

We know that patchelf may break self-extracting archive, but we still
can use it only on the executable part, following steps were added to
accomplish this task:
  - Use `zip --junk-sfx` to get only compressed data
  - Remove compressed data from the original file to get executable part
  - Set interpreter of executable part
  - Merge back executable and compressed data
  - Adjust self-extracting executable archive:
    | Zip entry offsets appear off by 5795984 bytes - correcting...

Additionally I fixed the parts shellcheck would complain about to unify
syntax in do_install_bazel function.

Signed-off-by: Mateusz Marciniec <mateusz.marciniec@nokia.com>
Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
---
Signed-off-by: Mateusz Marciniec <mateuszmar2@gmail.com>
---
 classes/bazel.bbclass | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/classes/bazel.bbclass b/classes/bazel.bbclass
index 085eff1..0276f5b 100644
--- a/classes/bazel.bbclass
+++ b/classes/bazel.bbclass
@@ -18,10 +18,26 @@ BAZEL ?= "${BAZEL_DIR}/bazel"
 
 do_prepare_recipe_sysroot[postfuncs] += "do_install_bazel"
 do_install_bazel() {
-    mkdir -p ${BAZEL_DIR}
-    install -m 0755 ${STAGING_BINDIR_NATIVE}/bazel ${BAZEL_DIR}
-    create_cmdline_wrapper ${BAZEL} \$BAZEL_STARTUP_OPTIONS
-    zip -A ${BAZEL}.real
+    mkdir -p "${BAZEL_DIR}"
+    install -m 0755 "${STAGING_BINDIR_NATIVE}/bazel" "${BAZEL_DIR}"
+    create_cmdline_wrapper "${BAZEL}" \$BAZEL_STARTUP_OPTIONS
+
+    if which patchelf-uninative; then
+        # Uninative is disabled in bazel-native, bazel will fail if interpreter path has changed
+        # patchelf may break self-extracting executable archive, let's set interpreter only for executable part
+        cp "${BAZEL}.real" "${BAZEL}.real.non-sfx"
+        # Strip SFX stub from the archive
+        zip --junk-sfx "${BAZEL}.real.non-sfx"
+        # Save all but the last x bytes, which are compressed data, to get SFX stub
+        head --bytes=-"$(wc --bytes "${BAZEL}.real.non-sfx" | cut -d' ' -f1)" "${BAZEL}.real" > "${BAZEL}.real.sfx-stub"
+        # Change the dynamic loader of executable part only
+        patchelf-uninative --set-interpreter "${UNINATIVE_LOADER}" "${BAZEL}.real.sfx-stub"
+        # Merge back executable and compressed data
+        cat "${BAZEL}.real.sfx-stub" "${BAZEL}.real.non-sfx" > "${BAZEL}.real"
+        rm "${BAZEL}.real.sfx-stub" "${BAZEL}.real.non-sfx"
+    fi
+
+    zip -A "${BAZEL}.real"
 }
 
 def bazel_get_target_flags(d):

---
base-commit: 5a8e3e631d8147911de36ea264489a1950cef7b0
change-id: 20261130-bazel-set-interpreter-properly-34073463cc4d

Best regards,
--  
Mateusz Marciniec <mateuszmar2@gmail.com>

