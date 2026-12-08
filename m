Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736476;
	b=M9ZvvKt+KcknSiPBZF1QjpZliLqGRAme8ezcmKN3shstOr6dULgFWdfRuYBAqAHLmqE2
	 OXh6buGgU8qUc4VRGIfahwDPvxJISGKDkTI/IHXiG3sc72YTdMrdOymrqrPiUiAWX47kd
	 fKEF20+X7Zn7rVBGlQ5lu5ISm3xI+QvutkYvKR2PwNG4zN9TrdL8tdJc9MhKh0+Vi6ObC
	 SEaIR4vyKCmk/WqamcSVAQ5Z2gqqB36kkRWwjSKHft8wAjm2CFAB/uE2UtIrnnhj+zxJD
	 LqDjjdXiY9gU5HZmNAjwtuyrrrguh9k1emIgh1GCCpGivbe5YE4ZAC7hcKbqJRz+itw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=g6T6ry8gLNLhzk7KGXX+PZp9HoW2yB21vtctb5KS9kE=;
	b=Kjzj4ArJ7Zvuik3F+yLSAiOAmwD82wJNRBlC98VwMltzCvFp7ZdpWvclQ1JNPukxyQia
	 iNihFGUTYs1xbNqJkPBAONhfFfDLVdZej3ZgD4ChKJqQbTsaYyAQ+u1Z0dXMTlygMQWQo
	 t+LcGSL5lckZovkbZoXg7t4Wh+gE6dbiSeoEWcuCRvIi8ziV5ecsCf/pmvuE04g56Ygk9
	 eBQVwOwTjIV1C3FSRN3KDvbEkWZN2HaVMXlS1s/+Zrc92heLxiIv8mXiPDnz+cxEGTIGF
	 zJ29R92bSQiD8B5ULzi+MdcWx2RMrva++JKIRUb0kSIJAmZu2J0/YtYxipLLnBt3SoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KxQTeZYT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.20
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010020.outbound.protection.outlook.com [52.101.85.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589D9606A32F
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 13:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KxQTeZYT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RucbO3Ftp2aWTZ7zxib6Xwnw07daTxd/TMR0fC7PvbGzoM2AlQYhdemcOXE91Ovkdql1eq2mPIdlBemRUNAZujk8ZXwpseCGwsJKwqG3rW5zoYZ9C7LALOD8mdHN6kw9b/xoLzPPHNC2Dytj+rF9IyjlwCURynsiwObwNW15DNDWPLT/5GY9VvhqcZ2xXhnvY8j6xNTSv284fKxgvQElWg06pqZzTioxVwHmPXNLhnsc50HWincd939Mi5S6ex+A5tqNB/OIkZfGIEuPap7QndfZgo8xBbsK/agvkcK6FP1lfUEaXyPsoBLcYbU3TTyAvwGX5PqaCpC0kHq3V1emsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6T6ry8gLNLhzk7KGXX+PZp9HoW2yB21vtctb5KS9kE=;
 b=iV7Iq2UM3SDXW+dpwUGfulT/pMSkqDWT+OmLRvzp8m6AIOscMbG4yJO5ygwnZmF450ozbRI4XNCgie7BgAPtpTIKRbrju188l0d5ZV7Ab8VMFeMtq3SiT1RL60qOYYNvHd7hLHzlsA6HsseIHdHqdJzhZZoYA3BFEU0AkGlrC1IjKvcDwv9Gx0bejRbkGAJDgJpha9ud7qdhOaVMYX7dR5rQ04pCGpl2rTK+Nee9kt1yXkoPcubu6HjaNCZIwW5GHIjFm+jG4BFkDHVgtyj44HMjJVtYHuyrgZJ/3NvFXq9xWhFWOBycAu++tsud7AeARwtuTG77u7pxHCraAxegow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g6T6ry8gLNLhzk7KGXX+PZp9HoW2yB21vtctb5KS9kE=;
 b=KxQTeZYTwFGFlcqoXBOAVwsd0mzDkEaAoc1lajy6KWMFJ71RUClxVDjZevoZX7/REYPybbg6d3QMhODaVPM1bdIbqNFh+1dg3emQQbvnHV9H6GKIG6Pn9Hj0vMilQUq7IIDo/K90OISHD1YoupxSBJC7BIEC6Mo3+/UUELB31GW/j3CCaEG5eF/pSUzxjmzVgg9pF9AAzqvuHo2yxYwiWBUzRS40o7HKGEK5cN1Zv1kr9AEzmMGyQv5vFd9m3J0q1cTHiqRj7YcFm98ElzytKp1dDnfBUfOkAi+WitwnJIRZ5T4YrvunC++RMP/Y+cggsLBAHQE3EXY0R1RohtxZZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV8PR12MB9336.namprd12.prod.outlook.com
 (2603:10b6:408:208::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:27:49 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:27:49 +0000
Date: Tue, 8 Dec 2026 09:27:47 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: Xu Yilun <yilun.xu@linux.intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"bp@alien8.de" <bp@alien8.de>, "hpa@zytor.com" <hpa@zytor.com>,
	"Hansen, Dave" <dave.hansen@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"nicolinc@nvidia.com" <nicolinc@nvidia.com>,
	"aik@amd.com" <aik@amd.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"Verma, Vishal L" <vishal.l.verma@intel.com>,
	"Tian, Kevin" <kevin.tian@intel.com>,
	"Peng, Chao P" <chao.p.peng@intel.com>
Subject: Re: [RFC PATCH 00/15] PCI/TSM: coco/tdx-guest: Implement TDX-Connect
 PCIe TDISP (phase2)
Message-ID: <20261208132747.GB139675@nvidia.com>
References: <20260924041032.1096569-1-zhenzhong.duan@intel.com>
 <de1262f3-4097-4aa0-bcee-0dad05ec5538@intel.com>
 <IA3PR11MB9136465096B2B1D5152C1E1C92422@IA3PR11MB9136.namprd11.prod.outlook.com>
 <f8102f9d-118a-4255-a332-11aabd47b7fe@intel.com>
 <aw1U5ujSeVQr0XbJ@yilunxu-OptiPlex-7050>
 <494288bc-2f54-4094-8076-ed94fefa3968@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <494288bc-2f54-4094-8076-ed94fefa3968@intel.com>
X-ClientProxiedBy: YT3PR01CA0089.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::20) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV8PR12MB9336:EE_
X-MS-Office365-Filtering-Correlation-Id: 995f5cd9-186f-446a-ee69-08df552f0d7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	2Q7rwdqS3LARvaayWW8pgsWMjnjWdyHs/HnQDYscmEq5t5vPxNli3L1nPxKNja99Rwl9jI6A+2r2O4PoRdJhcqHQpR1WkX3CNyDzAXYR/IXIheVIex6HcA8odW6dHHBCsZa/+bLKncAsb2vTJ/Eukx6QXyk4v2q0USSq+3vx69B/P52bJJv2eXkOWI9dm9DnrvOz5vc6/8l5IW/XB8LZTcN1CrOk28tZdv24RLZ0RKfYS6plhyHIskkbcYOyb44lfGW1CtXLGIXJHcguxt0uWSeLSqsvb198pyvIOl/9gM5iEBnLEYnyw/pUhO/nPAMsYdCyxCn3lg9gL1vO8lbT5vLz+xvMlT+hf+wb6mCx5LIDu94L/q8u/Xf5g3UrGlPFo6dhAgAnyfMf5cdyq264ysjaVJYAnK+SZA7OrO60CdwjUvVt4RuAWdrSAQRGxqeKyc8V0a8k6o0kdSM9mE4mkcumAgsN44PbvSNiuxAJwbmV1s9zsvVSlPWKpaSRxv57RLtOyFOen4cSD5lw5+wR1BmtN+xXJpvqR20xm9GhdPikdfe1YgdmphEeZIdgfOcaa09HZJrKw2Vc6Uuj4pviRgdj3hZe9cYe+Rz9EhpupDei1llEUAPnyROz/exkSbPEOvDIp5VmkOsSZa8/YiQPPZa2/rr2GqlT8/oNCk3L7vg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YnSdvnYyzeMYqdHJcTuj4t1tPDGKWiexRq0uVj2+tcCLb2CXHoz5D0Q/x0on?=
 =?us-ascii?Q?EmVx+Z3g0tB+oEst1OvjfVLKvkHAtWn2s1Jnww5CTlyuzghlTANawf0PcwoK?=
 =?us-ascii?Q?LCMKilD+VzO/465xS83WJE4RjBITXDsFmyA2OghJxoF+i59kbMynj5LCU/f4?=
 =?us-ascii?Q?B3zCDVa6PEiCnhO2+WY+haBJJTXiPTIZgc1mdqE6+oqXT4YuHvQ9OB4O66nr?=
 =?us-ascii?Q?ED2Le4MS+2F99mwl+LR5lmGxGwiCHJUokjAkjU57LZHFEH3PXnWzZkjdLb+p?=
 =?us-ascii?Q?MKvb1o31M7+9SbCL4nsUSeInyd7oi5YJhRuc7TPnAklXvsWzcojWJIuvcAw6?=
 =?us-ascii?Q?FrUdZ1lLN9FrqR9IXZry6J4fvSCF6bQKK5vylUlbVg7YB6VAzz8eVGvKO8UG?=
 =?us-ascii?Q?ArZJfjMEiVX25t0r2u5N4Psivtby8uspCp2VHH4zsSNLVakIaQs6JeGe9en5?=
 =?us-ascii?Q?i8FVLrkUtjWrjcdBR+lYyPnNccFIC3atM0kcGwuSNz6UTZzrzc7q09jOzgtR?=
 =?us-ascii?Q?0mvS3gw87yx/OimFzLSSxG7C0xij9E7lsozzjxgxQh+SgqaD+EL5aQ1Kyb9v?=
 =?us-ascii?Q?Ad7Mm0Kgu+tV9DY0tKpCC9RziZuqe4cLyZED4UCSCCgXeDPPTp/AK1kqvZBB?=
 =?us-ascii?Q?fpye97moXitc+N3VaHhulD/VYSCqvptuz6ul9uOcoqRI01tjEDxZzTW5WuXA?=
 =?us-ascii?Q?Y6NXrPqPK5jTwiE9pgVvoTtpSobOMz2p54f4ujonnMWa+GCIKYV/AmeSZha4?=
 =?us-ascii?Q?ddM4jAQg8Loz6TveHaDTuItVnoWlCmGL0Ltf1oIcm/xpMYInwnmHGlRr1AyM?=
 =?us-ascii?Q?MmiM9wvwlpuLrFtvhJc4iR+xBGsl5IMbFSs6dXTnxvzTgxCuwPihIOcXCpwQ?=
 =?us-ascii?Q?rNq1iDjPklB8E2buYyzkoTh/093M41O96GoMSX+6lqogHRcGgZtUofCGbIa4?=
 =?us-ascii?Q?aiyCxJ3EkmajxTKADna1dfd8ajPg/iYkTEgNqTqcbCniEwlU/H19sdmHCaLT?=
 =?us-ascii?Q?mRGGvTDDG/Vom57GWbtOqTNVpdJ6QWIBrSdYeR9AybvhrBMUyVWaO32fXaPL?=
 =?us-ascii?Q?I/PJLYYg/6Joi5mss+9XCcPg+BwVSh8aSgQwIlQ0B7zJRI0lDXSpxOzdcs19?=
 =?us-ascii?Q?SqUcoQYLv0WqtnUthd6wedJfgVPuM8978Nzbz7AZuL1Ic4aps0hHKGw3hTkp?=
 =?us-ascii?Q?MVf88TsRFVeXP/UEP2VcD55SRdScitUnv0GE6uOTwTlP5S78aGM+SMEl2Aql?=
 =?us-ascii?Q?ZidClxnrUm85MIMeRs+eE1ylzRFxg0GhDno0zfbnsh5FZyHGyHUtIi/fEYoz?=
 =?us-ascii?Q?O4ot7NQ+r1NIbWywkKnW6ZesBoiSKG6kXrAQbO+EXE8adcUjng3aQKV2tS6T?=
 =?us-ascii?Q?OsbFnhvPI74z5cJUMPF2vI1QiqpylehheOd4jbruoNgJ8xN2GHZsVTrvmumv?=
 =?us-ascii?Q?+8ijcmUoWRPk9Mg9r7iVMZMxR2gIB4mwJ4bfb8eu3qBxiV7l1AHVI26xDgQ5?=
 =?us-ascii?Q?r6hcn948yrwrtnEEPj5ZNCglgK0wgPn7Akl7dUUo+Z2zhQo7qsxG+klSJGaG?=
 =?us-ascii?Q?3wG4+01ye74+/ydkc700n0dUxgJIWhUQB6HRAtsVq4BtIuj6IRqMNAub2uVX?=
 =?us-ascii?Q?JD9yIRG+KgbYzg8118TSPijEvpVbkETM+7FZf3nsgamleJT4OBLvNxTzv3cG?=
 =?us-ascii?Q?GkHjYENTjPcv1Al7zqu1kFgX0pk4OzMs6anZ63H/DmFHXx7k?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 995f5cd9-186f-446a-ee69-08df552f0d7e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:27:48.9403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: le+U7yFTEtkeYSawHvTTxUUy6ITO69TdX6wZmAzWtWvAxHeoKQ54ye7xuTJ1sKXe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9336

On Tue, Dec 08, 2026 at 02:28:50PM +0800, Xiaoyao Li wrote:

> Drop the ASSIGNED state sounds good to me. This provides more flexibility to
> software implementation.
> 
> So the new proposal is, drop the ASSIGNED state of TDI and
> TDG.TDI.RD(GET_BIND_SESSION_ID) on longer advances the state machine but only
> returns the BIND SESSION ID. And it is guest's responsibility to read BIND
> SESSION ID as early as possible (or before the attestation), to catch the case
> where host VMM rebind a new TDI after previous attestation.

There will be a mechanism to get a cookie at locked and carry it to
run. The guest TSM should use this cookie to guarentee there is no
bind/unbind attack.

The host TSM should use it to ensure the SPDM session wasn't
restarted.

Once in run there should be another command to activate and
de-activate T=1 DMA.

Jason
