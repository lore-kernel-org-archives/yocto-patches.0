Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30116.1796035515343926837
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 02:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=MgGxW9L/;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Rj++mtNE;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V5DS3018066
	for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 10:45:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0OY1MHqLQElZ0JLp4IeyY3DK
	Z4gJRVyySg8wGQPuxmw=; b=MgGxW9L/jos1EfTWVjFp5/VxEb4xWyxw/BG5jSop
	5isntuvgH1kXGrhijaZitt+w7VgaEsw7hSkfQCu79W3+jUhKfNTFveIxI4O1DES9
	EZ03vLQ6pFfLoacyw5Bn+jxdu2x0auZhRXd+SS1J+VTzu1BxAMFxEeKrcON9I57e
	/xbCUoeWYOR+YL0R/G72J6eDw0LHnntKAsNhi/PNdR1uzQeBfVrzVgXGtRWPg/z5
	yQqlbPpu5EIhhiDpIzY4Fwu6MgbUKZxFoRyLWYSgX1A6pW3eE5O6/XgaP9ZFLH1D
	kvzvJVPBtuSRpuAg1Tfd8RU3l2NswP4A3f/9BLVO5fglOw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph8he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 10:45:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-537548d4bc0so235500051cf.2
        for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 02:45:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035513; cv=none;
        d=google.com; s=arc-20260327;
        b=Nm7Lu3Lbp508aXksoQOkwq5E0cqhv+oexSNFnx+FuG0rOsnjy7KQILKKqOfZ4hfyHn
         9YQaG+VteN2iMi1QpWSC4PAPU6KRlXRktnFfuuJrwfODBdP6z9lQI44LYtImtzL+c8Go
         hwgwxs41ZdG3d/l7b9+KUUGsFCqVKzm0VP4WHH//RUQUYg2AWTh4cfBU1yiUUV+KVwG9
         bwOYxLaiyEaFmG0hJ1qApUQhFN8NJ61T10xvB4yNs0PqKT+YQR6QFG/VjRZnswwIHru5
         MtVLQryQoxo2euE31dekCIgi8AXT7eVFqnjRZTb68qAubT3WeoEqRMfKqmhAJbA6OO3G
         g/+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0OY1MHqLQElZ0JLp4IeyY3DKZ4gJRVyySg8wGQPuxmw=;
        fh=/MH4wvhPUtbRPiZV7Tvq3PiOTTSvYSOpadHYMgLRw3c=;
        b=MQ3DUCMDU3qczWMns20jVq7RjAYbaFt8wYn2StZAP+Hi9C4ocrMFSBE5S/9vvaYq9/
         JZr4p5NGa5ZPfCutjFR3ofgt5TzeLHyHhs+Bh4C8ttAjGuirQI6blntTI6RBc+o9gOe3
         Pefgx5mVTRZlSOedKqd/CF0aUeN39L4bBIo9nksWFS0EsRnzLv1HI4m6WLeoSHLNQQY8
         aO6Hfbe6tXzFzG7OaKmCf+n6Fq9ycLTBqoA4aw/u4mk/6eC3t9uEUiQVgQ+pdHBRKpHV
         Iy6CX6DrHxEfKTj/EIPo9o24o6tq2Y/SKq6WteZncRKzLj8pnEui8uHpIy8+IyF91J56
         baJA==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035513; x=1796640313; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OY1MHqLQElZ0JLp4IeyY3DKZ4gJRVyySg8wGQPuxmw=;
        b=Rj++mtNEMtEm2XbUvJNNpx4Ls2NadL7kKQR8Rc4LU6rFpV2XQPKlBBcfjYHoH1sH8e
         zhxuwdVTNyeR9MCETYn9YD+2S04INQNG2C0hNupj/4T+rUw4l4YBbdzzU2iUTi61y2tH
         YBxXMnb3Fc1H1pNE7WAPz2RRhe2nFLxEEY2cezNgp/Jo+Io1z/Ql6SO0xDD0GTBuNP91
         liECIYGt6CadcwiVY4THidhs9vWp78i4f2Jyrvhvdc2238x7Z94IY55vggWFx0Ls9FbY
         TlOosqGAYFX+HW58hTBM/VxUHyz6c+JnoBm9Qg4oAitg1TIJk/u/ZoDoWgPhHvy3X8km
         B/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035513; x=1796640313;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0OY1MHqLQElZ0JLp4IeyY3DKZ4gJRVyySg8wGQPuxmw=;
        b=EK9JzCseW02Emx7Cf8U8msr9l3SIFNiuDQR0YAIDIRJm6pIeE/H94GsvlOHaNb4tI5
         1oVKpKJgOEPpcYHBs2PARi1MYfaXjI9kLyW5VRm6RK8kC48TBYIHMmqCUEEoGX0Oo8/n
         yH7y154MEvRdhJRLu3v8ROwjelAj0YUTZNvNGzXe7R7ixHFYPFpD8DdY8lug0J8N963o
         twJXWUw22Hz7Trx+mSdgmleE6wgjCSmqqS40LHTpD5p0Nm+PJuq8Zk6ULKda92OZlSHh
         0RWixSNvsZ9cakH4SiUrOACWtvV7Obj6JwZc4qhzWjhYYNCOYFrKfFPAvbAL3Sw0m16T
         i7hQ==
