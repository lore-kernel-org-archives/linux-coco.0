Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796189024;
	b=L31uEV6jpk2qcrMLCtl6epINJL52pa0ybbpJSMOoNeaWvKantWtIV69Ux+z442XCJLaK
	 mOc05wfAzrFDBrER0SrntAs0Dg5KFNDBjHDCosYyiyK4sd0n0aXKsosBGJZe/4obdmSew
	 XJavW0Pjm3vL4sYMwjzEUj6l7hWXFXjr/XuyZ+pvv4ON1Hd6PhcspjH8ety7jO0maHNn4
	 7HF1fGRcNOnJ320DeZfbvkwj0aYJbOqLWrN6El3vL3fFjFL/pDLdRj6mubkMAV8b+J/7Z
	 aMdpn++whqeXpqsbqsVhSh5QJBSRfd1Nlnv9NOVxvGiCwfatF6etJgImKUEqfK/BTOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189024;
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
	bh=ebAp4bZnJ8dQkpuwjgoVIJb3XBoijYixkU6mRxRXjdk=;
	b=Mo6xB6MzaRfbNoa7SBKOAfT/br8XrjEYnnSpaCl9qJ1Ian6eY+j9MKNn3oI4Nn79AZnO
	 rtqYZYFUmjg0nhsHC20uDPW5saw73ZJlQPQqBf5LjEM1OXMAJ1fqYz8Ii9dOCtEeItYyp
	 rotw0LUHOR4Lu/h7XV8Z35DD72VMAeeFiMDi8f8cxC1sqUNJLnOiukELd/7I7VpTInBFp
	 StGJRt+l8kYcuiBM0v9TkHFwYrnCxzRIX3oIgSrwsES6mdyzDW3//fyVxDSYoEIuUlqya
	 2wt0TVZkbH3lv28HfbPqyjiiYalZedcTzmuUBO+G5hv5skUoz5XkYNEiOwUU1bQKZoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RUKVuTDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.49
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010049.outbound.protection.outlook.com [52.101.61.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F437606A323
	for <linux-coco@lists.linux.dev>; Wed,  2 Dec 2026 05:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F437606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RUKVuTDN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttbxtKUqSQ6SidLotjlCXFA5tKCHYePiHtdPBi6BKHlWoXpwKvT9J0vNNzsZaFNEAHUseRht+oRKNDGfZsawsgNcaot1kgrFSwhlVQcWhxBlfJjF5EERPtkQ1t2FisDfnks7891R/xcUPES2o9TmOdgUyNwpMbxx30J9cqd3VNVSO4j7jEHvqg+3Ub44B8oN6sp9twWlng+A5RM8HZD6ITYaT3a7hMXZClEm4dCHyk5eIYzX95PZCYkWS+mvO1It8svNhU0ThsxZD5qfoL1lg4kD9xeOFu3usTuIfA4Y3CEI86fjGMiBagT127LvrrBwks5WwVytAXb0wlmnWRcN/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ebAp4bZnJ8dQkpuwjgoVIJb3XBoijYixkU6mRxRXjdk=;
 b=jLLFWbwig5VnB1s2ZhVNKw28Q9sjIW0lez3MOYosVgCjTN0w3XSidTbTJs7mo47XWlgN/rBzf3gdYIXrlJ35hfpMlbX5ynXADRKKxvyYHOMs9kZtTC02MFMIAvNxZ69bv3xCSxEaZx5pj4ooRvOVVRJimhdbb5UHhV9KOSlO3I+IuusG+O/9yFMlUGPOSRw7d1jwUNehFhfLm+SJGnEJ20YovY+M1EvhvkoTk/iYOXZCiDunx6hs7RcnLhvMeuczJla92tbsV6V5K2UjnfiRPkCqXgQOwWqbOv7k0I2aXcnBp2roIFrese7gZeYjaslouCYVrkLxtoBYSdcBDf2h6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ebAp4bZnJ8dQkpuwjgoVIJb3XBoijYixkU6mRxRXjdk=;
 b=RUKVuTDNDRr5hMzvKm9F+lKwkoazWhlK7yAxwzeGQKjcKrs3diJNipQGXwsbR5iYIi+01SbfIcVEk6ajr0+I8OoBMmwrZkuIT+rODwHUKGQ3gXsinsLo6uyn8YORco3IxVr7Gffz6r0Kcl7hVSXPkUs+wnoEKolomY/4468f+GI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by EAYPR12MB999180.namprd12.prod.outlook.com
 (2603:10b6:303:2c2::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.4; Wed, 2 Dec 2026
 05:23:38 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:23:38 +0000
Message-ID: <2a158114-4d2d-453d-9d3f-e84795766ebc@amd.com>
Date: Wed, 2 Dec 2026 16:23:32 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] MAINTAINERS: Update TSM file coverage and repository
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev
Cc: Jason Gunthorpe <jgg@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
References: <20261116075420.76205-1-aneesh.kumar@kernel.org>
 <d3ddb1a9-51d5-474c-8dd1-b52865b880ba@amd.com> <yq5a4id5bec9.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5a4id5bec9.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0076.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:201::6) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|EAYPR12MB999180:EE_
