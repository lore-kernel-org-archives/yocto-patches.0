Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6733.1798878101893677922
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 02 Jan 2027 00:21:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=thVlR+pI;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: gael.portay+rtone@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc56e6f2bso2893555e9.2
        for <yocto-patches@lists.yoctoproject.org>; Sat, 02 Jan 2027 00:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878100; x=1799482900; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HANogcF0uphpQ5EiveLRYRkdjbUf8h5Oyl2Ir2/+b+Q=;
        b=thVlR+pI3Fm+AwM70DcSMi1F8IBtkpM7VIjLls8K38W2/Ww2I2VErHEdkpmgRBN7xA
         qRErtzyJF0lWpVWeC96qllf7jpbw/LyZzXmVAoY47n1a1Eo4l68A5fnfF/amYi6Dv1Nf
         fWAbZ/Hyv9VTtc48jYegIaqpGusULwkeE37LcGicpCDDaM/+eDAnNWfAk+3tGj0bToRl
         WybCf1NoNcSK0bZw3vNv6FMstUaHi94zBONGYFOGzV8yHktCDa3GLOtyc/+2DKl3mk9W
         6oww6eY3hhpaT6CugngoyCzqB1/l6K0iti95EgjWVeeLU/X4q9RmIdxCx0eyBAtlC3HE
         ovAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878100; x=1799482900;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HANogcF0uphpQ5EiveLRYRkdjbUf8h5Oyl2Ir2/+b+Q=;
        b=UU4matVDUBx/jx/Ovd4WqWcDGxr73Z/St7LxLCWTxTXpmlxxQrCHDY4dJTp2gPaSUp
         6/a9EfyT19G0k9xuKKSIEPQAYJp28VpSHML8CRrafdeU1HE+hLD4a+jPtNkX7z+iMOOg
         D82dNO3M+Ioe2LBs4UjN7lTVrgeaMq4tA5XGiBsHrDwTyc93IngcGKR/ALepHB+fRb8T
         fxZ6lDMXMOq4EyOyPLlwku6cA7mMLoTaelNCVjFq10JZdqSrOE6DCbTC+4wewoyj5qRn
         jrvJPHDzXsy1BaHzTEan1OLU5MR6gGsZg5I5uaDvKUMJMVQxICx/vrUxP0rvIC2XblK5
         n6+Q==
X-Gm-Message-State: AB4q+uFYkJQ6SZ1fTFUX/2TbhoLkxVlqmLOxuVeF2UHgPAAbEp/EUGl8
	1X5MVzF9RbX3RDcD53U7Lh+d6zwuOIPz+o9svaYJp/EV/y8CrSCKoQHwXmQ2LMuO
X-Gm-Gg: AZFdTZceoy2sfLAAfFx6EdsOFmemlbvWYms7u1w/oXZSrxDMm/JKFyM7c4pjSjw6rOm
	guUBA1rLKEmrpaJC100vvunlMZuAYhvaP7vAv8QerPt4hx42UViJehWL1drmw+MpORcNLgvH4ou
	fXO0Nv7vvkX1XyP1WPggWGyToob4QVpgdSS/K/AeR2qL6OnqHa0zYx0gnRFz+fZwQsbPWL4jqsh
	b1zDvnhs4esAdb4jKiIMcirl/Qawb5N+bQaV5GSLNK/dbsncmr1cPqbv8Q7FtkQ6oj01p7qHGO5
	HMHOz3pA0hJGtOPtfz5+yq2zuNZ+aMpUzvbadPe57JCA/ZcTuWGZ53zl4onxZKUcRyxjY/kC5bU
	duUGW/+4xvSeEdXOQewOWKLapwLdmuV2Lzsd3njfs/P8uZDIWtcR1PV9dl7rbe73BZnh4FyY9QY
	xjyV6wBrGGxk5xo9uEeweJydcQDLUkD3H1tPL1fJ8v4tevWMTLRv6vcscoBBL5bsgdTE69eNBLo
	RV1bH51kS2m0ftyl40Z0FWjzdKvNG4XL+YGyuM48hnp6G1W9g1vu+89ZgEbdFEHk0arfSYZO7f0
	iHcCDXv6FKCaPtAWco6RpkfaMaIFGqK4aYAIRFLlZwSlTHtnUIi5X9gu9UYZmVc0h/o9IqtSMt/
	h+zIFO+P1QU2PIBmXR93zQCOicrhL
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr497721505e9.1.1798878100197;
        Sat, 02 Jan 2027 00:21:40 -0800 (PST)
Return-Path: <gael.portay+rtone@gmail.com>
Received: from chipmunk-161.home ([2a01:e0a:1169:72f0:7653:dbf8:a388:3385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm567871985e9.4.2027.01.02.00.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:21:39 -0800 (PST)
Sender: =?UTF-8?B?R2HDq2wgUE9SVEFZ?= <gael.portay@gmail.com>
From: =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Cc: twoerner@gmail.com,
	=?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>
Subject: [wic][PATCH] bootimg_partition: add bzImage to the supported kernel types
Date: Sat,  2 Jan 2027 09:21:22 +0100
Message-ID: <20270102082122.861735-1-gael.portay+rtone@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 02 Jan 2027 08:21:47 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5878
Content-Type: text/plain; charset="utf-8"

The plugin looks for a known kernel type among the boot files to
generate the extlinux configuration.

bzImage is missing from that list, so the kernel is not detected if it
is installed under that name; wic ends with:

	wic.WicError: No kernel file found

This adds bzImage to the list of supported kernel types.

Signed-off-by: Gaël PORTAY <gael.portay+rtone@gmail.com>
---
 src/wic/plugins/source/bootimg_partition.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/wic/plugins/source/bootimg_partition.py b/src/wic/plugins/source/bootimg_partition.py
index 2e89b6c..ee8ce8f 100644
--- a/src/wic/plugins/source/bootimg_partition.py
+++ b/src/wic/plugins/source/bootimg_partition.py
@@ -85,7 +85,7 @@ class BootimgPartitionPlugin(SourcePlugin):
 
         if not custom_cfg:
             # The kernel types supported by the sysboot of u-boot
-            kernel_types = ["zImage", "Image", "fitImage", "uImage", "vmlinux"]
+            kernel_types = ["bzImage", "zImage", "Image", "fitImage", "uImage", "vmlinux"]
             has_dtb = False
             fdt_dir = '/'
             kernel_name = None
-- 
2.43.0

