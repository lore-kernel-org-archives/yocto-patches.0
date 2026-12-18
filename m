Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9838.1797598175655027243
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 04:49:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=L4bDJbxs;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=dfjZXcDI;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2J83795594
	for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I5Wb5Ke7rN06kNopgVdAxroX
	TnYDDkL4kuDfGcuXBfw=; b=L4bDJbxsbKm1uigLqYRSX+gdtM49hxQ00xlFg6Pn
	QdBB7VXW1TW+kYaFc0XazQAYqmCj8bJ3oDMrfYZiiPZc/5WljLTl+5KDMkGdy1w6
	1sT4phOE/ob0aNcBPWTDLUd/0AoeSDqjZLexS5m6Fw3EHknYhhGkAtYBa8lNDEGU
	8HVAwsxBbVPV8nk9pI+AqV0/K/kokpEeD8efpL8Ag8UvoxXPGxHbg2yWApsC7khX
	LdkFXU6cdn4lkzOKqmCiaNWR99UsXiUEGKlURapTXGa96Bgq38vjxIPyZqhgen4q
	kZADoXF9Q1UQ5UqX8AKHvs5e54FKu9PsKeLaRDSOE+ZOFQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm314adw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:49:34 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9242a5e4479so36828996d6.3
        for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 04:49:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598174; cv=none;
        d=google.com; s=arc-20260327;
        b=kSXruNWRNzuOuxBlggsn+tuQ4u1Zq9OxJtlqpKB7y+UfHLRGNJ6UB722ypCVEivyVw
         6icLKxak7KSuZLWYxMXRlCWvtwNbgciC6nYMME02FC+6jqxvXOXCqJxIFRmpTvanFOEE
         4Ov7WNFGYz9gqJSYYtAHjMswf5HgejhheMAQzOlLKAQy1HJUTJK0crsj+BRJCY/Xx1p2
         tMoCaIBsWdOENpz34Q6AgIUmnlVbO4fdsK5aaxLYSDGjEHnIhbwNMScSXYlFKBUwTSQi
         F20gQ/bT/fnVLN8SmIpOKKge4KLfeGBxSEpUVcU+ep37iApmmgMqURjNYTHFkN2kyQq0
         lYow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I5Wb5Ke7rN06kNopgVdAxroXTnYDDkL4kuDfGcuXBfw=;
        fh=ft/l+YB3Ihpx0eiqUN2cv3vDHTVDdf2i1BKfJzl+Bbs=;
        b=TAcVPzvR0MR9BhrvQlK3vLrc4CApOFRKzq3dnvWvjrmS9zGIMkPTLsVGH18++rgPsA
         mgDn7j2uO4Fo7pTzPiEztVbVfGVO882pHPaa7lj+SQkZ342bWil5BkNP7pkt6hHbXIQM
         bzXpqu0wOc5yb8yXnm5cpT8zFqSKKP5DiUhyGgkvgXsKcf/e0KE7vS/JeJoFE4RZ1HvT
         QtNKkoGrKoBo5ZFFdNGIflC5DoHGeEevNDEAXNwlUElN5UIUy0R/fsrb4KtaCJQL0DVa
         +Di8l3vdXdkmMYy7cqTQNhiptknjfEM5N7LzZEmdNzTm4CS5FK3CNK0NF83IcmgG0GAV
         YD3Q==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598174; x=1798202974; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5Wb5Ke7rN06kNopgVdAxroXTnYDDkL4kuDfGcuXBfw=;
        b=dfjZXcDIyvG5Coq4kMOnrTSAIOoKzGX8qm/lOnJOd8aTzRm0885uI6Hd0DDIepIen8
         OxRgNQWyTT8xw5A9vhCI+dqdkXdyq8yT42L/rfF/3o0veRAsusPhSFcsuDc9VrLmF+TS
         8GsG6sdXo67D17xuQSwq8tKUCL6n51qZLUChyWdKg/VZvVZ2ZEFix52Hj7y//FN/A4AL
         dBxelYViCr49WfSu501AEOETvuEczzsM9z75DaWeRc9FsXqMjo0/cq61NMEMDyUjxshG
         NnxDlYqZVrV8jM9eKmPoQmXHLJjdPtXeEwTXfnw5yh27K16BF3aHv+uakOzqCGnKNZKA
         Qpmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598174; x=1798202974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I5Wb5Ke7rN06kNopgVdAxroXTnYDDkL4kuDfGcuXBfw=;
        b=jiTAAMuk+pHjJVDmOp77jxbpUJeTfU8J+AROy2TTPTh6fylYDGxYwPzAJXdrjZvJ2P
         9ELa+u/dX91mpzbiSeWfMD+SP5oQ/SJIV6HIhJhOmGRp+XkBXPwQCb6XCOi41i9E2ANE
         yu7l9AC+VGUjpux3+BF+uUdE9BN4fww3Utz8JxZl2HXkH2gF6Ds/dE93hFBTGuFzkERi
         4QJa74RzgtVvjfaWUOgJp2RW9blOVsyi6pNbcIQRO/uwb+xA+1b6Nj5OLhVMYog1kG3n
         8zDlYgfUAfV9L+lJXG29VJMwzabjOyCevDInLZiRida3MwTmqwbIg3WvaftqSewUDYSR
         fzxg==
