Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27172.1796021016749821572
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 22:43:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=f8T+ETcC;
 spf=pass (domain: konsulko.com, ip: 209.85.128.46, mailfrom: scott.murray@konsulko.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so103210265e9.2
        for <yocto-patches@lists.yoctoproject.org>; Sun, 29 Nov 2026 22:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796021015; x=1796625815; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sme2oDYJ3CXxn8UpJPTCJymwPk34NkFKSj3K3ROV5KY=;
        b=f8T+ETcCsIqu+yACDuEi6N9Xq0II/wOSKqbFcuuC0QQ8DsciD3z7jT/Sxy+N6oJT7Q
         En5P+44V7LMl/VSjV1T/sFj1K/34SCqBHb3UOST54QavChsnxDt7kMUWNAgQhprFXYY8
         sYT28VHqg6RmRhjJQmpvAuWUdWQemn+0zPnTc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021015; x=1796625815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Sme2oDYJ3CXxn8UpJPTCJymwPk34NkFKSj3K3ROV5KY=;
        b=jDFnWAhXMMEBDlKuMnWAFdipdqvqW2Qlpt0TLy2EmGStkoCSeR+/z2zZB916e3l1L9
         6uM7jKhNfiifiLntpmDJE0nSRhkxlVkuN4km18Suet6rxciT4OQLCJim21QxHTR9jr1A
         ro448TYO6w/xsHEctCxxHn+sflkHFZ5BbN+AN3/5B4T2E1NSJccbPDMTdHjTwznExjkE
         jvAG/U0a3lv+1yAYsy2sXsYWdnQbgZy7u2o2IidUawLHBGCFHwZkPI7isc1wIIW2o6Ks
         8AFiFxQuNGfx/lVXJNV5s9TtQRjOmDzE92vOrBLTA5NqkVSLcQLx7mkwWM5jzAMirnMp
         cGWg==
X-Gm-Message-State: APuU4Z9Gzd59xmgwhI3ZvdLZAWQi1k2Nye9ZKd5JHJSEtPaH0a5s06qX
	8yyV1vLJqPaFaANluvAsvGb4bZ3kKq7mbYZ+eBersXPFij+yUL5MKvzbDi41J7e0ZIGi6aHWH/4
	vl5/Nuo8=
X-Gm-Gg: AZFdTZdhPdqdeVs5Pyfedyut/OVjsUwMylK3TDSO0gID/cvrUYl1wW3m5VMp6lf0nwx
	VCYFXN06rSGSuwolc+e0HH9gWW6t+aPYGkUusBnPMBvgqfuZHe7doZwrdjHXBSTJcEuLnrsecp/
	xMIYsFUGlLQ3++LkfkqmL7jB5W+FxpeMqC4YT/ZF4xHCERSWsF690D61MnDcMDCJCDcU9Jx+eLK
	rSCYYcWY1ZtYzcROzradCokZx/sqs0DGUMoH8QJD30aHRJPjOkPIAv3MjuhnzFhZ93YBW0Qma9c
	3PFejN0CkL+At8qj2FxHymRlOG9Hkj8i26v+rLF5gDdf9IedEA+HZRgp+e0kSu8rktHBzHf5Ehf
	85OrvnmZx+0VS6URnKA4T36jgNvztwN014IqkcyVm6u3zv/UJX/BoIiQ51VZS1FXo5WT8aiKjk7
	Y8ErsxHHK4RrE+Fog2ZukzFhyFGQQ23zHhnD9xW+JUrME/XPRtJmIKaqTWImhx+J8KgeMI3syeE
	3G8XiL0nn/hwIYOw3M5/q5U99Qo+j1K35yxXU07D8KqoB2NTFV5wvIdfAhix/Nw+YMKeNUDGu29
	zsg9y2H4mOMGRyvpMGXXPTAiYa2kuOHRMj+4ghgaY4a4m5jUk4ms0J3UovNrh3NFS1v0fbQIeD3
	+kufl3G2GGe6kTlnHWXlNsG0clzu+Ow==
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id 5b1f17b1804b1-4bb88820436mr663135325e9.35.1796021014942;
        Sun, 29 Nov 2026 22:43:34 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm60434756f8f.7.2026.11.29.22.43.34
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:34 -0800 (PST)
From: Scott Murray <scott.murray@konsulko.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][scarthgap][PATCH 07/27] suricata: drop deprecated nss, nspr PACKAGECONFIGs
Date: Mon, 30 Nov 2026 08:42:52 +0200
Message-ID: <266307b385d86a46a75a9172816f31c04c413f74.1796019369.git.scott.murray@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796019369.git.scott.murray@konsulko.com>
References: <cover.1796019369.git.scott.murray@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 06:43:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5607
Content-Type: text/plain; charset="utf-8"

From: Clayton Casciato <majortomtosourcecontrol@gmail.com>

Default add in 3f95047ae1e1d ("suricata: package update to 2.0.8")

https://docs.suricata.io/en/suricata-8.0.1/upgrade.html#id7
As of 7.0, "NSS is no longer required. File hashing and JA3 can now be
used without the NSS compile time dependency."

Removed in 8.0:
https://github.com/OISF/suricata/blob/suricata-8.0.1/ChangeLog#L647

Signed-off-by: Clayton Casciato <majortomtosourcecontrol@gmail.com>
---
 recipes-ids/suricata/suricata_7.0.13.bb | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/recipes-ids/suricata/suricata_7.0.13.bb b/recipes-ids/suricata/suricata_7.0.13.bb
index 75e523e..14be7ae 100644
--- a/recipes-ids/suricata/suricata_7.0.13.bb
+++ b/recipes-ids/suricata/suricata_7.0.13.bb
@@ -37,7 +37,7 @@ CARGO_BUILD_FLAGS:append = " --offline"
 B = "${S}"
 
 # nfnetlink has a dependancy to meta-networking
-PACKAGECONFIG ??= "jansson file pcre2 yaml python pcap cap-ng net nss nspr "
+PACKAGECONFIG ??= "jansson file pcre2 yaml python pcap cap-ng net"
 PACKAGECONFIG:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'unittests', '', d)}"
 
 PACKAGECONFIG[pcre2] = "--with-libpcre2-includes=${STAGING_INCDIR} --with-libpcre2-libraries=${STAGING_LIBDIR}, ,libpcre2 ," 
@@ -50,8 +50,6 @@ PACKAGECONFIG[nfq] = "--enable-nfqueue, --disable-nfqueue,libnetfilter-queue,"
 
 PACKAGECONFIG[jansson] = "--with-libjansson-includes=${STAGING_INCDIR} --with-libjansson-libraries=${STAGING_LIBDIR},,jansson, jansson"
 PACKAGECONFIG[file] = ",,file, file"
-PACKAGECONFIG[nss] = "--with-libnss-includes=${STAGING_INCDIR} --with-libnss-libraries=${STAGING_LIBDIR}, nss, nss," 
-PACKAGECONFIG[nspr] = "--with-libnspr-includes=${STAGING_INCDIR} --with-libnspr-libraries=${STAGING_LIBDIR}, nspr, nspr," 
 PACKAGECONFIG[python] = "--enable-python, --disable-python, python3, python3-core" 
 PACKAGECONFIG[unittests] = "--enable-unittests, --disable-unittests," 
 
-- 
2.47.3

