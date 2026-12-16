Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5598.1797405329589707401
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 23:15:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X95VGTPe;
 spf=pass (domain: gmail.com, ip: 209.85.208.179, mailfrom: martin.jansa@gmail.com)
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b023d545d6so14237371fa.3
        for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 23:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405328; cv=none;
        d=google.com; s=arc-20260327;
        b=VYnL7deviuyvWnx9K+3m83X6c3kb5kZgaB9+QK8/yKxvN7bu2vUB5X6wZWoLlSq30e
         2ovBPNzFrSfD3En3IzgiD4C3l2bIUXNZDPdNdNdXTzxbNnvc0/NfZXcHQXP0cEp1aW99
         5J88mydYTXCs+drya9eNL2towKHgZbW1mApprxtVZIf1JZKEdSzF9l8aVndMD1tLAFog
         szwRjHM462GvLZeIWAvyjCr+W7xRBKQKHDqWSNnmtdHKdIhSreKwkKS62rJ521cPI/6L
         eOmrSUIoApoQ4fyYYcMRsqAMKUw3g+Z0KEWzTJY6v2CsQ8LIGPQKvvQfuh6QkPqQyOlc
         RsEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o1aTw4XkBj0bIog84/r2FrhwOwkUND2zt4IIB51cqSk=;
        fh=GPL7q7xHtflrmQEeVgPxhHYvnQ8gPucm7tYukBtX75U=;
        b=ddzGuj8HpSixKAQf+Pzx6d4OfIQ8rYPhvdvqH8UVBtMxRFjjMtj4TPNijhXKLNQNp5
         vpgr+Dbdunj3hIb8i/2ySJX2fvkpQ5hHHX5EFG2wYylZhWkQvGS02+N2I3qPb5qa+Rjw
         Lt2aqhV6fX61gGliBGauQi4+Jz89msb/4pnNtQl6z8OM6T7pGDJot8HFP07ZtkkyYisj
         o0g3LdUnGE9KsfBGd0oIEElw7FpReIRNL6w1yEFVlVP9pNY1QURwpWpYOhO/zL3c0Kqm
         Db8xWxjcYaF3FzWV8fLKNftMOUxvmLdkFS5Q4tphQcvww6ialiXdlTUWjyopOiz2qcok
         yNKg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405328; x=1798010128; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o1aTw4XkBj0bIog84/r2FrhwOwkUND2zt4IIB51cqSk=;
        b=X95VGTPe4/7ughMYJjVcx+boTJ10T+PPC8iQ4LozKHvT30nWWtMKdYUaTeHuLlJKOY
         oiTGuyA0rPtxYQD2BfemBjvdjK6L69hbNS7RnDqzU+t4SmSfiwg+uFLDqbQZP5ZaRukH
         xRCTyyZQUK6Jg5FkKqpGBvRaA2zNelWshyGuZpSig8qlDPNZxdN8g6ZMa4nhpaKqvTSC
         IIm13+8D+5P0PN/V5HMLoHbvrefvVhfZ4V5/XULboOrWcMdNpssYd3Uoatp3DJg8d7Un
         C8WY9sNp++6sZ28/7TnZi+OPdTNPuVJz9weUd53yyBahwb6jl8EFGFAdE8VkfhgQqY58
         8zbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405328; x=1798010128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o1aTw4XkBj0bIog84/r2FrhwOwkUND2zt4IIB51cqSk=;
        b=rlBYUgkRwYMBICiol8weTnOtTV/i6L1LUJM9+FIxfowtRe/kcbhYpJXdpJGQ73rnyR
         ADujG2jcqNCLoLH19WGM2X7RZqPZBsIKmAYLcadEpYWqr/q6muLPMAVJ3ZnPdINPMOb+
         ka6cB0h2tBK3LZY3/gUaLijIAy5X8MpqWW5D+HRb/pemL6YATKcn+StUUXMIPg4wLQ7J
         TVC8F0tGwAaLZv3lQOJDiOohZnH6KDcRtMDss/kLKZb8KdESAAVC0CcXC8bGgc17282o
         ROfGIUTI7og/a5j3HgwuS59IVPNQpwYuKCS4Y7dyf7ns/t/LLo2l/qwvsBv3lJW4DkDu
         wv1g==
X-Gm-Message-State: AB4q+uE+6IA0XWQRs6z+/G086ZOh2bdRtpuM1zP2zHCU9wT4vLstrjV6
	hVd8HnxQyANaFdZOBvTnFveDCsHeKUSMYcZnqIGixAMuV0UGcBb/YhmW2/2Q5kw8RpAGnniRaMp
	FVzlGHLrTRpK2dD5D93uI+ppjMyqQYdl9FUjlqZ8=
