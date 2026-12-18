Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9705.1797598283144781725
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 04:51:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=iNP5PjUb;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=A0rXoWtc;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3122620342
	for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:51:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AS6hYwAMIqIB0zF9KIHXsU2Z
	XA7z6kIMzmHnEetS5uo=; b=iNP5PjUbwyflTA9/IxqYQ2+Lp0S6OyjbJ4NfyQGK
	aFHo5Nk2/6ZsBjfjEQkHMrhOiNbXuExiex4jYKUiaC/U1Bd5vtJS+6nB4a1b/QJn
	LeoHLOmcFcKUt7UfhtVV5aSDsbDXLScIngXYbduJNVG72Qyu0YWh5VyDiFB3IVDQ
	hNRrfbPYZcNB/0TYFxQXZT2ou7/dhEMzQrM/BRzbG4X5Gk30dIK8EYDw0as7ZT2I
	j6rDGXK6e1L2Filpw/20G3UVQpt0N33N1KQFp4vHAB6lxu8dFhfmwCaOmaglDcUR
	3l3NqDO3CoyAxjBwyc+8xASoCJywbNHjzUN+MOUy6RfZOA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abrbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:51:21 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210bbc04abso38461136d6.2
        for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 04:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598281; cv=none;
        d=google.com; s=arc-20260327;
        b=Q0ifTbRvwb7NkrZEFbeo9vNufEz2alqRZxHTUds84O61klB+2yuGldrDEME4qCbvYr
         Y1327AO7PDue94yKSzqIKKTUjH1nqJGhjsU3GCZ2qCB+AJCigIx716Wej9Fy/uyWMSid
         8eWpw3iaMuNtA3wqOVv1dhLO/MyhFQ5V2vt2sJ1hm7lqAi7ab6UNHPyZCxt+YBVKuP4X
         1WGK8OBj6KpJ9MV0fWnojVieIeO0vKV7hYSGvTAbSPdzX9C7AOMJLUVPRIvE6HqEZPyO
         Oy3gxXrHvdM41/gPHKyhRcbdP4SlwITM281ocPiyKGQ6tcUb+jyNZhQSseBkNxlGM/b9
         73hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AS6hYwAMIqIB0zF9KIHXsU2ZXA7z6kIMzmHnEetS5uo=;
        fh=ft/l+YB3Ihpx0eiqUN2cv3vDHTVDdf2i1BKfJzl+Bbs=;
        b=OZg3ZwKdhx7qTZHVn/9tqpRIOrGEI1ha5csnjNwccnChmqFfbg4H/tdqHnTWeSlSg+
         roaqkk5XhAepB0AZE/E0i4ggvWGXw4Vk3BqzsbhNWGy6fNo8bv7ePPgZt9PwbUbhtMa9
         dSHfK9N3gPWPJC7rxSAjFpcy+xzWsxUm3rDvpPdRd1KNv0U8Eys9oLWWecl2m7la2Nki
         7hjib6WCP6brNfIsdTGseTki0yEAXjeD/zMAObWZEQ9WxlIog+8Zf0lLdtP6xX/RCnk7
         vofPQzh9kGtpXBd8+0omTzVsBx+Sj4ZN6NkdOGGaUgblKmhK5AupoDLIHZCGnVc7JXOi
         gC5Q==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598281; x=1798203081; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AS6hYwAMIqIB0zF9KIHXsU2ZXA7z6kIMzmHnEetS5uo=;
        b=A0rXoWtcpJOKXgC3fArOp09o4M3V6SRzEc2M9ZAvIWqOnirD99xkPYRe7Kfo1+GTAb
         +hMMo3fxLWudpqFOmQ8Q0EwxpV58MKa6qIdjITDUkMOAiiKbCbZwiinRH3tGJgAYVmiu
         1QL1x6YzkQcP+xDqqDNI40BBqWhloCrQoLcsn2adTzI9+CEmfPeitngYUVf2J9v5JOBm
         6spc28UkX08BaBl1fW3w6Adw/iLZvlD7ZGWMKemQ1mZoj7BX72HE6wp/NyfrZvVKVxp8
         z+xJ5dRzHnI/YonJ7OsqcSezzL0+24xH7WwDkh1zHactFBQ1jc2b/z7UQdjSZmDcnYjK
         kIIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598281; x=1798203081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AS6hYwAMIqIB0zF9KIHXsU2ZXA7z6kIMzmHnEetS5uo=;
        b=QyuBa1FreBS2CfVDfgb6qBIsHJZM0cAC9Unl24+QeAZRoXj7mobRvnDIeB5wHQ6py+
         uAAc59iLJYyOkEnL9U/jbJEuuMSXnnSi6qmYTC39FzGmT2hmLK8UIzktrS1FUKCloKNA
         regzoN6f9QtcQbtnQ79HlmeOjTvDoIf/McVrDoVgI3Bov/6ZqIMgylliSUEFYZOi/xJs
         8x2FlKhsvBmHG4wqPan3AwsuyLrXYhJjSrXEo3e0gZjYJpWzacglcBuFna/mNp8bTih2
         nnsfKKVFp/Cvl7aq0ZXYJL4RPkOcYBWHtyvGph9bvhBl/+DvsQ6fM41L0ygD2jTB3kd+
         e71Q==
