Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103017.1797349624509058686
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:47:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=m3AjOQiY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=FFOpIJni;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1SfW351319
	for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:47:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kaEACm35Q9vuc1jc38pFKc9e
	YUwzI/hRWLluys1Ujlw=; b=m3AjOQiYAuFX92PwQc4JR1tPrL5zuzRNrNEojJ+9
	isbPGGYYPNmvvRcs4+tihJ8dWiitdrqv/iO7p6QVqSAZnbDWPGjzojqDSqAD4hpa
	av5gXFU8jJdXpj4pTsTR0cDwUU+1fXrpMK4ODJI3H/OL5AomzJZnmvMsBM2BPvrZ
	VWoNCWvmjs+VaPua8weH/C3rPpZkUqVH8yesux/mN9KogXf+ZLd9SqwgJkUTcLKe
	gJmRUdiUQpESPBgxJBNFetpevp4K9dg0Osm/Jx9urv/wSJCWOrbuTa7JyfSj/OfZ
	QyiG7xfdXoXORCDgk7RIz8qUtf09ugh4SB4pw10cU2fgkA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv6qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:47:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5364f562140so16830101cf.0
        for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 07:47:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349623; cv=none;
        d=google.com; s=arc-20260327;
        b=LWkVQHnPHF1n733IuzIAWx3yErfckU51H/qq9lxfXbnUNpoAbvg/8LsN/mAMdJnQ7e
         pR088ARCNn4joxhIwtzBwMabmEMY/EReH6vPhlaUGXBXYMAeH6yI93c24l+9R445p4sB
         dAjgEkWJ+7UNkLBry0Gr7L0zkmd+FHdH/dCz8KYE/ZPZkarIQjEt4Yr4k/qdiFWUtCyb
         aKg3vbYtj64+wSsASbNVfA7p+f2Vfe3gZKFtnWadyLxRg5aS9d5A/fs07Jn4bi/Hdkkm
         MPW1XfA6Mt9fyuTVOoDDrIFRi3tSVvJPlucwjeLnSbuR21pB3kPA7vd5cJwSRCEI5G0b
         9iNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=kaEACm35Q9vuc1jc38pFKc9eYUwzI/hRWLluys1Ujlw=;
        fh=moagCLbVVFQO5kw1aLdWVpJz+dpYgsdIWNCHzBu4K0w=;
        b=Jlt240B9UduApY2JviydNo8CkXTZ4NrUsckbRKRfeWdAG04LcfA+sF7wrKuweHB2on
         aGRMOiK28v4X8xw17lB5uWcZXV9K6e+wXrkbtwDYlwvL3NPDPNi7vPtazMfoJvQwECdc
         G15Ilpc2FXiV5qI7EDBMNeBjYkIdTBXuDfT9jpPV3HB4r/YLt68VMjPytQ3iLYxkvEGT
         pOf7si5w9OjXaMIACKDUyoc1zo0ZeYqWq4mxYbCjvcpwIeJpmMU6uPD62L4VtsOa8a9Q
         TxGua6ZvTRzdxOL11tVi9u+wgMXHEjnAeVhxFNtkYLM/Xrxbpfcfv1RD5LnbKLFKk822
         aSKg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349623; x=1797954423; darn=lists.yoctoproject.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaEACm35Q9vuc1jc38pFKc9eYUwzI/hRWLluys1Ujlw=;
        b=FFOpIJniAqpCAhaiiPtImKmOBQjHd2BlZgneXSCc3ZVFeuQyKxIzgbdYQnMTmTDRr6
         lQF4mYncAt0FSIRRrLafetBVltNG2EivabLScXluDXDPA+tCSGUdeC4EP3vNbNM8KO2f
         mEACCcKaOR8yQR6mUno6oASW4+3LkVg66iJyS/hKslei6QlcC5pyzaWyAZ5VQ88YRB80
         CJongXe8mWu15skJk/a6JZNwKOgDOrOQmHBxG1MHjqjSKWjWGrhTERzwmxEA3dzPSXPE
         kRECdeQ6N61aXiNx/loUJfT54LRxye3vaEFOflI9imaD1IScmgqj8hQMJngnGSjr0DqC
         VIJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349623; x=1797954423;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaEACm35Q9vuc1jc38pFKc9eYUwzI/hRWLluys1Ujlw=;
        b=eO218MHbR3lYu0P+JQPZydiW9ZAEqKvbbB4XSeHr26BNUpxuQaLvcnePfO6RmbVFjs
         T1+qQa/ZznE6Tg5p4OZgJ0fak6xUdKREMeAAy5b4qBtLGN/hfnJMD4LGgsFano090zZu
         D4d0OkGB02LhUzrcV1oj29pn+qg7K2fd+0ukFjbh42yPw7OV5O/5hQR41w/NnQDmbi6E
         05nR+XNCQ9Fk3+nJVqvWpPrhshtalv+lqAryHVGdYmk/Degm2lw7rb/9JdFDQzQLpJi2
         a07fuCNUz/vFIQbqXubNP5aAMrFj29MFMUdqatWsSeJMQmuKT7qFjXc/seXA35gPSsVJ
         GI1w==
