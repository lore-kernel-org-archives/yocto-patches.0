Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27384.1796021019642055572
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Vi//L7kO;
 spf=pass (domain: konsulko.com, ip: 209.85.128.46, mailfrom: scott.murray@konsulko.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso96331515e9.3
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021018; x=1796625818; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WUb0oBDTqobrIQWpVkkx6oUWBcNO3zl5ZbxVJe7Iku0=;
        b=Vi//L7kOvxKxzlT+FFd6iOsAKGDtdyeezEEnfoA6SYUBhwSOE6jQmFIrs1MX8DVvKS
         9M+VMkzEkoBDXu5ybIrWQEi3FxJutrTh15Mq0eUlqLXH2ey8XPL9Jzclq01647Cg94M7
         fFa1qVlXPBK86yXCtCyg921QMf8bKQIukcSKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021018; x=1796625818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WUb0oBDTqobrIQWpVkkx6oUWBcNO3zl5ZbxVJe7Iku0=;
        b=MY3e7635A0biVKBloXKcCw4mtrWFpy8lo6YjjYYX4/MKK66Cv4ubk4X4uxA9wYJkdB
         X7mMfA8FQGOV4f0JP656c54RpDo7PfwP+4cSfQ7AaDV0b4rOFr2w6GmET8r1OWvRjy8N
         eo6QQ4gkE4GmCm2n74l39cx+zHSiYwEhgnYmYxmNQKzjd7NcjtVkSj9q16JwcxxN3tyu
         wTnRSoBWB9Xkf1KvjaiPNL4I6CcuEQpCMzhi4Rd/st8zfLQrOezjmjPucaD8lstKfhwg
         eTN9th7Pw/W1hzFqkmFtkbx7vhO+bQM8dLjsNlZFg+0w9c8tw+7/+2sByPFn0RHIIypB
         lI0g==
X-Gm-Message-State: APuU4Z82cR2eiem9Uxph6KRD33Tq+PXFY5M9lbSgLQiAYWOhOK8//EbI
	l09tiam1Y7tx8BpmPDFpuIZZtJ9N0fGGV6fIAu1kXe8tBr4wK7/7BwUUzX1Np39VgnoA9OIsL7b
	57Gg2m5w=
X-Gm-Gg: AZFdTZfK8Qxd4p7YP0R+5qPUvMQ54fj5y0jCnt2JrDlz3byL1TLonK4F9nISqj9YD47
	54hYQRvLSCBDR082GRi1Ccmc788Ua3pOEraXlDpaIRU61ToIBxXqX8dotfPich8KioHxprU6dsS
	9GstF9Dx1lui6hLdOJgprVm48cYBWTTbcaPAiqvlXC/b74TLh72/9yo/r6NtTGg8Mvsbsgk+iLK
	GwXWW3W1ZZiUe2+MRne7yw5V1gmRWEefd5z7EpZ8Gw42rzvWslh2Li0VPgZstt2k5X+pexH5Lyj
	QmW85LFyN1U/4g73Kt2NzyCnRFtaRjSUz5yxZ7R4lbFMhNg5UsEkKLJ5Cv3UBqbreCJWewJUMZc
	rSTy+u3lS6OYL3pHDVkk5RuEC0YcyHR1JsvEAAq+1/SyH0peqEy4bXcrtVHnPomacwNG3+Kju6F
	4YQvUphhwSZ4qGZ5iwkhfQ3SU7pzLnhLkKPuZOabf/2uzM5SFLowGymBT5URroXdmOqyQmktEWG
	trgQ4mJGkr//PPuhh7PIn/KmDiQoEwmM8ptUJjuAFR7ZC+JJTtESLZPxSgggcpmrFidwsod/Vq4
	gvyyAKNLog+YvyteT+1fq+NvXtw5lHLHgw8IT7N7lbNbJxtX8Uz561T4SNzzqh1i/V3+kKHbaR6
	wUNTzmtgw5eRyJpAP6sLYQMQDKQlPWA==
X-Received: by 2002:a05:600c:3b84:b0:4bb:6f45:2a6d with SMTP id 5b1f17b1804b1-4bb888074bbmr771192775e9.12.1796021017782;
        Sun, 29 Nov 2026 22:43:37 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.37
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:37 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 11/27] suricata: improve PACKAGECONFIG[unittests] control
Date: Mon, 30 Nov 2026 08:42:56 +0200
Message-ID: <3c78dbea1e578498c28613dead52b55cec6b44ab.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5611
Content-Type: text/plain; charset="utf-8"

From: Clayton Casciato <majortomtosourcecontrol@gmail.com>

Allow downstream users to explicitly select desired PACKAGECONFIG
options (e.g. via "=").

Users are currently forced to use ":remove" (with "ptest").

Signed-off-by: Clayton Casciato <majortomtosourcecontrol@gmail.com>
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-ids/suricata/suricata_7.0.13.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-ids/suricata/suricata_7.0.13.bb b/recipes-ids/suricata/suricata_7.0.13.bb
index cbcd88b..5e24f47 100644
--- a/recipes-ids/suricata/suricata_7.0.13.bb
+++ b/recipes-ids/suricata/suricata_7.0.13.bb
@@ -46,8 +46,8 @@ PACKAGECONFIG ??= "file \
                    cap-ng \
                    net \
                    ${@bb.utils.filter('DISTRO_FEATURES', 'seccomp', d)} \
+                   ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'unittests', '', d)} \
                    "
-PACKAGECONFIG:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'unittests', '', d)}"
 
 PACKAGECONFIG[pcre2] = "--with-libpcre2-includes=${STAGING_INCDIR} --with-libpcre2-libraries=${STAGING_LIBDIR}, ,libpcre2 ,"
 PACKAGECONFIG[yaml] = "--with-libyaml-includes=${STAGING_INCDIR} --with-libyaml-libraries=${STAGING_LIBDIR}, ,libyaml ,"
-- 
2.47.3