X-Gm-Gg: AZFdTZcLpkvl7rBHQWdBOESUy6puGdT0sTqNtfmLveXiL2+1sPczNNULv6JhS+x3s7A
	NJnU7UZHBuwh+/EkDcMKRuE3R5/CUINtClNhBE2oTY9Oen8zHLuR87MN3uQIf9vUu5HIcuW2Y28
	HBEfWAwSk7hnsFVODhAH0imIAvw3s2zq1y8COVFR7XJORiHr+r/3WNGMLNawB8yA4jqnVYctijk
	gaf7EN51Pm/zS9cWkkkTkFev2AF5DEFFhyt4cp2oUHV0vWYS8No4kE2eXqUg2mnN++Zoqnd7O89
	/TldTJCcP2YdiH1xZw42PbCh8ClBa1V99Y19to83QWb+YJuMy5b72wTBYNoH2Otcvnp1+wIsDBi
	7NW1XmVRIkWQvG4hXMatUaeCDeB8Lu07tQYgknZzZexUsTg0eIuA+X4E6voNK3rOztokQuymlqR
	0Q4GEe+/B/KCPMu24nLQ3SMrmFrOUzuS1vWBdQVyQ=
X-Received: by 2002:a05:651c:a150:b0:3ab:ac4c:186d with SMTP id
 38308e7fff4ca-3ba082b2dd9mr3423681fa.13.1797405327430; Tue, 15 Dec 2026
 23:15:27 -0800 (PST)
MIME-Version: 1.0
References: <18F17634AE8F6331.537320@lists.yoctoproject.org>
In-Reply-To: <18F17634AE8F6331.537320@lists.yoctoproject.org>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Wed, 16 Dec 2026 08:15:14 +0100
X-Gm-Features: Aa3M54pCHFioiiy_gNO1T62IGwo3cI0SgZF755MM2JGqgxjS82gC8c-dodwoA5M
Message-ID: <CA+chaQez=S01G00=OfMXMLs-1HRj67iY83BX4ekwDXC0jqjAYQ@mail.gmail.com>
Subject: Re: [yocto-patches] [meta-tensorflow][PATCH v2] Use booleans for
 variables and varflags which need them
To: yocto-patches@lists.yoctoproject.org
Cc: hongxu.jia@windriver.com, jiahongxujia@163.com, hongxujia83@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:15:36 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5761

Thank you for merging them, I might send another one for new variables
merged last night to master.

Can you please create a blacksail branch from
a32e7e7c39659163ea5efe504a08105c11d53912 which was the last revision
still compatible with blacksail release (before layer.conf format
changes and these variable migrations)?

Cheers,