X-Gm-Message-State: AB4q+uEvFsXKiaL7maEyzhNcxDjm3gYZr1gr7LI8BlEvLeXSGkqxqGGO
	R/ksMGf4F0czSY+E9mQX/m3AvAih9Gx7ZmWE9ITwen0sGCCEiuyf3hD3RNmGF07vof1L6brBJ5E
	JKUViHnVXabIUBR+gQJ8WU5rntKwtB8313yqggjaaf1+riw/n4Po9IKCDRJXx/0e9OwzzE5I+dC
	mhu/4II2WLV+E7R5oiT637GZqOZirDyCBq99c8mSdDgq8P6gSoiuUuS0kDBF6vZgk=
X-Gm-Gg: AZFdTZdshwcAdmG1PHmITLeR82oFUm7vWiQLYuZKAfrCgOLEFYjVOluZ+z1l7NQeGT1
	ymvgq//JFmdlqcFZ6WEQebrE5y0MR1aG8Z50JXlsK6M9ewvsVRaeJrhhx+t+3ceovcWHcOFjpvW
	O2bt9uV6aMbI0WScbWOhCP/xOdiyiERZ+87mSNXFQGDyL5HZa3Ah2cvYKKc0MvelYyVKD7
X-Received: by 2002:a05:622a:17c6:b0:55b:ccf5:c04e with SMTP id d75a77b69052e-5602fdfe58cmr44204981cf.6.1797349622581;
        Tue, 15 Dec 2026 07:47:02 -0800 (PST)
X-Received: by 2002:a05:622a:17c6:b0:55b:ccf5:c04e with SMTP id
 d75a77b69052e-5602fdfe58cmr44204041cf.6.1797349621388; Tue, 15 Dec 2026
 07:47:01 -0800 (PST)
MIME-Version: 1.0
References: <20261211062812.3309493-1-sasikuma@qti.qualcomm.com>
 <CADWMC-bYWOb_dabTD+=J3X+WrGbTgBK+C4Cmny17m3y01w9+yA@mail.gmail.com> <253511.1797313542846292696@lists.yoctoproject.org>
In-Reply-To: <253511.1797313542846292696@lists.yoctoproject.org>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:46:50 +0000
X-Gm-Features: Aa3M54r6vXK9omy5-MLKPxsgEWMmPEAd4hDdH_4zMSR6LM4qBfizFCY_cU6EqzM
Message-ID: <CADWMC-Z=kBBv27G5FG_p+SnR4+TgmADM9CjdKmj9WP5+JCScYQ@mail.gmail.com>
Subject: Re: [yocto-patches] [meta-security][PATCH] dm-verity-image-initramfs:
 split verity support into reusable include