X-Gm-Message-State: AB4q+uFZDrWgUiOCI56LNi50QMYcCjphs+9dd51ROy9DZL7VK1h5S4b6
	XuKh0J05b2tiI5KCdff+45aYqV73L0Nqm34L3s3xvAkgiPCSSm0gr0XAclTqOw4/RPbhgrypazn
	BRCX7+OjftzG55aIhYPjbH90iy7FSmFrZIUepiCbWHKIPcVkB5p20UPZLMVj2w7RhsFeuZ4TnB6
	2Vl1vnaTTWRROxZrgXAk+wao9HTQuJsnKhQcHRNr7AAYAgI+yfNWcQM1Ca8GdJ+8KnCw==
X-Gm-Gg: AZFdTZfD+ximT6BuuwA/Fs+jbneXcf7wQYayBNkpHiJoPeA4OrmGhMGBJ5F/aKiBaaJ
	zI6pn7+nqSBe/Hj9IDfg/glB7TtPbuvuuz8mqpZ66E+ufAPQ5BdJONwzmrkxGImeFQI2LuofnKT
	KP41CIekr6l7hw8fvmUqe+Cdx8hZ3oMzZLd5D23+zeVzhS2mhbmA/i4Uz+d28j+bu3LxXS
X-Received: by 2002:ad4:5c84:0:b0:924:5c09:c541 with SMTP id 6a1803df08f44-9245c09c60dmr57556606d6.37.1797598280979;
        Fri, 18 Dec 2026 04:51:20 -0800 (PST)
X-Received: by 2002:ad4:5c84:0:b0:924:5c09:c541 with SMTP id
 6a1803df08f44-9245c09c60dmr57556176d6.37.1797598280467; Fri, 18 Dec 2026
 04:51:20 -0800 (PST)
MIME-Version: 1.0
References: <20261218123856.3020100-1-ross.burton@arm.com> <20261218123856.3020100-3-ross.burton@arm.com>
 <CADWMC-a1vf44UzB5KdWKf51iZUyJPtTN07nNcPgETABuOMCxoQ@mail.gmail.com>
In-Reply-To: <CADWMC-a1vf44UzB5KdWKf51iZUyJPtTN07nNcPgETABuOMCxoQ@mail.gmail.com>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:51:09 +0000
X-Gm-Features: Aa3M54qvyqN3OqVVxCqDHzxKPEJ__rf9XFd9Td9HI0ar_UYyCpeJSOSI_1tPBNQ
Message-ID: <CADWMC-b4atrWRyw258CiJe=rfA_B1Ax+6GoYasDHOWc6DtQJ6w@mail.gmail.com>
Subject: Re: [yocto-patches] [wic][PATCH 3/3] README: set git-send-email
 configuration as defaults for convenience
To: yocto-patches@lists.yoctoproject.org
Cc: twoerner@gmail.com
Content-Type: multipart/alternative; boundary="000000000000f4dc260662e7f631"
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b252c49 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=pGLkceISAAAA:8
 a=BAV1IZS5ML3vhOX3Iu0A:9 a=QEXdDO2ut3YA:10 a=xPc_u8XRAAAA:8
 a=SWZzFm-L8L98as5EOcIA:9 a=tNR21JCV9XwRL3QH:21 a=lqcHg5cX4UMA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=1eGLV5S4cCZRAYr25A45:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX/8tiLn5zZF6u
 LZounJzIoiIf3+wO9zrmoUdjrr09pl2qS5sNk1io13D9Zy+ulDQfJh4gjC1OR/IjWPbUeczoRzp
 raK3eOcGtZxzkelk0Cfzso7gq1PdCcc=
