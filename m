Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771385;
	b=dJLH8Rl/4oHgFHHL8+TgLqysnKv6hVEX+bhVGeHofnUwBqi61Mu8hOzEEhLoazUgKUWv
	 Sd8O9LN54M1MdkxoR0qziqHjbW5N7n4v7d/97RrWeelduMQQA+qi2TxnaYqtjRyetxnF9
	 +vcf2nvNCCa2YEptnKjVbTaRqo0nCGdcsTilUYx8SldBpR/Lge5UEQqEOMRqkw+7gz3Hu
	 Wmy0Z/I6uh7FtiLG5QJk2MbHzrOqzMIlnf14/V5qVjHLJgK1lJ0gXDMwhKduFDo51WwjO
	 vK1ybXGDfCO0Nda/p1r8NuI7D1X9/jf5wyp12NUFyEhuSqHHz7h8PWII3TOfzH4zFYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771385;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=nUGlD+oAecCwz7Ja+9Ws57uSBrnfg3uzVOolOYiYyHw=;
	b=xpkLq48cEDY5XcoWvxkVX5yaFOBWSuP808+RHK279WcWiLkVgzV+i6scIT6hE93j5upp
	 paumP3CA8BZNB9jnCZwZvy8x9Z/lltPuDRfwh2RdxWqGOVPHBNN1TeWtmo4beiSzXMQIM
	 h7cf1fIDV67gOkU2gwsQE/KqKRE7evda+mKyqdzlobKBuMr4DlQNvL4BOa02wbP316vZD
	 wX0hB+BZmwUp5uo5ZQvOWJl0Zv1SVx5wgUTqjDwlXfSzn+4oSPAx4iGpWII3kVo5JZrYV
	 v6mRjylwYGasAUh4QxUb8n2M5DovLgUcHdUWnTLcdb7bFOEv6XsgvE1oF9LAVI0aILQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S1VrjH4e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.45
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012045.outbound.protection.outlook.com [52.101.48.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114DB606A32D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 23:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S1VrjH4e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BK7dlXTyL+HpG9pBERoA7FTY3RlumQ1ksephOxFzzS3XixQRkf93m0jpeTqHbpG8Dd8onyqg7SLyM2Q2XLrWw9tbBYl8cmD7Ox/hxlxRc6FCoPb9aOsobZS1PtN4Xx02/UXS1UsEBNrU2EzINhPlgepvvKhH78bp9EdEvavL6sm76kwMReR3doMh4DpbJZbrygzOT3L8HvsfDJ8XfBKmi9gqU8KyrKKf7fCJFREp1+4cLFgBjFiHUg5QeaKFIph/28xjzEDqzt2vY23VorrTk9XxYgXbrMKFpEXsPhsX0V4ZizYOYzBnZD1UVzmAlN58OuJKpdZYn+/t+771BGtvgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUGlD+oAecCwz7Ja+9Ws57uSBrnfg3uzVOolOYiYyHw=;
 b=B1JCs8km7eGIbNXictCeqRYhppiSLZ284jT2u60lwf2hzxzoE/uTgoaYkAPMbSGRBM/Q3FjJa6UErTIalqSc4fTvKEaY96Kn0JtRwbwJCP7cPlnnu3lFSrBku+v4q50MRer2LSip4Jcy2SbEzoOh9EnkE96shBbaGyFN6FczKZ+mMa/Br0R5nQNjIX677Fa9e9FQe71S10UIpKpQ+OTjVDE3NnERGkGtMvCnNXHlDTkkcfik25rMYQ6EuLgyAha9p9OesYhbBspuMByGLXAfZs4aKRyqSRPq818ilYnBexU+ztzVrFGk0m45DdUYUyypu2Zsw0pYQGdPCswSZgWSFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nUGlD+oAecCwz7Ja+9Ws57uSBrnfg3uzVOolOYiYyHw=;
 b=S1VrjH4edo+wLGJVV8yMEb0Q5wRXXFfyZ56t4NMMcKgCNGu462TThxf483qTiYRRq7qIzt3qk6dhpvmrBmVGjsOO3fxy6N53KNNyjWVfWcBftKCf+v/JgTaGCQZVpoMetPsQUyZC287SaCEnMRze2qvvlW6mSoj8ZCXpEYlfE10=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by CY5PR12MB6324.namprd12.prod.outlook.com (2603:10b6:930:f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:09:39 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:09:39 +0000
Message-ID: <93394fc3-f6cb-41ba-9027-246b3be63f1b@amd.com>
Date: Tue, 8 Dec 2026 17:09:37 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] configfs-tsm: Reset cached report blob lengths on free
To: Yuhan Ren <kh05ifr4nd98@gmail.com>, Alexey Kardashevskiy <aik@amd.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jason Gunthorpe <jgg@nvidia.com>, Lukas Wunner <lukas@wunner.de>
Cc: Dan Williams <djbw@kernel.org>, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261208162432.76497-1-kh05ifr4nd98@gmail.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261208162432.76497-1-kh05ifr4nd98@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR03CA0377.namprd03.prod.outlook.com
 (2603:10b6:610:119::31) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|CY5PR12MB6324:EE_
X-MS-Office365-Filtering-Correlation-Id: ce0872eb-705a-4a1b-73d9-08df55805597
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|10067099003|261102123227099003|261021135927099003|56012099006|261026121527099003|261026130827099003|261026140227099003|261026135527099003|261022105027099003|261022115727099003|261028144727099003|261021133027099003|261021121427099003|261021130227099003|261022075727099003|261022113327099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	5/4eENVtaEnHztVJiVIb+p2x+Poh2L7HF8aRTJFA0h1nc3zQY44TYkXrGQMTGeCTFOsKpfZs9hUWDLsNZzU8ErIQvaEGfU4Uxc/JnSJ+wumK46r7+x6lGqQCL7ZoY9MtGeKulnUBTJFrbYt2g9WwvNUeWZKf/AojVFm8ddeTBbHMAGuVXPRarWcRWRRTBjSyQgTrdPWxYBa+47DUK9yUHFqY5bGEVP94mROx9r0S8+/upDvkS53hVuhiqF0nB1FDX+4CGwcBUOiAINTdWj2piEIm4MfgQiTUta2IYVea8J1Ltq9x+wrxDKytihn6IW+teu7BFrsdtAUW6JiV/aSY+K3H2ZYKKUPiAmF1yXzyDys9++gDQlcbcEX/OYmfL1NAxAgzEgVp5r1+BS3W5w7y51HgJTT5sMArjgGSK00SURVWGgx5tRtHuqe+zjr75IaOPOh3sTJuOU37R3/1khg5rpmhsnBTNRNYp6AjaMA6geRd8+LE8rZwy+L9TYzdR8iyFusVKEV2TmqLUh1CQVGWRg2IV54vuzLGbIrCIxNk06/M0PyvMsAWT6uCgoMJUZNEc3SQ30FweONVWyr9g52nLXjpcWJj46nUcEFPlTkKWA3PM9on4799xw+x/FrJiqOF89YkcOoqSmJ7jEe839h7LHq8E0lxiA8hi6ZZqvZjlyg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021135927099003)(56012099006)(261026121527099003)(261026130827099003)(261026140227099003)(261026135527099003)(261022105027099003)(261022115727099003)(261028144727099003)(261021133027099003)(261021121427099003)(261021130227099003)(261022075727099003)(261022113327099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S0ltcFNnR1EyUjJYZVlHbUZJektSRm0rdGdad3RrVFNmYlQycW5Sa1lCMy9m?=
 =?utf-8?B?a0lvVHhQTzdlS1JFaVpDcWN6MVVwMWQrR055QzU5SXRvaW4ybVUzWFVBWmFu?=
 =?utf-8?B?MlYzdSt3MVhrQkJ2QVRYdnk0S1pNUjV0emU4VFlzQWRIN0hNbmtpRXJPNDZs?=
 =?utf-8?B?WHFtU3hoSnlOSGEzOFd2WGdZYmtiUWZUZGxKdGhHOFBLUUFXWDZySkR1bERy?=
 =?utf-8?B?WktBZmFPT3dGbi9XQ2RGaHE4elR6YkYvNG1tSktkU0tOalNCUDJQWmRYSXRS?=
 =?utf-8?B?UUhqcmg4R0pMcmxXZkQwV3dmdCt1Nm41SjhGd3ZoQVhmejV2cnlhZXJqbjNU?=
 =?utf-8?B?RzdIOFBOa3V4RVJORy8vZXNBVG5XdW5VZ1NoRXhJZE8va0hQYVl3S1Zkdldm?=
 =?utf-8?B?VVJEdjhuM29HTU13MisrV29EaS9nU1VBQi9rQmMrT29OUGMxZmp4L2V3a0k4?=
 =?utf-8?B?aWNqRytBTTVhZVRUaUxNR09acnRSbnVqRDN1VzZoMEFUS2gwcnpDcEdTWmU3?=
 =?utf-8?B?N29uWHlIZnJvUDhrRGtvb3dHTnJ6STNBUU5QYXMrSm9XSUFXaXM0dXFMaFJ1?=
 =?utf-8?B?dXBlSnZwY1ZRY25aV3RpK0hKNzEveDdOT3N1OEpUNlVtOHFDTEFIdkZnOE81?=
 =?utf-8?B?OEllY2hBM09VT1NReE5OWmsrdzlsc0Fmd1BNVXNxeVN5VThhOU5OcWp3cnhY?=
 =?utf-8?B?c3FsUG1iOW53aUFXTFN2Qm43cmxmalU3S2tkSUNhbjVJNHNUaGdBVjJzSXJs?=
 =?utf-8?B?VXNvRThTaHI0V1ZFZmc2SHlpY0d0SnVEZDhzbTJ5Mm82ODVCcjB4Z04vRWcw?=
 =?utf-8?B?OUNoRlptK215dDBWdnVtVHJUMTM4T2tsZjNQNlZ2Q3BxUEgxT0RSWU9pYzZ1?=
 =?utf-8?B?V0dQdGYxb3pwWTVzeFc3Slp6UTE0Z25SWWc1Mzd4ZndEb0FBWFZlREJObkZH?=
 =?utf-8?B?aytFMit3Y1NEaVUzNGZCdUNvRjRuRXJDQnVjQ0piczZscFpqQXJtK0NhWGMy?=
 =?utf-8?B?Z2Q0Mjlpd0VTdHplSnF5Qkx1VHBPMFNDZVR2cDVqZzVKSEVPcnZYZjNsOFZB?=
 =?utf-8?B?ZkpKeWhRYUh1YTk0NFlzYTBqQ2ZmcVltdEdFbi9BTUhCSG9neUplTnFNdXJY?=
 =?utf-8?B?U1NJN3l5aVFUNUt6VGFaZDRHM00vdzRCSUwwV0IzRmZ3MDZiNktXZ0pVemls?=
 =?utf-8?B?cGpQOTRHV3ZWQUtNYUxMYXVaUGxNOTJOUkFKcmxmd0dwaHZacjJrZXZQUnF6?=
 =?utf-8?B?d0lIY29sSWNhMTh2WWw0NzJ3YUNnVmo1emdUSDFSdXhHcHNGN1ZkODJXLy9r?=
 =?utf-8?B?UVQ1eTk4cWQ0MG1LUjBKZ25xR2NJZ1dacE82MGVPYlZ5ajltNzRVVDR4SVdQ?=
 =?utf-8?B?d1V6bXNSdElPVE8rMFQvb3JPNGNueWd1blc2SWlXVXQ0NEQ5eUQ5YkpZZENz?=
 =?utf-8?B?Uk1TcS9Yb3FIdDZxc09zU3BlUmJOaWNTZDJyUVZ0RXVvY3hBUG53QllzRzRl?=
 =?utf-8?B?bE5Ka0NxODBBNjB0REJkQkV5V1puUzhVVHRCWWNqbGpjTEZHcWx5TE14dXJR?=
 =?utf-8?B?Qzh3Y0gzUGZDZ0JIbUZkTlIzblRHUUlXeFo3RldzM1AyczNpMEJGWlBoeG5Z?=
 =?utf-8?B?eTNTS3dGWFdkeDFIWHdZMHNCY1plcG5lb0owUzZ0WUlMaEhkQVJIUlU3L0dB?=
 =?utf-8?B?cVZBS2pKM2tOays1eTV4anJrOTQ0QzBaOXFReThuZm0yV3NjOU1JWXVGQmlS?=
 =?utf-8?B?dGxJNFUreGlmbWJkeXYwMVRiUkwwUFZMUmhVMU9tVzNwUnZrUlVvbE5TMEp1?=
 =?utf-8?B?M1gvQzZPNVBKQW1wb0ZOQmtpMXBTbzRRZGdibDJ5OFpCb1ZGSXI5aTFPZSsz?=
 =?utf-8?B?ZDZZU05DUFVRNVU3aFF0RWlHUFFPdHRlS090bnNnU3FtUWgwVzlTMTIrMzlN?=
 =?utf-8?B?OUc5aDRpK1VnWnNlbzhveVUyc1BWck1sTTJ4NlRtZlFkcDZZTjRMaGx6TVV1?=
 =?utf-8?B?VmZHWW83R3VGNUh0bW5KY3luYXAwZHdlUjI3OWorWmhRQnpDYTI3U051dlFF?=
 =?utf-8?B?QW9aL0dOREU1RENBeGk4VHdSeXdyWGU5b0o2RldjWG5Fem44d244d28rcDAy?=
 =?utf-8?B?NzRsNVpjZEYweGVvdVA0MmJwRE5zOFhKSUxjQy9hTlY4NytpakUyVUJqYWl4?=
 =?utf-8?B?Tld1dzVkb2ZJWCsvY2hJeG9uMEJJeElVN2Z4aVhiSmxqWWJQRFdJaHRmemlB?=
 =?utf-8?B?dld5QnJNVnAwSmhDUlhkWGlDY2FWTXVIQXRGMWFWNlZMdm1rUVNHdmZNSUE4?=
 =?utf-8?Q?WFIxGCEyRjBjVT6KmB?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce0872eb-705a-4a1b-73d9-08df55805597
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:09:39.1712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8s5C11PxRXEoLoP+ab20DVtRPQ79o5137Yp6urr+r37DNHNwet5zVe3k+DLksClYuPoxGpFjaCcVtaVfctgDxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6324

On 12/8/26 10:24, Yuhan Ren wrote:
> [You don't often get email from kh05ifr4nd98@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> When regenerating a TSM report in tsm_report_read(), the cached
> outblob, auxblob, and manifestblob buffers are freed and cleared to
> NULL, but their corresponding *_len fields retain the previous
> generation's lengths.
> 
> If a provider succeeds without populating an optional blob (for example,
> sev_report_new() or sev_svsm_report_new() returning 0 when a subsequent
> request receives an empty certificate table), report->auxblob remains
> NULL while report->auxblob_len stays non-zero. A subsequent read of
> auxblob then passes a NULL source pointer with a non-zero length to
> memory_read_from_buffer() in __read_report(), triggering a kernel NULL
> pointer dereference.

Maybe the better fix is to not invoke memory_read_from_buffer() if source
pointer is NULL and just return 0.

Thanks,
Tom

> 
> Zero outblob_len, auxblob_len, and manifestblob_len when clearing the
> cached pointers in tsm_report_read().
> 
> Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
> ---
> Changes in v2:
> - Resend via git send-email without line wrapping (v1 diff/hunk headers
>   were line-wrapped by the mail client) and update recipient addresses.
> 
> Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
> error").
> 
> Reproduced the NULL pointer dereference live on an AMD EPYC 9474F SEV-SNP
> guest (6.8 kernel, unmodified tsm/sev-guest) by populating a 4096-byte
> certificate table on generation 1 and returning an empty certificate table
> on generation 2, then reading auxblob (Oops in memcpy+0x8/0x10 <-
> memory_read_from_buffer <- read_cached_report <- tsm_report_auxblob_read,
> RSI=0, RDX=0x1000, CR2=0).
> 
> Found during AI-assisted code review; root cause, bare-metal Oops
> reproduction, and fix were manually verified.
> 
>  drivers/virt/coco/guest/report.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
> index ad400fbe53f0..ff3dd6065b5a 100644
> --- a/drivers/virt/coco/guest/report.c
> +++ b/drivers/virt/coco/guest/report.c
> @@ -308,8 +308,11 @@ static ssize_t tsm_report_read(struct tsm_report *report, void *buf,
>         kvfree(report->auxblob);
>         kvfree(report->manifestblob);
>         report->outblob = NULL;
> +       report->outblob_len = 0;
>         report->auxblob = NULL;
> +       report->auxblob_len = 0;
>         report->manifestblob = NULL;
> +       report->manifestblob_len = 0;
>         rc = ops->report_new(report, provider.data);
>         if (rc < 0)
>                 return rc;
> --
> 2.56.1

