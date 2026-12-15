Subject: Re: [meta-security][PATCH] dm-verity-image-initramfs: split verity support into reusable include
To: yocto-patches@lists.yoctoproject.org
From: "Sasi Kumar Maddineni" <sasikuma@qti.qualcomm.com>
X-Originating-Location: Chennai, Tamil Nadu, IN (163.116.214.57)
X-Originating-Platform: Windows Edge 159
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 21:45:42 -0800
References: <20261211062812.3309493-1-sasikuma@qti.qualcomm.com> <CADWMC-bYWOb_dabTD+=J3X+WrGbTgBK+C4Cmny17m3y01w9+yA@mail.gmail.com>
In-Reply-To: <CADWMC-bYWOb_dabTD+=J3X+WrGbTgBK+C4Cmny17m3y01w9+yA@mail.gmail.com>
Message-ID: <253511.1797313542846292696@lists.yoctoproject.org>
Content-Type: multipart/alternative; boundary="VjZDuXSvN18ogxytthFA"
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 15 Dec 2026 05:45:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5753

--VjZDuXSvN18ogxytthFA
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Jose,

Apologies for the improper patch. I shared a V2 patch where I'm splitting t=
he logic of generating the verity image and metadata into a new include, so=
 that we can reuse the logic in custom distros like meta-qcom without dupli=
cating the logic.

Here is the V2 patch.
yocto-patches@lists.yoctoproject.org | [meta-security][PATCH/V2] dm-verity-=
image-initramfs: split verity support into reusable ( https://lists.yoctopr=
oject.org/g/yocto-patches/topic/meta_security_patch_v2/122770611 )

Regards,
Sasi.

--VjZDuXSvN18ogxytthFA
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Jose,</div>
<div>&nbsp;</div>
<div>Apologies for the improper patch. I shared a V2 patch where I'm splitt=
ing the logic of generating the verity image and metadata into a new includ=
e, so that we can reuse the logic in custom distros like meta-qcom without =
duplicating the logic.</div>
<div>&nbsp;</div>
<div>Here is the V2 patch.</div>
<div><a href=3D"https://lists.yoctoproject.org/g/yocto-patches/topic/meta_s=
ecurity_patch_v2/122770611">yocto-patches@lists.yoctoproject.org | [meta-se=
curity][PATCH/V2] dm-verity-image-initramfs: split verity support into reus=
able</a><br /><br /><br />Regards,</div>
<div>Sasi.</div>

--VjZDuXSvN18ogxytthFA--
