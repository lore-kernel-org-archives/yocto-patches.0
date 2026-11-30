Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27174.1796021018281990370
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PYdWicJu;
 spf=pass (domain: konsulko.com, ip: 209.85.221.46, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4316825f8f.1
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021016; x=1796625816; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5B74GtrThkB3cS5StChH32gY9PR66S5OzY+Q3Oua0h8=;
        b=PYdWicJuAunb0/4TOPwjBb8kJn5M4JbUKRSwcwipXGw5Vc+Q7aI40TA5yRarh4qhfB
         jK/x33H/T4Dnr+ZbQ3xw+6VYJLRB/gGVcEDd4PrihprhC2W2vLb/Vdn5G/Rp6PI2EKfO
         UW8xfnWZKhMKdnxuNxrFdbHI88smH/s//wNfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021016; x=1796625816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5B74GtrThkB3cS5StChH32gY9PR66S5OzY+Q3Oua0h8=;
        b=Q7R/4kQ5jQ7RdAqTB0IDEFrXTriGR8CaKmvuWuEHkU2z6RVKDVD83Sc7QEZE2JqLKx
         787Qu0e/6XI2DB8+WDtseBOEwaaMGlOf8whBJ8uVGHDPTTop6pAhz7Oi06HYXlzAaEnC
         JpKBk/2WCwrgG8LoNnFXawm6uP8GYGFxfIj6sYiURosFdE3bIXJPNYspjUj2rOVVqHmq
         UGwQrshWS3rTWksjNigpLNcZHt3HExm8GHgnH2+iHzF1ZB1zsQRvP0Yo19kXqs41JejU
         5Q2XO4wDAbHXRMQlAzoOpyPWw/8BdIlTzAKqQj4fuNhfHr8O4BXYI3Aj5NzAV62oLI8o
         QB4g==
X-Gm-Message-State: APuU4Z/fv3ZEkEAaHdTjV2czTpst3MH1xY2j5GcsE3J9GEZVxrCZtihd
	IzoIItf0wby/msvsEhn7sGSW603WofADanodOurPJmpmVjv60jeSy+rDSNgIcaqyTGKyuDcQ1Mx
	TUaJplyQ=
X-Gm-Gg: AZFdTZfxoOrCouextnmGgz8FrAZWvt7k0qZ7Zyk+gQaAEGC4y+9q/So/9IjKXJ7yE4n
	lS39C0HH4D30taExENaARYczE6DeR8MN6MLMTAl0JJlxNu8HE1+Qq6vPIKfB8VwD1H4wVynfPvT
	0RouZ+u/EzBtIQdyJVxjCU8QiQcZ/Gb+qL4TTttoNN7vNrVYJ8pP2RkWiSPZQ5akJAV7ruPmsCH
	JG1gOG4DmsdXHlH+MUxk2p3z50fSNsaXUKs7FZVm0m4C1pGtqhm7vNA2WXgB326+V9GG+9OJJ8H
	yoZ2fv1f3uWFTOlQLUgwQq8cxG/YcqoAnCRKhO0IWEsUS4CoLyWKiJ7p27x9ANwOofo/xhZiTPV
	vJtkuCv7gfgZOKOGmA0L0FEGs75OTakitVH4a5FVFgI5/TkySTx9bG3H62KOnAAn1RluHEFMHxJ
	zd1kbish5Io4tYFPBZAoeKjJfdERYqvFBdOfSy40bV6qtVI4I669HqDiQN5bbPEXjHEmP7n0tbR
	8+DgWWeB5GyC0hkrbpBDlLRgxxGd4EmRoMq0nZrzbc3yeO5kVYFW7LA+3PXcTHqnefExpF/dLFD
	Ek2PU7G5E0d+oojr3s/DIJr+pn3Sg4TM76dkW6feZLfhKXgRCVvQZEJ7Hmzxth0pS6eqppwo8jo
	J8M6RPIXqC7bb4fPaiX5I/NxCOU7wt0MMwdiB/en6ThW5W5HiVsc=
X-Received: by 2002:a05:6000:184b:b0:4a7:9630:7b36 with SMTP id ffacd0b85a97d-4abb3f15ddbmr67776987f8f.21.1796021016423;
        Sun, 29 Nov 2026 22:43:36 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.35
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:36 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 09/27] suricata: update PACKAGECONFIG[jansson] option to required
Date: Mon, 30 Nov 2026 08:42:54 +0200
Message-ID: <77ef056628b71b28ac4d24a9ab1c2819ea6d5632.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5609
Content-Type: text/plain; charset="utf-8"

From: Clayton Casciato <majortomtosourcecontrol@gmail.com>

