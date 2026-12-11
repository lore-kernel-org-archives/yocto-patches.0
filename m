Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10153.1796990068884415628
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 03:54:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=k6tqgSwl;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=E7Uqx2fZ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppUF904660
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 11:54:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VuuzP2iZmWURkjACQtjtsgTE
	1Q7if+Tj/c9srxs289Y=; b=k6tqgSwlzdHvYgh2nNsuE1IhGVFbDCgJDbK+P8rx
	GjpQh1bL4dVQtFApK2nU1egDdNl9OAr49ScqYEtqroqdOwRic6Q2GlLSO6MMdxEx
	Tjt2XYY65dfI1oIdDb+mPcrevSoeDSjeeMdYsRUjj72CCEBFy1OvkZ6OmEBTL9X7
	wqqBMsPfyCmzgnXC0MQApIsXvYGX7LZ9V1YjQLPeA1mgBsUPrNnQPhXra4zjy3RV
	3ZaoNmZ+ipPs8/YDvF9oP3/MEQH/HUtwGM7FUX6aRXj3Oc/KOwTGTeerAJyQtT2k
	NOQNfw/M7sRnzW2dEaBVVK2EFAvtkVtbFc68NwRPCYCGPw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa9q1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 11:54:27 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210ad74fdeso14883626d6.0
        for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 03:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990067; cv=none;
        d=google.com; s=arc-20260327;
        b=BdMtesTpR35Di5I4gJC81lgwOTisMJVv2hm/pIACCrRO98Yxg9Y8VUtL9GA0zyNdkA
         1V4D+hsOXdAbKvAwlzpsKR1S3+jlzc9E6LOAlKt5aBbYuZ54RdnFgut2BCKNu0aZjAst
         MPssldPLQLOUtN10BYyW2lyWSb72qFAl6rAkIB32uqhynF+vZ6P1fztiaWJN3byxkZto
         H3SPt1i3HSrq7FD3ikmORM3OT0luZE0P6RxBDkpjQVQGlSRqywIBBQn+cAH8FrNL2Gu6
         DHgU7o1TEGjWAY/9LMk23RkBBgyeDCZsxlyM6vonskz3Sj3TDA0hp6e9dWbUGgyFLxy5
         7EvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VuuzP2iZmWURkjACQtjtsgTE1Q7if+Tj/c9srxs289Y=;
        fh=lmUhp1Q4xBs2KBimPojkwPi/iW8tKhNUvPo07gIZDvE=;
        b=Au25DyCpskRWZVEywoslvQtyWReuhgJ0lNIhTcsT2KlWHqhb13XDfYAwnJ038YwdD5
         9gJZ2m/BFJgJmZX61fig+Kq4jYvNYqkAfmmpycSXGOnkt/JH8aG/4Md6CcvSDwqnHAhO
         4hBZ5VMqWYpggtqN5pw/ZvJjYb0IEg+gmrA++ebCA0V8BojYKBH2hYqWX6eUUwsFDETq
         qCYohiWB9vMKAP7Q1CDCYNfJr6y2QqLG2xXvMbnnq/UKTj3HH5xl9+r1kN++PJCuQO+s
         Dy99l2ovncup9pp9blvxFAKxqJ9xN66fhUIARZ5gKunhtN1kDTmYW4WU31cf1xtugpvY
         C+2g==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990067; x=1797594867; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VuuzP2iZmWURkjACQtjtsgTE1Q7if+Tj/c9srxs289Y=;
        b=E7Uqx2fZINrOl/55zwdzPtABg3IO4GfdVUPyBGhW1wk6WGYfJa7IfnpIu5xZwV4kyj
         J52bHlRFqcM3CnlcUh2RN/nBNE/TIW6qIE07zAWrqkRBmkgE6k9xOHUMnV6UrA8yofsj
         szt95cKqDb4mytGO9HsW21llJ6UjmCIk7ZPHiXFxma4iGGYNTUy6xCmSrJEpWhHK1QxL
         cHVcab6MP6l0aSaXsb0MviPYyLVdOhBDAQmEGD4MglHfqWuLWHdrWmPZsqQh/tKsPE8V
         J84tQSgrgaRukYuepz6ssBJ5f+FDA21Vzs2FlUCQ57SKnVwBqXAr/5ff5jiKTRdfAk/C
         VnWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990067; x=1797594867;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VuuzP2iZmWURkjACQtjtsgTE1Q7if+Tj/c9srxs289Y=;
        b=MwKgEL/nkAqEkD9a0wCfDxtqGLvanBzHFTnf48/o4lz/fvcZ4pedqobILwDf87FQ52
         cAQqyJ5FuSU+ZSeO4PM1AoCUYVyCxA3Snz2Ci2kjnJRlITzbBWOek2mu/8/38Ra0MCxn
         VvsIRzW3OxZhgKIEO3z+XWLPbq3doOyKswBhESw1yI6Jot3aTlZc3PUFqleo0SlszMCJ
         bC8ijgcsUsVqGr2ExsKDY9mJS9x+AFcrpsn6Ix2W3RQNEeMKkCBmLnlIDQ1TGm59jgbF
         MPcxmR23huqkEuVw8ytEy6gckLJPNsLaZHkRUP892VmWuIzN7dPFhf/t7mwakj5BbyTI
         6NMQ==