On Tue, Dec 15, 2026 at 4:14=E2=80=AFPM Martin Jansa via yocto-patches
<martin.jansa=3Dgmail.com@lists.yoctoproject.org> wrote:
>
> From: Martin Jansa <martin.jansa@gmail.com>
>
> CCACHE_DISABLE, INHIBIT_SYSROOT_STRIP variables
> noexec, network varflags
>
> Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
> ---
> v2: squashed with the other patch for INHIBIT_SYSROOT_STRIP which
>     was initially missed because it doesn't cause parsing failure
>     but fails much later when building it. Also add few more missed
>     network varflags which also didn't trigger fatal parsing error.
>
>  classes/bazel-base.bbclass                           | 2 +-
>  classes/bazel.bbclass                                | 2 +-
>  recipes-devtools/bazel/bazel-native_7.7.0.bb         | 6 +++---
>  recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb | 8 ++++----
>  recipes-devtools/python/python3-keras_3.13.2.bb      | 2 +-
>  recipes-devtools/python/python3-mldtypes_0.5.4.bb    | 2 +-
>  recipes-framework/tensorflow/tensorflow.inc          | 2 +-
>  7 files changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/classes/bazel-base.bbclass b/classes/bazel-base.bbclass
> index dd24d3c..4637fdf 100644
> --- a/classes/bazel-base.bbclass
> +++ b/classes/bazel-base.bbclass
> @@ -8,7 +8,7 @@ BAZEL_MEM ??=3D "HOST_RAM*.25"
>
>  TS_DL_DIR ??=3D "${DL_DIR}"
>
> -CCACHE_DISABLE =3D "1"
> +CCACHE_DISABLE =3D True
>
>  export HOSTTOOLS_DIR
>
> diff --git a/classes/bazel.bbclass b/classes/bazel.bbclass
> index 9438a34..fcb3598 100644
> --- a/classes/bazel.bbclass
> +++ b/classes/bazel.bbclass
> @@ -164,4 +164,4 @@ inherit unsupportarch
>
>  export YOCTO_NATIVE_SYSROOT =3D "${BAZEL_OUTPUTBASE_DIR}/external/yocto_=
compiler/recipe-sysroot-native"
>
> -do_compile[network] =3D "1"
> +do_compile[network] =3D True
> diff --git a/recipes-devtools/bazel/bazel-native_7.7.0.bb b/recipes-devto=
ols/bazel/bazel-native_7.7.0.bb
> index 77d9b43..5c72d0b 100644
> --- a/recipes-devtools/bazel/bazel-native_7.7.0.bb
> +++ b/recipes-devtools/bazel/bazel-native_7.7.0.bb
> @@ -16,9 +16,9 @@ UPSTREAM_CHECK_REGEX =3D "releases/tag/v?(?P<pver>\d+(\=
.\d+)+)$"
>
>  inherit python3native
>
> -INHIBIT_SYSROOT_STRIP =3D "1"
> +INHIBIT_SYSROOT_STRIP =3D True
>
> -CCACHE_DISABLE =3D "1"
> +CCACHE_DISABLE =3D True
>
>  DEPENDS =3D "coreutils-native \
>             zip-native \
> @@ -40,7 +40,7 @@ EXTRA_BAZEL_ARGS =3D " \
>      ${@oe.utils.conditional("BAZEL_MEM", "", "", "--local_resources=3Dme=
mory=3D${BAZEL_MEM}", d )} \
>  "
>
> -do_compile[network] =3D "1"
> +do_compile[network] =3D True
>  do_compile () {
>      BAZEL_DEV_VERSION_OVERRIDE=3D"7.7.0" \
>      BAZEL_WRKDIR=3D"${BAZEL_DIR}" \
> diff --git a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb b/recip=
es-devtools/openjdk/openjdk-21-native_21.0.2.bb
> index 5c2b6ba..d5603fb 100644
> --- a/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
> +++ b/recipes-devtools/openjdk/openjdk-21-native_21.0.2.bb
> @@ -10,9 +10,9 @@ SRC_URI =3D " \
>
>  S =3D "${UNPACKDIR}/jdk-21.0.2"
>
> -do_patch[noexec] =3D "1"
> -do_configure[noexec] =3D "1"
> -do_compile[noexec] =3D "1"
> +do_patch[noexec] =3D True
> +do_configure[noexec] =3D True
> +do_compile[noexec] =3D True
>
>  do_install () {
>         install -d ${D}${libdir}/jvm/openjdk-21-native
> @@ -20,7 +20,7 @@ do_install () {
>  }
>
>  inherit native
> -INHIBIT_SYSROOT_STRIP =3D "1"
> +INHIBIT_SYSROOT_STRIP =3D True
>
>  python __anonymous() {
>      if d.getVar("BUILD_ARCH") !=3D "x86_64":
> diff --git a/recipes-devtools/python/python3-keras_3.13.2.bb b/recipes-de=
vtools/python/python3-keras_3.13.2.bb
> index 6bc8adb..b88a5fc 100644
> --- a/recipes-devtools/python/python3-keras_3.13.2.bb
> +++ b/recipes-devtools/python/python3-keras_3.13.2.bb
> @@ -33,6 +33,6 @@ RDEPENDS:${PN} =3D " \
>      python3-numpy \
>  "
>
> -CCACHE_DISABLE =3D "1"
> +CCACHE_DISABLE =3D True
>
>  BBCLASSEXTEND =3D "native"
> diff --git a/recipes-devtools/python/python3-mldtypes_0.5.4.bb b/recipes-=
devtools/python/python3-mldtypes_0.5.4.bb
> index b7dcd2a..acabf69 100644
> --- a/recipes-devtools/python/python3-mldtypes_0.5.4.bb
> +++ b/recipes-devtools/python/python3-mldtypes_0.5.4.bb
> @@ -26,6 +26,6 @@ RDEPENDS:${PN} =3D " \
>      python3-numpy \
>  "
>
> -CCACHE_DISABLE =3D "1"
> +CCACHE_DISABLE =3D True
>
>  BBCLASSEXTEND =3D "native"
> diff --git a/recipes-framework/tensorflow/tensorflow.inc b/recipes-framew=
ork/tensorflow/tensorflow.inc
> index 69bfefc..c73d5fa 100644
> --- a/recipes-framework/tensorflow/tensorflow.inc
> +++ b/recipes-framework/tensorflow/tensorflow.inc
> @@ -64,7 +64,7 @@ export TS_DL_DIR
>
>  export PIP_CACHE_DIR =3D "${S}/.cache"
>
> -do_compile[network] =3D "1"
> +do_compile[network] =3D True
>
>  REMOVE_NVIDIA_FILE ?=3D "1"
>  remove_nvidia_files() {
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5759): https://lists.yoctoproject.org/g/yocto-patches=
/message/5759
> Mute This Topic: https://lists.yoctoproject.org/mt/122775711/3617156
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/1338883=
6/3617156/66960823/xyzzy [martin.jansa@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>
