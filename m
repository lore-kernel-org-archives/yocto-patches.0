Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72939.1797247206890885279
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 03:20:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fOO9KRv7;
 spf=pass (domain: gmail.com, ip: 209.85.208.42, mailfrom: martin.jansa@gmail.com)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso1990575a12.2
        for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 03:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247205; x=1797852005; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHew+VFZ6H4vxSQ/qEQKK2Q1g2oqSaQ4KlM8VlA1s4g=;
        b=fOO9KRv7DRmOb64+iZ/7RXIpSMWh7/wVKykNCXluVoDFSvqUKVz0eW+seAdfjSjJpL
         FiexjOspIKKMjmFs7k1oyp6hdNA4+5y5AQbYJQ9qAC2Jx4PXmvqU8YWQjcid0t6HgRQk
         B/DZnzBTb8PuYEfXI2UMYG1M51XL2euYQp+VmjTwT60UfZop90fHMUWOSFElRdcObhF6
         j808VzxOjRAcTIEnpoMKlhLn5D+VvwGxwa7rRfAQ7TZRwMIGl8COXwn7ypTOkF9fXGeb
         9uhumlIwczUjJedgdMBEjifgM56OZAfrEq9KyZWUuUooFU/GTJDW7oGp7d36bvxvyMtJ
         kp/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247205; x=1797852005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHew+VFZ6H4vxSQ/qEQKK2Q1g2oqSaQ4KlM8VlA1s4g=;
        b=KOvKounilMOPR6n/f7Aitb69h3bHpNP4dwycUmo85z6fwzFUNBDasYDO/c7aq4WgcU
         W54UKcR9oN9p9I5g4K6eKU2WcFsbuoFrDLKvhaYCi9Xr+uU4abBkIrznaNgunUzrwK9g
         OhddHQDB04Zj8wSgdyr5B4hISkVgf47LmGq/Z5419exelDX+V8AZzjW0iKWA8BRilQk0
         jy11qZOmoygjwYbsKAQkqMjczD9COXSGiClKhvPkf/Ijld8wv8uUo8BHzC+yl2qSM4Hb
         rOOhDt9CdYhZ0lLCLwROaNNSOkTP5yW5GVfTzaBzJJRtf0pS0uTlQwgwXqoPORNuGw8F
         MCCg==
X-Gm-Message-State: AB4q+uF4iphz2PmhPaSyUR2Z6Yvrj3j+jK/IyNMJMa312tMWIoV8Q7D3
	69kPktY3MZrrGQf/fWn8XKS7UTInjjwujGODvet5LBId9ATnw/MCiBkJPOJKyfBd
X-Gm-Gg: AZFdTZelRS0oT/P2PUkkgY/sFZ99v5TNwZVjy305aIMnRqWSD509GHA+kExDgCC0uWW
	TnveioTqpFwwJK3XA7GAXJ+miuJzpvIk8s7hj0chvjuVYp8M5sA/4fM212f8HB3gT+3OgEU4nMt
	ZK5lSoBFhAxcldwOduC0YBqPjgluIZf0A+idyy5hJLqAQsjhblzixTlzT0Q98Z8sYjglZWMNg1P
	X2V6/J+eVWxITtXJIwewkaefkSVjNSD5bnxCC92el2UPVcQxaj5Up4y/LCklnQGz65t8Vj2odVs
	FiyY33WWjeRclNZddpUT0i7LYqOtNys1LGE8y7bEg8E/BHR0R8HuFUcJ61pw5GCveiARolz7yeZ
	A0c9XxinxpkKCh8zgkkAfFQm3bRhDMNTXX1S+4dMZP8JseYibt+JkNKMT74kiiNc9qoKJKiYzSs
	LDnAaL2C38jrU0b5Mzf26yfapphh1IRcjr27qChoOTVVW669gBXT+nz7vY4AFmk3VM1J5eKBJSf
	YHJmI9olYlj06u9hF5nHpjRJd2xL/W1P6jXdpusuWggbjSkiDgMyIuXwl8nVvyOaP0awLNVINEn
	H5nmkFfERIoEgol4tjH6MnZYZm37gJjIitDRGNWc8xS60V6rItglxoPFJ/KXbhFdfcIzj/cCDsp
	9YMc6G1wjyg==
X-Received: by 2002:a05:6402:1595:b0:6c6:ca26:f2e7 with SMTP id 4fb4d7f45d1cf-6c6ca26f4b5mr561022a12.3.1797247205249;
        Mon, 14 Dec 2026 03:20:05 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm10945218f8f.54.2026.12.14.03.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:20:04 -0800 (PST)
From: martin.jansa@gmail.com
To: yocto-patches@lists.yoctoproject.org
Cc: hongxu.jia@windriver.com,
	jiahongxujia@163.com,
	hongxujia83@gmail.com,
	Martin Jansa <martin2.jansa@lgepartner.com>
Subject: [meta-tensorflow][PATCH 2/2] bazel-native: add unzip-native dependency
Date: Mon, 14 Dec 2026 12:19:58 +0100
Message-ID: <20261214111958.1651726-2-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214111958.1651726-1-martin.jansa@gmail.com>
References: <20261214111958.1651726-1-martin.jansa@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 11:20:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5750
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin2.jansa@lgepartner.com>

oe-core no longer uses unzip-native for unpacking zip files after:
https://git.openembedded.org/openembedded-core/commit/?id=d12283e5ee0d7fbe0ff05a9ffa59e99993bfcd3e
but bazel calls it explicitly from PATH as in:
recipes-devtools/bazel/files/0001-fix-unzip-command-not-found.patch

Signed-off-by: Martin Jansa <martin2.jansa@lgepartner.com>
---
 recipes-devtools/bazel/bazel-native_7.7.0.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/recipes-devtools/bazel/bazel-native_7.7.0.bb b/recipes-devtools/bazel/bazel-native_7.7.0.bb
index 28f2aca..77d9b43 100644
--- a/recipes-devtools/bazel/bazel-native_7.7.0.bb
+++ b/recipes-devtools/bazel/bazel-native_7.7.0.bb
@@ -22,6 +22,7 @@ CCACHE_DISABLE = "1"
 
 DEPENDS = "coreutils-native \
            zip-native \
+           unzip-native \
            openjdk-21-native \
           "
 