X-MS-Office365-Filtering-Correlation-Id: 05ee67a1-9adb-43a6-c592-08df50346b94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|261009223027099003|10067099003|261102123227099003|11063799006|4143699003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	0q/2L3DhpVYkj7TTPvIhKoHvsR0QKhiL1dNcUUD+Vo0y2I+3u6483AJ15UdyQv4M6Ch8qYAn1GM8zZxgaNuOImzkcLsL5dcnhkGb6pZM0TMaQrFshb2FGwUgsqoOkfJ8ZN/B1Xzj3NgJ3CsMMDevYFBfeWyK4vfM4PcvorSUbKJqWxDsWGA+nBcv6JQH6RQiFdVVLsjv/FfvMhsmsweo094cPSUFtuimb4QWLewJetvRSWqWSDp/HKCV7HyacyX1+dUtwZLIHDwBAgByZ9AbIhkLcAwknJQNbRi/iPg4+eI7TCTvBPvTA3myIhOsORqvFlLkPhFT9FkoWlta8ZalMeVT2APJ6Z00FI2p7bi4oTh2/ly6RdHRA4avpkgTx7559KlA+5QhMe44COgPqZnri1WXEeYLyCyo1fecjoGWKlnjq0qU3gueji7qO9xwHfnftsGn6u34upTX+mAzepQmks0S12sB3AImvfGREgO2HN0mzWVm7CTxXJHAa8yWpUa8b1kgl9PQgxplX0D64CndQ2HZvGtHWKLJpzdv5QMZ2WDNdbCXKVh89nlogkgYDbT10oaKjyZkESvc4zWEsNZdvemCTc+IXBR44TzLRohCWBPRc98UPqfsMgALA+sqtS7D3lPbmI92GOiW7W1d4QcuBGB32CC9l8+MFi5BaPFl1PA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261009223027099003)(10067099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NnY4SkpuZG4yM0hUOEFpQWhkdFFVKzJHMFVPVU44RG9HdDhCSHJOZlM5T1JG?=
 =?utf-8?B?UjY0c1lreGM4bkgydXFGemtITnhYRWdJWFlXMW5lUTlFSzRUNDl1NEVmQ0VV?=
 =?utf-8?B?dXRSQzFCWHU5NHNWeSt6MlN2N1hRUURhVTM2eXhGNnpHaGZ5KytuZ3A1TGgz?=
 =?utf-8?B?U2wxUWZjWCt4MEE4L3FvNXZpWmZKeHJyTUhCbnRHSWpRdm5OSVNiWWxLTnVW?=
 =?utf-8?B?U0NkcFFiSDVaWGx0OCs2VXlVYlc5NGpnZXZCSGpQNlZ4NjJCMGc0Ni82RGpB?=
 =?utf-8?B?MHRLK21pTkZvSENWMEdqbDc2OFU2OVllSStQQU5ZZG5odzdsZEdQQWxLQ0Zx?=
 =?utf-8?B?VXZVMUF1aVhiVTBUbWU1ZDlyMzk1Tk4vaEQwbUtlMEdHN2hLTVM4Z0wydmVw?=
 =?utf-8?B?RkV6YTZhcGQ5NDdrTjNYd25OeTl4QjVYV0tGcURQVE5EOXlDNHpNTGxxZEh1?=
 =?utf-8?B?M3pPN2JRcktUYWhZNno4aFhhcE5aSCtKOVZtb1k0a0RZcVZFbFdDS1gydlNY?=
 =?utf-8?B?UlJtcmJOcXg2a1RTbzIvVmxrVU5vQ2hOSGhldGt0SHZ0Vy9kSnN3eDByMHEr?=
 =?utf-8?B?TWhra0hJYUh4bzRGUC9HazJZZmwwNTRXaVFsb1pYZTZmWUZtaXJ1TWdBSkJH?=
 =?utf-8?B?SDA4d2p3NGFvMm9TYWZqOWRMSjFyMUFwWkhENlBPTE0xNFB1N0xHNGZ1U3BJ?=
 =?utf-8?B?MVJpOUtJc3ZRWVA2eVhaUmkzL2RFSXB2R3AvR3FYRncydkwwRlozeEFyWnFB?=
 =?utf-8?B?TGV0VWxuQk9TQTlYUXBzNXlsTE1DR2graW1DM0NWWHBwZlQrMUZLYmdtY1pG?=
 =?utf-8?B?ejZZRGlWR1hSbzdaUlN4S2g3Y3RtT1JIUW9QbVZMRkx2aElKZ1ZnVjFBWnBt?=
 =?utf-8?B?WSs4YzBpaG1QQTZYSWdCbHF4aGEya1hwSlA0dXYzYWZlMDNLQ1JNa2QzdVo4?=
 =?utf-8?B?b0VuNWFnai9xUWFXbDB0UzdtNEhBUkg4cU1GK2pHYytnY0x1aWVidVQ2WkJt?=
 =?utf-8?B?VE5wNTBzRDVBTFJ3MzZzbWpqNytTVk9XU1VsQldTeFcyQ3Zrd3dTNkltaU5I?=
 =?utf-8?B?Zmg3N1FRdmZlR0JNU3FsbFh6ZmtjR2RNN1dvazVoQWJ2TlR0Nkg5WTFtZWM5?=
 =?utf-8?B?aXVuY2VaOFZiNG9BSjhHWlZWdkMzSEUxTDJLSENtS3lRTHkxdzZHMnFJME8y?=
 =?utf-8?B?eWFRQzJHYlFvZUp2N1M2M1dvOHlNMFdIME9wVTVhaDFIQmFxMHVVSC8wS2Y2?=
 =?utf-8?B?ZWd3REYyUVlCVmYrNjFGZjNBZWRCMlBySzdWRU81d2szUDJxTkJJNTc0NE5O?=
 =?utf-8?B?c29yWjZmYXRxN0hpOEVuYjBpV1RQSWRrQ2R5QkxqcVpoVDFBTk5XRUQ5M3JN?=
 =?utf-8?B?ckNUR05peDlrQWNQY3JkQlJBOFdVeGU4VlNjdDl5Z1NkWlhIVGlRdmhZQjRj?=
 =?utf-8?B?NSt3Zk8walhHeDVicU1hZElWK0YwcU56L0FLQURBU0ltdWdyZmhOUGNTVG01?=
 =?utf-8?B?VjFMQklCd1REVklnelNTM0Z1SjR6WmNOWlZQOTVLZDBMQStHTVVVWVdhczUy?=
 =?utf-8?B?ak1uRUc2WkpKS2xNYkxncVVaaGJ2VGYxZmx3S1pGWWFOMFhRcFBlTFpIWUNw?=
 =?utf-8?B?WStuUWR2L0NXN2JxQ3Q3UXpNNUpMaitaa05KT095bzM0WkJsVFJablZoL0cv?=
 =?utf-8?B?UHVDUWNXUit2MWpDY0ZPcTNBb0QyTWJCd3dNcFBGaDNDVnlEaFlKTDZqWngv?=
 =?utf-8?B?RnJpYytWNkxYTGJPbFBkbVY3WFNNRzIrMUZleHhoZC9FM2lBa0tzM1VUclFu?=
 =?utf-8?B?K2xnZ1l1alRzb1piUURpMUhpSVpkYVlXL1UzMW9NTXQxTVVCa0tTdWRyTkFI?=
 =?utf-8?B?Y1VTeEpIU1NKMkhJWW9RWmxvY3lBQmJ1ajIvbjVkV0w4VzYvdlFjVEFrQy9t?=
 =?utf-8?B?Y3ZReHlJUlRsc2RySkhQdmREOTg3YzZwY3dFV3RTRXJFUjhsRnd0STZqL2pz?=
 =?utf-8?B?d3lYNzFYR1ZiUEtpdzRlSmR3eFFHM2ZmWHNNZlliWTBSQ3h3WGZYSGQ1RG5Q?=
 =?utf-8?B?cGlNU01na2pYWTVnTDhnNnlYT09Wb2VPdTU4K1NXSzFpZ2t4OTVQNFJLVHJD?=
 =?utf-8?B?SlQ0a2xSK3pMK2Q4bmdYTWJ3cGRzRmVKOEkySXJCeXBOd3l6aUhFaDI5Q3d1?=
 =?utf-8?B?L01xcm1KODRwUGZxN1Zhcit5U1FVc1VseFVJTCtENmhGTVQrOHZXMVNiNU9v?=
 =?utf-8?B?aTR6eXdLZmpZb2toVDhKaVFpNUFSRFczOEh5Y0JrNGEyRyttK08rZWIvRXp6?=
 =?utf-8?Q?vQNfeq4wQNTRtzqXWp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05ee67a1-9adb-43a6-c592-08df50346b94
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:23:38.5985
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nz/Ocg9Vxvic/GaeFRbyGDcYw4Lz/6rQrHdkV5RAt8rc27RLOD4/mRoqlbkyf9URED/P/vHc4pLZ0bZL7Cqxxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999180

On 25/11/26 17:43, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 16/11/26 18:54, Aneesh Kumar K.V (Arm) wrote:
>>> Add drivers/virt/coco/tsm-core.c and git repository to the TSM entry.
>>>
>>> Cc: Alexey Kardashevskiy <aik@amd.com>
>>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>>> Cc: Lukas Wunner <lukas@wunner.de>
>>> Cc: linux-coco@lists.linux.dev
>>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>>> ---
>>>    MAINTAINERS | 2 ++
>>>    1 file changed, 2 insertions(+)
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index ccbcdc0799b9..720fe907885b 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -28545,11 +28545,13 @@ M:	Jason Gunthorpe <jgg@nvidia.com>
>>>    R:	Lukas Wunner <lukas@wunner.de>
>>>    L:	linux-coco@lists.linux.dev
>>>    S:	Maintained
>>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
>>>    F:	Documentation/ABI/testing/configfs-tsm-report
>>>    F:	Documentation/driver-api/coco/
>>>    F:	Documentation/driver-api/pci/tsm.rst
>>>    F:	drivers/pci/tsm.c
>>>    F:	drivers/virt/coco/guest/
>>> +F:	drivers/virt/coco/tsm-core.c
>>>    F:	include/linux/*tsm*.h
>>>    F:	samples/tsm-mr/
>>
>>
>> I wonder if we can/should also do this now?
>>
>> +F:     drivers/crypto/ccp/sev-dev-tsm.c
>> +F:     drivers/crypto/ccp/sev-dev-tio.*
>>
> 
> I guess we need an Acked-by from the crypto maintainers before I can add
> this in the next iteration of the patch?

We need, and I've trying to reach out to them but no luck so far :-/

> 
> -aneesh

-- 
Alexey

