Received: from 7.mo550.mail-out.ovh.net (7.mo550.mail-out.ovh.net [87.98.158.110])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19441.1796905041894032967
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 04:17:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ygreky.com header.s=ovhmo5172341-selector1 header.b=NnO/GoyQ;
 spf=fail (domain: ygreky.com, ip: 87.98.158.110, mailfrom: marta.rybczynska@ygreky.com)
Received: from director3.ghost.mail-out.ovh.net (unknown [10.109.231.214])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jlWt75YTrz5y9g
	for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 12:17:19 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-4dhlp (unknown [10.110.37.96])
	by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 89233C013A;
	Thu, 10 Dec 2026 12:17:17 +0000 (UTC)
Received: from ygreky.com ([37.59.142.104])
	by ghost-submission-7ccd8bbbb6-4dhlp with ESMTPSA
	id MLAWNkyYGmuPey4AUgZ+aw
	(envelope-from <marta.rybczynska@ygreky.com>); Thu, 10 Dec 2026 12:17:17 +0000
Authentication-Results: garm.ovh; auth=pass (GARM-104R005179e06df-8798-433c-9231-ad013984186c,
                    EF1124BFB6CE828C7160C5BA2E75E043C12D139A) smtp.auth=marta.rybczynska@ygreky.com
X-OVh-ClientIp: 121.136.105.134
Message-ID: <c762d1c3-7a62-41cf-8119-8efbe56d1036@ygreky.com>
Date: Thu, 10 Dec 2026 13:17:13 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [meta-security][PATCH 3/4] Updates for new layer
 format
To: Richard Purdie <richard.purdie@linuxfoundation.org>,
 yocto-patches@lists.yoctoproject.org
Cc: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
References: <cover.1796870940.git.scott.murray@konsulko.com>
 <9b3065dd5e9c84b471f9c4c01379b1f38e466661.1796870940.git.scott.murray@konsulko.com>
 <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
Content-Language: en-US
From: Marta Rybczynska <marta.rybczynska@ygreky.com>
In-Reply-To: <d98e707e6e0e44e91926ae612d357f1d206c0eab.camel@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 10974990819470170211
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGeuSrJjbQBVa7HE+aNUn3AsmoRJJr9DBMl5iqlmvRR9S+ibUBuKMHLRdMHKHHQJl+hRT5gvzRjyuqYxLThsxCuKjl04gkuNRpkqJvoJ0szruABySOJyxh5ll7fmr/aOVMOVz4ox1arE5qfz9vVvh+plMiZ8JVtEgXZ86TJbDkn43kRJ6own0uLVNDqCz+4DKBJnwKxW64pPHeT0z3cJIP0y2xEmgBC2HHl6lTcC+c6h+45psWnN+Q1ZHKKLRMYetSazQoZP6BLKNBvQlGN79iMA8rkSmJZf6N8zAkN0Gh5GnQ86DBuP5N/a1psJ91qsVIbg1clQ0MTL9rChW7r2WmmN14RYgb5FHqqUEvXnoy3LcgqbqkJRNjEIVdX6DMqOzZRknuSKIk98GtQgyWamOag78xov1N7O1/3IiSfXvtJFXBcoZOx3OJZ6T/mTaTEZx1AOSZAsMJMh9cx1q5VRAzJoAYVbbMbP12obC5zIy+jD4tVzNzCyYFFnoT/vffnAWEkR7ReDIQDLrl2np7cIFdVh4mRt84hbjDGKm5bWSddVGoXTft60ZXTUzy8RZFL0ryiGfct6a8qNHvQuQlnV5ARgt2FBC94J0snwiwyDLnOUeFe3H/0Z8SFS13s2j+K74MJD+7dKS8kDKW4cv7iz79bM6Qoog+oQtxv2GO+1mV4Qw
DKIM-Signature: a=rsa-sha256; bh=aS4+Ild3hfoSHFtEVuO4jT62kWDW8vS1/7RSTWFes78=;
 c=relaxed/relaxed; d=ygreky.com; h=From; s=ovhmo5172341-selector1;
 t=1796905039; v=1;
 b=NnO/GoyQDkFvB11BkkgfLMtjHQlEZWM5l8mjL2FEmpY88/xtBDBdoF4Z5gQxXXPUD3WkCKdD
 p9ul+/8+JkIJZmh4S+AB7iEaWuF2h2PSzWFFYE2MG8ihmp48KD6sKjIXF7yacv/ptBQcCbI0Y1K
 pAg6fqHX4w7h3bYZ1F4QVorpsQsQGa3yn3Kxl7v2kluyVRq3QRowHRIBUImYMV6S6jWsV+7uHLL
 VCWMLbxDUCC6V3+z5+lHakslaQGrqok0EtzO84ojhm3RG6jVJfQa3MHKocK2bLtIGvJkaekm+b3
 NLSRDlxJiU3PwCLvlALKxkAofSUXgIZvSHdyTnbSEZp3g==
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 12:17:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5733


On 12/10/26 13:08, Richard Purdie wrote:
> On Wed, 2026-12-09 at 22:28 -0500, Scott Murray via yocto-patches wrote:
>> diff --git a/meta-hardening/conf/layer.conf b/meta-hardening/conf/layer.conf
>> index ef61466..fd4038b 100644
>> --- a/meta-hardening/conf/layer.conf
>> +++ b/meta-hardening/conf/layer.conf
>> @@ -1,15 +1,9 @@
>> -# We have a conf and classes directory, add to BBPATH
>> -BBPATH .= ":${LAYERDIR}"
>> +LAYERNAME = "meta-hardening"
> I appreciate this is a taste thing but the hope was layers might go for
> "meta-security-hardening" so that if someone comes across this as a
> dependency, they have a better hint where it might come from.
>
>
>
> I just wanted to mention it as it is rare we get an opportunity to
> consider this...

Hello Richard,

We have in fact spent important time in Tokyo with Scott discussing 
exactly this.

My take is that it is a namespace reservation thing and if someone has 
"meta-hardening", they have it as meta-hardening and not as something else.

It also avoids a supply chain attack with someone registering 
meta-hardening for something else (potentially malicious).

Scott has found out that renaming while keeping the directory name 
causes confusing error messages.

Kind regards,

Marta

