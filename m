Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1529.1798760467063268580
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 31 Dec 2026 15:41:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=anyNA2ez;
 spf=pass (domain: gmail.com, ip: 209.85.222.169, mailfrom: twoerner@gmail.com)
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94bc68130cfso875796685a.2
        for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 15:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798760466; x=1799365266; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SmkLQVIcRygrgcR6Z5J9iYIsyx24jCHg6krWHISirdw=;
        b=anyNA2ez31wEJ7ZYm5nzLIn4/VObUPMq3mAzRnxJfdHifTkTXVU1QFNA4OLbp0oX/m
         e26G+34LpkBvY/WMQHSfuJ7pbgHXpmNo8Zh3X+JNgI1MXdRHXtv5GKCUCc5ebQh+jzWn
         O0Qj4QyLVk01u5jvUO+FckwNSBa+6AQVHxmPpMLjiJL70/e/FnY1P7DtoAsGN9E7NmfB
         PKRlPXTz1CPrLeh8Tg8jDWrvaANp//jfBJoJnd7wUOw2nX8dRQJjLfj8hULFWJjLP6ci
         Vl5E1Ib+shrEDtcf/ANRMaZBjYD5U7+an4nDt/fW+SAaMNtKwQ3PIEaGmJ3DJlSIu9+K
         TGvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760466; x=1799365266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SmkLQVIcRygrgcR6Z5J9iYIsyx24jCHg6krWHISirdw=;
        b=1XFZoZI+kysU1UUeKKG8WaGDNkHo1KhSRCj6af0SECMdw6ItUl+37N7TUm55iaXKRB
         LXGcVzFXnp62Bn33se0S2Qa3uXwcH9w2dvTG+2BlFIyLoF9T59qaH+6j+cl7WQdD3jnv
         jygDIsMoIQgb2AWIcNccRD+wrV4vddp8vI/Zu/wma3zmIMDM/eLIOC1FobJUph4QmD7S
         LgXXY7SlErWJcZ2eH5TgKPS4oI1tS0TdawS0TiLSGwhEl364VYmCduH1wSGKnmo5mO3Z
         TMg5ngf79pU9QRXLkjNcG58sMYtqh32V3BVFlCx+J0WcO6ZwrrNX0RSIfyrGZi31qrgT
         0xRA==
X-Gm-Message-State: AB4q+uFisfib0tXm7wLHUciUNj+APf5mOoWE2BvZgxxSVZMSAdqra0id
	wvRTHXUg5JtlFaE68Jr2+3DYi4hRLuqrHitY8cEILQgO5+yLSeG+Xj9on+a4A/Mi
X-Gm-Gg: AZFdTZcRqR4bqqwyw3wgrDGeTzejJHe/3G+dsyAhjWL+Zu/0Oz0v3d1nZvRylQWsDuM
	JAXOLLx/6GCV07z4AypeP3be17h3l3Yp3mmBwkVED/4BHQbInRMjiYoNeaAPGtvUF1YWGdWrmH+
	QMqNVeRbNF4MT7wjBBfa6QXcP2WLok1MuXslEaoyh0yfkD8HMOFI1tQEN/UQ39EBVzmi96wOUvw
	iIoV73S1cme9Q7xE4wAgRroPQipWzGPEv7xQdzQTstoop5dz8v4nRrK5ATkI8dguORWgxhna+CT
	caOVNYLbMkwblci22DRkz7mQ8vB0gJmFMks+Nml3ncPBwu3eynRt5YxL9FsiivARVaUP1WwZH4q
	FOxFzk0Vyi17Nd5NR4GF93t4Qht/fl2XOG5x0hoG7wHJS66MbSv+TVZz4SWY5dA2xJdRifB9WVU
	FvTF6aOYzWDa11P8y4s/tCIKjgG5b7kN+ZjWmV7xUNOLdWXmkcOwkzULbuSSJKQHKHG0mJ4QPOP
	V21Zw1uvc1wvE+Bqvk85Ths62RbVDSzhdky9dhHZzWshVMMcHC5s6fSZX+kDtGWbdvQ9O8MKcG8
	b67UzEOgKXXkJcBHcgr6FP86ZCrJl50C0MPn7mwnGKBOTiIh//tluqGeehDBu1u5rwAPxW1cokW
	fIvIuQ7gXEIkaNlCIRtBWyYC2HiEyksaJ8a3qFYYEwXJZwTD9XghBU5DFJ3DU6+tj8oCeTbx8ug
	==