X-Gm-Message-State: APuU4Z9Qk2a5mJ1CTK4v7Oqg4T4LEGH72WQAYn9Lk+2w7ppbWUhXTEkZ
	PHhdhS/od29OPEZa/2EPZjKeFQOW7ngRlZEumHEakHJ8YKQc1v054nxkgp/B8ycMiTC2NB8yASv
	WNegn4JG1WOWnTQq60FjZ8g3cEyFZPQ8IozojSlmJ9o5OzVYAa0qqOwFEwwXHe/G/K4j0PvhhPT
	YwU63IikgQBatu4pAFyAJTEbRkK2fXusors9mvQVeOIaSzk9HUhe2luIjTrp8/R4U=
X-Gm-Gg: AZFdTZdoT2LYcCRXSzYuHDyAedAjbVv2agETkqkn8nqzhETAg0HZiAI3e1WpC1j1McH
	4N2TnnlYKl5A2NYaz7ktQ3ZzDp0E9Gl4nfCoDY9X3KpskSqwP+rIwY7+G3VOaGUU8PnWRrhcc32
	mHoITnEtDUKqNB8c4ZkXHP0v02kFrfhRjrSAyZ4aWxF1yF+COIiW6ofSdX
X-Received: by 2002:a05:622a:2515:b0:55d:3350:d260 with SMTP id d75a77b69052e-55d76a1d913mr627265781cf.22.1796035513216;
        Mon, 30 Nov 2026 02:45:13 -0800 (PST)
X-Received: by 2002:a05:622a:2515:b0:55d:3350:d260 with SMTP id
 d75a77b69052e-55d76a1d913mr627264831cf.22.1796035512677; Mon, 30 Nov 2026
 02:45:12 -0800 (PST)
MIME-Version: 1.0
References: <20261127165425.726917-1-jose.quaresma@oss.qualcomm.com>
 <ca908d34-7221-b942-03a4-8f86345cb742@konsulko.com> <ef6bc71f91c57ff819f531ecfecfd3a121915314.camel@linuxfoundation.org>
In-Reply-To: <ef6bc71f91c57ff819f531ecfecfd3a121915314.camel@linuxfoundation.org>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:45:01 +0000
X-Gm-Features: Aa3M54rjXmxwgs0mdhg3pTuBJd1SRlkD0XfyAlYSs15doAWGLF7rBctQmPXiir4
Message-ID: <CADWMC-broXxGKvWD7wFq=Ug7MVqPbdwu=j7-gLp-q9JVYyia-A@mail.gmail.com>
Subject: Re: [yocto-patches] [RFC meta-security][PATCH] Move meta-security
 main layer into a sub-layer
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: yocto-patches@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="000000000000bcc5ee06617c1a7f"
X-Proofpoint-ORIG-GUID: IVp4fLuRMA3mAeFeRqjJ80JK-axSsDc2
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d53ba cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=9OZB33MBcXksTzHMsIkA:9 a=QEXdDO2ut3YA:10
 a=tZGfHvxoyhDaUz1F_fUA:9 a=KzvKziPvHWonfOEE:21 a=lqcHg5cX4UMA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX8CNDBBNP6Wo5
 PRswcHXkPmGiH76uSfbIEKmmVPwuoockHr8IWd6c6AsYo6V8kwmjTbgZI9tU6FX2+cFsAAAyWpX
 lKZqgHV6ROtUsZERp+MZogNeuGlbPCU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX9QZX3nuby7K9
 QCz5FBnqeO1FuEZJK5SHPddGnSveOTgV5apUQ37eVSjqLrKkyzrlSNSu9aqrnaj+Q3XqqsOx4S7
 WUkRjGuW4PV5Ilm98ZgEDUp8PCoCx7WSJI1BJNSukKRgrs9afrNpCD2uADGVAM6ds/pnKo7EIdU
 BPUvU51utI6LHxv9eyPWaNkg4EukFYoABoXbP2CeFf121aXAHsG7P5MKFGEHsc4RCEoxmyUJher
 AcVQ7+RNDbne5ybOx1MwGGKAe33a6voGtnHFtPTuQ9ZOCFTyowKoAEt9ptn8tPP5VAEa670etMk
 whoC+0GQPUFjHXh8YqrDrVbhcJkHUoyiFWDDaIQGIZb5DzRMMt43FdO2UGY9duZ/1ukgeKq8bxi
 CEntDlUho4masEN8FvOvOM4nkzohKJY5v5lhTL8nlNm6rOPJFbjbgfvgEUXM6rum6HpNtDvP5rS
 hrBgXR4Pwp54rl5cWMQ==
X-Proofpoint-GUID: IVp4fLuRMA3mAeFeRqjJ80JK-axSsDc2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 30 Nov 2026 10:45:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5631

--000000000000bcc5ee06617c1a7f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 8:46=E2=80=AFAM Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

