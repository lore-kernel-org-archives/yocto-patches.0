Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27381.1796021015197066803
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=RvYZONh7;
 spf=pass (domain: konsulko.com, ip: 209.85.221.50, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so9618792f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021013; x=1796625813; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HhPtAUMMoNwuC7zHmCYuG1wr1dsgw/MOx60etsSFC+Q=;
        b=RvYZONh7O06pFH9njSgEEiFDANtFwQgGorLhLj7QnMBUFXdFs+ln3n6hTksZrb4zTE
         UrISn499j1tcySfFOOHhVVm0tliy+Gs0N4whwuF/smNrIJcy4RnojZ4mnGBDk1rqYmas
         Kn61LEV0xYnVxMY74ElLQoG6o5lIRlRZpDYUc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021013; x=1796625813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HhPtAUMMoNwuC7zHmCYuG1wr1dsgw/MOx60etsSFC+Q=;
        b=NwryVRAKpDd8L9SHY2NH4BpA9TFVZyqWHmx5eZrazACHt5wYgRIG1UjCpG2+F29IH6
         Ul6wFtb6xR3OdQnufVOlc/HMTSiEF0njRUwVWB3mIARodUYcCip8aPSxuDblR9Z71tbp
         OndABFoBwPnoEnB1JptRmhiXmMN8g0qDjADJmcdXL08cTX7+k2wQYkOHsJlGfDHGKaP3
         J3z0EWWxKiQflYeDTTSFF2fqrzcSBS8JNNxwZAh0zpMgr3/fqm+bTh78k2T+58fOOUqO
         lmykv475SRrgsQ2H7Y8iEJD5J8Wnpvffk109Ntk7UVkYcPf6CNVaLy7nu/AvDX2OtnSf
         dPTg==
X-Gm-Message-State: APuU4Z+ImreVIPgfdn/rt9QA7yLCSiAcg38/MuHqvAbY2CmPObXQHmXG
	4Hb649A2mVKTS1zYwf1f2W4jndeFrecXrk5s6nn5n1V4B7QdU73CdaDsKMDnhLA7oIpIq9lofab
	vLV30Ne4=
X-Gm-Gg: AZFdTZfM8zDVrQcE6xJ+8c6M9i///ZDmWMrVtDwQfT3roYQjgGeVD72yUx0dQfeeGJU
	IzNP+C+O+HbUD91DuN2PneQe7LmHq9HX5/gbgyWdurgSH7r7K427SB93PsP8NP+rQICQccx8R2E
	2yYFsW28bbwpTj20p9eT6mJwHOLqLtiAWndNpZp17ubZMkUeaRLQiIc/dnxzMuii2wMGK4NfjUm
	X9nkIjCYpeRRHxXtVsajnxvTm4SCDOR3klA1YL9OODvmE/JdjkUHY10ZbKZnoVVvKAP8ugPH4yB
	1Ecvkpi1SLOS/fiT+W9lWXogKtSUrbqffq7l+NC1I7onuYxHaF0iPoXnIoN5PZOdTB1TLsotc+I
	dcgptmpN4Fccajtij3ZnsEQoAoA3FMxTQHcB/vhCSF7Q3E2MjO4l6qg5CBDJP+ExN0EKPM1gw4g
	/Fgox8nfCJoNmw/7PpAX7kLPzsEI4H3tFLFO66UWwKObMvPDT65icMfSht3CbJfCofvlK+StnlC
	82IEIaFOyMd2nCmYLppOqw/10v/Hgv3B4O4tCjCyfnPf4ZWPHBoFXmGg2gcT2ajxHt1wQwRD41q
	FYd5quakrrBckWqZOA1HIFhwAqHxyxUPy8G1ns5st611EycBzC4G8kU4Y3Xr7l3B8B/K+0HtQtW
	N+k+KgH1eZVqaWT2bnW2LdHsKOIvSROk=
X-Received: by 2002:a5d:6f06:0:b0:4a6:8d5b:7338 with SMTP id ffacd0b85a97d-4abb3a4d35fmr63805349f8f.37.1796021013404;
        Sun, 29 Nov 2026 22:43:33 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.32
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:33 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 05/27] dm-verity-image-initramfs: Fix IMAGE_PREPROCESS_COMMAND
Date: Mon, 30 Nov 2026 08:42:50 +0200
Message-ID: <bdb9459310b11b798280572dc3c46d86910e150b.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5605
Content-Type: text/plain; charset="utf-8"

Remove semi-colon as it is incorrect in IMAGE_PREPROCESS_COMMAND.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-core/images/dm-verity-image-initramfs.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-core/images/dm-verity-image-initramfs.bb b/recipes-core/images/dm-verity-image-initramfs.bb
index 4256e19..adaef69 100644
--- a/recipes-core/images/dm-verity-image-initramfs.bb
+++ b/recipes-core/images/dm-verity-image-initramfs.bb
@@ -40,4 +40,4 @@ deploy_verity_hash() {
         ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_VERITY_IMAGE_TYPE}.verity.env \
         ${IMAGE_ROOTFS}${datadir}/misc/dm-verity.env
 }
-IMAGE_PREPROCESS_COMMAND += "deploy_verity_hash;"
+IMAGE_PREPROCESS_COMMAND += "deploy_verity_hash "
-- 
2.47.3

