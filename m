Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27387.1796021024793000203
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nx7VhwXk;
 spf=pass (domain: konsulko.com, ip: 209.85.221.51, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so5774519f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021023; x=1796625823; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZeLOsQJlY3iqYlzuYpO4o0hp9DVLgynDxn40GeN0vzg=;
        b=nx7VhwXkskUihaXkm500cfeg7hvOmAd9hRihNJRnZlK8mPp7UP1EKkeLkx8z3kIAJ+
         4+SxrgZXwMkN7N3UzLD6zj7SSQ+ZINLa+dBH7RVk5dXgnqISWnnnMrYQoZTZZVHaUQPF
         H/fRMobOyJ03sWHbf+dGzVXiXBaFb7bz/Rn20=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021023; x=1796625823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZeLOsQJlY3iqYlzuYpO4o0hp9DVLgynDxn40GeN0vzg=;
        b=PLRGgapFmREYAP06k53kloCdASTlpjzr13b6y/ekMj3MdYr71DraRXO2+Om1F9Lvrx
         dEp3jKQdwzdPTe7z7GJb/Xli62dR5Y7gdpUlcKxp3uwAleM9wBggL1I1AgJAUZ1Ch6Ki
         tKqmy6Nw5j0AH2VwmzTAJCNlgv6nrNjU8vod2ruZESAWniKnnFNP+LqjoILq8houMB1V
         M0+Jb18PMYb1yl8lz5Mtcl/tA05j4DbH6+5B62BCqZc50MDg7mm2FmSdZ1ZOeshcjpFW
         R8goxu49l28ctDqAt7vBkpHYXho/fEzevYdINmHwXcNMT0051NEaV5RTffO0Qw0TkAm/
         DScA==
X-Gm-Message-State: APuU4Z8Pso4PkDdrVpoTmiu+hV4JOkcfJYi6fC/UDhvIVd0f0b9Bfz1P
	B1gaDkhjrjoeiNY1kCKTFEUgKriMxtfxFiWTp0Ec2cXXhEF3FdKA5Q8olJq/krFginK4kWSiPkT
	eIJdgVcs=
X-Gm-Gg: AZFdTZc0YcstUkZiz+2IwQvpa/V8luuHA4nFlT2ef2+PhRN/2f06LiI27OOxSjXJgJI
	mtaVLSKCYFSBYNv0qh/0sEPlv3nwcz6aPZU6OKBeiII9RSLvxRxJgY5qX92RInZPFYiv3vMT11O
	nVULF/e9VowbfIin4eC1DS93w5kVLc7inPIfxvTTdc41Q6YNCNF0lQFPDA+Kl7aKzkqUH1jQgm3
	oC2sBRWFH/ebuY7H+xoKafPu9YWdmuyky+iG9M2n4DcNrdyf9f4AhUOYPCZwDA1Hl6BEmTsHTdU
	SrflFesKwS02IsiQodwg/Yn3tr80XBh2n6RrJEdCvz4jAt/M518t39P/R0yW4GBP/hNmGVFkOh7
	nGsRzgMbQ7bgRpIUn9aHwFar55R675A0p/LiB3Y6VcMe7mM7wV/rNQZdC3c/kf3C+qRR+byt41W
	4KYLzRdAYJLLQW6xpSRwhO3CG/MGkVjhfguIa4SpA5PT2AvVxY28SxjmZOmYjHjy6JSqMqtfBTF
	SMftFUxq429lPqQg+ddH6RC6WHQ/RpiJ1As5J8GLw0J+M6q+TL9ypSylsgZs1pOC4N8L0gHQm7p
	Ifsul7gM9QU1NLPsP9eJYEv6v1lwbdFcAyOYVjYLTTFntjSlD/RzNMMi9M3CtzDwoY7qo44+dnc
	MV4HZvFiViGHlzTf5eBp9jKhNnVrDfrbIRieNRc/IyZSiV/GDKcg=
X-Received: by 2002:a05:6000:26d0:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4ad5d5f9320mr64582791f8f.2.1796021022946;
        Sun, 29 Nov 2026 22:43:42 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.42
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:42 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 17/27] lynis: upgrade 3.1.6 -> 3.1.7
Date: Mon, 30 Nov 2026 08:43:02 +0200
Message-ID: <1e0e83f94f22a7c102b61ad3143d15143e9e4eb9.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5616
Content-Type: text/plain; charset="utf-8"

Release notes:
https://github.com/CISOfy/lynis/releases/tag/3.1.7

Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-compliance/lynis/{lynis_3.1.6.bb => lynis_3.1.7.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename recipes-compliance/lynis/{lynis_3.1.6.bb => lynis_3.1.7.bb} (96%)

diff --git a/recipes-compliance/lynis/lynis_3.1.6.bb b/recipes-compliance/lynis/lynis_3.1.7.bb
similarity index 96%
rename from recipes-compliance/lynis/lynis_3.1.6.bb
rename to recipes-compliance/lynis/lynis_3.1.7.bb
index c3961b7..5d21d00 100644
--- a/recipes-compliance/lynis/lynis_3.1.6.bb
+++ b/recipes-compliance/lynis/lynis_3.1.7.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3edd6782854304fd11da4975ab9799c1"
 
 SRC_URI = "git://github.com/CISOfy/lynis.git;branch=master;protocol=https"
 
-SRCREV = "06153321ea50d53a27446084e646d9f43fe46e0e"
+SRCREV = "2e99f92265760b73fd6b139868eb8d4116624030"
 
 #UPSTREAM_CHECK = "https://downloads.cisofy.com/lynis"
 
-- 
2.47.3