X-Gm-Message-State: AB4q+uEN+x45l7PScSB7PGRlZzF60s7ujUvxydSIUg9II6BEjE+rtbCg
	JLMAsrSGz3XzhdUoxWtutwU1EUrJIYPxThYIHSxaBrj6rxZZ2fgHdT83UuCQ/Og5GvPMjUGgrXn
	ZTA66YscQA9AjQCUyu2lBhvhbGSmJ9jNda11oRLeaWjDLfhhrditueu33QF5LvQP9JDHL5l2pci
	Um6dw5Ta1pBL83SEEm8zoUlkg19Sy/zapdtSBY+N00xZP4EQV3REsr8DaOIyebwWyWQwmx
X-Gm-Gg: AZFdTZcso3U3BqrPuGwW4zRMT/DSezLyC1fXFzt0xji/duAqoLUHg9A3MZKl6kFsN2u
	rYyhPDDouleZFWsVFvg+vhLgXLr4G0E8LrJCQbLRbqNosKBkL5vQO9j/Jje0rhUqKK5CHLG39Cx
	jtLUfCmZbD+lseGf9Tk+i/kwIhFXoeybqhtJ+lRmB/y9h4tndljCBrPm7aLW0pdXpMwt2B
X-Received: by 2002:a05:6214:d64:b0:921:2dc1:bb65 with SMTP id 6a1803df08f44-923e570456amr29864556d6.35.1796990066617;
        Fri, 11 Dec 2026 03:54:26 -0800 (PST)
X-Received: by 2002:a05:6214:d64:b0:921:2dc1:bb65 with SMTP id
 6a1803df08f44-923e570456amr29864236d6.35.1796990065969; Fri, 11 Dec 2026
 03:54:25 -0800 (PST)
MIME-Version: 1.0
References: <20261211062812.3309493-1-sasikuma@qti.qualcomm.com>
In-Reply-To: <20261211062812.3309493-1-sasikuma@qti.qualcomm.com>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:54:15 +0000
X-Gm-Features: Aa3M54qvIymEKTVAFYum5MEZTAM5AoTh5B2SnGLdL3ycdDhiZ1kSP2yLBF0FpJw
Message-ID: <CADWMC-bYWOb_dabTD+=J3X+WrGbTgBK+C4Cmny17m3y01w9+yA@mail.gmail.com>
Subject: Re: [yocto-patches] [meta-security][PATCH] dm-verity-image-initramfs:
 split verity support into reusable include