To: yocto-patches@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="000000000000b86fbb0662ae11bf"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXz+MMvf+DdXZG
 LRkwXmXfX+KhTUxXJ01SYkQmf8aaHn1kAYwptREicVWb/BCSTXdpdXvFmC/BAHEU2u7oyBMIK+q
 LykEtOnRDoMxBTVLFKy8uH1isULelIM=
X-Proofpoint-ORIG-GUID: z9tc0mO6V2Qn325HmC-P_Hg1PhNHZr4f
X-Proofpoint-GUID: z9tc0mO6V2Qn325HmC-P_Hg1PhNHZr4f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX9yQHamy1XG6m
 5Hu/7HYHqJ4af9aFGdrTpjBEGW8dTOT6duQ3Id4s7+eEpNF0K9nPmWSsYrg66Nywzq2WyoL1Xnb
 VxWZGTb5opClVwvL7JJA/Vownj3dgFHfbMolFuLhmYdHUMKRxJ/jfBELXfxuFlG+N5Lc7KqSfpd
 KhKYbtPR/yflYE77Kg0e2Xr5F7qh2io6RZndQVVYdq2izZN+bBt4JH0nx/aW6e9Ed9ownWUs71O
 n8xVdPqVpv/2QP3gVOOhr2r7ct11JXFjCIgjr1GlYoemnAm9Geawz+ca+EXKeGdQl7UmEQDt+/B
 Q61AH5YpxYNShcIK4WcYAqWdKcL6bGPnUvR73uwO5k57aCaqukCej959sLsKfLRkT9kDeZ98CyS
 aQHhym7w6TjY0fCNZ6nF0CtQZr2B+XxZJax1uuZQH1fIbas9H514sXOnK09c/rMoFuSryG/zs0+
 QWpnKOZWpmgaVADCGAw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2160f7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8 a=TTuMRfqAmtz9ZVhRfE8A:9 a=QEXdDO2ut3YA:10
 a=m4Ow3uNSxcACZtKQUf4A:9 a=5Agld6dWVPLxtMBP:21 a=lqcHg5cX4UMA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:47:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5760

--000000000000b86fbb0662ae11bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:45=E2=80=AFAM Sasi Kumar Maddineni via yocto-patc=
hes
<sasikuma=3Dqti.qualcomm.com@lists.yoctoproject.org> wrote:

> Hi Jose,
>
> Apologies for the improper patch. I shared a V2 patch where I'm splitting
> the logic of generating the verity image and metadata into a new include,
> so that we can reuse the logic in custom distros like meta-qcom without
> duplicating the logic.
>
> Here is the V2 patch.
> yocto-patches@lists.yoctoproject.org | [meta-security][PATCH/V2]
> dm-verity-image-initramfs: split verity support into reusable
> <https://lists.yoctoproject.org/g/yocto-patches/topic/meta_security_patch=
_v2/122770611>
>

This one looks good.

Thanks

Jose