X-Proofpoint-GUID: 8wBh4NHL01VpxF2PCGCbtzqWieH5u9xR
X-Proofpoint-ORIG-GUID: 8wBh4NHL01VpxF2PCGCbtzqWieH5u9xR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX9mBOj9GQ1zDE
 7WJowNlYf0Fp92x6kTv7MOhdZuQF/GQYFB9ssqDsqm5fL9ResPxvWMI/N10I2Q51cBwho9fKpvM
 1uO+OoghQN/QuxolNn7tY/WI1GfP24YZUEkybabw7EThr9hV6LxHXTOAGAL2OjJI+sJVyObvNP2
 zPLUHcGvd4LtflCFi4zx2r0XZszxqp6LJud0FBkJZxfW0oX1Uskco05nW06Ft6IBUlZG8Imq4nU
 vzWnNklYd//K86RxKq+c3vdKwIKZ3YGgZHF/GNIecj5zT3JYYprm+duwRYJbAjroWUm/33B5aQh
 PL6cv68xyspWxtXON4o/dfz7KhFUbkwOkeSNMLBCYG7sL9d78KY6dauXoYYUOyvFwuWbDJ0V6OA
 RkqzASd5kaRHuuHSKSl+8YhP8w2qAcyqz3rYPTevh1EPKwsKbFAOmFypMEm96Y8odM8hJNFcW7q
 QKm7a2lyQiOnudDiFXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 18 Dec 2026 12:51:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5782

--000000000000f4dc260662e7f631
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:49=E2=80=AFPM Jose Quaresma <
jose.quaresma@oss.qualcomm.com> wrote:

>
>
> On Fri, Dec 18, 2026 at 12:39=E2=80=AFPM Ross Burton via yocto-patches
> <ross.burton=3Darm.com@lists.yoctoproject.org> wrote:
>
>> Signed-off-by: Ross Burton <ross.burton@arm.com>
>> ---
>>  README.md | 6 ++++--
>>  1 file changed, 4 insertions(+), 2 deletions(-)
>>
>> diff --git a/README.md b/README.md
>> index c9c38eb..a77bcc8 100644
>> --- a/README.md
>> +++ b/README.md
>> @@ -76,10 +76,12 @@ The patches should be sent with the mailing list
>> (yocto-patches@lists.yoctoproje
>>  in the To: recipients and the maintainer address (twoerner@gmail.com)
>> in Cc:
>>  recipients.
>>
>> -When generating the patches manually, this will generate what's expecte=
d:
>> +These can be set as defaults in the repository when using
>> `git-send-email`:
>>
>>  ```
>> -git send-email -M -1 --to yocto-patches@lists.yoctoproject.org --cc
>> twoerner@gmail.com --subject-prefix=3D'wic][PATCH'
>> +git config format.subjectPrefix wic][PATCH
>>
>
> Nitpick in subjectPrefix
>

Sorry, I actually misread it.


>
> Jose
>
>
>> +git config sendemail.to yocto-patches@lists.yoctoproject.org
>> +git config sendemail.cc twoerner@gmail.com
>>  ```
>>
>>  Nothing, except running `b4 send` to actually send the patches, needs t=
o
>> be done
>> --
>> 2.43.0
>>
>>
>>
>> ------------
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#5780):
>> https://lists.yoctoproject.org/g/yocto-patches/message/5780
>> Mute This Topic: https://lists.yoctoproject.org/mt/122823242/10043485
>> Group Owner: yocto-patches+owner@lists.yoctoproject.org
>> Unsubscribe:
>> https://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10043485/3=
71561030/xyzzy
>> [jose.quaresma@oss.qualcomm.com]
>> ------------
>>
>>
>>

--000000000000f4dc260662e7f631
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18,=
 2026 at 12:49=E2=80=AFPM Jose Quaresma &lt;<a href=3D"mailto:jose.quaresma=
@oss.qualcomm.com">jose.quaresma@oss.qualcomm.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=
=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">On Fri, Dec 18, 2026 at 12:39=E2=80=AFPM Ross Burton via yocto=
-patches &lt;ross.burton=3D<a href=3D"mailto:arm.com@lists.yoctoproject.org=
" target=3D"_blank">arm.com@lists.yoctoproject.org</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">Signed-off-by: Ross Burto=
n &lt;<a href=3D"mailto:ross.burton@arm.com" target=3D"_blank">ross.burton@=
arm.com</a>&gt;<br>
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
</div></div></blockquote><div><br></div><div>Sorry, I actually misread it.<=
/div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><di=
v dir=3D"ltr"><div class=3D"gmail_quote"><div><span style=3D"background-col=
or:transparent"><br></span></div><div><span style=3D"background-color:trans=
parent">Jose</span></div><div>=C2=A0</div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">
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
</blockquote></div></div>

--000000000000f4dc260662e7f631--
