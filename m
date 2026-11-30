Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27170.1796021012789291458
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=InarEoxO;
 spf=pass (domain: konsulko.com, ip: 209.85.221.53, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso7781152f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021011; x=1796625811; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uNPV3EuenJO0aBWBkwp1VD958U71bRkL67FuP172RdU=;
        b=InarEoxOeLJQXd4I64ac7hzY+hLMY4izVcFq5xkZC0iMbZs6OIkFg90Hy4hh59D9oS
         kXxaJMVkTA0xlqAZpw6zmUwxST65b2HMMsK3Qh/vdT+UKDaXgMAiD2yl8Gjq00yrKQvp
         mVhWcoDsjYoEpi9JU2oNUahjtXsnO5BfHcZhc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021011; x=1796625811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uNPV3EuenJO0aBWBkwp1VD958U71bRkL67FuP172RdU=;
        b=Q4IkrsHhyY3OEYEyerArigNeRo4F4NkZxFpFeY6kUml44Alj3vQgacb6/krVOAmsSn
         pxnMhJFqY1Mcq7q2q6CDy9CDhSAxbJLwiGdyWipxqgqVRKYy1Mqy6WcPvG3mKbRn9dYO
         KYWT1uH1kWwao5YgK425h07ELHPZ3F9BLrqLVhbjrYDZiJ+OJ6areMvbvpo7u0uasa32
         OR+c6sS/z7CuD/ouH1X5OWhdTiN10+DGch3hardx5hYFKiyD/4Uuw6SrEIqMtVpxuXP6
         9/qOvfCrQDGSY9u8uH11dJgEqfReAjyCDwiC7jymMoz9Z9FhDaGSkD8p9xo6pAsCtEvD
         3g9A==
X-Gm-Message-State: APuU4Z+cRUp3glSIirU4WjX7SVMyKG56jWWfdzO5vE8npN4bTyFEQTWI
	PezOrmNLYrfjLhhKVE67/vBKd+RuOxhbtxW7ep16C3eM9VOK8fT2WmqvFsUM8lLduRwCWW2ukRP
	uTUCfT9E=
X-Gm-Gg: AZFdTZfpwc9NFV/dIfj/iW950uYAZnsEVWSKZdpxIWfxJBgpZrmf3C7f4hWcbMCwq67
	Jkjs5JShwhSef3OfkohIeipPjXyKhHUz8dd4obIVh41PBMp6Hern/RMfvgMssaRw0+A0gHXsHm1
	1bFTSo459EiDfzxKLIQIbjzZ6TeeNmAhQrx8HnXIFepz8pUudCvBLpEblgAxMwmHFvESITZVkik
	XYBfZYolARFKMncC4vt04ObqaI+9I/e7/vLc75qAI72JKZA8dEWiOherqYINoECwmu2JbMsIF9D
	HvtmP6iOwO1cq6trplOf+dYeuJHDsVHOh3jCaAMADjVLpk0hDlbcqUbXbSceSW8rHim8bDgO3+4
	2ytoleMMTExqPwBvl19MtnyxAbbUkuXiwWpcWHWXUyHZH0Vy7Z785PlYs0pSrJ5q7Zbi6UMmB6W
	hv30kJngssXdVNNv72+ITSe8wXwA/8nrHUfmrtSUuDYSOg4elzDTHnRFuXSmuRD5KG8gTZOi9n3
	b9JNvwwEm8tSaVqFhrB2ft9pjUrP7WR9VB3Ivl3CYRUOrnFGyjMnRf6CmTvEDKETBOsn2TBymGL
	Y6LTC8QShNw9CXxkwhz9qt+IUcZJdzOWFRipTV0rNThXKo+62D6WBqZcZmn6VlNzV7NfTejwXUE
	3E+gKD81VaHLsVifqHvWIl/+miQEsn9Pcn0Yef4TjAX/nyjCIx/w=
X-Received: by 2002:a5d:5f53:0:b0:4b7:6ea2:54be with SMTP id ffacd0b85a97d-4b76ec0df5fmr44240482f8f.14.1796021006133;
        Sun, 29 Nov 2026 22:43:26 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.25
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:25 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 01/27] glome: update branch name
Date: Mon, 30 Nov 2026 08:42:46 +0200
Message-ID: <dd5bbe28ba66b8cc5cfbe0331c0e7a59a862c27a.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5601
Content-Type: text/plain; charset="utf-8"

Upstream have renamed their 'master' branch to 'main'.

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-security/glome/glome_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-security/glome/glome_git.bb b/recipes-security/glome/glome_git.bb
index 8787ddc..9ad3739 100644
--- a/recipes-security/glome/glome_git.bb
+++ b/recipes-security/glome/glome_git.bb
@@ -11,7 +11,7 @@ inherit meson pkgconfig
 DEPENDS += "openssl"
 
 S = "${WORKDIR}/git"
-SRC_URI = "git://github.com/google/glome.git;branch=master;protocol=https"
+SRC_URI = "git://github.com/google/glome.git;branch=main;protocol=https"
 SRCREV = "48d28f82bd51ae4bccc84fbbee93c375b026596b"
 
 FILES:${PN} += "${libdir}/security"
-- 
2.47.3

