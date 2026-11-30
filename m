Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27173.1796021017550310819
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=amJHxjg/;
 spf=pass (domain: konsulko.com, ip: 209.85.221.46, mailfrom: scott.murray@konsulko.com)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9135988f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021016; x=1796625816; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U4x1NfpX5nHo1PfCIR/k1EieO0YY3SD95pUj3F5IpzI=;
        b=amJHxjg/rTnFNagzOYOuc3MPguIReqSknAx9xNQr6MDO5JYg6sva3DfaKYFbRZukbz
         J/B69L2D+3tuMIXDvJ8ch6Mm03+B2VOh4fm0rPJA8fKm3lNPea9HUI/ynq2vM405Lnvt
         E5ZHOm5WYIBO4CexPFQja55mGy0iSlXoF4elY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021016; x=1796625816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=U4x1NfpX5nHo1PfCIR/k1EieO0YY3SD95pUj3F5IpzI=;
        b=f/tukYD6tLuO9xR+qfOKFC65jshdxYFD1sn5kZQupXZ1A2dSYAKQohHvFvjjMvzoIU
         m+3ZSens19HKDwOsnT0tjQu0fGmBSyDzeSdFRSrIA3mq9cn9RaDCNcAd+SXsMkY5B83V
         Lo6X/2wqg1tmLf/33qM5jrWaxgntcbwNxuNGI0Un1tKstMNj7JqYsG2kb4ZyeP7E0tiG
         WhUrLKyDUkNt/R/giZyc83u+NjGdtk9wFZYwTRC2SUZyjEL5gPx0aKn9cfaFusHBaSQ+
         jdmKLL/6nQIhf/y1JRVGpcvdrKCdg661V6bDUkLEabZpwNSch/0lKQpD1iwZs1AwufIr
         K+yA==
X-Gm-Message-State: APuU4Z9XJBADDW4mAASE5uUarw8OqE4x8Yu1GEDqHcS3Dbahyljd90D9
	s+Z6HhlCgH6fOhEYB1Zyeh8R+ME3ltx9YXeVuLWH7xgoNShaIEy5Bs9G1w1e07gWbXPWMB5D3gD
	W/Wtpnow=
X-Gm-Gg: AZFdTZeo7rcX850J0uQqgt/ftPtqXiW0Sx082NVDbTUYFEjPaM3M0goUmHUbv6W0r8l
	tLvs1UR26BKleZyoNd5zaOHUKGCZADyooB9HSfzD267OFgwblF+ZrtDEldhKwCCUiH4yPOrbugO
	zQ0yUqLHIXaKx89fktuCS0ch9Hx5en/l1FNR6xk6Ry2kZSu1xzpsOXPSTxI+xUebB7dqL+7bmJx
	AWo+WN5EEglvh3QOACvdct/VHft0iaZE5ma7a0eMuwDyVyz6KLEtrC+febLKQQjlCKpj9Otectt
	4pd4d1BSv5FZfCmhLXSOpNyC/WiHdPNF87EVkdA8loNMALTLHlCvuvVnS1IpgYJrMkLThyjIUTO
	2P/Lg6dEfnY4cSHSWvgn6FfqbeAZDO93JI65RrhX5oUC5HtcEX0tXZlykV/4UUcEGhyv4dZmJf6
	sfgpp6r3HyL1KXt9LP3skrla6Cw0y2wB0Ag9QDOO6yh6mDO2eJRJV0+58ht/NYvWs/usSWfc24c
	eNU3EyMcpjX3X/jh5N7qP8Dh8Id9InJ7fDc4PRWmCyTnXrg3Ety3W1Ouj3iYVyFkPDyz1jUZUwr
	uYMpbBqY50Ix4q6I/iGgdOfQPR6c/8Z6o4dOia828DiLcSYo4kRkf3wIPPdt5ANYgVPHHXvztHK
	KeQvV/dBnLbSMqNu0JCHSNuE6/C6GbXk=
