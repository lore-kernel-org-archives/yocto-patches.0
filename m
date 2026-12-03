Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13875.1796305110651239148
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 05:38:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=ABKfJMR1;
 spf=pass (domain: snapchat.com, ip: 209.85.128.49, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so111863885e9.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796305109; x=1796909909; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MClSkIiB7W8Arlh/E/b8c3FFO1La2lhCYea+be21t4=;
        b=ABKfJMR16XYRY3E79Q/zTRfr9txj7EPmNh37Dbo9+LyUkwlca81yLaHitjaNmfQgOy
         Vh9s4fkqKpdv1dn4oG8JUMOro0YJxTAJsqaqf73LGJsetmUuQNo6D1fm1p8rNGuKcACz
         7wnFsVFy8WTdX5Wq7ihRs5bjIPKbwReTXZG9A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305109; x=1796909909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MClSkIiB7W8Arlh/E/b8c3FFO1La2lhCYea+be21t4=;
        b=Xh+tHGShsDanF5KmfjITYkfa8AddOnuygPOnV1SjZOkWRfjR5MXpkkYxXbwGf4gl20
         XgyCysKq2CHYmAYbXvaRKewvRIhgbOQPDZ6kjrzfH4owRTE97h7qNu85QF/jypwFGaTP
         nryNQ2biV5YEnaJBRPPfkjn2cKUpQ4RGV2PDKbxLAuAIAZ7cvw7L/nui/g+N/m+s8wXm
         LI+UXD6fdYVsi/HsfbB6RXYaS8nvX/cV9CozIE+nMPDsFjhDtzD6+gH3QE6PX4u5E8SO
         VpuK51F6/PJ52jUBXbyMEhgwgcf1D1AxD+y6/iWaPBGjK1MbKiHAsgc8AkRrbxHNS49a
         rAjg==
X-Gm-Message-State: APuU4Z+ObOwg6Gjg+WeajSBFUThvgHU+DrXo3sz3v+FtN9lBL+ZLp2H/
	xnGt2hpiYRQqAOl9/OV4bgw2r61E3diqelEytTlIUKuEvlHmdcaohN9hZANmDxPOG1CidKxf8EA
	zP13HECk=
X-Gm-Gg: AZFdTZdBX7jwkbBtJwOkl8oik9/m+7gFf+FrY5J73L/Nfs/PFk9RXvVcINahyDo56/+
	Ud4m0+ye7qmG2y/Q4UdtXJsIitqyM9vlpfSpk75KFuuqALworp5qyKzw4gULyyJvYkc7XFUaIu9
	QmclBrxdAJgn4DMZf6fz+5RixQMam5VmIRgtj3aVeU/t8bLYyMZPe+HIGHcvYGvaNKoxZfgdhZ7
	bybsf+fT/D3McPgxw+C+829tZmwoZVit8gxM0AzIq/EauiAi5S5/SVqvojvEdwMODNYAREEwxOg
	4D3agJeH2gWAHHeSzqEoEMz4mmtvH4CYsJB5rsV6ET/bNqQxQiiXd7uoNnFhv5CUTT9/Ql9jkw1
	uxM+l8GBdwnUd8EG78zsDNvzsfupEbPlIsx9FgcQaJdLZ19rxuOka+IJeMQtAaumXO2dHWxdE2q
	C3UlTjbybsPnERF7nSCij/Dp7w09+/7vSNC2zYpYTQSjEgQI4pm2aNKLdg50J3EQO7OrKXhz1Z1
	siuB34KCxePB6XmJn8NOgYNsEyd0s9JBBnAEP9E6pjBFmTlxRMvOGMqGutCKcF8reODPHd/19vr
	z9T23e7Toukql+CC2uA40hPigr/F8Tyvj3QCvFlueKShQODMqy6C+SscVGgIrgL0HZik5BOQZc1
	ydiBFSSdHapafHTarJkR1alowyw6/3Yzj
X-Received: by 2002:a05:600c:1d2a:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bb88814031mr1039186465e9.28.1796305109073;
        Thu, 03 Dec 2026 05:38:29 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from lj8k2dq3.sc-core.net ([85.237.126.22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm116661395e9.11.2026.12.03.05.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:38:28 -0800 (PST)
From: ecordonnier@snap.com
To: yocto-patches@lists.yoctoproject.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
Subject: [meta-darwin][PATCH 2/3] lldb: fix install_name_tool for liblldb, libclang-cpp and libLLVM
Date: Thu,  3 Dec 2026 14:38:17 +0100
Message-ID: <20261203133818.967228-2-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203133818.967228-1-ecordonnier@snap.com>
References: <20261203133818.967228-1-ecordonnier@snap.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 13:38:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5658
Content-Type: text/plain; charset="utf-8"

From: Etienne Cordonnier <ecordonnier@snap.com>

The binaries reference @rpath/liblldb.<PV>.dylib, so the previous
'-change liblldb.<PV>.dylib ...' matched nothing and silently did
nothing. The only rpath left is the absolute install prefix, so lldb
failed on a relocated NDK with 'Library not loaded: @rpath/liblldb...'.

Match the real install name and cover lldb, lldb-argdumper, lldb-dap,
lldb-instr and lldb-mcp.

lldb also links libclang-cpp.dylib and libLLVM.dylib via @rpath and
failed the same way, so rewrite them to @loader_path/../lib/ too.
liblldb.<PV>.dylib has the same @rpath references to libclang-cpp and
libLLVM with only the absolute rpath, so rewrite those to
@loader_path/. -change is a no-op for a binary that does not
reference the library.

Tested: macOS NDK nativesdk-lldb build; the packaged binaries now
reference @loader_path/../lib/liblldb.22.1.8.dylib.

AI-Generated: Claude Sonnet 5.5

Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 recipes-devtools/clang/lldb_%.bbappend | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/recipes-devtools/clang/lldb_%.bbappend b/recipes-devtools/clang/lldb_%.bbappend
index 7fe8cb3..969ce17 100644
--- a/recipes-devtools/clang/lldb_%.bbappend
+++ b/recipes-devtools/clang/lldb_%.bbappend
@@ -44,7 +44,15 @@ EXTRA_OECMAKE:append:class-nativesdk:darwin21 = " \
 "
 
 do_compile:append:class-nativesdk:darwin21() {
-    ${SDK_PREFIX}install_name_tool -change liblldb.${PV}.dylib @loader_path/../lib/liblldb.${PV}.dylib ${B}/bin/lldb-dap
+    for tool in lldb lldb-argdumper lldb-dap lldb-instr lldb-mcp; do
+        ${SDK_PREFIX}install_name_tool -change @rpath/liblldb.${PV}.dylib @loader_path/../lib/liblldb.${PV}.dylib ${B}/bin/$tool
+        ${SDK_PREFIX}install_name_tool -change @rpath/libclang-cpp.dylib @loader_path/../lib/libclang-cpp.dylib ${B}/bin/$tool
+        ${SDK_PREFIX}install_name_tool -change @rpath/libLLVM.dylib @loader_path/../lib/libLLVM.dylib ${B}/bin/$tool
+    done
+    ${SDK_PREFIX}install_name_tool \
+        -change @rpath/libclang-cpp.dylib @loader_path/libclang-cpp.dylib \
+        -change @rpath/libLLVM.dylib @loader_path/libLLVM.dylib \
+        ${B}/lib/liblldb.${PV}.dylib
 }
 
 # lldb-dap's rewritten @loader_path reference to liblldb.dylib trips the
-- 
2.53.0