X-Received: by 2002:a05:620a:c52:b0:957:74ac:2b34 with SMTP id af79cd13be357-95774ac5dcamr4583521785a.12.1798760466085;
        Thu, 31 Dec 2026 15:41:06 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm2954894885a.30.2026.12.31.15.41.04
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:41:05 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-rockchip][PATCH 1/1] kernel: compose BSP .scc descriptions dynamically
Date: Thu, 31 Dec 2026 18:40:58 -0500
Message-ID: <20261231234058.1310216-2-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261231234058.1310216-1-twoerner@gmail.com>
References: <20261231234058.1310216-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 31 Dec 2026 23:41:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5865
Content-Type: text/plain; charset="utf-8"

A kernel configuration needs two parts: hardware (from a BSP layer) and
policy (a Yocto kernel type from a distro or policy layer). kernel-yocto
only accepts the two already combined: it looks up a BSP .scc
description that names both the machine and the kernel type, so every
(machine, kernel type) pair has to be written in advance, and a kernel
type from another layer cannot be used with a board unless someone
writes that pair.

A board's BSP .scc description can now leave the kernel type out (with
"define KTYPES all" in place of a KTYPE). When no BSP .scc description
exists for the machine and the selected kernel type, one is composed
dynamically at build time (from that type and the board's BSP .scc
description), so hardware and policy stay in separate layers and are
combined only when the kernel is configured. Only Rockchip machines run
the composition, and a machine without such a BSP .scc description is
unaffected.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 recipes-kernel/linux/linux-rockchip-kmeta.inc | 36 +++++++++++++++++++
 recipes-kernel/linux/linux-rockchip.inc       |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 recipes-kernel/linux/linux-rockchip-kmeta.inc

diff --git a/recipes-kernel/linux/linux-rockchip-kmeta.inc b/recipes-kernel/linux/linux-rockchip-kmeta.inc
new file mode 100644
index 000000000000..f4a0f2d7cbb0
--- /dev/null
+++ b/recipes-kernel/linux/linux-rockchip-kmeta.inc
@@ -0,0 +1,36 @@
+# A board's BSP .scc description can cover every kernel type, with
+# "define KTYPES all" in place of a KTYPE. kernel-yocto looks for the
+# machine's BSP .scc description for the selected type, so when no layer
+# has one, compose it: the selected kernel type, then the board.
+rockchip_kmeta_compose() {
+	kmeta=${UNPACKDIR}/rockchip-kmeta
+	composed=$kmeta/bsp/composed
+	rm -rf $composed
+	[ -d $kmeta ] || return 0
+
+	board=$(spp -I$kmeta --find -DKMACHINE=${KMACHINE} -DKTYPE=all) || return 0
+	grep -q -E '^[[:space:]]*define[[:space:]]+KTYPES[[:space:]]+all[[:space:]]*$' $board || return 0
+
+	includes=
+	for f in ${@" ".join(find_kernel_feature_dirs(d))}; do
+		if [ -d ${UNPACKDIR}/$f/kernel-meta ]; then
+			includes="$includes -I${UNPACKDIR}/$f/kernel-meta"
+		elif [ -d ${UNPACKDIR}/$f ]; then
+			includes="$includes -I${UNPACKDIR}/$f"
+		fi
+	done
+	if spp $includes --find -DKMACHINE=${KMACHINE} -DKTYPE=${LINUX_KERNEL_TYPE} >/dev/null; then
+		return 0
+	fi
+
+	karch=$(sed -n -E 's/^[[:space:]]*define[[:space:]]+KARCH[[:space:]]+([^[:space:]]+).*/\1/p' $board | head -n 1)
+	mkdir -p $composed
+	printf '%s\n' \
+		"define KMACHINE ${KMACHINE}" \
+		"define KTYPE ${LINUX_KERNEL_TYPE}" \
+		"define KARCH $karch" \
+		"include ktypes/${LINUX_KERNEL_TYPE}/${LINUX_KERNEL_TYPE}.scc" \
+		"include $board" \
+		> $composed/${KMACHINE}-${LINUX_KERNEL_TYPE}.scc
+}
+do_kernel_metadata[prefuncs] += "${@'rockchip_kmeta_compose' if 'rockchip' in d.getVar('MACHINEOVERRIDES').split(':') else ''}"
diff --git a/recipes-kernel/linux/linux-rockchip.inc b/recipes-kernel/linux/linux-rockchip.inc
index 46bfc0c155f0..e97c89ba897b 100644
--- a/recipes-kernel/linux/linux-rockchip.inc
+++ b/recipes-kernel/linux/linux-rockchip.inc
@@ -1,3 +1,5 @@
+require linux-rockchip-kmeta.inc
+
 FILESEXTRAPATHS:prepend:rockchip := "${THISDIR}/linux-rockchip:"
 
 # 32-bit devices
-- 
2.50.0.173.g8b6f19ccfc3a

