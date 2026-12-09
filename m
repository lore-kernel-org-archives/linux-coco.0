Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804898;
	b=OLYXOyGjzcj/MWVm4zTRmZ7mXlYAZ2wFtyyUha7mn3ULmbIfMLQ/U2yV0WUQY2XxyXJW
	 9ygayBkiI1XWNUbogOg9gwXrqOFGbpV9USY4dd9j6tJPKM7YsGZrhcfdB22GlR0l4+o3r
	 vJ2c2kP6VmmUuxgYBG+eSeylzCmcdhYlo8pmxdnO3bBLgEPKD94abrakorwbyMwJL2Cnw
	 8tBF+UxadHLiwm0f5EyJuNC5YQIVSSZdhdmMWJVC6JqOFEbl7w3tnkiHppd5sCazXgZua
	 uWou4vHSvwlf58JAMtl5BzoQC9ui/7oi0QzSU9uz2hg/ran9SQxg1Y/oU8PG5LVgnJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804898;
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
	bh=Fn9jxnsgkIFXMLT+reFUfzq143gwCzqci3uBBd9Hq7M=;
	b=qmtmX+1kekmhEwHVd4d1vYV9nqrO07a+ZuGRM88pFTUYFRLVfz5+R0NPRGh++8eMDPtC
	 PkhDgTGGyBoSiU2vp2c2wmu9l4nakpy/1so0nb7crrHOyX/DmiZ99ce5IXcPyIsFw5NMX
	 dDCxqZtvHjN0JWbl707p6Vx84JBcD52Eq91Q8xBjJK2JLyUiOAiwdizidoGJBvKr+4ANt
	 aX9LgnlCOX2Y8/qdjFSl/9JLW9XCRIB4bYGICg84LVSg05MyCpliwfK88QdSY0p+J5UgW
	 RTlqp3hi1OmHknvbjJqE1jmxdsaYXFeJ0K9Q4FDX8sAuooScWYMMV4ltlmGoQ38kFTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tmt6EqoT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36D9606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 08:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tmt6EqoT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GVjKDaDrK2rtruB+/eWTEG6qaHHeAku6BnIPOAZtgp20Hq+1oe+HtjMMbYzBdDNdvI0zMJHZD6H5HTFPPLmoCP+sT9OO2YMxa/YNcJ+uMadCUwrNa7CdWLqr5Ej6TEvEMxGzCUbCs23khlU6hnlKzy9E0UMjMh9T7i8YdOkasvwuCzkQ4dFSHaPFW+D090wjO3AO7PU9Brav7MV8LM22qJOh5MXXLRYHTs64aJMDrPP6MaLXI6l564UqOvZPx5GZidfHLk7r6OIfhvJ5stcYgxp0RkLG1yMAijgZOM7AYnaeoFthuEllw5DaftxDwJMWirE+OyHoi/++QembI18umA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fn9jxnsgkIFXMLT+reFUfzq143gwCzqci3uBBd9Hq7M=;
 b=VZzWS+nm7o/LXrbc/S4M702wONTXjEX7t01pjjLD6ouxGfZM58uVpue1ls35WN8cUUm02tSIuJPmNGzbPk4SLet8Hq2yQ2l1D3cYMRVW578S6vyZ3basF3Koo10WMNJtaED6Sbr38uDpgOWquqp1GCnfC56JP9tClc8k78rAacbW0ZxJ00pky3Fkn57YOMDxtfotcblb8rDHDUCjcYSm+E/6wxfqJC1CV58UrW1meirp3IW1eWkOVxYY/vrIEN93T1jtDn59qlaCfj31egTNMAIomFbsXGLUZEoxRkI3PGBHfQLDdrY1BBJ87MpKzmHfV6maL2r88rQCDO0o6dzEzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fn9jxnsgkIFXMLT+reFUfzq143gwCzqci3uBBd9Hq7M=;
 b=tmt6EqoTgSB8EAaE7eHh4+aouWz1o/QSk9NkJBZ3B25+CwFpOtys0EQ+ds1jaTi2SYyKZPS4I8BMfIGK+9DShCONDzrnHHyyIUxkHPUJA9NyauIBkjllJuPnCEgbJinfB+MFqed8xsU9f3aHCCHFKFayqsIp0+qiX/zllh+jD3Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by BN7PPFEDA8E6F1A.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 08:28:12 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:28:12 +0000