X-Gm-Message-State: AB4q+uGPW9NHar8up+haw6hW74b0irJjioi6oAH6fc5YAnEz1xQvvbG4
	YUZO5quBIzfcUO7dOpfldMhzBri8PEfUwLrfKD1VulKzRMqC9AWKy6WUIQZ8hn8tSPiP7/a86RO
	pabRhYFWVcxDvw+2WMjdvu6wO1fTrxMKsZqR1dMYPK0LRtWDzwoGv/03sSvb/fo/6g8RGlLkkUP
	MpFbwM4xoOCHn0eY+CIMK99KCtYiPjkh3TXECYnCcZTaZV5ycFbESa/QjBS+KT8eGBvw==
X-Gm-Gg: AZFdTZdytiuZ0XAPVK6M0/GjJoA/iadk/IqUg6psWm+11gvrnSefsku+QVJFkjIeLXy
	VpuLM/iPTc7eSAQsbnd0ImDzI6OTW2wGP7XolAUeB4IJ2LPr+bYUmtOpvb58ZCwuNFwmxrfmvrH
	EUBb0bgrbwbqEZ0tEgSuIZikc7Oa9/vbmwt4qYksOqkeaWHH2u1Y6jClfj3z3SkoXjUCDb
X-Received: by 2002:ad4:5f4d:0:b0:924:43d5:f691 with SMTP id 6a1803df08f44-924533d90ccmr101109716d6.48.1797598173738;
        Fri, 18 Dec 2026 04:49:33 -0800 (PST)
X-Received: by 2002:ad4:5f4d:0:b0:924:43d5:f691 with SMTP id
 6a1803df08f44-924533d90ccmr101109066d6.48.1797598173095; Fri, 18 Dec 2026
 04:49:33 -0800 (PST)
MIME-Version: 1.0
References: <20261218123856.3020100-1-ross.burton@arm.com> <20261218123856.3020100-3-ross.burton@arm.com>
In-Reply-To: <20261218123856.3020100-3-ross.burton@arm.com>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:49:22 +0000
X-Gm-Features: Aa3M54oByT79kjZxarhwiVN7FDcBucctAlnYWDWJuMw9xYcncyJSTzA3zMumBj4
Message-ID: <CADWMC-a1vf44UzB5KdWKf51iZUyJPtTN07nNcPgETABuOMCxoQ@mail.gmail.com>
Subject: Re: [yocto-patches] [wic][PATCH 3/3] README: set git-send-email
 configuration as defaults for convenience
