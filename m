Received: from BN8PR05CU002.outbound.protection.outlook.com (BN8PR05CU002.outbound.protection.outlook.com [52.101.57.63])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.38098.1798489051090029283
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 28 Dec 2026 12:17:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amd.com header.s=selector1 header.b=bEMlHau/;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.57.63, mailfrom: sandeep.gundlupet-raju@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W/36TIPEqyA6M+LP2zIYgVdVC4V0c0NwSuzkfJoZUHSXYPJUiDKOVbHM2nT1JhMtqMIHfDUiBeaZajLLMJF5396lWHW+3MCIcDsZ+hd5ToPtBXkySWNNyb+/oIXVa27zPSgo9iukbiDFZsyb75azuYcUKLzUI5+4OFSHOVK14mO5t+jx7fCg7VQJ8HTWY4G2+L4cAe0vC+TviIIvZNOl7Z2jWn9CqwAGqmRNGho3URd5Doz2cxH4d+KbKLKAa/xb+ARAg2QArD5yf+cSy7qS8XFr21FxMVuh+bRr94I4ZJ4WD54LapYFcA4JfB4pb0no630bQtdFxfe16qHNlB41qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4rJ6sqz530PZ1RGUP8DFQTXmli/D7A6WBVu4VUlFkA=;
 b=jgYaPusYqZHe09uJbUlWgrfRVt8xvjPo34Eh8Z7s4ysY7fyCboQ9E/3b/GEig2YPHLzE7773C1t1bB2PjowBNjodiAO6Chq2Zalhl2JcZ4xsFS336UpcPvcRV7Wla9oQ1bD94A3DhB7+jt3by8JJyRg4mdgzM1WBZ60WYpugm2Y0i4z+Zc0FolOk/WAj2SlGL9zgFhSrnH1MIXrxsOdCWpSLOstWSQYz+mm686HcYPPNbyvj98jIKx6k0v+q2ARYwMaR97yX/iVeNgrQcahYbKkPHuJtQSRTNJotnaLL4T4x4lJ4sTHuLLJLKO3ekbUlAzRRceDk9e2MEBnYch6cBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F4rJ6sqz530PZ1RGUP8DFQTXmli/D7A6WBVu4VUlFkA=;
 b=bEMlHau/cqkEa+9XkvRSNpv10P7gquoyZBSLX4nskzQ0EOnvHr+h+UTG0rR7RF7ckta5F4CMJPTp8S/RHQnS+jBDfqgYqDNyPkk+2TffooXZYdsNfAcNj/ADKrqxo4hN/ZaYy5FEv6ibzagkIH2noCXM0j88rm7eD9UsQz0Zc9I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB9004.namprd12.prod.outlook.com (2603:10b6:806:388::7)
 by DM4PR12MB8523.namprd12.prod.outlook.com (2603:10b6:8:18e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 20:17:28 +0000
Received: from SA1PR12MB9004.namprd12.prod.outlook.com
 ([fe80::b08b:7d29:b1b2:1cc]) by SA1PR12MB9004.namprd12.prod.outlook.com
 ([fe80::b08b:7d29:b1b2:1cc%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 20:17:28 +0000
Message-ID: <e50fdc24-71b3-460f-b8c5-99b00b8bc64b@amd.com>
Date: Mon, 28 Dec 2026 13:17:26 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [meta-zephyr][master][PATCH 7/7] meta-zephyr: Add
 AGENTS.md file
To: yocto-patches@lists.yoctoproject.org
Cc: "chee.yang.lee@intel.com" <chee.yang.lee@intel.com>
References: <20261228011943.3231793-1-sandeep.gundlupet-raju@amd.com>
 <20261228011943.3231793-8-sandeep.gundlupet-raju@amd.com>
 <DB5PR02MB1021307292EC2E5DE028F12C1EF22A@DB5PR02MB10213.eurprd02.prod.outlook.com>
Content-Language: en-US
From: "Gundlupet Raju, Sandeep" <sandeep.gundlupet-raju@amd.com>
In-Reply-To: <DB5PR02MB1021307292EC2E5DE028F12C1EF22A@DB5PR02MB10213.eurprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CY5PR22CA0065.namprd22.prod.outlook.com
 (2603:10b6:930:80::10) To SA1PR12MB9004.namprd12.prod.outlook.com
 (2603:10b6:806:388::7)
Return-Path: sandeep.gundlupet-raju@amd.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB9004:EE_|DM4PR12MB8523:EE_
X-MS-Office365-Filtering-Correlation-Id: 07a5e449-2453-441d-d70d-08df651f983a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|4022899009|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: JKLCpcB/gzhZ9T4CfNNcNvhG0TqiqnJdtNic4EOhjkgHOakOsN3LR8pTPsUp69JWOXNn8vq12ZpTw6f4fGNySlbZzc+viVr4W0Qs624uktjq/rUGtLwnOURWLPHOg7AzXWFqqK5cqCAq3FZ84idJ1zwGbGFrj37dJSesX1uqXYpuZ9JqfQv/v7Tbv1L8SjXcK5hOtDsvJYXRrB8NtMDbitMxGfIY5DRi5aT3WxKQYMd2RrxgO8SpK0HC73g4S2rbRf8NAGvSk9A44NOSp0jQFysbIYLAAorRZpeMbuEXmrzNkYGLiy/Y0p5xvZkw4h/350PIS35mT7RNLW8DSevQwCAWQcKknUiLhYuQQ8oQvaLZ1iAD4cvoOpNbnQsPN+0ziRCgYKt00HwQduo/SCCsJguFvggOH41VsPtlKs3Q/sneA35m8qNr5oII0XQdVFgqQoUTUKFzTd0RC/3/1bGUpUaTDfTcgAcvlDHT0YFoGYoudnQBzbEmQ1JAL2I3odrGx0q7RDEr2g9MsDVyssJzHVQwtJg52tDROTVJDUTqNllPMF9P2l3P+Sj6xg7mNqBS0/jzZbuXZIDpSRYJHyH66wZRZxmAcfnP3dOBgSSDeTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB9004.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MC9FMk0rY1ZUZTc3MnV2UjlmdGdsSy9zYU1uTVA0ZkpIYVZCTDVrZTJNaVNG?=
 =?utf-8?B?NHdXOHVLZ3o4OUduVWZDWGVmMUJia1FqdUE1bFlMOWROZmJIR2RtNjV0ek5C?=
 =?utf-8?B?eDVNSy82cFhhVW1Sd1o1YjdzNnlKYXZRa1lWY05GemlZeEVmOWVwZXBNVTFp?=
 =?utf-8?B?TFl1VmN1dHNOT3Z0d2JTRndieGVpRUR2Q00xYzlVYUVDZUhVNEl5QWRXUmRL?=
 =?utf-8?B?MXovUXJabDNNSi8zbXAxV210MGJvMkZ5V1lSUFF6TFFtV0dacWFFbFR3Njdw?=
 =?utf-8?B?Y295TGdReGVpcUhHcXRxNUZoUVdpOXdKUTJ3SjBWdUJCdERFd0ZMRkpsbUJa?=
 =?utf-8?B?SWIzd3dnK0lHZ2s2a3M3Z2tiVXlHMUZ1cllYcytoZUNqSCtVK1lCOHpuU0dh?=
 =?utf-8?B?RU94ZjlQaS84NlkzL3ZVeTRhLzkrZFZ0T2tFRG94bTNjVEsxak5mZ1ZHVW81?=
 =?utf-8?B?ZjgwWVRnOUROamxWYXdCbmY2TnJSbmJFYmxUbWkvTytrZ2hRc2pHMHZTNXE0?=
 =?utf-8?B?QnVPd3NYYnAzTDFNU0lkY1UzUDc5eVp1SjBhVCtqaFh3VmFxUVRtWUJ2SjFT?=
 =?utf-8?B?NGRsSkhCeit0RlR2VXlmb2MwazZoOW5RZktrTElUTzBwK2RFVmI3ZGk2WkIy?=
 =?utf-8?B?eldWSSt4cGhxK1JxM1lQNG03aW5JMnJObGtLSy9LbmhaclEzc3E3V3F2V0tr?=
 =?utf-8?B?NXFjV2gzMW9ZSlY5WVdVR1JyNnZuUzNNWmdsL1Z2bjlMdVdDMTVERCtvaGg0?=
 =?utf-8?B?ZEdHNlZSc2RQelBYd2JaMkFTRHFTVlpNamowRzgxMzVzdFE5T2Y3eHJheUFm?=
 =?utf-8?B?eW5qajZJai93TytncFN0VGNDb015VnFVQ2JnaE5CMUJHL2crWHBFajFhWDJW?=
 =?utf-8?B?cVl1bkJYbFRSczB1UE9Jamh6VGJzRUJoMlRmdm5vUVB0d1FHUDJMSG1pejJl?=
 =?utf-8?B?M1BBU2dCeVFEU0srdDdQeFg3RTh6NjFQNE1qUnNFZ0F5TGpTTElFRzlWU0RS?=
 =?utf-8?B?bGlOZ0Z0SUdWR0o4OWlVZjN6cUo3UUR6L1MxZTBkUHZ1MVhPcVhBUTNieUZ0?=
 =?utf-8?B?NFJyQTExVWtTSW4zaGFmN3J1ZUFhMFNLZUxiSGdxV0NLODFra1hkWEYyVnp5?=
 =?utf-8?B?TE5Ha0E1SkloZWVDT3JVd29uTnJ4UFVlQXBIM2daWHFwQ21mTEdOL3VkQWZN?=
 =?utf-8?B?NFp5VVRPd3RIRW5ETWQzazg0ZFBUWlVUWXd1UEV5dSs4UmRsYlFzZzlzQity?=
 =?utf-8?B?ZXQ1bWN4VncrdTloNDcyZWk5U2dpcU1VTE1sSE5ZeXg0SERpR2grY0h6UWZz?=
 =?utf-8?B?ZEJZQzRsZGNXWDZhTWcrUXArN01sYWZ5TUxyNXBZUnRnY2preXFUVFVHV2Mv?=
 =?utf-8?B?TGdNQWtYcWF0bWY2RDc1N3FQMTV2NCtrangrSmFPeEd3NHlZZkdVZ0k4TTZM?=
 =?utf-8?B?eDhYWk5Sc20xbjloZG0zVHNqY0RCYkU3RXpVclRxN2RiWEl0NEZENXhwNHp1?=
 =?utf-8?B?VStaL2RzMU1UWGVxRGQ0dDI4LzZuajhEekJYRXp3VWFzZW5yTGNsS0lvMmRW?=
 =?utf-8?B?N1lranRVejhDOHhTdVVZZHEvT0ZmRDN5Y2kvS0E2SFFZTS9qZktyRlBxTjRI?=
 =?utf-8?B?QzVZM1NyNFZXNnhEUjFVemxWdkxXNUhSSUgyU3lKRUtoa2hUcDRrKzVjUXVJ?=
 =?utf-8?B?RkRsWnVRLzhTQ1BwdU1kNTdydjlXQXVxVUZNdFM3NWFXaHF5ZU9UcFBVMzY2?=
 =?utf-8?B?TXZJKzk3dzVzaWVQLys2MmdNUHNEeVRQSjZ2bHkxVjJXWG9paEl2WWhESTh3?=
 =?utf-8?B?bTlpOFNEb3NWN3NaUU5JbC9TazZHUXBVQTRLNVpMQUkwWjIyS21ieFk0Z1FP?=
 =?utf-8?B?VlcyQkZiMG5Wa29ndDRWcWZjdHNNWFZ6NUNIS0pUSEtTdXp2eVU2SnN1V0U5?=
 =?utf-8?B?S2RKeHphWW1YcUdFM0hnMXVnWHpRTVFXc2l2aGM5U2hRK2lOM0krVE8xbFVN?=
 =?utf-8?B?SGFXc1ZKMitlcng2YmhXQW9ubTBUYS9uT2dsdzkzMkZoMUF4Y1NDQ1JRK2p6?=
 =?utf-8?B?Myt5K2lVZUNZOXJDVzA4V2J2V3RzN0NFTWl4bzVVQXFoZVc0bkJhWEZuc1hY?=
 =?utf-8?B?czlFeGNmTVExN21jdVZVbUFud1BzM2FZRHowZHQwMkpLT25DSWN6SXBubHNr?=
 =?utf-8?B?WjlEM3FoVENpMFNHV2NwcHJlTXNuL0VGYVlqK3FEdHVXcmExQk40bGh4dGh5?=
 =?utf-8?B?a1Q1Z2dBeERnbkhNZVBHR1A2U1pBN2hVS1hkUTNUTm5yTi9CTDRKcHpyK0Z0?=
 =?utf-8?B?Mm5Ld1kzMXNFZWVRWWN2d20rL1hWNVZySmxYcUdyMWFXZVRvSGcwUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07a5e449-2453-441d-d70d-08df651f983a
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB9004.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 20:17:28.3808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8wKZpHB0JKW2lSqrkUj/rMGKw3EZF2+hntSmJvbbs7x5WLae7LiMJMF3FqlXK5akakt9/v6zypw4opCPBdNobA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8523
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Mon, 28 Dec 2026 20:17:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5832


On 12/28/2026 8:43 AM, Peter Kjellerstedt via yocto-patches wrote:
>> -----Original Message-----
>> From: Sandeep Gundlupet Raju via yocto-patches <sandeep.gundlupet-raju=amd.com@lists.yoctoproject.org>
>> Sent: den 28 december 2026 02:20
>> To: yocto-patches@lists.yoctoproject.org
>> Cc: chee.yang.lee@intel.com
>> Subject: [yocto-patches] [meta-zephyr][master][PATCH 7/7] meta-zephyr: Add AGENTS.md file
>>
>> Add guidance for AI agents working in this layer, following the
>> AGENTS.md files in openembedded-core, bitbake and meta-ros. It covers
>> the layer layout and layer configuration, Zephyr version and patch
>> handling, recipe and machine conventions, the branch model, building
>> and testing, and the mailing list patch workflow including the
>> AI-generated contribution rules.
>>
>> AI-Generated: GitHub Copilot (Claude Opus 5.5)
>>
>> Signed-off-by: Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com>
>> ---
>>   AGENTS.md | 201 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 201 insertions(+)
>>   create mode 100644 AGENTS.md
>>
>> diff --git a/AGENTS.md b/AGENTS.md
>> new file mode 100644
>> index 0000000..c83287e
>> --- /dev/null
>> +++ b/AGENTS.md
> [cut]
>
>> +### AI-generated code
>> +
>> +- **Mandatory**: any AI-generated code/commit must add an `AI-Generated:`
>> +  tag line in the commit message, placed *before* `Signed-off-by` (if present),
>> +  naming the tool used, e.g.:
>> +
>> +  ```
>> +  component: Add the ability to ...
>> +
>> +  AI-Generated: Uses GitHub Copilot
>> +  ```
> Since I just sent patches for the core layers to make this part match the
> Yocto documentation, I suggest you do the same here:
>
> - **Mandatory**: any AI-generated code/commit must add an `AI-Generated:`
>    tag line in the commit message, placed *before* `Signed-off-by` (if present),
>    naming the AI tool or framework and the specific AI model used, e.g.:
>
>    ```
>    component: Add the ability to ...
>
>    AI-Generated: Copilot, GPT-5.5
>    ```
[Sandeep]: I'll get it fixed and send v2 patch.
> //Peter
>
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5831): https://lists.yoctoproject.org/g/yocto-patches/message/5831
> Mute This Topic: https://lists.yoctoproject.org/mt/122961471/3619217
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/14411013/3619217/657730681/xyzzy [sandeep.gundlupet-raju@amd.com]
> -=-=-=-=-=-=-=-=-=-=-=-