Message-ID: <33ace785-744a-41f0-a386-7dcdc11adb72@amd.com>
Date: Wed, 9 Dec 2026 19:28:07 +1100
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
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261202135705.GA868208@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0142.ausprd01.prod.outlook.com
 (2603:10c6:10:1b9::18) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|BN7PPFEDA8E6F1A:EE_
X-MS-Office365-Filtering-Correlation-Id: 7790e819-4526-4bb9-8153-08df55ce5d2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|56012099006|4143699003|22082099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uTXyLxG6TSkj+f1AaTpJy8mO9FV0vJ3+B+ISsPEuykRbRxROrbqnCQ5NS5UX645T18xZoiuq4PDH1redKameC/r6azkdYkAVkGiBcUZTRx9v4QsG6S+tdN+uZ3wjz4OhVpNmR4cKpqaQKnK8diLA5ImyMtPgfJXtctg2sLQoCnucLpedYg2DJSo1K8wRI4vsS7ci33lWn7BNzlyWfqdWcRR9QU4TrxXBiEdyLLDMJ7QXZ3OLVXXJ49LMITPi2MWN5Xu6v4YHhk2umMequ9QpUi56xErgJc8e+54rKtIa0pAs3uQWIq+EcLZtRkcw8gFtPgZlX2HGDq3WTlOIbAJE7qbJwQYno6rk67lTASlR2c/p2N1u7q5Xj8s1VCuG6/KUFLnjj5qEefVYNV3cKt/Buzwwbm3eQd3jUpL4gleTDgGlSjIBPD0TzGzWOKgJKF5qoXfW9ajXOIrv1+oC81jFfZrM7nIQj6IWJKpBtoIMXIE9YjHa3B+leoi5t3+BGOrG7mkBccFjQgFZFqAosc7sDJtZSWHyVMY+b8LkG6ByWTmsUI6k78ciIofRFX6dyduTuvgg0mgBjnJtYv87sIIlVdsZyN2rItw1M48rOJqc4aybsVaiqqfXlGM6BYMmcv5jwGWWHp/mrbZREZ4h0q0yhIc0uczbM1UDH8iaG17CQPg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(56012099006)(4143699003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eklGckhKdHNUbkt0TE1ROXNGQisvdncrazN1YlJvTG9VUEtVR1BabUtxdnVw?=
 =?utf-8?B?OVVSWXByZ3B1dEhrVTVKTFhHN0hTblZKN1IvK3pRY2lraisrWEc5cXlzb09j?=
 =?utf-8?B?SGY2bVE1T3MxQVU2YmJNY00rWXdnSlJoRnRJcGRsTEpWSFRJOUxWMXhvdGVz?=
 =?utf-8?B?ZmJVNjMxWnJhak42RVZ2emdETktFWFY5WkRSK2t2REFlTDdkTFBDVW9oRWJi?=
 =?utf-8?B?OVlzeDlXdFM3Z0l3QWVkUmtoRUJyQk1MMXV6UmxtSXJGUTVOWkxuVWkyYXh3?=
 =?utf-8?B?MG1mYzlXVXp1SHNIVHFvSVlQOWgya1p6RUQ5Z0ZoSFo3ckZxUUx3MlpPcENS?=
 =?utf-8?B?ZXdJVEJpZ3V1QktWR0c3cXRhejc5SjQzSVFiejhWTkZJTHJ4dlVQTDNzMHlw?=
 =?utf-8?B?MktNMDJKODVLbHYyb0dtMDBYamtBUExQQTE5dE1jN1pOWnJLZDBldDJsK0Fi?=
 =?utf-8?B?NWw3QU5mdzFVQTlEMmh6ZENPZ2NEWVpMZ1dEakpzZU5vTXhTTTBHTUd3MWcr?=
 =?utf-8?B?YytIeWtuUU42dFFJZmpqVHpmM1g4dWRWU2ZxQTBQRHBqU0NlK09vMlZzN1Vt?=
 =?utf-8?B?V1gyWHArcVA5R2ljRTNFUFRTVmxPMi81YVV1VDI4TVR6djhrbEhIWnhDY1Jr?=
 =?utf-8?B?Njl1M3M1akZxSUd1NWxWYzlRZzR5YWkxYis3djMxMk5SblZPdVEwa2wrWHNm?=
 =?utf-8?B?NzIySUJYcC9BOTBYNXlQbHVOZnUrR0loUEMwNFhYdnhoM2x5WElkOWF6elBN?=
 =?utf-8?B?a2cvK2xhSTIwaHZ4U2U0VkhOQkxjMkNQUDY0SkZITG4wbWw5S2R2dVJvM0U5?=
 =?utf-8?B?VndyNTFCakJwZDNkbnBYbHh2ZExEOXJna3RiK1E0VTBVbmwrQ0l6K0JJYzJr?=
 =?utf-8?B?SXc2aWxDTlRVQ3BMTVI5b040Q1dRV2M5ZENPSzhSeEJjaEVHcm1BS2k2bFRB?=
 =?utf-8?B?NTRjdnc0cG1ZVklSczV0S1BIK1g5eU54ME5ZMnJYK0Z0aS9XVGU4R0dsWlJR?=
 =?utf-8?B?RVRRQUtCOWlpdGxxZHpDSCtrd0docEt2UFQrWXVUVXlvekk0ek4wSWJEOVVk?=
 =?utf-8?B?MjUvc1dWN3hLVG52eStGbE5YZ1lGK3hrTmZ0L1RhYmcxTUV3ajZxRmJHb3Nh?=
 =?utf-8?B?VEl3RjVISGZsOS96cWdJZ0FKM2hUY3dxOWttMmdQQ2lYS3hieGNqSXNRbFFB?=
 =?utf-8?B?ZFA4Rm5yakwvY2VobWJ4WitROWpoZ0ZOdXYwaXBxanFVN2Q4V1NPMmFaUklu?=
 =?utf-8?B?V3F2ZzRNekpLR1I5NUQxcjJhc291dE1XQ1JWeFExQ3RWN0pOVjRTckxQclRr?=
 =?utf-8?B?a040TXpVcGFYeXFHbnBEY0N1Q0xoNUt0cWtpMDNuK0tLZHB3RDVHQWNVOGpZ?=
 =?utf-8?B?TjdycDZBbWRXVUtwNHFzd25DdXc2WDVtMmlHMkdQdVZNUjE2emxhZHhkVzZP?=
 =?utf-8?B?d3V1SlBMaS9kSjFNdEIxUXB0NWxEVXpWMFNPYjhpbS85WVJlcnlnZ0FqcUw4?=
 =?utf-8?B?WXBMNlRlMCtxMDMrWU1SK2J1cXZlZmhZTkFpY3U0UnkvTW82QXlib0NQekM1?=
 =?utf-8?B?L0lQRnhLKzF6Sk5NY2Z6Y1ZLNEl4VUhzY1BuNDFqdmxZdXozMEJ6aWo4Y0Y4?=
 =?utf-8?B?cVhHRXdoaXpucmtUUXBWRk1hc0NFRHhHbitibEpTV2pTaU9DNk8vVC9VaWFV?=
 =?utf-8?B?aG9HT0JqakVaK3ZRVXlwaDAxNG96K0VwNG9oVnFUMnpDNnFiV0Y3cU1NSkU5?=
 =?utf-8?B?V2lEa01hbHNuWXhrQWtzS3pyZWFyc2lqUlNPcUhia2ZzYUhFRWxVYXoxQ2p5?=
 =?utf-8?B?T08ySnZnUzhkYlNTRW15dVZLejBtYU9veXJSNUVTemhoakllTlNxZVFwdGQz?=
 =?utf-8?B?ZGtzNjMrNEwwcXIzZHM4Y1B0TUJxbXRCUXkxUUV0S3hNREplRDVmMTNjRzkx?=
 =?utf-8?B?aVRtRVpzYWhPc0dncWxlRmpCQU41UVFDWm1IQVZvMFk3Y1lNYm5FUFFXaExU?=
 =?utf-8?B?cldFUiswNE50QmpuNE84RjZaQWpVdGl4M0ZNb21jb3pxaE5NYXpuU2wyQnVj?=
 =?utf-8?B?akZ5a2Q5c1ZPVG5ubWNrd3N5UnBMbWYyVmZvVTYxNG1Vd1pQekZsSUc0V3ow?=
 =?utf-8?B?clRKRTJKVlJnUFVGaG1aZ1VEVExTSXVsWUhTRlJsVE1pbUx0cnU3MlM4aWJ1?=
 =?utf-8?B?WGZXUU56aW5mR25zRDZ3bUNnazF5aHE3cTdvSWovM0o1Ty9oMS9QaDc0US9L?=
 =?utf-8?B?cnI4K3VOQ3ZtSHBLVlduY3RoazVNSGVsQVdrcStiY2l2cDlPK2xYWUY0QzBh?=
 =?utf-8?Q?WV1KxQ4k+IUhDLzykY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7790e819-4526-4bb9-8153-08df55ce5d2f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:28:12.7450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gK4ZWo8kjU5ATPcu2eua0PtQnwi6MZH/yNOrU+wJU0imsavRl8saSd3yChUGfl4Or9YfaRA4UpDbhEH0Ei/RlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFEDA8E6F1A



On 3/12/26 00:57, Jason Gunthorpe wrote:
> On Wed, Dec 02, 2026 at 04:23:32PM +1100, Alexey Kardashevskiy wrote:
>> On 25/11/26 17:43, Aneesh Kumar K.V wrote:
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 16/11/26 18:54, Aneesh Kumar K.V (Arm) wrote:
>>>>> Add drivers/virt/coco/tsm-core.c and git repository to the TSM entry.
>>>>>
>>>>> Cc: Alexey Kardashevskiy <aik@amd.com>
>>>>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>>>>> Cc: Lukas Wunner <lukas@wunner.de>
>>>>> Cc: linux-coco@lists.linux.dev
>>>>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>>>>> ---
>>>>>     MAINTAINERS | 2 ++
>>>>>     1 file changed, 2 insertions(+)
>>>>>
>>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>>> index ccbcdc0799b9..720fe907885b 100644
>>>>> --- a/MAINTAINERS
>>>>> +++ b/MAINTAINERS
>>>>> @@ -28545,11 +28545,13 @@ M:	Jason Gunthorpe <jgg@nvidia.com>
>>>>>     R:	Lukas Wunner <lukas@wunner.de>
>>>>>     L:	linux-coco@lists.linux.dev
>>>>>     S:	Maintained
>>>>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
>>>>>     F:	Documentation/ABI/testing/configfs-tsm-report
>>>>>     F:	Documentation/driver-api/coco/
>>>>>     F:	Documentation/driver-api/pci/tsm.rst
>>>>>     F:	drivers/pci/tsm.c
>>>>>     F:	drivers/virt/coco/guest/
>>>>> +F:	drivers/virt/coco/tsm-core.c
>>>>>     F:	include/linux/*tsm*.h
>>>>>     F:	samples/tsm-mr/
>>>>
>>>>
>>>> I wonder if we can/should also do this now?
>>>>
>>>> +F:     drivers/crypto/ccp/sev-dev-tsm.c
>>>> +F:     drivers/crypto/ccp/sev-dev-tio.*
>>>>
>>>
>>> I guess we need an Acked-by from the crypto maintainers before I can add
>>> this in the next iteration of the patch?
>>
>> We need, and I've trying to reach out to them but no luck so far :-/
> 
> And yet the patch is already merged ?

sorry for my ignorance, I thought it is only _merged_ when it is merged by Linus (now I know).

> Oh well, I think it will be temporary, I want you to move that code
> out of drivers/crypto as soon as we have better places to put it.
> 
> Half will go in drivers/attestation/amd/??? and half will go in
> drivers/???/tsm/amd/??? I guess.

Is not drivers/???/tsm/amd what lives in drivers/crypto/ccp?
> Move is probably the wrong word, delete and completely rewrite :(

I got a WIP tree at https://github.com/aik/linux/commits/tsm-next-wip/ with everything in it and attempted to move TIO to drivers/attestation/amd/host:

https://github.com/aik/linux/commit/8fed54ea2d24dde5b1fb0232cfb41be4413cc534

and that tree adds drivers/attestation/amd/guest as well.

aik@sc-galena-35fe ~ [1]> lsmod
Module                  Size  Used by
vfio_pci               16384  1
vfio_pci_core         106496  1 vfio_pci
vfio                   69632  5 vfio_pci_core,vfio_pci
iommufd               184320  3 vfio,vfio_pci_core
cpuid                  12288  0
ksb_pci_drv            57344  0
kvm_amd               241664  8
sev_tio_host           69632  2 kvm_amd
attestation_spdm       36864  1 sev_tio_host
ccp                   180224  3 kvm_amd,sev_tio_host
ftdi_sio               65536  0
usbserial              65536  1 ftdi_sio
kvm                  1372160  4 kvm_amd,iommufd,sev_tio_host
irqbypass              12288  2 vfio_pci_core,kvm
efivarfs               28672  1

It works, I'll polish and post. Thanks,

> 
> Jason

-- 
Alexey

