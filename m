Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796861701;
	b=JAiTscA8y8v282C2nEh0WRFsvA7wlZYyHoDuzX4T6TvBlDeDaX0lRBI74svu+jNaYPId
	 Edr5748h8LlqSx334CPxiM40VR77tiH2jpNoajnxiJOlZo6tNw1Xgop4iVWQCFUBHQZ3X
	 IG+2YrhEzYRSQC34Ryaivig5alEXjMPLCXHASFiMZb8wAPoqG6jbR3kNKUXMhhnGoLhdb
	 jtyAvvSD0OcEDa/0PAUpFh5fybJcxaKq192fLx8hLya3uq9pxUQiBB/iTTrTMFkQR1HQZ
	 VLgErrtQKXUVk/0w13S8pu1A7VpM3R+Myx4gAHOnel7WFy49SBMkZXuiFrEonEwBCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861701;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0+ymqc6XgKAb/N4opR0/Ik50Fno0zDNR3n7PxC+ef1A=;
	b=ceCui3y/+bwlClEhwb+hxcIEOUKQ2qmZqPBan8zexNgk04qSU9QXvrsmGLxPDzvgAAVS
	 Ngcdh7kk3UaM5viGWjAcmzcDoTOMpDTRNymcZeBmQvKFn0vFtKEMsHmDzPMZuA8naA6JE
	 I4037czovam6o8ErmV/oOJS9Zl3ZGF0WnQSYzDGxtC9TUI17e8a/8XZiCzgfAN3rqATyZ
	 h3dpH8wcX+/R6ZKUAp1Ethc31lLl/uIj6W1+7vu7U34q6IoclhGh2XXtCjiP0UqzmyKLE
	 7RpwqOxrx1NbIby+ze28sNbLukOxeOtczvYMqxF2A4WTHuQx212l3ciCdCpW9iespqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oCubZO1K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.31
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010031.outbound.protection.outlook.com [40.93.198.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280F9606A31A
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 00:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 280F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oCubZO1K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i2W/cSOqzYjCc/SczyfvjKqqP1ZzfqYMyI4YAgzPzA830ZkLsUP3VNjHzY1taeG0XkJ4BKtqWAHFP1q8BlVEZ/14oWRQ/A5+vkwowR9GNtVbhPHdFZXhjr3VVu7ua/zgKER03rGO58NfNnR1/TCnNHiBEriKZb/lehuXIrDRxO+jUjHsLKpgerXg7K5fYn8qRM7VxTNXV1N11za+OiYZ07IA6iq40Q2NWTvcq+xD1Nb9KZ9depJHDNOd+cU9badPH8I//VzL/01sLRK3/iV32KRUa3nujXEfDBPFDULKJY0RjiAJcMuKiyqfQBqjrVNPrqif0KysMGZaMCto87TETg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0+ymqc6XgKAb/N4opR0/Ik50Fno0zDNR3n7PxC+ef1A=;
 b=dZaouFsu2odR3guViA8353lEroORNiQ3enKvLnaYwAubt79TCsR8OoT1KjcIkkZbTv8fyyN331GAE1a77QOfURCVqYiFU+kIWRSkyQcI/Wk/6o4LK9AUTSRuxBXuLxwrd0/6q+cSUsqQ5YnHyUFNZE6+1eOTxUM+tkJSKpdPTmokj8dUA+dlg59W/EX3OG0NvToCXOYZyFToQA6lMUMsy/nwa0fxQtkbhzCmHorel3DCFcf//aT1ugNNhyE07xJTlhkhWPM5CWoeXNABbwNXGMFOSg2sSx3WQM3WH6YWVnVoxeFIuG/55Bj8ALpeNsLjHUsIMtI22VqMZLUM7OKsCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0+ymqc6XgKAb/N4opR0/Ik50Fno0zDNR3n7PxC+ef1A=;
 b=oCubZO1Ki+1jsxpPNU4JZue3Vw0X2xBKkdXGKIETbv3RjLPQJT97AbO9y6a7L3Ybj/uZqNa9LE0vJAAo/EuRZL0UVfLXCz40xS7vJtk+yuc8YCBQbrXHkV8S/NMKYq5alzpOH8d5FW/eKGbeItxvQ1sBwkfjvEQplnl5uA+x7zo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by IA4PR12MB068426.namprd12.prod.outlook.com
 (2603:10b6:207:12a::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:14:57 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 00:14:57 +0000
Message-ID: <c0d60429-d81b-4984-93ca-f6ab1a62cfc3@amd.com>
Date: Thu, 10 Dec 2026 11:14:52 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] MAINTAINERS: Update TSM file coverage and repository
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev,
 Lukas Wunner <lukas@wunner.de>, Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
References: <20261116075420.76205-1-aneesh.kumar@kernel.org>
 <d3ddb1a9-51d5-474c-8dd1-b52865b880ba@amd.com> <yq5a4id5bec9.fsf@kernel.org>
 <2a158114-4d2d-453d-9d3f-e84795766ebc@amd.com>
 <20261202135705.GA868208@nvidia.com>
 <33ace785-744a-41f0-a386-7dcdc11adb72@amd.com>
 <20261209144446.GR139675@nvidia.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261209144446.GR139675@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P300CA0082.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:247::24) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|IA4PR12MB068426:EE_