To: yocto-patches@lists.yoctoproject.org
Cc: twoerner@gmail.com
Content-Type: multipart/alternative; boundary="0000000000008e7d840662e7f032"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1xotIDb4h38o
 ulEzFNkU47jyqxKdrws1TOHo6txU0ceNiNpsyMNuHy56k/uaaSYdSjZcLwKLE8aOFl0R6dyOSAP
 Ct0fjrR9s1ms+B8h272QGhk0kreUplw=
X-Proofpoint-GUID: VtX3OjhInEup4D8cWo51mwzM6o3OQ6q2
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b252bde cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=iGHA9ds3AAAA:8 a=7CQSdrXTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=xM3Pp6rzbnrBBzOj-IwA:9 a=QEXdDO2ut3YA:10 a=xPc_u8XRAAAA:8
 a=bffjnIUd0DE6tctNYOoA:9 a=8zBlSRFXmUWSQdqq:21 a=lqcHg5cX4UMA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=1eGLV5S4cCZRAYr25A45:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX/ZSzqgAsry3F
 GKpivnHJZsNYbkgv7Fjx46jU4zn8xZ94lqW0VPEX1Q4Og7ty8ypEPwkJ/5e5nNcSLgT45SI8ih1
 bTawzHC8gK/g9eBE7uU00Ktwo/z9v6mLYuABuLM4bllhrvUPTw2wNZUCn1fbKGx6PitN8RZhzLg
 QZLozX89NkxGDDBXVZ1Gg3anATTKR6nTFmDA2c38uadUqtWARq6f+lUIY7iN3v+gqbPo83/lVJ8
 Xjb1fSsS6IQjc7mVN658IPOlBQEjgN081AZ6fJ5pw1TarFNwnbg8ra0FI/BDF4dniZulQ1am0M1
 07pUuOmWLBAI7s6LUvWsQgO2VG/eAiETV7VOubX+G3sjhFMUs+agMCWGn1CVTpTr0tVVyGX7fiP
 t/EeGlhilq+RMQeuL/lrsG6FQLw6mutvOGGF0+3Wm361bxkZiHjlaTE2tlFNVnfFTl7RM+aonvq
 8Cjpxlg9Yi4K5Lr9ucw==
X-Proofpoint-ORIG-GUID: VtX3OjhInEup4D8cWo51mwzM6o3OQ6q2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:49:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5781

--0000000000008e7d840662e7f032
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:39=E2=80=AFPM Ross Burton via yocto-patches <ros=
s.burton=3D
arm.com@lists.yoctoproject.org> wrote:

> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---
>  README.md | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/README.md b/README.md
> index c9c38eb..a77bcc8 100644
> --- a/README.md
> +++ b/README.md
> @@ -76,10 +76,12 @@ The patches should be sent with the mailing list
> (yocto-patches@lists.yoctoproje
>  in the To: recipients and the maintainer address (twoerner@gmail.com) in
> Cc:
>  recipients.
>
> -When generating the patches manually, this will generate what's expected=
:
> +These can be set as defaults in the repository when using
> `git-send-email`:
>
>  ```
> -git send-email -M -1 --to yocto-patches@lists.yoctoproject.org --cc
> twoerner@gmail.com --subject-prefix=3D'wic][PATCH'
> +git config format.subjectPrefix wic][PATCH
>

Nitpick in subjectPrefix

Jose


> +git config sendemail.to yocto-patches@lists.yoctoproject.org
> +git config sendemail.cc twoerner@gmail.com
>  ```
>
>  Nothing, except running `b4 send` to actually send the patches, needs to
> be done
> --
> 2.43.0
>
>
>
> ------------
> Links: You receive all messages sent to this group.
> View/Reply Online (#5780):
> https://lists.yoctoproject.org/g/yocto-patches/message/5780
> Mute This Topic: https://lists.yoctoproject.org/mt/122823242/10043485
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe:
> https://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10043485/37=
1561030/xyzzy
> [jose.quaresma@oss.qualcomm.com]
> ------------
>
>
>

--0000000000008e7d840662e7f032
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18,=
 2026 at 12:39=E2=80=AFPM Ross Burton via yocto-patches &lt;ross.burton=3D<=
a href=3D"mailto:arm.com@lists.yoctoproject.org">arm.com@lists.yoctoproject=
.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">Signed-off-by: Ross Burton &lt;<a href=3D"mailto:ross.burton@arm.com" t=
arget=3D"_blank">ross.burton@arm.com</a>&gt;<br>
---<br>
=C2=A0README.md | 6 ++++--<br>
=C2=A01 file changed, 4 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/README.md b/README.md<br>
index c9c38eb..a77bcc8 100644<br>
--- a/README.md<br>
+++ b/README.md<br>
@@ -76,10 +76,12 @@ The patches should be sent with the mailing list (yocto=
-patches@lists.yoctoproje<br>
=C2=A0in the To: recipients and the maintainer address (<a href=3D"mailto:t=
woerner@gmail.com" target=3D"_blank">twoerner@gmail.com</a>) in Cc:<br>
=C2=A0recipients.<br>
<br>
-When generating the patches manually, this will generate what&#39;s expect=
ed:<br>
+These can be set as defaults in the repository when using `git-send-email`=
:<br>
<br>
=C2=A0```<br>
-git send-email -M -1 --to <a href=3D"mailto:yocto-patches@lists.yoctoproje=
ct.org" target=3D"_blank">yocto-patches@lists.yoctoproject.org</a> --cc <a =
href=3D"mailto:twoerner@gmail.com" target=3D"_blank">twoerner@gmail.com</a>=
 --subject-prefix=3D&#39;wic][PATCH&#39;<br>
+git config format.subjectPrefix wic][PATCH<br></blockquote><div><br></div>=
<div>Nitpick in=C2=A0<span style=3D"background-color:transparent">subjectPr=
efix</span><span style=3D"background-color:transparent">=C2=A0</span></div>=
<div><span style=3D"background-color:transparent"><br></span></div><div><sp=
an style=3D"background-color:transparent">Jose</span></div><div>=C2=A0</div=
><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border=
-left:1px solid rgb(204,204,204);padding-left:1ex">
+git config <a href=3D"http://sendemail.to" rel=3D"noreferrer" target=3D"_b=
lank">sendemail.to</a> <a href=3D"mailto:yocto-patches@lists.yoctoproject.o=
rg" target=3D"_blank">yocto-patches@lists.yoctoproject.org</a><br>
+git config sendemail.cc <a href=3D"mailto:twoerner@gmail.com" target=3D"_b=
lank">twoerner@gmail.com</a><br>
=C2=A0```<br>
<br>
=C2=A0Nothing, except running `b4 send` to actually send the patches, needs=
 to be done<br>
-- <br>
2.43.0<br>
<br>
<br>
<br>
------------<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#5780): <a href=3D"https://lists.yoctoproject.org/g/yoct=
o-patches/message/5780" rel=3D"noreferrer" target=3D"_blank">https://lists.=
yoctoproject.org/g/yocto-patches/message/5780</a><br>
Mute This Topic: <a href=3D"https://lists.yoctoproject.org/mt/122823242/100=
43485" rel=3D"noreferrer" target=3D"_blank">https://lists.yoctoproject.org/=
mt/122823242/10043485</a><br>
Group Owner: <a href=3D"mailto:yocto-patches%2Bowner@lists.yoctoproject.org=
" target=3D"_blank">yocto-patches+owner@lists.yoctoproject.org</a><br>
Unsubscribe: <a href=3D"https://lists.yoctoproject.org/g/yocto-patches/leav=
e/15218491/10043485/371561030/xyzzy" rel=3D"noreferrer" target=3D"_blank">h=
ttps://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10043485/37156=
1030/xyzzy</a> [<a href=3D"mailto:jose.quaresma@oss.qualcomm.com" target=3D=
"_blank">jose.quaresma@oss.qualcomm.com</a>]<br>
------------<br>
<br>
<br>
</blockquote></div></div>

--0000000000008e7d840662e7f032--