To: yocto-patches@lists.yoctoproject.org
Cc: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000008c1cf306625a5a11"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX+fe34sP4mWRw
 0aid6vJ3OsB9QyCw6Wiv5K7Ed5+c7CQqt7UgeHmDoo1hBxQ+iDdmxMbYJCXkM0jfYc0yT9t0ZKX
 fB7JyIjsKFxr1JNq7oOLFJSqvHeNrRA=
X-Proofpoint-GUID: zIl551TPnsIMcx6NGWRD970eHP1nZwvf
X-Proofpoint-ORIG-GUID: zIl551TPnsIMcx6NGWRD970eHP1nZwvf
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1be473 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8 a=awPJ0xTuMrJOxwZJfHkA:9 a=QEXdDO2ut3YA:10
 a=PTQsxTUgAAAA:8 a=yqUPmqHmwJlsuDRK8ZEA:9 a=8w26P_ZWYj069EAz:21
 a=lqcHg5cX4UMA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=D7Y16Uifl-Dm_5tL4iqP:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX1POCi2Dxv1mX
 1sMdTp/JljQkZNj3TwoU8q47uszmzWZmoLCktnJZaEaQZkW6ETck5ybknAXJ4eoYE/hZF1mlADs
 tf7Ty8VcuKO6dfsAG7OGiMY9Y+TCQ6/UR4+d5SBExifjLfyI4GFce8OCFv4ZwDo2yoPxBz+IKgD
 Vdpf4SiAZRQV9M4Ib+datHQ9q0mi59pckejQ5fJOGTIV84nQw/L2HxsnLqrLFafc8dUetNWBA/M
 LsRultfwZjB9ybMKEpD1708VSFDbtQ6aVB3uY5A2lFZlRPsSDJqlE2UR0c/PCyuONxmsEtKiOB1
 snn5Lu4XmT09ufTlb7Ss77I/kRdlAZfOMpYq3dCgooWIGlJYRuKDE4Yt30sY9X7g5hQT0I2k0VH
 GVn+b1p9ejqM5YIb7hSzP9laDjnDx62/XXUmfXhIzH8TDiY91q+KA2KdCtzKwHxqtwaJ4ZUGkIw
 5O3g6G9bJiqWkQo2zNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 11 Dec 2026 11:54:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5743

--0000000000008c1cf306625a5a11
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashi,

On Fri, Dec 11, 2026 at 6:34=E2=80=AFAM Sasi Kumar Maddineni via yocto-patc=
hes
<sasikuma=3Dqti.qualcomm.com@lists.yoctoproject.org> wrote:

> The dm-verity runtime packages, roothash deployment and verity-image
> rebuild dependency were embedded in dm-verity-image-initramfs.bb, so
> they
> could only be used via meta-security's own initramfs image. Distros that
> ship their own initramfs recipe (e.g. Qualcomm Linux / meta-qcom) could
> not reuse this logic.
>
> Move it into a reusable include, dm-verity-initramfs-deploy.inc, which
> appends the required verity packages (cryptsetup, dmverity/udev modules,
> lvm2, util-linux-mount), deploys the roothash env and adds the rebuild
> dependency. dm-verity-image-initramfs.bb now just requires it, so the
> produced image is unchanged. Any initramfs image recipe can now enable
> dm-verity by requiring this include.
>
> Signed-off-by: Sasi Kumar Maddineni <sasikuma@qti.qualcomm.com>
> ---
>  .../recipes-core/dm-verity-image-initramfs.bb | 23 ++++++++
>  .../dm-verity-initramfs-deploy.inc            | 54 +++++++++++++++++++
>  2 files changed, 77 insertions(+)
>  create mode 100644 meta-security/recipes-core/
> dm-verity-image-initramfs.bb
>  create mode 100644
> meta-security/recipes-core/dm-verity-initramfs-deploy.inc
>

There are some issues with this patch. The layer already has the recipe [1]=
.
I believe it is the one you want to change but this patch ended up creating
a new one.
The same happened to the include file.

Can you please take a look again?