X-MS-Office365-Filtering-Correlation-Id: 28a80029-ee5c-4f04-1154-08df56529f59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021135927099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jDapenYOcBVUrDLDGqyK0K9xoiWRrBcvFg2GvKlR5/+BWxd6MQ/XV7X9jla/yhFyjMKn8izGBQ+Kwpw4nP/ZKiB3C4PsxDMOmjXL0KIu+hrnJ7eqi5YQqE4n1/0GdnPBWmdoCfpS4ij/PrZypVyNmfOLD0NwTQ7Vzf41lSB0TkC+uQY/PcwVMSuASqeyGbmxbbkIRmcCMcdKhnjqr1RbPaDPQiInsmTl2VAWPnDnyyfFPUZwBfFurdd1Lx4FpfBX1mB9fJWuZBa4aGXhi9ug7MqCRAFM8uiw+9tpzZnjCQHtBLJrYy6xlWdHPvdaFb98tOPiYn1Wl9X7vEc6eij3D5gAKg4ALDcQwuZbCqbkVyhAMg0mTJ4gqdkGLDeLZP5iY7HNMlp8Pq/2cJSZhX4LX3bndJcUeoz5snUyLLcOuUqnrGpJxcW6jdOoNtuT1PDzfKY3abbu5UBGP5WjJb06zMPod32RL6N3ZEzBO9sw89k1SditfWWUF5cwyn8ik5iFm6YrTDblu56Vrf4Es7U9J063WE2hBnj0LHpXGzQE+e8lGNYtkCCB5W9+6fM4VhSf4Dx1U9nEUCleeocPk0Lx11QCNuUO5vf0Bx8+ujkkIB+GFhEnWkH4I78kQ47xdwkA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021135927099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NHdvdFFKUTBZQlJrWUxFdmErTXZGUW5hZS8rRlh4dzV3VFZxQXBNM1FwUzRC?=
 =?utf-8?B?ZzJoczJqaVhHZ3BGSG5TK3ZScFpucW8vdU5hb0kwVXlub24rVGZ5RWxGRHN3?=
 =?utf-8?B?Qk91SnNkY3JEQVdHb3JnZW9FVnBhd2JISjJ0MkRmRXNZOVVHdko2VG1DV2dl?=
 =?utf-8?B?QTFIMEFnT1Jyd1JQbUkxMG5Xa1k1Z3RHT3ptRUVqYmFOTVltamVVZmJXTHZj?=
 =?utf-8?B?NnYrcXJvamtTMFQyUTFZWkFpRDc4U012aCttYXVTb1R6cU0vVmlZbEIzanhY?=
 =?utf-8?B?eC9lYzNjWm9VL3cxMmlmT09wOTE0aUtpckZjV3NaZ2JqQjFYKy9OQ2V4UlV0?=
 =?utf-8?B?alVUeC82aE9zM3NsNmJwMkdjdlcraWdTYU5XUVE5N25PMm1nK1NWMUZiMFNi?=
 =?utf-8?B?TFc1OXVaSEhYNjBrd1AyUng5S0Y5SFdtU2ZRQlRyRFB1UUxCYnpOenQyaUVm?=
 =?utf-8?B?RGcweVkrZk5PYng1dVV1U3RVUlVHeWJaM2J6WUNncE5XYzZoSTZ3MDVIWUZ6?=
 =?utf-8?B?UXloSERxbFdocUdXRW9zUzREbnR3Ym41enBZMjBPWi9YZlRld3NZZkNzMDV2?=
 =?utf-8?B?MzdyT0tCRW1CR3RzT0J4cy9vWGZ5eXkvWEpYbDZMS3c4WEVwcjkxbHh4UEg5?=
 =?utf-8?B?Z1o5eXgxUCtvQWM2WWg4VTR0V3FYY2hIRkpFWFFUZ0pvaGxSTUZXSGdWZnAr?=
 =?utf-8?B?SFRBeWp0YXp5SjV5Uzl3UmtEc1UvcXNWb1ZPM2FQcjlld3IzL0grRGI3MGRt?=
 =?utf-8?B?UGltWlFIempKZFNMenBUcUkxTGlTQkpMODE0SmhxekdkczNxWXhMc0U4cEFJ?=
 =?utf-8?B?KzFNWm94MndMdUxHaUd4b1ZnZXBlQ3J2OTJ1b09TcmpnWkZLbjJtUmJYbENr?=
 =?utf-8?B?eEs4VHpvc202V2pJeW1RM0ZGTU1jUS9ORWZwWG1MMlppNDNIbHVBbVV5T25F?=
 =?utf-8?B?WmZjRFJWT0VEU2JlclpHdDJPU1JpS3VJY3ZqQTNRd0NlclhCZFkzdWxPUFZT?=
 =?utf-8?B?d2V3eUQ4WEZiM3lqa3h3R3d6M3lxWTk0VjJWMTlUUkRYYzZRQ0lQSUxJWHpG?=
 =?utf-8?B?aktyOG8wNnRnR3BwZjN3bVJLRGh0ZmFxRytEZEllWWFvSjVaVW1BNVJBenp6?=
 =?utf-8?B?Z2hTNWJXMnRoWm5CVmdLQ2JsOGs5eWRCWlB0aVB6eDJzbXBDSkdWbVNKZWFs?=
 =?utf-8?B?SjljcjZOeWlhUlRRSXo5MWJrUm02OTlSV0d6UFpqbG1IMjBycEtRbXZybjVD?=
 =?utf-8?B?L0JpWUhLZk1nNmFPWStsNys2Q0FpUUZFUHdkZDUwZThzR1Q0WkNOYktWQlR0?=
 =?utf-8?B?aHRadDFLVGhCdmpzZnZJOG9KS2xHdHU1cVVvNmgrS2VPaG5FRHpXTW1QRWlj?=
 =?utf-8?B?c0JlODVOOTdPZkRhMWlXTEYrcVBBWVR2a3hKd2Z0R1Nvb1FVeUYwRWFCUkhU?=
 =?utf-8?B?VVBlSTZCTzJndXF5UUVKSUFCUUNZcnN0NjR2ekVtby9NZVFXSmFvbGVEemZJ?=
 =?utf-8?B?NGVMVDBYckVKOGdWbWFzbnZ3ZWN3amtJNmI3Z2tTUUFSUHFJaVd1VTloWTA1?=
 =?utf-8?B?U1Bway9yRll0bVFRYThQb3E0d3c5U3dCNHN2TFFuTTJOblpPZWludDl4SUR5?=
 =?utf-8?B?Q043ZVJrbkp6VmpKNzFoOGNCaDhHbGpGL2FmR29ZU2t6V3RUeGVWblNYeEZJ?=
 =?utf-8?B?YXM2SHh2TllTdWt1WmdKMUpXUExmMlFBdDJvRDlpRzZUanIxOEdRM0hIYkRN?=
 =?utf-8?B?Mmc4VzAwRUd0NmhiSzFuNVhzQTF4a1JXZjkxbDJiR1kyaGtaVzhYSUZoaitk?=
 =?utf-8?B?bVYzWnI2Wkg0NSszY21GUzFFUldJS0EzdUFJbHRHalJoTTVETm9ScW4rSEVS?=
 =?utf-8?B?VWlGN3p0YzFRRENkK29qcFZ0TlRlQjZRdG9sNXdzWE1MVkZNOUhLcm1UTDVD?=
 =?utf-8?B?RWlmVjFhcDZKL3RKMlZSY2Z6K3ZuODc2c3BFT2phcDg3eC9wbmc4cWRJdks2?=
 =?utf-8?B?M0NGaXMzbEtNRFM1TVNPN1B6bDBPS3BzMkRwWS9tSi9TQWVPcjZoZng3RFlq?=
 =?utf-8?B?QmY3dExrNHhnSXRadENGUmljKzQxUWVoMFJDN0syN2Q0NERSUEdENU1pVnhn?=
 =?utf-8?B?NnI1TGNuWG1lTnhNeDBSaEcyZzR4SGtTa3AyVWhjeXZPb1ZwOWJIa3dBRlEy?=
 =?utf-8?B?dWpxSjBqUGFwcS9xczM4NHZ5SEhMZ2pkNXJRdTUwbEJEcGQyRkN4c09IK2Nn?=
 =?utf-8?B?c0JaZTkrNWhJSkd2bmNFVm9Ja2hIeE5Gd1ZPYnNGTkxNZ3JhREE5VU9YV2pt?=
 =?utf-8?Q?uy3Q/pPLXv6p8CYLkh?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28a80029-ee5c-4f04-1154-08df56529f59
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:14:57.1748
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gIv3lsJIZZ6H+Qlsei8Qj8MbkPOTe6jKNbeILMktAhdmPm+ik2Ol/3I/AuvjmHFAI8J0j1/zS7FshdxkI41fHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB068426