> On Fri, 2026-11-27 at 19:15 -0500, Scott Murray via yocto-patches wrote:
> > On Fri, 27 Nov 2026, Jose Quaresma via yocto-patches wrote:
> >
> > > With the new layer configuration bitbake will refuses nested layers.
> > > The meta-security=E2=80=99s top-level layer contains all the other la=
yers
> inside.
> > >
> > > To avoid nested layers, we'll create a sublayer for the top level.
> > > Creating a sublayer for the main layer solves the problem and is a
> > > simple change that only change the layer=E2=80=99s path.
> > > There are no functional changes other than the relocation to the
> > > new sub-layer path.
> > >
> > > Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
> >
> > I have been following the discussion on oe-architecture and am aware
> > of the likely upcoming change.  I'm going to hold off on moving things
> > until we are forced to by the layer.conf format change to not make
> > people go through two flag days.  As well, this may be an opportunity
> > to do things like split out some of the sub-layers like meta-tpm, so
> > if people have an opinion on that idea or other suggestions, please voi=
ce
> > them.
>
> I think a few people are running into issues like this as they'd like
> to test the new changes but it means everyone ends up doing conversions
> of things they need for testing.
>
> Would it be worth a master-next type branch temporarily queue these
> things? I know those branches can be a maintenance pain for this change
> especially though...
>
> I'm mentioning this since this might be helpful for some other layers
> too.
>

Adapting to the new format will always be challenging because it has to be
done for all of them, and each one is tailoring it to their needs.

In the case of meta-security, there is this extra change to remove nested
layers.

I understand that integrating this change and then adapting to the new
format again
will break the users twice. However, although this change is quite
intrusive since it
affects all files in the meta-security layer, from the user's side the fix
is very simple
and they will only need to change the layer path.

Jose


> Cheers,
>
> Richard
>

--000000000000bcc5ee06617c1a7f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Nov 28,=
 2026 at 8:46=E2=80=AFAM Richard Purdie &lt;<a href=3D"mailto:richard.purdi=
e@linuxfoundation.org">richard.purdie@linuxfoundation.org</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, 2026-11-27=
 at 19:15 -0500, Scott Murray via yocto-patches wrote:<br>
&gt; On Fri, 27 Nov 2026, Jose Quaresma via yocto-patches wrote:<br>
&gt; <br>
&gt; &gt; With the new layer configuration bitbake will refuses nested laye=
rs.<br>
&gt; &gt; The meta-security=E2=80=99s top-level layer contains all the othe=
r layers inside.<br>
&gt; &gt; <br>
&gt; &gt; To avoid nested layers, we&#39;ll create a sublayer for the top l=
evel.<br>
&gt; &gt; Creating a sublayer for the main layer solves the problem and is =
a<br>
&gt; &gt; simple change that only change the layer=E2=80=99s path.<br>
&gt; &gt; There are no functional changes other than the relocation to the<=
br>
&gt; &gt; new sub-layer path.<br>
&gt; &gt; <br>
&gt; &gt; Signed-off-by: Jose Quaresma &lt;<a href=3D"mailto:jose.quaresma@=
oss.qualcomm.com" target=3D"_blank">jose.quaresma@oss.qualcomm.com</a>&gt;<=
br>
&gt; <br>
&gt; I have been following the discussion on oe-architecture and am aware<b=
r>
&gt; of the likely upcoming change.=C2=A0 I&#39;m going to hold off on movi=
ng things<br>
&gt; until we are forced to by the layer.conf format change to not make<br>
&gt; people go through two flag days.=C2=A0 As well, this may be an opportu=
nity<br>
&gt; to do things like split out some of the sub-layers like meta-tpm, so<b=
r>
&gt; if people have an opinion on that idea or other suggestions, please vo=
ice<br>
&gt; them.<br>
<br>
I think a few people are running into issues like this as they&#39;d like<b=
r>
to test the new changes but it means everyone ends up doing conversions<br>
of things they need for testing.<br>
<br>
Would it be worth a master-next type branch temporarily queue these<br>
things? I know those branches can be a maintenance pain for this change<br>
especially though...<br>
<br>
I&#39;m mentioning this since this might be helpful for some other layers<b=
r>
too.<br></blockquote><div><br></div><div>Adapting to the new format will al=
ways be challenging because it has to be</div><div>done for all of them, an=
d each one is tailoring it to their needs.</div><div><br></div><div>In the =
case of meta-security, there is this extra change to remove nested layers.<=
/div><div><br></div><div>I understand that integrating this change and then=
 adapting to the new format again</div><div>will break the users twice.=C2=
=A0However, although this change is quite intrusive since it</div><div>affe=
cts all files in the meta-security layer, from the user&#39;s side the fix =
is very simple</div><div>and they will only need=C2=A0<span style=3D"backgr=
ound-color:transparent">to change the layer path.</span></div><div><br></di=
v><div>Jose<br><br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Cheers,<br>
<br>
Richard<br>
</blockquote></div></div>

--000000000000bcc5ee06617c1a7f--