[1] meta-security/recipes-core/images/dm-verity-image-initramfs.bb

Jose


> diff --git a/meta-security/recipes-core/dm-verity-image-initramfs.bb
> b/meta-security/recipes-core/dm-verity-image-initramfs.bb
> new file mode 100644
> index 0000000..3847d3b
> --- /dev/null
> +++ b/meta-security/recipes-core/dm-verity-image-initramfs.bb


> @@ -0,0 +1,23 @@
> +DESCRIPTION =3D "Simple initramfs image for mounting the rootfs over the
> verity device mapper."
> +
> +inherit core-image
> +
> +# Generic initramfs base. The dm-verity runtime packages (cryptsetup,
> +# initramfs-module-dmverity, initramfs-module-udev, lvm2, udev,
> +# util-linux-mount) are appended by dm-verity-initramfs-deploy.inc.
> +PACKAGE_INSTALL =3D " \
> +    base-files \
> +    base-passwd \
> +    busybox \
> +"
> +
> +# We want a clean, minimal image.
> +IMAGE_FEATURES =3D ""
> +IMAGE_LINGUAS =3D ""
> +
> +IMAGE_NAME_SUFFIX ?=3D ""
> +
> +IMAGE_FSTYPES =3D "${INITRAMFS_FSTYPES}"
> +
> +# dm-verity runtime packages + roothash deploy + verity-image rebuild de=
p.
> +require dm-verity-initramfs-deploy.inc
> diff --git a/meta-security/recipes-core/dm-verity-initramfs-deploy.inc
> b/meta-security/recipes-core/dm-verity-initramfs-deploy.inc
> new file mode 100644
> index 0000000..a26d09a
> --- /dev/null
> +++ b/meta-security/recipes-core/dm-verity-initramfs-deploy.inc
> @@ -0,0 +1,54 @@
> +# SPDX-License-Identifier: MIT
> +#
> +# Reusable include for initramfs IMAGE recipes that need dm-verity rootf=
s
> +# support. Extracted from dm-verity-image-initramfs.bb so that distros
> which
> +# ship their OWN initramfs image recipe (e.g. Qualcomm Linux / meta-qcom=
)
> can
> +# gain full dm-verity support by simply requiring this file.
> +#
> +# It appends the verity runtime packages the dm-verity initramfs path
> needs
> +# (so a reusing distro does not have to enumerate them), deploys the
> generated
> +# roothash into the initramfs, and ties the initramfs rebuild to the
> verity
> +# rootfs image:
> +#
> +#   cryptsetup                - provides veritysetup
> +#   initramfs-module-dmverity - the init.d/80-dmverity hook
> +#   initramfs-module-udev,udev- start udev so /dev/disk/by-* and
> /dev/mapper
> +#                               nodes/symlinks are populated
> +#   lvm2                      - libdevmapper + device-mapper udev rules
> needed
> +#                               to create and expose the verity mapper
> device
> +#   util-linux-mount          - mount(8) for the verity rootfs
> +#
> +# The consuming image must set DM_VERITY_IMAGE / DM_VERITY_IMAGE_TYPE an=
d
> +# inherit an image class (e.g. core-image). The 80-dmverity hook reads t=
he
> +# deployed roothash from ${datadir}/misc/dm-verity.env at boot.
> +
> +# Verity runtime packages (appended so this composes with the image's ow=
n
> +# PACKAGE_INSTALL instead of overwriting it).
> +PACKAGE_INSTALL:append =3D " \
> +    cryptsetup \
> +    initramfs-module-dmverity \
> +    initramfs-module-udev \
> +    lvm2 \
> +    udev \
> +    util-linux-mount \
> +"
> +
> +# Rebuild this initramfs whenever the verity rootfs image is (re)built.
> +python __anonymous() {
> +    verity_image =3D d.getVar('DM_VERITY_IMAGE')
> +    verity_type =3D d.getVar('DM_VERITY_IMAGE_TYPE')
> +
> +    if verity_image and verity_type:
> +        dep =3D ' %s:do_image_%s' % (verity_image, verity_type.replace('=
-',
> '_'))
> +        d.appendVarFlag('do_image', 'depends', dep)
> +}
> +
> +# Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE.
> +do_image[nostamp] =3D "1"
> +
> +deploy_verity_hash() {
> +    install -D -m 0644 \
> +
> ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_VERITY_IMAGE_TYPE}.verity.e=
nv
> \
> +        ${IMAGE_ROOTFS}${datadir}/misc/dm-verity.env
> +}
> +IMAGE_PREPROCESS_COMMAND +=3D "deploy_verity_hash "
> --
> 2.43.0
>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5739):
> https://lists.yoctoproject.org/g/yocto-patches/message/5739
> Mute This Topic: https://lists.yoctoproject.org/mt/122708738/10043485
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe:
> https://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10043485/37=
1561030/xyzzy
> [jose.quaresma@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>
>

--0000000000008c1cf306625a5a11
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Sashi,</div><br><div class=3D"gmail_quote gmail_qu=
ote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 11, 2026 a=
t 6:34=E2=80=AFAM Sasi Kumar Maddineni via yocto-patches &lt;sasikuma=3D<a =
href=3D"mailto:qti.qualcomm.com@lists.yoctoproject.org">qti.qualcomm.com@li=
sts.yoctoproject.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex">The dm-verity runtime packages, roothash deployment and=
 verity-image<br>
rebuild dependency were embedded in <a href=3D"http://dm-verity-image-initr=
amfs.bb" rel=3D"noreferrer" target=3D"_blank">dm-verity-image-initramfs.bb<=
/a>, so<br>
they<br>
could only be used via meta-security&#39;s own initramfs image. Distros tha=
t<br>
ship their own initramfs recipe (e.g. Qualcomm Linux / meta-qcom) could<br>
not reuse this logic.<br>
<br>
Move it into a reusable include, dm-verity-initramfs-deploy.inc, which<br>
appends the required verity packages (cryptsetup, dmverity/udev modules,<br=
>
lvm2, util-linux-mount), deploys the roothash env and adds the rebuild<br>
dependency. <a href=3D"http://dm-verity-image-initramfs.bb" rel=3D"noreferr=
er" target=3D"_blank">dm-verity-image-initramfs.bb</a> now just requires it=
, so the<br>
produced image is unchanged. Any initramfs image recipe can now enable<br>
dm-verity by requiring this include.<br>
<br>
Signed-off-by: Sasi Kumar Maddineni &lt;<a href=3D"mailto:sasikuma@qti.qual=
comm.com" target=3D"_blank">sasikuma@qti.qualcomm.com</a>&gt;<br>
---<br>
=C2=A0.../recipes-core/<a href=3D"http://dm-verity-image-initramfs.bb" rel=
=3D"noreferrer" target=3D"_blank">dm-verity-image-initramfs.bb</a> | 23 +++=
+++++<br>
=C2=A0.../dm-verity-initramfs-deploy.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 54 +++++++++++++++++++<br>
=C2=A02 files changed, 77 insertions(+)<br>
=C2=A0create mode 100644 meta-security/recipes-core/<a href=3D"http://dm-ve=
rity-image-initramfs.bb" rel=3D"noreferrer" target=3D"_blank">dm-verity-ima=
ge-initramfs.bb</a><br>
=C2=A0create mode 100644 meta-security/recipes-core/dm-verity-initramfs-dep=
loy.inc<br></blockquote><div><br></div><div>There are some issues with this=
 patch.=C2=A0<span style=3D"background-color:transparent">The layer already=
=C2=A0</span><span style=3D"background-color:transparent">has the recipe=C2=
=A0</span><span style=3D"background-color:transparent">[1].</span></div><di=
v>I believe it is the one you want to change=C2=A0<span style=3D"background=
-color:transparent">but this patch ended up creating a new one.</span></div=
><div>The same happened=C2=A0to the=C2=A0include file.=C2=A0</div><div><br>=
</div><div>Can you please take a look again?</div><div><br></div><div>[1] m=
eta-security/recipes-core/images/<a href=3D"http://dm-verity-image-initramf=
s.bb">dm-verity-image-initramfs.bb</a></div><div><br></div><div>Jose</div><=
div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
diff --git a/meta-security/recipes-core/<a href=3D"http://dm-verity-image-i=
nitramfs.bb" rel=3D"noreferrer" target=3D"_blank">dm-verity-image-initramfs=
.bb</a> b/meta-security/recipes-core/<a href=3D"http://dm-verity-image-init=
ramfs.bb" rel=3D"noreferrer" target=3D"_blank">dm-verity-image-initramfs.bb=
</a><br>
new file mode 100644<br>
index 0000000..3847d3b<br>
--- /dev/null<br>
+++ b/meta-security/recipes-core/<a href=3D"http://dm-verity-image-initramf=
s.bb" rel=3D"noreferrer" target=3D"_blank">dm-verity-image-initramfs.bb</a>=
</blockquote><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><br>
@@ -0,0 +1,23 @@<br>
+DESCRIPTION =3D &quot;Simple initramfs image for mounting the rootfs over =
the verity device mapper.&quot;<br>
+<br>
+inherit core-image<br>
+<br>
+# Generic initramfs base. The dm-verity runtime packages (cryptsetup,<br>
+# initramfs-module-dmverity, initramfs-module-udev, lvm2, udev,<br>
+# util-linux-mount) are appended by dm-verity-initramfs-deploy.inc.<br>
+PACKAGE_INSTALL =3D &quot; \<br>
+=C2=A0 =C2=A0 base-files \<br>
+=C2=A0 =C2=A0 base-passwd \<br>
+=C2=A0 =C2=A0 busybox \<br>
+&quot;<br>
+<br>
+# We want a clean, minimal image.<br>
+IMAGE_FEATURES =3D &quot;&quot;<br>
+IMAGE_LINGUAS =3D &quot;&quot;<br>
+<br>
+IMAGE_NAME_SUFFIX ?=3D &quot;&quot;<br>
+<br>
+IMAGE_FSTYPES =3D &quot;${INITRAMFS_FSTYPES}&quot;<br>
+<br>
+# dm-verity runtime packages + roothash deploy + verity-image rebuild dep.=
<br>
+require dm-verity-initramfs-deploy.inc<br>
diff --git a/meta-security/recipes-core/dm-verity-initramfs-deploy.inc b/me=
ta-security/recipes-core/dm-verity-initramfs-deploy.inc<br>
new file mode 100644<br>
index 0000000..a26d09a<br>
--- /dev/null<br>
+++ b/meta-security/recipes-core/dm-verity-initramfs-deploy.inc<br>
@@ -0,0 +1,54 @@<br>
+# SPDX-License-Identifier: MIT<br>
+#<br>
+# Reusable include for initramfs IMAGE recipes that need dm-verity rootfs<=
br>
+# support. Extracted from <a href=3D"http://dm-verity-image-initramfs.bb" =
rel=3D"noreferrer" target=3D"_blank">dm-verity-image-initramfs.bb</a> so th=
at distros which<br>
+# ship their OWN initramfs image recipe (e.g. Qualcomm Linux / meta-qcom) =
can<br>
+# gain full dm-verity support by simply requiring this file.<br>
+#<br>
+# It appends the verity runtime packages the dm-verity initramfs path need=
s<br>
+# (so a reusing distro does not have to enumerate them), deploys the gener=
ated<br>
+# roothash into the initramfs, and ties the initramfs rebuild to the verit=
y<br>
+# rootfs image:<br>
+#<br>
+#=C2=A0 =C2=A0cryptsetup=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 - provides veritysetup<br>
+#=C2=A0 =C2=A0initramfs-module-dmverity - the init.d/80-dmverity hook<br>
+#=C2=A0 =C2=A0initramfs-module-udev,udev- start udev so /dev/disk/by-* and=
 /dev/mapper<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nodes/symlinks are populated<br>
+#=C2=A0 =C2=A0lvm2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 - libdevmapper + device-mapper udev rules needed<br>
+#=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0to create and expose the verity mappe=
r device<br>
+#=C2=A0 =C2=A0util-linux-mount=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 - mount(8=
) for the verity rootfs<br>
+#<br>
+# The consuming image must set DM_VERITY_IMAGE / DM_VERITY_IMAGE_TYPE and<=
br>
+# inherit an image class (e.g. core-image). The 80-dmverity hook reads the=
<br>
+# deployed roothash from ${datadir}/misc/dm-verity.env at boot.<br>
+<br>
+# Verity runtime packages (appended so this composes with the image&#39;s =
own<br>
+# PACKAGE_INSTALL instead of overwriting it).<br>
+PACKAGE_INSTALL:append =3D &quot; \<br>
+=C2=A0 =C2=A0 cryptsetup \<br>
+=C2=A0 =C2=A0 initramfs-module-dmverity \<br>
+=C2=A0 =C2=A0 initramfs-module-udev \<br>
+=C2=A0 =C2=A0 lvm2 \<br>
+=C2=A0 =C2=A0 udev \<br>
+=C2=A0 =C2=A0 util-linux-mount \<br>
+&quot;<br>
+<br>
+# Rebuild this initramfs whenever the verity rootfs image is (re)built.<br=
>
+python __anonymous() {<br>
+=C2=A0 =C2=A0 verity_image =3D d.getVar(&#39;DM_VERITY_IMAGE&#39;)<br>
+=C2=A0 =C2=A0 verity_type =3D d.getVar(&#39;DM_VERITY_IMAGE_TYPE&#39;)<br>
+<br>
+=C2=A0 =C2=A0 if verity_image and verity_type:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 dep =3D &#39; %s:do_image_%s&#39; % (verity_im=
age, verity_type.replace(&#39;-&#39;, &#39;_&#39;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 d.appendVarFlag(&#39;do_image&#39;, &#39;depen=
ds&#39;, dep)<br>
+}<br>
+<br>
+# Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE.<br=
>
+do_image[nostamp] =3D &quot;1&quot;<br>
+<br>
+deploy_verity_hash() {<br>
+=C2=A0 =C2=A0 install -D -m 0644 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_=
VERITY_IMAGE_TYPE}.verity.env \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ${IMAGE_ROOTFS}${datadir}/misc/dm-verity.env<b=
r>
+}<br>
+IMAGE_PREPROCESS_COMMAND +=3D &quot;deploy_verity_hash &quot;<br>
-- <br>
2.43.0<br>
<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#5739): <a href=3D"https://lists.yoctoproject.org/g/yoct=
o-patches/message/5739" rel=3D"noreferrer" target=3D"_blank">https://lists.=
yoctoproject.org/g/yocto-patches/message/5739</a><br>
Mute This Topic: <a href=3D"https://lists.yoctoproject.org/mt/122708738/100=
43485" rel=3D"noreferrer" target=3D"_blank">https://lists.yoctoproject.org/=
mt/122708738/10043485</a><br>
Group Owner: <a href=3D"mailto:yocto-patches%2Bowner@lists.yoctoproject.org=
" target=3D"_blank">yocto-patches+owner@lists.yoctoproject.org</a><br>
Unsubscribe: <a href=3D"https://lists.yoctoproject.org/g/yocto-patches/leav=
e/15218491/10043485/371561030/xyzzy" rel=3D"noreferrer" target=3D"_blank">h=
ttps://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10043485/37156=
1030/xyzzy</a> [<a href=3D"mailto:jose.quaresma@oss.qualcomm.com" target=3D=
"_blank">jose.quaresma@oss.qualcomm.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
<br>
</blockquote></div></div>

--0000000000008c1cf306625a5a11--