>
>
>
> Regards,
> Sasi.
> _._,_._,_
> ------------------------------
> Links:
>
> You receive all messages sent to this group.
>
> View/Reply Online (#5753)
> <https://lists.yoctoproject.org/g/yocto-patches/message/5753> | Reply to
> Group
> <yocto-patches@lists.yoctoproject.org?subject=3DRe:%20Re%3A%20%5Byocto-pa=
tches%5D%20%5Bmeta-security%5D%5BPATCH%5D%20dm-verity-image-initramfs%3A%20=
split%20verity%20support%20into%20reusable%20include>
> | Reply to Sender
> <sasikuma@qti.qualcomm.com?subject=3DPrivate:%20Re:%20Re%3A%20%5Byocto-pa=
tches%5D%20%5Bmeta-security%5D%5BPATCH%5D%20dm-verity-image-initramfs%3A%20=
split%20verity%20support%20into%20reusable%20include>
> | Mute This Topic <https://lists.yoctoproject.org/mt/122708738/10043485>
> | New Topic <https://lists.yoctoproject.org/g/yocto-patches/post>
> Your Subscription
> <https://lists.yoctoproject.org/g/yocto-patches/editsub/10043485> | Conta=
ct
> Group Owner <yocto-patches+owner@lists.yoctoproject.org> | Unsubscribe
> <https://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10043485/3=
71561030/xyzzy>
> [jose.quaresma@oss.qualcomm.com]
> _._,_._,_
>
>

--000000000000b86fbb0662ae11bf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 15,=
 2026 at 5:45=E2=80=AFAM Sasi Kumar Maddineni via yocto-patches &lt;sasikum=
a=3D<a href=3D"mailto:qti.qualcomm.com@lists.yoctoproject.org">qti.qualcomm=
.com@lists.yoctoproject.org</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex"><div>Hi Jose,</div>
<div>=C2=A0</div>
<div>Apologies for the improper patch. I shared a V2 patch where I&#39;m sp=
litting the logic of generating the verity image and metadata into a new in=
clude, so that we can reuse the logic in custom distros like meta-qcom with=
out duplicating the logic.</div>
<div>=C2=A0</div>
<div>Here is the V2 patch.</div>
<div><a href=3D"https://lists.yoctoproject.org/g/yocto-patches/topic/meta_s=
ecurity_patch_v2/122770611" target=3D"_blank">yocto-patches@lists.yoctoproj=
ect.org | [meta-security][PATCH/V2] dm-verity-image-initramfs: split verity=
 support into reusable</a></div></blockquote><div><br></div><div>This one l=
ooks good.</div><div><br></div><div>Thanks</div><div><br></div><div>Jose</d=
iv><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div>=
<br><br><br>Regards,</div>
<div>Sasi.</div>


<div width=3D"1" style=3D"color:white;clear:both">_._,_._,_</div>

<hr>


Links:<p>


 =20
    You receive all messages sent to this group.
 =20
 =20


</p><p>
<a href=3D"https://lists.yoctoproject.org/g/yocto-patches/message/5753" tar=
get=3D"_blank">View/Reply Online (#5753)</a> |


  <a href=3D"mailto:yocto-patches@lists.yoctoproject.org?subject=3DRe:%20Re=
%3A%20%5Byocto-patches%5D%20%5Bmeta-security%5D%5BPATCH%5D%20dm-verity-imag=
e-initramfs%3A%20split%20verity%20support%20into%20reusable%20include" targ=
et=3D"_blank">Reply to Group</a>
 =20
    | <a href=3D"mailto:sasikuma@qti.qualcomm.com?subject=3DPrivate:%20Re:%=
20Re%3A%20%5Byocto-patches%5D%20%5Bmeta-security%5D%5BPATCH%5D%20dm-verity-=
image-initramfs%3A%20split%20verity%20support%20into%20reusable%20include" =
target=3D"_blank">Reply to Sender</a>
 =20

|

  <a href=3D"https://lists.yoctoproject.org/mt/122708738/10043485" target=
=3D"_blank">Mute This Topic</a>


| <a href=3D"https://lists.yoctoproject.org/g/yocto-patches/post" target=3D=
"_blank">New Topic</a>

<br>




<a href=3D"https://lists.yoctoproject.org/g/yocto-patches/editsub/10043485"=
 target=3D"_blank">Your Subscription</a> |
<a href=3D"mailto:yocto-patches+owner@lists.yoctoproject.org" target=3D"_bl=
ank">Contact Group Owner</a> |

<a href=3D"https://lists.yoctoproject.org/g/yocto-patches/leave/15218491/10=
043485/371561030/xyzzy" target=3D"_blank">Unsubscribe</a>

 [<a href=3D"mailto:jose.quaresma@oss.qualcomm.com" target=3D"_blank">jose.=
quaresma@oss.qualcomm.com</a>]<br>
</p><div width=3D"1" style=3D"color:white;clear:both">_._,_._,_</div>

<p></p><p></p></blockquote></div></div>

--000000000000b86fbb0662ae11bf--
