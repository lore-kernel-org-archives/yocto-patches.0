Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27180.1796021030738662002
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Q2JRY4U7;
 spf=pass (domain: konsulko.com, ip: 209.85.128.41, mailfrom: scott.murray@konsulko.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so77309825e9.2
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021029; x=1796625829; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EE3mY8Bb9e4+8ZwHSBQvjCmmwVn2bUUV+EHLI9Lxpvg=;
        b=Q2JRY4U7NGKr1SlEh4JbE0nCcAtoWsd8AALl87n4zqzNSQlwaXmM0ETg/2eTFzllx3
         DZa1OTK5WY3NQ1L3tYM5+mv3SfBWhvLdRrmFIasZhx+dM5idgl3FP7M+pvs2VgUY7TC4
         aDCgCxJi/vzzq2Qai+vjp5Lv2Pybv7u/rNPmw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021029; x=1796625829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EE3mY8Bb9e4+8ZwHSBQvjCmmwVn2bUUV+EHLI9Lxpvg=;
        b=gwnnGTYe1Ob7vOxb21agRTLlLxLdhv1ixjj0tO8efT4IiJe5CwkPOHKT2Tdf6AXtun
         d7Lk3c1VBJZXu8hwA3+V34QBCyUGbK+RYUK9cqiICZtFCMubYqtVR05veZMq8M6PNcqM
         Mlrmqsbfa5JegSDNlh/OtUfyjp1yESq/Cmr62rYDR6E0rEhe3ChWxfZVvJLYaF0L4GBf
         dr6/z+ntZl0huylEc34oSkhMbn2M7yBQC7Tv3S9XqEGetG7zB1sdpQ0WNrQb5wIts8wL
         fe2UAvRXRYeT5na7HgaYfpiZj4r8Vi9ppRrN+FXydVRs7Xh0R30fqPW+2UTxHcJuhNsB
         LuMQ==
X-Gm-Message-State: APuU4Z9j/vi0CQ4NIS/2SwKHLVZdusnflxGr7aepiyr2hMbmpxWEjpL2
	5ty73igxuJHZzrKVOallfp0ohdGRmdiZrCTN972JspF3J4ruUvGufuryM0MKOG3Q+nAvuvejsw3
	LyUyyQIY=
X-Gm-Gg: AZFdTZfjlZJvIpn8hL0unen9AWMTFhf7h13/4FkymowOZOKrypv+N2hNisM0CHuIihd
	uI30zuflHxkj6Z1bJFbgYISWTNSWMcbsx1AJyqcEpDhBjqD5yKrqCbaHBwKo8JFXPy5E9X6XO5L
	x7Smyz7iF4aPuQcXDaOrTyQxTnSysebIIQnzYVKuWbOZXEFXW8XiC2IL0wXyvKT9eOYE/MBKwhO
	NUiLde1hM33ojxoANn7tqJE/XX004Ksukj8zmCvous9UvRuHcdIb7fmG0NU5IWnfWOaxvHs977c
	+G0km02H25R3ucj8iigShmw3Tmr0VbIDvK+ffPO/TuecfFWiltvj+X3mhlCOFV1bY09vEz2BLfM
	oaXM+DSGEgd8xEeNN1Y84FByyRoS0V6UZOXNE9FxPHy1td3GyR/Ew2qbr7UkXm71oSxDtmLLzyP
	YlBgVJyWSNVtAnT7rif+/WVpckXPVS9s4xi/yHMcXCFmZPfrPR49U+7Jv9/AQ7+xuysLKfi5hhh
	eZDn+TGRuIv+X8CJ2GTUHNtbY798Khf/F0fXUzri1nznhZifS/0dWiRTKzKALjz7hJwOMMPCAvQ
	6UhrS9NvzBuF68mBCt7uRGMtBpDkQql7bn10D2TAEX5/TuYMYgthmSEoOn0L7Acef6ARZQFumVh
	vt1bMkFVQIoBNbnBkJRJYQOuj0SbIjA==
X-Received: by 2002:a05:600c:1d0a:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bb8880ef6amr689183475e9.14.1796021028926;
        Sun, 29 Nov 2026 22:43:48 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.48
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:48 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 25/27] aide: fix pkg_postinst_ontarget shell script
Date: Mon, 30 Nov 2026 08:43:10 +0200
Message-ID: <615c4f6d8af3d6630ecd5e005e309d990927ee9d.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5625
Content-Type: text/plain; charset="utf-8"

From: "jason.lau" <Haitao.Liu@windriver.com>

- Fix conditional checks for AIDE_SCAN_POSTINIT and AIDE_RESCAN_POSTINIT:
  '[ 0 ]' always evaluates to true since it's a non-empty string.
  Use string comparison '= "1"' instead.
- Fix invalid use of '&&' inside '[ ]' test brackets. Use separate
  test expressions joined by shell '&&'.

Signed-off-by: Haitao Liu <haitao.liu@windriver.com>
(reworked for 0.19.3, fixed indentation)
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-ids/aide/aide_0.19.3.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-ids/aide/aide_0.19.3.bb b/recipes-ids/aide/aide_0.19.3.bb
index 1ada720..b99c859 100644
--- a/recipes-ids/aide/aide_0.19.3.bb
+++ b/recipes-ids/aide/aide_0.19.3.bb
@@ -62,10 +62,10 @@ CONF_FILE = "${sysconfdir}/aide.conf"
 FILES:${PN} += "${libdir}/${PN} ${sysconfdir}/aide.conf"
 
 pkg_postinst_ontarget:${PN} () {
-    if [ ${AIDE_SCAN_POSTINIT} ]; then
+    if [ "${AIDE_SCAN_POSTINIT}" = "1" ]; then
         ${bindir}/aide -i
     fi
-    if [ ${AIDE_RESCAN_POSTINIT}  && -e ${libdir}/aide/aide.db.gz ]; then
+    if [ "${AIDE_RESCAN_POSTINIT}" = "1" ] && [ -e ${libdir}/aide/aide.db.gz ]; then
         ${bindir}/aide -C
     fi
 }
-- 
2.47.3