jansson is required as of Suricata 5.0:
https://github.com/OISF/suricata/commit/e49c40428e1b9f7e5dcdb5857c3978d5cb859fd9

This is still required in the latest release:
https://github.com/OISF/suricata/blob/suricata-8.0.2/configure.ac#L828

On exclusion attempt:
[...]
| checking for jansson.h... no
| checking for json_dump_callback in -ljansson... no
|
|     ERROR: Jansson is now required.
|
|     Go get it from your distribution or from:
|       http://www.digip.org/jansson/
|
|     Ubuntu/Debian: apt install libjansson-dev
|     CentOS: yum install jansson-devel
|     Fedora: dnf install jansson-devel
|
| NOTE: The following config.log files may provide further information.
| NOTE: [...]/poky-whinlatter/build/tmp/work/cortexa57-poky-linux/suricata/7.0.13/sources/suricata-7.0.13/config.log
| ERROR: configure failed
| WARNING: exit code 1 from a shell command.
ERROR: Task ([...]/poky-whinlatter/layers/meta-security/recipes-ids/suricata/suricata_7.0.13.bb:do_configure) failed with exit code '1'

Signed-off-by: Clayton Casciato <majortomtosourcecontrol@gmail.com>
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-ids/suricata/suricata_7.0.13.bb | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/recipes-ids/suricata/suricata_7.0.13.bb b/recipes-ids/suricata/suricata_7.0.13.bb
index b863388..adee0c7 100644
--- a/recipes-ids/suricata/suricata_7.0.13.bb
+++ b/recipes-ids/suricata/suricata_7.0.13.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;beginline=1;endline=2;md5=c70d8d3310941dcdfcd
 SRC_URI = "http://www.openinfosecfoundation.org/download/suricata-${PV}.tar.gz"
 SRC_URI[sha256sum] = "bbc94cf0a297f4560c64569ed72867c799287defdaf6e6572ce769f48dd2559b"
 
-DEPENDS = "lz4 libhtp"
+DEPENDS = "jansson lz4 libhtp"
 
 SRC_URI += " \
     file://volatiles.03_suricata \
@@ -27,6 +27,7 @@ EXTRA_OECONF += " --disable-debug \
     --enable-non-bundled-htp \
     --disable-suricata-update \
     --with-libhtp-includes=${STAGING_INCDIR} --with-libhtp-libraries=${STAGING_LIBDIR} \
+    --with-libjansson-includes=${STAGING_INCDIR} --with-libjansson-libraries=${STAGING_LIBDIR} \
     "
 
 CARGO_SRC_DIR = "rust"
@@ -37,7 +38,7 @@ CARGO_BUILD_FLAGS:append = " --offline"
 B = "${S}"
 
 # nfnetlink has a dependancy to meta-networking
-PACKAGECONFIG ??= "jansson file pcre2 yaml python pcap cap-ng net"
+PACKAGECONFIG ??= "file pcre2 yaml python pcap cap-ng net"
 PACKAGECONFIG:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'unittests', '', d)}"
 
 PACKAGECONFIG[pcre2] = "--with-libpcre2-includes=${STAGING_INCDIR} --with-libpcre2-libraries=${STAGING_LIBDIR}, ,libpcre2 ,"
@@ -48,7 +49,6 @@ PACKAGECONFIG[net] = "--with-libnet-includes=${STAGING_INCDIR} --with-libnet-lib
 PACKAGECONFIG[nfnetlink] = "--with-libnfnetlink-includes=${STAGING_INCDIR} --with-libnfnetlink-libraries=${STAGING_LIBDIR}, ,libnfnetlink ,"
 PACKAGECONFIG[nfq] = "--enable-nfqueue, --disable-nfqueue,libnetfilter-queue,"
 
-PACKAGECONFIG[jansson] = "--with-libjansson-includes=${STAGING_INCDIR} --with-libjansson-libraries=${STAGING_LIBDIR},,jansson, jansson"
 PACKAGECONFIG[file] = ",,file, file"
 PACKAGECONFIG[python] = "--enable-python, --disable-python, python3, python3-core"
 PACKAGECONFIG[unittests] = "--enable-unittests, --disable-unittests,"
@@ -138,4 +138,6 @@ PACKAGES =+ "${PN}-python"
 FILES:${PN} += "${systemd_unitdir} ${sysconfdir}/tmpfiles.d"
 FILES:${PN}-python = "${bindir}/suricatasc ${PYTHON_SITEPACKAGES_DIR}"
 
+RDEPENDS:${PN} += "jansson"
+
 CONFFILES:${PN} = "${sysconfdir}/suricata/suricata.yaml"
-- 
2.47.3

