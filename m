Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738529;
	b=FFDtrUKfysjX2yy34QypsTNjvaZI5pXz1ectDwh8orAYKF9mjgmhVqdQ+WRBpFWhtWH4
	 vRBIv8PMwU2/iz2eUApOfhS/Vut1yxeR15y5dpE5wBVyXK9QfnQMXgVp/ASwjP9zKcz4N
	 Al8Vm0uIwS2vyx+9S9OoIj3W9X/zmJVkg0Rh32c6TlU+M3dmXhcbUEiLxVCjbezL6UABn
	 b241oAdNqRtkm9Zhsx+bjCNpDHQUV1O7/nnkU4hhWEoXEPgRJqgv9jV32lRKSuW49je+T
	 t/f3eSZQbpG9jmsptoKlmg+fsfKD1eGBm/5ThCHmtCgir7CULFctFLHv9zjmlv/3gUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738529;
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
	bh=Y4mJcC9wykJMmcGN2GPHwak/8+vwhs6asA1htJcjTGo=;
	b=Ys9lrO/ctxdt2H+iXnRQkLzlidFDihnMSEmGZljwrPfPeLMXc7+36bTdrhibe2GupGe4
	 l374Qb8N/YxM1twA2ATYNG0Knksyiaud6i6uh7ufuQKAzeIGxO0ozaCDHgTl9VhUTbfns
	 /92SMyAIrAoKnugBFTBp4YXf1moL3pmhnQZxy/HoWQ0z1puSOPi2dpU/0M8OK8c6wIalE
	 KpFZwZ9y5R7XABqFWiFtfXpvUNlrkZNseObzjqOAKsPntpGPtk8N7MxRkPtgL6l5WqdkD
	 SCZniu6cgiP0boUa3koyPIJkaZ84B/DZq8wF6NdnZdGKIq+goyiQCpivMqn+OcdraSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rSkrdggp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012066.outbound.protection.outlook.com [52.101.53.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155F4606A32D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 14:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rSkrdggp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cb++JWKOwe+MNvIv51y2SIYczU4cN1SgOeK+nnqvzybtzJ0jfbFSCSxaL08FrDsbJWy+J7Qw70gVHL8OLDU8rXOAGPWE+ISEo7rC/c/9sNvXHhCZDkALWFFYbqE8VntpXW0/x8WadGHSLZ6p2gRAiUsNNDYeGye9dgobm7ddMN1OwuJGSrIBZQuW+bnIfedjWguLsR17Ujzvo3UxDco34CFpqOhqQukWIwNcczj+vheZEcQWkKE4r0dP2C1OeR6Pyem0VGF7ePy9Jlpcbuae9XQXMB7RIFK3i+lltKVNSTuBzRlDH8px25XMw1C9T+rDBGnS6DSeSzA4/w5heg306Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y4mJcC9wykJMmcGN2GPHwak/8+vwhs6asA1htJcjTGo=;
 b=EqsMIptBXwbmiCLKhaHsN5RrGuLtTcO5YKS143iWB09JjrKlwSExMKKD9uCG+DThNSXcXVEkxFhg2Ea7vn9Z7yvHPS9qQHMxvmyF9W3weC5hs1+iFdaJlpMfivnHUmxg+dV83sSzxBDfEQY2owk/Y0IITcp4rWJajGIxuvtK5laJWnyKZsirdqQTdZXm5QGtoYJ7wJ5Pt+7V74zutyRHn6XN3DOOW4mC9FFVuNgWE0n53UyM4hww30GXcmr6rdtiOd2a8IqvffM6nbWQAjPu/tK89jrGTV0BA18YJgwkkL1dAXK7nUGGvi6Dm7B2KpJkxmpEjcqqUYBg0pAkHlW4Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y4mJcC9wykJMmcGN2GPHwak/8+vwhs6asA1htJcjTGo=;
 b=rSkrdggp3HevSnVqh/tG2LYTE2sCYq3Kn4W/WbJyyBhzbYOd9ev9cK0rvdLV7qjYcAHwLSf6MaKpH9pXHF+rcEIe3IYE79Xz84Zxoxe8RLyWNkSJUoX2R7LHsko0z9iUJEoUEhjnbilT1Ge6bAb6vLYnDtU7Zsw3uPBgpYwSg/o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by IA0PR12MB9009.namprd12.prod.outlook.com (2603:10b6:208:48f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:02:05 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:02:04 +0000
Message-ID: <b7aa7714-d331-4801-8c1b-27fe6fcf8a62@amd.com>
Date: Tue, 8 Dec 2026 08:02:01 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/sev: Fix string I/O count and retry in
 vc_handle_ioio()
To: Yuhan Ren <kh05ifr4nd98@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Joerg Roedel <joro@8bytes.org>, Ashish Kalra <ashish.kalra@amd.com>,
 "H. Peter Anvin" <hpa@zytor.com>, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <CAOFUVe5OvJw7SKNLc=9MG3BroVcavz+6q6N9Eg2ZtmnDHVmNZg@mail.gmail.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <CAOFUVe5OvJw7SKNLc=9MG3BroVcavz+6q6N9Eg2ZtmnDHVmNZg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR16CA0003.namprd16.prod.outlook.com
 (2603:10b6:610:50::13) To SN7PR12MB8131.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|IA0PR12MB9009:EE_
X-MS-Office365-Filtering-Correlation-Id: fc43d4f0-0a99-42d2-daaa-08df5533d6c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022113327099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	L7HuNF72SUNOMyeC05nsrf/Nxlzu2ELtyz9Qb1X2uNNTdZ4EzNO8Lg71JPT0idRzUf7OH66FFRKOprnC38/1MczPSkKofG1XA2+ycBHj272BUOfR7nLr/epdXalmwOqkZeO+IuYZlaM/qiHUE3clsv4qQJLeOQthirY+mGphB2i5qy7kipKKq06gIUyy9900b0j2Jc8HcntiGjlo/wuMeZ/ThH3BNxtNmUPP7pzPtblIwK1XSoOQJKjXbusmrQHFQCUo0i6HNHfy9Xg4HtMNzW/54HU2Nz7r0c8r76vfx6cnSpxAi1+O6POptq9zSo/TCToXuIZNJdgpz2lAcs9XAU87nDzxCGRbnb3PFr8K7emn6GT5geGQbuLhMvBOZ34CTGQAdamcxGIjQ85D/wol3ZRcD3FxHtVlGV6C3ltbZsEJIqq05UOQlmom2ooeZNx68dBOTtxB2Z6+H3SCxCepBlk0l7KlbQTkMC1Z6raQ0sRTQYoE1OMIl7JQUx2WjAXFQKDtucWIkXiv8IY48T35joO3RghSH/pfTaB0H1ZKx2Egp7+WbJe94v5MtB/+hSVxfbJ2RjpfLoiMrioTSAxTIMRBhKrhE5O9H8JBaLymcyPioy4QYZdcpUkYZfpfan3jXhHxTfidhkR2KfGdMlHkqXhbPqQqfL9kORFmKwu7r5Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aXlOSDhaZmM4N29JTDQyYWd0VFZCT0dqWk5Mbk55SS81WjNLeXVTcm5BampH?=
 =?utf-8?B?ZFN0OFEwSGpTd29NNm5ibDdLb3Q5RHhqZTg4elRBUEtoY05Bem0zNXNxeXVW?=
 =?utf-8?B?akNUcWwreU1OdW9kT3V1ZEFteVVXYjB2RURNSEt5K3pEdHNLc1lPNnhpbzNn?=
 =?utf-8?B?RXhJcWVmbGR4M1FiZ0dFWS8yU1dYWk1raG11THlmR0dzY1lodGVYU2xaSXRT?=
 =?utf-8?B?c3hCZ2ZHNktnUVM0MVA4Um96WVhpcS9maTcyVFUvWXhxY3JIVGh5NlpHTlJm?=
 =?utf-8?B?TnBuQkdtN2UrRm85SmNmRHdBcHYrQ1RZU3JVQjBXejA5eUdVRVVDNkppRE1U?=
 =?utf-8?B?cHZtdUlMM3BrUXFyYXo0Ymo1UUFnTjVuWml2TFhFR1VpS3VTTnRmbzhEM29U?=
 =?utf-8?B?eUppcjhmNEo0d2NFaGRVZDk0b2Y0M29zOFdLaHJxSElYaU1JdlpCQlp0YXBx?=
 =?utf-8?B?SEVwUkQrU0phQ0o1ZzFueVpXQjZWT0lYaVV0YXVjQVNzbjRoanNZNFZOa05l?=
 =?utf-8?B?WDJ2elNXZmRNaEhHUjRWMEM4eGpKbi90WE43a1Vnbmw3dCtPN1ZDUzVVbFRG?=
 =?utf-8?B?R1oyNXlRNldRaU5ickxWZDlYSjhzR1Rpenk2WG9pYWU0TW1CMkpBSk0zbkhD?=
 =?utf-8?B?TkdRRDgyK211NWhxM3crTElRcTFKdTU4T1g0QlRzVGJ1Ujd4QzlZbVI5V2hM?=
 =?utf-8?B?VHlmMkl3RzlheDEzSUt3b3l2amp1M1hVUStwRmd1TExkOGg3dlRWZkp5bWg3?=
 =?utf-8?B?MnBsRTIrVG9KWGZ5aE55SGFOZzY1Q0grODRPd29Td3ZoRFpudXE3aldXS0pE?=
 =?utf-8?B?KytaVk8yeVIybW5CU29Ya1Z4SkZxME5GYWk0N1RIZ0ZDUWhRZUdTOFZ0aFln?=
 =?utf-8?B?Z21lUUNjQXJ4Vk9yR0JnVzI0c1YyOTAxYXo5NlRIQnVFdlc0M1Y2N0F5R2k3?=
 =?utf-8?B?S0JodlBWWXoxeVZTRHE3anQvVlJJZ3k2UEVRK0pEekl4U3B6SXJuWHNFZnl0?=
 =?utf-8?B?ekdvbHR6UTJUMUlNVEk4YVp0ckY2ZFR5N1hIMFl3Ky8xdWg2QlRndUVQb0dW?=
 =?utf-8?B?dFRkQkhOSUpRQ3VUYzRYU21jMGJxOVVtbUdURUFVYm56czM0MWdQRC8vdnNK?=
 =?utf-8?B?OVdDS3c1Ykc2NEdVOVd1TXUvZEJ0MnV6SzVURTl4OWE5c0h4em5ZUk96Rndw?=
 =?utf-8?B?aG5ieUc3cC9iRUQrK3RSM2JPZnRqWjRkYnhYTmx2VzdhcGpsbnpmRWtMWVJj?=
 =?utf-8?B?NXdoa1NsdmoxVWRmRTFvbG9sRTR2azhRLzI1YkZhdUExby9YcDlYWGNIZ2xl?=
 =?utf-8?B?Zk5qdnV2bVZhVE0zbzMvL2JYRGYvcUtUd205RzdSVUJZbjE1eTFDZGtRbDRp?=
 =?utf-8?B?MkFCS2pOQ3dwWEl6RU5CRHlNYnR4ekpSTVFGOEVaTXQ4bDhWUnEzOTgxcitZ?=
 =?utf-8?B?WnVJS1NvR2VDL2tOb2RVYzQzaXlTZEJwaWEzRjdMNHF5TGROdm5jOUE0RW9w?=
 =?utf-8?B?aE51aFYrdWRDRC9uN3lIK1BnRXBVRDBYcWd1bGFGL2pRSG5wQThIR0xYUmt3?=
 =?utf-8?B?T0F0YjZBemgyUHBMTkdFb0kvSGFCWWN0NWpiblBYN093NUpBRXkwUytWNWp4?=
 =?utf-8?B?RFhDRm1RRjErZFRia0NRaGd3NG1Edm1rc1gwNmpXTmlWcXB0WVBId0htbkxp?=
 =?utf-8?B?MWx2TTl5S1EzeGtqK293bkVoTjROOG9RdTlXUWdQMGpGSWJnNDJWRG5XNjdO?=
 =?utf-8?B?MlQ4RWZuUmdIdzRvTzV5ZHlNSzl2YmhDZDVFc08vZHV2Mjl3emxXQ0d2OWsx?=
 =?utf-8?B?QU9RR3JmSGZwRFRseDlPTEhmaGRacnJGZlRpZnVBWlRjYXo0MzN0YnQzQ05s?=
 =?utf-8?B?aFFxVXY1dU1PR0M4WGhPcCt3K3ZYbGFOTW9hd2NDYkJZNEdKNlpnMGo5QU50?=
 =?utf-8?B?Qm01NHlXbnFFcmt6REorYm1JQVpuaGNDNWFhZFNNZUVYZXB0NnF1d2NPZWdC?=
 =?utf-8?B?RnVWa1YzT3J5U3BWRlBvUDNBRldkM21qMkFaRnFCMk9ERmhQY29NUXFhRnly?=
 =?utf-8?B?QiswVlh4Z0Z0M1NhanVKSmphTlVCdDVDM3NhNTc5cExPcHhZREJ2SmIrMjJU?=
 =?utf-8?B?aU9jUEdhWk1hZ0ZkS1QwZUUrYnd1YnpSQUpCRGt0VUl1SERqVUVZdHNGTy9P?=
 =?utf-8?B?QktDNW8vMXNaejVWMXdpRm5kblMxNWJIWUVNNjVRcGpqZzFEQWNDcE9nR28r?=
 =?utf-8?B?WDdsMlk0blVBVW5ueEpPYjkyOW9SUXBoOEI0RjRzdUw5QmVhWW12TUpvTFNN?=
 =?utf-8?Q?EI/nMN/1xXBqef4IiV?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc43d4f0-0a99-42d2-daaa-08df5533d6c6
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:02:04.7241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wkHVdEPYLQda1a/NCBvMQVNSS4CHr8xZtmaCKbuAeSoLCIb5/gJJ3Z2nE79JQG+f608vr3KI2loff8oNXMy0Eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9009

On 12/8/26 02:08, Yuhan Ren wrote:
> [You don't often get email from kh05ifr4nd98@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> vc_handle_ioio() has two bugs when emulating string I/O ((REP) INS/OUTS)
> instructions.
> 
> For non-REP string I/O, op_count is set to 1 and regs->cx is left
> unchanged, yet vc_handle_ioio() still evaluates:
> 
>   ret = regs->cx ? ES_RETRY : ES_OK;
> 
> Because non-REP INS/OUTS ignores rCX, any non-zero regs->cx causes
> vc_handle_ioio() to return ES_RETRY instead of ES_OK. RIP stays on the
> instruction while rDI/rSI advances on every #VC exception, repeating the
> I/O past the single operand until it faults on an unmapped page.
> 
> For REP-prefixed string I/O, op_count is declared as unsigned int,
> truncating 64-bit regs->cx to 32 bits before clamping against
> ghcb_count. When regs->cx is a non-zero multiple of 2^32, op_count and
> exit_info_2 become 0, regs->cx is not decremented, and vc_handle_ioio()
> loops in ES_RETRY indefinitely without making forward progress.
> 
> Evaluate ES_RETRY only inside the IOIO_REP branch after decrementing
> regs->cx, and widen op_count to u64 using min_t(u64, op_count,
> ghcb_count) so 64-bit repeat counts are not truncated before clamping.
> 
> Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
> Cc: stable@vger.kernel.org
> ---
> Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
> error").
> 
> The non-REP insb overrun was reproduced live on a bare-metal AMD EPYC
> 9474F SEV-SNP guest (6.8 kernel, where vc_handle_ioio() is identical): a
> CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
> guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
> PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
> reproducer available on request). The 64-bit REP truncation livelock was
> verified by code inspection.
> 
> Identified during AI-assisted code review; root cause, bare-metal
> reproduction, and patch were manually verified.
> 
>  arch/x86/coco/sev/vc-shared.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/x86/coco/sev/vc-shared.c b/arch/x86/coco/sev/vc-shared.c
> index 58b2f985d546..e51f38061914 100644
> --- a/arch/x86/coco/sev/vc-shared.c
> +++ b/arch/x86/coco/sev/vc-shared.c
> @@ -320,10 +320,10 @@ static enum es_result vc_handle_ioio(struct ghcb
> *ghcb, struct es_em_ctxt *ctxt)
>                 /* (REP) INS/OUTS */
> 
>                 bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
> -               unsigned int io_bytes, exit_bytes;
> -               unsigned int ghcb_count, op_count;
> +               unsigned int io_bytes, exit_bytes, ghcb_count;
>                 unsigned long es_base;
>                 u64 sw_scratch;
> +               u64 op_count;
> 
>                 /*
>                  * For the string variants with rep prefix the amount of in/out
> @@ -335,7 +335,7 @@ static enum es_result vc_handle_ioio(struct ghcb
> *ghcb, struct es_em_ctxt *ctxt)
>                 ghcb_count = sizeof(ghcb->shared_buffer) / io_bytes;
> 
>                 op_count    = (exit_info_1 & IOIO_REP) ? regs->cx : 1;
> -               exit_info_2 = min(op_count, ghcb_count);
> +               exit_info_2 = min_t(u64, op_count, ghcb_count);
>                 exit_bytes  = exit_info_2 * io_bytes;
> 
>                 es_base = insn_get_seg_base(ctxt->regs, INAT_SEG_REG_ES);
> @@ -382,10 +382,10 @@ static enum es_result vc_handle_ioio(struct ghcb
> *ghcb, struct es_em_ctxt *ctxt)
>                                 regs->si += exit_bytes;
>                 }
> 
> -               if (exit_info_1 & IOIO_REP)
> +               if (exit_info_1 & IOIO_REP) {
>                         regs->cx -= exit_info_2;
> -
> -               ret = regs->cx ? ES_RETRY : ES_OK;
> +                       ret = regs->cx ? ES_RETRY : ES_OK;
> +               }

If you reach this else, then ret is ES_OK, already. So I would prefer to see:

		if (exit_info_1 & IOIO_REP) {
			regs->cx -= exit_info_2;
			if (regs->cx)
				ret = ES_RETRY;
		}

Thanks,
Tom

> 
>         } else {
> 
> --
> 2.56.1

