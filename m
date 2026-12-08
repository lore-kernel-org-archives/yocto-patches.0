Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3807.1796757685985874995
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 11:21:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=WDZFAjxb;
 spf=pass (domain: est.tech, ip: 52.101.70.33, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNrTzs8pEK2pCTqrmvkvaWZr1wGlmnUb0FbuVJq5MENbJ6fruS53lKw2vsW2sRo8sqkmeaAEqSl3oAWjrwl/HafrdJzkOe5TLAw/9Y0LTzrBKtf5Lwqro7cZKfOy+TaBv/ZssAzv1BcPnlRz+ENZRODjMBZgL3l6lWVLRmoRR/yoarxLSy7iFsjG88Yn+ANnbJmKAgf+rl4FfdYP4konvnMwEYQjAh6vlRIHS9D1iF85Jz3BwnUVGDzBmuRYg1i+hC4buXeGPL+StFr/jq3YxISyBFkcY+R1K44r/sDQIalml7h5T7Pfot5YPZ3g2yyXBs5Unn9ewRu/ErayJ01Hrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tmiTOOTleqsDFug4e1NmjWu0hAmXD1OS/z+S5edsyDg=;
 b=EXtuO2yWVEByoKAa4gD8tArvE/2MywM6TSlEwZxHVsJYOZFvuGRTSRityT4EIVKNMJhfcISIN28y76m4YKhqu4M7w7dmkskZn2Q/iRtqN6yGKlp3SmggpkOHmRsPDBsbi+PzyhILx2y4/R8xyY+FIqFAJJRxqjg5Y0eDRsmYaQ1lEQiZ9uBIymmJzY7XmVm7a7IAwpYIIuVi+1574mpSVob1S20m5/JdAuMWeDYzDNTCSordESkzEpTdl/0n4rSfYQSpn3m2bL936L71sYPBNW2SPLOiE1hPBJ0ieBXg3Z3hNPfFet+QdhB+N2bRXi6idIhjF4kVwGOmpjTiGalMiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tmiTOOTleqsDFug4e1NmjWu0hAmXD1OS/z+S5edsyDg=;
 b=WDZFAjxbInMBoAc3Lqrfqvr+EDPaZXJkzAztZIKz7LS3U8qWOgNZtad84VUPFT/Ne+q6eQUKaRfuTbPlD9LU4/RWogJ+iMm+M2jWtJPvvawPSqU0UPUjWBh305k72D2SH1Q4/qlHWvmpO+W9Ndav2fcfDFWOx0AxRLMmjN5v6i4y/7WHCZRVVRp6NUGW4G1kl0QHzOwSTWOWnBgA0qxNfI+uRdxNvVVrhqpCajToYrH5bBOypmBRTFw/x3gw1pHN2w4RPip7mpQnqagDoGIE/hQXz7OnwkpKL4hU7ba7R55vHzjmfQpqa/KmIgLnklBzF9vKJYt7fl7A8P1Qqx6RAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DU0P189MB2300.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 8 Dec 2026 19:21:20 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 19:21:20 +0000
Date: Tue, 8 Dec 2026 20:21:17 +0100 (CET)
From: =?ISO-8859-15?Q?David_Nystr=F6m?= <david.nystrom@est.tech>
To: Mark Hatle <mark.hatle@kernel.crashing.org>
cc: yocto-patches@lists.yoctoproject.org, 
    =?ISO-8859-15?Q?David_Nystr=F6m?= <david.nystrom@est.tech>
Subject: Re: [yocto-patches] [pseudo PATCH RFC 0/7] pseudo: Fix tests on
 various env variations
In-Reply-To: <abb1d6c9-be5f-41d0-9ef0-060edb457e54@kernel.crashing.org>
Message-ID: <26fee1e0-b3d3-6f6a-74b0-3ddb8de689f5@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech> <abb1d6c9-be5f-41d0-9ef0-060edb457e54@kernel.crashing.org>
Content-Type: multipart/mixed; boundary=832332952249757017967576771971946
X-ClientProxiedBy: GVX0EPF0009E331.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::3ca) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DU0P189MB2300:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8bbaaa79-a20d-4dc3-9299-872b61d50650
request-id: 33fdc1e9-e058-4ed6-6bc3-08df5560709f
X-MS-Office365-Filtering-Correlation-Id: 33fdc1e9-e058-4ed6-6bc3-08df5560709f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|4022899009|366016|376014|23010399003|1800799024|10070799003|4143699003|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|261021130227099003|261021135927099003|18002099003|22082099003|3023799007|56012099006|261102123227099003|261022115727099003|261026130827099003|261022113327099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: X4+9VfJFt9UlMNjh5p9olEFz0b1MAKOtP+fSoVbm4fAsHjOte2caNfxY3tf8nMJYtsrIYgh3k5qyRlnSpfXI4M1NeFjf9JjyQdwgzugRgDkeZ89GC4kp6TVj9QY4609Ye1rVKOUu5B5uI3ol9tB8ANF3CImemrV8H4gS6NfDYMGTMyRXhjpwY0D9lZoHYketTtvFjX528eLwxrVZFzSP+d93h5tn9vXaxSgrfF1itnXXXO14DF82v+0qfByGnz2LsWGlBcY4v7w5C3FULpgD5o2Bxb+E9vXBGOk4jUvJg+xd3mLqrhOuQahfT2s1CcwdnMlpIE4jVOz4P/dUjq4PCjztQopanmj2/66gNUR9SsmRmADpecgY+73/G2QI5KIXogQYTSVAXtJzdYZUuU/gO5ZVYQ2h9ptbv5Gg6CKuMO9Z6Z1AV6YeGHA0MRRXFx6d7XksnocKaLdia2Fdi4Wf6bA6x31ztiJ3/UYPRXu+mt4kLS9oX/O2EG9uhEFcOhtN8RDm2uSwuXC+KAhlE8td8z/1t73N3zU71f/hgDpTbXiLVoGiBuO36v7Gfks/SpDV2bEEVBFN47nB7v0j986kc9cDPQYBPyv87yc3qm/JoA8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(366016)(376014)(23010399003)(1800799024)(10070799003)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021135927099003)(18002099003)(22082099003)(3023799007)(56012099006)(261102123227099003)(261022115727099003)(261026130827099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TmY2ZWlUdm9tUVlaRklGWmNvWjZqVCtwS2tCeXRob0ltQmIzTTNxbFkxSFJ4?=
 =?utf-8?B?dHVhVFpDbTg3Z0I4bnIxY3R4ZlhVNTFlQVNRYzF1aVZsb0lYaXRMOWFTeDVU?=
 =?utf-8?B?WXNuLzdQVUNaRjc1b1M0cWQweitxQ1BjZysyOU90ZjZscSs2MlFwMXVnUGdU?=
 =?utf-8?B?MUpZVEhSSHhseWZ1Ym10L1BZS3QrcGd4bTlVbHBOSSszZDFHSXVETzd5bkNK?=
 =?utf-8?B?M0ZIdE5yeEM0MzlKL3NmWkYvcW1iMGRZOHNVd0tYYzBybTBuYWpxKzhLZHdj?=
 =?utf-8?B?Wm1pang3cnpLOWhVOTNXVE9KSHVscGd1Q2hwN2YyOVhabDBGSTZ2TTFxeUZ5?=
 =?utf-8?B?TE56a1pWbkJBRDRnR2J1V25jZlM5cWdpMlptTEF4NzEvcVg1T1RYdGRxU01n?=
 =?utf-8?B?QzNUMlZ1ZDJpRGk4NW1YOVNrckV1MG40NkE5dnBBZGNHcjRlUmhINDJXQzVy?=
 =?utf-8?B?cHY4VkdUcUt2WXQyWFNwaE4xUW9UMlorY3ZlUnhyTGlTc0cxZ0NmRlRXZzNm?=
 =?utf-8?B?ZUo1Nk1qam5FZWsvZ1doNkQ3b01sWGdPSFo4NENNaUE3K0Q3TysrdEtFYVNt?=
 =?utf-8?B?Z21yajZjMVhwZHdYTE9rTHhOVFJtbmNoWlZSV3d2VEFPam5sN2p3KzR4UEZP?=
 =?utf-8?B?UktneWw3S2pmWTVsZTdvZTd2R1NHZG93eDRueUcrS0lOL1luV0Z1bmcxbFBz?=
 =?utf-8?B?SE01MWM5K01rVU5RbHo1OWtoYmFrTGFGdG9FS1htNUhOaFBnV2M4bnRlRVRn?=
 =?utf-8?B?aGZldXhGOS9zYWVHOWtneDRjMDQ1aS9UWmJwNGIwU1JyRU0wRko0MlJWK2xl?=
 =?utf-8?B?L29iWGFmbGFaVWJNdUhBK2ZqbFYzVDU3T1piRlBPZTNnS3VPU0twOVQvSDUz?=
 =?utf-8?B?eVQ3QjlrMTVNS1BOajQ3TEJpdjZnZEdKblRpd2p1clVqRUFwalA4NWs4SE45?=
 =?utf-8?B?VG1sWHFhTEVRdFFmdlk5dmQxMnZ4bjlJYW9ZSTAyMGNNUnQyczc3eGd0eWEy?=
 =?utf-8?B?TGxHWFpIOVFRQUtkeUFHKzdWMWo4alJBSVFreEo1bEh6V3psL3ovd2w4UUU3?=
 =?utf-8?B?b0RVZUJZUUpBV0pLeU1BMzFQWE9IeXROaWVDUTBwSlhVdk5BSjV3VmJuRGxz?=
 =?utf-8?B?YnNtazVoQWs5VkZhU1FOV3JJdnI3b2lPQzlsNHU2WXBpaWlZbWM3cDJ0M2VM?=
 =?utf-8?B?dmxIcnR0UTR1UVpkaEpWa09ibjBZcjl3Y1c4UG1VYkZYWWM3NDgxVmtwcXh0?=
 =?utf-8?B?bGY5cnFyK293L2R2ZndPQzIwNkZnVHE5dDM2M1k2THoxWFNTSzRNYWJLbDgw?=
 =?utf-8?B?eSs2dmI2VzRzVEJiK2Zkb2VQTHlCSlZ3TXBPcXNnL0crTXlTN2xMUWJ6WDU4?=
 =?utf-8?B?aVYxc1VVMFJ1K1ZsTGtDbnJzK0JNYVpnZmowMTdBN3p0SWRSYUJvbXhRcVdk?=
 =?utf-8?B?Z1VHMjh1NFFMUUEwT2NNMGtjd082ZnczK0JZNDMvMlZqcEV0WGhvUVA3ZWdZ?=
 =?utf-8?B?Z1JyZjFBbTduN1NEeUdmSm9NK1ZJd1NQQTJRMmlnUE1JOEI1MHpTT3FLcDM5?=
 =?utf-8?B?Q3E3d2l5Y0JOejlPaU9IbjhtUDhINzl6U0V6Z3lFZVFOcmZ2YTY1VG5TSU5N?=
 =?utf-8?B?cWdWM0gvUmRQRnBmaDM1SW1vN0J6ZmVFejB6NEwwdnhkRE9YNXl6ZUN1RzBm?=
 =?utf-8?B?SnBTYU1NWDBYQ2JVc3NwU20wTjJIUWIrbU5mNGtwakpxTG1IT2V3Sk1xSUI0?=
 =?utf-8?B?S3JLcEkxdSt5VWJRVXRtaktXcTl0RmVySFJSUjNkS2NBLzdpSjgrajJKQkpF?=
 =?utf-8?B?M1BzYzFiSUdLbE9XcS9RS0dzeUYzbTRjRk8rcGxXR21YelVmaDgrQU5XSXI5?=
 =?utf-8?B?d2pwUm1JcFZPbmNjM2N2Y2JyWUwvbXdlRXQ5ZU0xcE9LUzBPY2U2bjcwNUN2?=
 =?utf-8?B?T3VDcUdhcGlHWmhoWTJXUTVRamZLY1dKd0hMS0FoYVhvRnRvTGJpTlZ3OGJR?=
 =?utf-8?B?amh6dkxNY1hVdVJZYnQzZE8xZ25KYTh4bVg1ZVFwaDVBWXJCSGdGTU95RHVZ?=
 =?utf-8?B?cVpTa1JSQ1N4OFRVUzNLOWlnTDl5dUpCRFZnZmZVK3llWk4wUlpZbURxQVZl?=
 =?utf-8?B?SnpvSklZTWo5OXBjLzJ0anFWczJLZjBVNktXR1hhalVOODlNTTBDU21VM2o0?=
 =?utf-8?B?bnhDc2VXT21CUWxzdTBNOGpiRGVpakM4bk9Vc2h5dytUa2FReUwwUFdHT0k1?=
 =?utf-8?B?cndRQ0NPQXl0eVFNcDA3ZkhZOEowZ3l1em0xZ0o0UGRVYnpvd2ZpaHJUejc1?=
 =?utf-8?B?Mzc5NWJYY3EzWkJZL0NsSVR0Rys2dDlqNEg4SWFuVzlCS0h3dUxNdG1JQmdh?=
 =?utf-8?Q?/gcYwzUnvgXRZKavjGnTdI+QRjodOK2YTjuo5dn8BSsmE?=
X-MS-Exchange-AntiSpam-MessageData-1: cWj5sURc+gH6pQ==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 33fdc1e9-e058-4ed6-6bc3-08df5560709f
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:21:20.5538
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r9ABvpoZPMyGGmv3mT5gyZRxfF0LNtwe2MapLh9vqFiRKVz0ynkC05GQkRQZVgCmGJCgUHDnIdoaNTFIew2Ilw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2300
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 19:21:27 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5709

--832332952249757017967576771971946
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


On Tue, 8 Dec 2026, Mark Hatle wrote:

> I'll try to get this reviewed today or tomorrow.
>
> Do you have any suggestion on configuring a docker environment that mimic=
s=20
> what you are using with the unshare, and other issues?
>
> --Mark

Thanks Mark,

Take your time, no need to rush. We should probably spend some=20
more braincycles on if we can avoid the thread safety issues with=20
unshare.
I don't yet have a good solution on how to avoid it, nor how common the=20
code pattern is for pseudo. Ideas are welcome.

Host is stock Ubuntu 26.04(Custom coreutils), docker.io from apt. Docker=20
version 29.1.3, build 29.1.3-0ubuntu4.1

Standard docker run for standard unpriv docker containers.

gVisor was from apt repo https://storage.googleapis.com/gvisor/releases
$ cat /etc/docker/daemon.json
{
     "runtimes": {
         "runsc": {
             "path": "/usr/bin/runsc"
         },
         "runsc-sudo": {
             "path": "/usr/bin/runsc",
             "runtimeArgs": [
                 "--allow-suid=3Dtrue"
             ]
         }
     }
}
Launched with: docker run --runtime=3Drunsc-sudo
runsc version release-20261207.0
spec: 1.2.1

> On 12/8/26 7:47 AM, David Nystr=C3=B6m wrote:
>> pseudo needs to run in various environments, make sure testcases
>> are skipped in cases where they can't run.
>>=20
>> Also, Fix a minor issue with close_range unshare on docker unpriv.
>> It might be even better to reject UNSHARE flag when seen, since it=20
>> introduces
>> another path towards thread safety issues. This fix
>> ensures consistent behaviour across envs, but introduces the thread
>> safety issue in Docker envs as well.
>>=20
>> Document thread-safety issues with fd unshare.
>>=20
>> Host failures are due to Rust coreutils, with nonatomic 'ln' on local=20
>> machine.
>>=20
>> 'make test' in tested envs:
>> --
>> Host: 2 Fails
>>    test-parallel-ops: Failed.
>>    test-parallel-symlinks: Failed.
>> docker default unpriv: 0 Fails
>> docker+gVisor: 0 Fails
>>=20
>> Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
>> ---
>> David Nystr=C3=B6m (7):
>>        [RFC] ports/linux/guts: close_range: Unshare without the unshare(=
)=20
>> syscall
>>        AGENTS.md: Add instructions on runtime environments for test scop=
e
>>        test-open_tree: Skip when a sandbox refuses open_tree()
>>        test-open_tree-syscall: Skip when the syscall is unavailable
>>        test-seccomp: Compare the seccomp state across the call
>>        test-exec: Run the test itself through fexecve()
>>        pseudo.1: Document issues with unshared descriptor tables
>>
>>   AGENTS.md                      |  2 ++
>>   ports/linux/guts/close_range.c |  2 +-
>>   ports/linux/portdefs.h         | 12 ++++-------
>>   ports/linux/pseudo_wrappers.c  | 11 ++++++++++
>>   pseudo.1                       | 20 ++++++++++++++++++
>>   test/test-exec.c               | 22 ++++++++++++++++----
>>   test/test-exec.sh              |  3 ++-
>>   test/test-open_tree-syscall.c  | 18 +++++++++++++++++
>>   test/test-open_tree-syscall.sh | 16 +++++++++++++--
>>   test/test-open_tree.c          | 13 +++++++++---
>>   test/test-open_tree.sh         |  3 ++-
>>   test/test-seccomp.c            | 46=20
>> ++++++++++++++++++++++++++++--------------
>>   12 files changed, 133 insertions(+), 35 deletions(-)
>> ---
>> base-commit: 0aad512ab73cb51f1deaed0aa14f1c6638bdd1c1
>> change-id: 20261204-multi_env-3ab5956604bc
>>=20
>> Best regards,
>> --
>> David Nystr=C3=B6m <david.nystrom@est.tech>
>>=20
>>=20
>>=20
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#5695):=20
>> https://lists.yoctoproject.org/g/yocto-patches/message/5695
>> Mute This Topic: https://lists.yoctoproject.org/mt/122653882/3616948
>> Group Owner: yocto-patches+owner@lists.yoctoproject.org
>> Unsubscribe:=20
>> https://lists.yoctoproject.org/g/yocto-patches/leave/13201099/3616948/94=
7757854/xyzzy=20
>> [mark.hatle@kernel.crashing.org]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>=20
>>=20
>=

--832332952249757017967576771971946--