On 10/12/26 01:44, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 07:28:07PM +1100, Alexey Kardashevskiy wrote:
>>
>>
>> On 3/12/26 00:57, Jason Gunthorpe wrote:
>>> On Wed, Dec 02, 2026 at 04:23:32PM +1100, Alexey Kardashevskiy wrote:
>>>> On 25/11/26 17:43, Aneesh Kumar K.V wrote:
>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>
>>>>>> On 16/11/26 18:54, Aneesh Kumar K.V (Arm) wrote:
>>>>>>> Add drivers/virt/coco/tsm-core.c and git repository to the TSM entry.
>>>>>>>
>>>>>>> Cc: Alexey Kardashevskiy <aik@amd.com>
>>>>>>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>>>>>>> Cc: Lukas Wunner <lukas@wunner.de>
>>>>>>> Cc: linux-coco@lists.linux.dev
>>>>>>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>>>>>>> ---
>>>>>>>      MAINTAINERS | 2 ++
>>>>>>>      1 file changed, 2 insertions(+)
>>>>>>>
>>>>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>>>>> index ccbcdc0799b9..720fe907885b 100644
>>>>>>> --- a/MAINTAINERS
>>>>>>> +++ b/MAINTAINERS
>>>>>>> @@ -28545,11 +28545,13 @@ M:	Jason Gunthorpe <jgg@nvidia.com>
>>>>>>>      R:	Lukas Wunner <lukas@wunner.de>
>>>>>>>      L:	linux-coco@lists.linux.dev
>>>>>>>      S:	Maintained
>>>>>>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
>>>>>>>      F:	Documentation/ABI/testing/configfs-tsm-report
>>>>>>>      F:	Documentation/driver-api/coco/
>>>>>>>      F:	Documentation/driver-api/pci/tsm.rst
>>>>>>>      F:	drivers/pci/tsm.c
>>>>>>>      F:	drivers/virt/coco/guest/
>>>>>>> +F:	drivers/virt/coco/tsm-core.c
>>>>>>>      F:	include/linux/*tsm*.h
>>>>>>>      F:	samples/tsm-mr/
>>>>>>
>>>>>>
>>>>>> I wonder if we can/should also do this now?
>>>>>>
>>>>>> +F:     drivers/crypto/ccp/sev-dev-tsm.c
>>>>>> +F:     drivers/crypto/ccp/sev-dev-tio.*
>>>>>>
>>>>>
>>>>> I guess we need an Acked-by from the crypto maintainers before I can add
>>>>> this in the next iteration of the patch?
>>>>
>>>> We need, and I've trying to reach out to them but no luck so far :-/
>>>
>>> And yet the patch is already merged ?
>>
>> sorry for my ignorance, I thought it is only _merged_ when it is merged by Linus (now I know).
>>
>>> Oh well, I think it will be temporary, I want you to move that code
>>> out of drivers/crypto as soon as we have better places to put it.
>>>
>>> Half will go in drivers/attestation/amd/??? and half will go in
>>> drivers/???/tsm/amd/??? I guess.
>>
>> Is not drivers/???/tsm/amd what lives in drivers/crypto/ccp?
>>> Move is probably the wrong word, delete and completely rewrite :(
>>
>> I got a WIP tree at https://github.com/aik/linux/commits/tsm-next-wip/ with everything in it and attempted to move TIO to drivers/attestation/amd/host:
>>
>> https://github.com/aik/linux/commit/8fed54ea2d24dde5b1fb0232cfb41be4413cc534
>>
>> and that tree adds drivers/attestation/amd/guest as well.
> 
> You should base it on my series here, not Jiri's:
> 
> https://lore.kernel.org/all/0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com/
> 
> Since it makes the directory and kconfig. I hope we will pick it up
> this cycle so we can get things moving.

You posted those after I put together all those older 7 patchsets (which I finally got working) :) I'm rebasing to yours now.


> The file name should be more like amd/tio-host.c ?
> 
> Maybe some prep patches so the rename is just a rename?

I tried, not sure it is worth it - did not look nice and hid the whole picture of what is changing.

> Do you need to split the tsm driver out as well during this process?

? sev-dev-tsm.c is a tsm driver. sev-dev-tio.c is a bunch of helpers to call the PSP from the TSM driver.

> You probably should use an aux device instead of hardwiring
> things. psp can fork off a TSM child device which binds the TSM driver
> which creates the attestation device?

TSM (what sev-dev-tsm.c does) is already a child device of the CCP/PSP device.

> 
> Jason

-- 
Alexey

