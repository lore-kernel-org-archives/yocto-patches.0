Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.79771.1797267189894126272
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 08:53:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=gFMTuIdL;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so29897755e9.3
        for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 08:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797267188; x=1797871988; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVtx/D/FKQmTDNdrCzi+HckL9VQFEAg/OOhy9cLyClU=;
        b=gFMTuIdL5UHGniHhg6TSZ4LM/6jApMfdvK4Bt5xlwGHwcEsqsW2Wf+0fKNtyZDmnCi
         gQub4JySr2hQgyoifc6vlAWJ2zNZpEvVuzSZ1np5r77ytRv1OmFjEW6BCEHT8eWgB0Wj
         lvTZy7akWUYzjmNphaYKBdyOaN3xnPoge9xj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267188; x=1797871988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FVtx/D/FKQmTDNdrCzi+HckL9VQFEAg/OOhy9cLyClU=;
        b=v5/icihgVLyLDuyf3a+wDK83CQa7C4ej30SOQ8pC1ujkn4VDxHffWQypCb52EvpuHV
         awQ6JJzj5g4oxA6tgLYUV8wgPLTmaF1Y2XIkhy+Gh4fv8fLcbmrSaWKD5ZRNfO8/XeYS
         pLxBucxkecwjyDDxtim22SV/4FHrSUPsBrfHwRpnJBRB4y9HVpyDcvgBlWznD0pXnGWD
         uu9ImjT6lqhXVjobd6PA/uYEas+tIwqLim8fkZO3vix886Aod7dk3XUbsEuREtczD4I7
         EXvwdLcro6/saD1CLdrdQglDwVsH5cvzS2jdEzc6+t9zqzmhlJmFYdpLFkV3ucwHm1Bw
         bWhQ==
X-Gm-Message-State: APuU4Z/u+EF43m7dq3TRiP40PF1wXI/WIqVcR0ezwzTGCsAla9qmdLsx
	34Je7vavF0VviPxggRQGIHOoZmRQRGpS6S+KfqUJokcM7RlF+4Bo1aGEbGcy2Txy/Tt38J7YbYc
	Dre3ISYY=
X-Gm-Gg: AZFdTZfh4NV+RKdVRhAb7a1YI00mwSLQlPeL5MELXjlxqCBkgHlJlloebLf3YxTMfAI
	WufvttQYQh+sEQhdPjIZxtSqNQZCNv+I5B0gX2wP57bgmZoFbIRr+RTjruhrqg+CfnpBuHCHZ1Y
	p8SCg/nV77joORE5FLHcX5qsVOmevaTCKhcRrBzwk1n+ONiKjNh7mE7qbIcCXkAdIRU2Fu4ak15
	xfC7EH0kh+Fj57qtc8/lRBRMkyr2bicO7OI0wQ7dhkNI8MjiiOvEonDs+7MkwlMRsVLNAyJgshK
	J/3FBmhTs8OKe5TUMcotCglqIVkoVve/F31L/eNsgARnrHNuryhSInBJZwBXwlsbF1n9syDuTd/
	WvnB5efijn4jtjZ0CRuSMibPxnGSZ2OVLV4oNNadCP4Ahkq9EJlhxDLgQVqHGDHZ89FwP4O7Ati
	nLilqwBsANBRTo8YJxsHUtObK/o/HucI3lePjYDdll52mGIvlUStMUHfwxclUjHjyO4rdPHvOBt
	DbNOrLKaKwO04BtFL+ex5qnAqhqKBgXk9CnU2J7eCQrSWacdIFjwr6YeSGtsPCYUSiQLTu/Lvs5
	gbD68PVCB1ka7raA3DAfY5ivyL1DtxJq8EeuL0z6dWztYXsBIFSdAALO
X-Received: by 2002:a05:600c:8283:b0:4bc:8888:bef2 with SMTP id 5b1f17b1804b1-4bc88d50b0dmr94492475e9.30.1797267188062;
        Mon, 14 Dec 2026 08:53:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm329858435e9.1.2026.12.14.08.53.07
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:53:07 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: yocto-patches@lists.yoctoproject.org
Subject: [yocto-autobuilder2] [PATCH] config: Move meta-ti to a-full triggering
Date: Mon, 14 Dec 2026 16:53:06 +0000
Message-ID: <20261214165306.666308-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 14 Dec 2026 16:53:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5751
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 config.py | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/config.py b/config.py
index de494b70..8a269e0f 100644
--- a/config.py
+++ b/config.py
@@ -108,7 +108,7 @@ trigger_builders_wait_full = trigger_builders_wait_shared + [
     "qemux86-world-alt",
     "oe-selftest-debian", "oe-selftest-fedora",
     "qemux86-64-ptest", "qemux86-64-ltp", "qemuarm64-ptest", "qemuarm64-ltp",
-    "meta-intel", "meta-arm", "meta-aws", "meta-virt", "meta-qcom",
+    "meta-intel", "meta-arm", "meta-aws", "meta-virt", "meta-qcom", "meta-ti",
     "qemuarmv5",
     "qemuarm-tc", "qemuarm64-tc", "qemux86-tc", "qemux86-64-tc",
     "qemuriscv64-tc", "qemuriscv64-ptest",
@@ -165,8 +165,6 @@ builders_others = [
     "oe-selftest-ubuntu", "oe-selftest-centos", "oe-selftest-opensuse",
     "non-gpl3",
     "meta-webosose",
-    "meta-qcom",
-    "meta-ti",
     "vcontainer-tarball",
     "vcontainer-tests",
     "containers-library",