X-Received: by 2002:a05:6000:4545:b0:492:dddc:64df with SMTP id ffacd0b85a97d-4abb400bcbemr39577162f8f.16.1796021015701;
        Sun, 29 Nov 2026 22:43:35 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.35
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:35 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 08/27] suricata: drop trailing whitespace
Date: Mon, 30 Nov 2026 08:42:53 +0200
Message-ID: <500f05b3a05fb80bfd6d4c7557314ff679672051.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5608
Content-Type: text/plain; charset="utf-8"

From: Clayton Casciato <majortomtosourcecontrol@gmail.com>

Signed-off-by: Clayton Casciato <majortomtosourcecontrol@gmail.com>
Signed-off-by: Scott Murray <scott.murray@konsulko.com>
---
 recipes-ids/suricata/suricata_7.0.13.bb | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/recipes-ids/suricata/suricata_7.0.13.bb b/recipes-ids/suricata/suricata_7.0.13.bb
index 14be7ae..b863388 100644
--- a/recipes-ids/suricata/suricata_7.0.13.bb
+++ b/recipes-ids/suricata/suricata_7.0.13.bb
@@ -40,18 +40,18 @@ B = "${S}"
 PACKAGECONFIG ??= "jansson file pcre2 yaml python pcap cap-ng net"
 PACKAGECONFIG:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'unittests', '', d)}"
 
-PACKAGECONFIG[pcre2] = "--with-libpcre2-includes=${STAGING_INCDIR} --with-libpcre2-libraries=${STAGING_LIBDIR}, ,libpcre2 ," 
+PACKAGECONFIG[pcre2] = "--with-libpcre2-includes=${STAGING_INCDIR} --with-libpcre2-libraries=${STAGING_LIBDIR}, ,libpcre2 ,"
 PACKAGECONFIG[yaml] = "--with-libyaml-includes=${STAGING_INCDIR} --with-libyaml-libraries=${STAGING_LIBDIR}, ,libyaml ,"
-PACKAGECONFIG[pcap] = "--with-libpcap-includes=${STAGING_INCDIR} --with-libpcap-libraries=${STAGING_LIBDIR}, ,libpcap" 
+PACKAGECONFIG[pcap] = "--with-libpcap-includes=${STAGING_INCDIR} --with-libpcap-libraries=${STAGING_LIBDIR}, ,libpcap"
 PACKAGECONFIG[cap-ng] = "--with-libcap_ng-includes=${STAGING_INCDIR} --with-libcap_ng-libraries=${STAGING_LIBDIR}, ,libcap-ng , "
-PACKAGECONFIG[net] = "--with-libnet-includes=${STAGING_INCDIR} --with-libnet-libraries=${STAGING_LIBDIR}, , libnet," 
+PACKAGECONFIG[net] = "--with-libnet-includes=${STAGING_INCDIR} --with-libnet-libraries=${STAGING_LIBDIR}, , libnet,"
 PACKAGECONFIG[nfnetlink] = "--with-libnfnetlink-includes=${STAGING_INCDIR} --with-libnfnetlink-libraries=${STAGING_LIBDIR}, ,libnfnetlink ,"
 PACKAGECONFIG[nfq] = "--enable-nfqueue, --disable-nfqueue,libnetfilter-queue,"
 
 PACKAGECONFIG[jansson] = "--with-libjansson-includes=${STAGING_INCDIR} --with-libjansson-libraries=${STAGING_LIBDIR},,jansson, jansson"
 PACKAGECONFIG[file] = ",,file, file"
-PACKAGECONFIG[python] = "--enable-python, --disable-python, python3, python3-core" 
-PACKAGECONFIG[unittests] = "--enable-unittests, --disable-unittests," 
+PACKAGECONFIG[python] = "--enable-python, --disable-python, python3, python3-core"
+PACKAGECONFIG[unittests] = "--enable-unittests, --disable-unittests,"
 
 export logdir = "${localstatedir}/log"
 
@@ -81,7 +81,7 @@ oe_cargo_build () {
 }
 
 do_compile () {
-    # we do this to bypass the make provided by this pkg 
+    # we do this to bypass the make provided by this pkg
     # patches Makefile to skip the subdir
     cargo_do_compile
 
-- 
2.47.3

