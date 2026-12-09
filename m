Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822517;
	b=3z32zamw91UBUGZFv6rkzTR94gCO7fbpQcrPW/oVVdWOOaKnyts56YSGxRCAwqFHHUvp
	 +LFjldD7mk2X9x2n0KwEAFNEPEJiAoM9DeBb35pDiOc/sQli2tBgUqcKTh/YWWlzhDw4G
	 pjwGydsBQDizDn4kT0envzTzZrY315yilPbIG/HXQNdGtbVyDtvytvJM4cMzLokVRU915
	 HjDbTvhCtEdW9QiUwvoqJC4knhH+FvO/Riheg6x92sjOKB2F4vTYv611LZ1WuMOzf3xRz
	 LHJ9qPF8veebkyHi/JlG0hCwJiGGVrbuXZWEBduTT0fsv8d8wieOJMrF79zVkLtR+sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822517;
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
	bh=L1mnTzKWkdBZO62vklLjnhu5ohJ2e7V00XyMSDnw04c=;
	b=ZxHiYnR4UdfJOE548g+58Qus+Cr6J6mu6mXZWjihgKd5gzw/gk/RMoojlB8Hu3Ax/56a
	 Y9oedgKPQcQjwnab5nbr1LK0K29nh0jUkgiAdifQ6gclEc8A2snIoIcTGVJ963nQps82Y
	 yte5KCZk7FN7Jwxxh7X8sDqmGbjVDFenfPX7i9F2LiYxSyHTZLkLbUljMb2pkOKPBT6QV
	 xcM0yQUpJMwJCIL3xH9zctdhhjnWPqd31IU4+r5+g0ll/168QtVg2YPx8PkRCZM5HyM+U
	 eTRSYjJxKxEimGE4JZBjWU9NQHm8AD1j4s58+iK3ouu55zfl3zf6P6o+FHNDqPKVOrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Mn7ngniE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.48
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012048.outbound.protection.outlook.com [40.107.200.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD66606A32D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 13:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Mn7ngniE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nvkA66BoEKCZm1greIam1Gj7jAQrApCSpK/+ZBlXjfVYrsOH9yUSJE6xZSHZ1UmfP0v/hBBRHi/rK4Uuz6y3GG3lD4eDNYct6ZROp/Mpm1Svo7LTzy5fMlP2SboV0nCHvEx3XR+VwHIKMfHD/iCM49TXjOHQrlFpvUWYAEI9ggMgJ/VkH+NATnF0ZSPs7MI14V82+P+TS0kv40kaSbfxNYWwPkYOqmRwVKQIucOqxive7FXayKMMb3M8Y9P0mx1tCABS2VrEkB4ufFiSEDjgIsuTAvGj+9HpOjLt7gC9vUgBqMPlLO4PXaF10CLhNptya4JcYLjGaF8EnVAi/ptSaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L1mnTzKWkdBZO62vklLjnhu5ohJ2e7V00XyMSDnw04c=;
 b=RPisArM17QIUDlAdcVnnZEtQIk0tQVWjBeQjvrVMqMQ1VsKX+1fj3Xt7MgN293NbhFu3H9RPniRsijwfEGXuPoqFZmwXsOd4R/AxMGdwT5Tuiyr5ku9opSR7PAACLcs2AQfv7fcKVnj5sGxfVSO1WUrbdSQJcqkVyHbo6y5J+xEwBFyH2cWWhOJD1LazGUvacatmuLYEEzvOF/GrpXa0Snp/HC6mUAT9I5ez9PtgfruLOKddB25Y3YrwXg9uBlU7BZgv7h5qio31weVjmyO7DWYBXPyt4dE61nhfKVTLYBWvXHL94CXTck1/qAc5qKL94L4cPbk3UHQcLkL9C6er/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L1mnTzKWkdBZO62vklLjnhu5ohJ2e7V00XyMSDnw04c=;
 b=Mn7ngniECOITfU8vZIjjrDQILmTorDEa1iRoFMk3Pz0HRYtquQTAZVlMWIs29NvJrkZ5CXU3HNbbvK7aVO0h3e/e8T4mUQxi1NQ6pqBZ/hZB5zXMr+wx/XQG/0oOQFjcvZcxbDdG9FWKTgOeDMk1Rraom+ufYdZlHPT8tiDvA4ONX06DPapiJpTwBb+ZBDZSKRThIp0K4TaxC7D0+FkG07vy8N/IqwNK8CcKhKfaw8DM5L8mC20gMdTDspKWrGVyMu/u34L1gbCvh2hw38do13uAs0UAer2TcKBNIIrc+Chhd97x/cedHUX2mEvmvmHCDPZqrLUCNcpO//GUdhKY5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW4PR12MB6997.namprd12.prod.outlook.com
 (2603:10b6:303:20a::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:21:47 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:21:47 +0000
Date: Wed, 9 Dec 2026 09:21:46 -0400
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
Message-ID: <20261209132146.GK139675@nvidia.com>
References: <20260924041032.1096569-1-zhenzhong.duan@intel.com>
 <de1262f3-4097-4aa0-bcee-0dad05ec5538@intel.com>
 <IA3PR11MB9136465096B2B1D5152C1E1C92422@IA3PR11MB9136.namprd11.prod.outlook.com>
 <f8102f9d-118a-4255-a332-11aabd47b7fe@intel.com>
 <aw1U5ujSeVQr0XbJ@yilunxu-OptiPlex-7050>
 <494288bc-2f54-4094-8076-ed94fefa3968@intel.com>
 <20261208132747.GB139675@nvidia.com>
 <35378e8b-c7ac-4af0-9369-98c9008044c8@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <35378e8b-c7ac-4af0-9369-98c9008044c8@intel.com>
X-ClientProxiedBy: YT4PR01CA0146.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ac::14) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW4PR12MB6997:EE_
X-MS-Office365-Filtering-Correlation-Id: 44785ef6-2685-4f49-1411-08df55f7609d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	boi0fKtinV6YDw5rV6eGbuDy9935dCI6L7R1NubflFXstZFwycUG0gKz5s/+TfMzh2TAVJUgPD9yPM/gx/7DQeVoCfuk0BB+QSLEZRo84x+edZdz36LOmZrGV8Nq9EaIR8pR0PEJFDUVlln+WtcxO46DnZnMNzgwdunb1aIjRq37Dl6N4daX1bO6loU7TuavDYSBVnhOOLAOTEkLXZULWCgpnvDD5ULMWURvvKfDpS7MB7RYuhBFvB9qtSOngUi6a+q32n1ObJCNgMBZI2zLZIWr1gd0HhaPjsO2wR0zmj81SPieApAKdUWi29Kv3WQYvV6YXQ2mM6PQtYpu43XTf0S192uNTi3qmZoj1BHDfuxB4tJrl+UItuuovb5E0plVb56sAunKTqlV1vpxxJsNggT3toZHB7VEybnK1pCF/Ru9jTJtRM37PDXvHNaurfKn+4Wn56SiVEPSnLqdTMFg75Xji764JGjMkeIrO7ww+1HTO5Q2sh6iy+XDM4UTxXPW3wU91wOlFl/h1OHoB6IYTQUGwvBfris8ADj+9KLBe+XnU3lG6NCahmC7PjUeHxc+EVfPKGELQTtsV3RWnhBwPMkDivGQviuXGqgbLf9UL9rCTsshT8vvVdbVh3cD7oU50ypsM5JQCd+eyYdgZR73I92lIlbhMn/E40Y5F3JClCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/8RNhy2jAcKn/SUMR2HT6P/x6ufOxRTP2k6cxtd+/MGkVZVK/8kuTY955SD6?=
 =?us-ascii?Q?ZBiJJSwkVRB0+hWfNWTapTZNzDItb5YiLZ69H3O3k6Bc9xEeLFgUTHf/lEtp?=
 =?us-ascii?Q?TUp9ntLGcjfyBd1QlYtkYvk7pgH+EkpHewUD0X/sA0mPu5jaMlFs4Q7kRMZj?=
 =?us-ascii?Q?+S5o7lYKkAjamAejPXLXQHpRBuYUmmj9tgLi/aDRVkM8bthUYDkuVfHagmwe?=
 =?us-ascii?Q?H8oVcwTfz+X9GVHZ3SyPa2IPx18SrV1+OvKdR+sNeHQ4m02ZAyZ30fXeR3aY?=
 =?us-ascii?Q?ME8MaLSSuWb3LohUtTb5apU+PixWrz+wyttDieKO5z9D7NGDHZNZYWyBMHG+?=
 =?us-ascii?Q?yRHnGXd/NmbZQcdjKqrO/36Ohxxr2IThPwK9BNV5+nCW69B5/MGDJqzx5gSi?=
 =?us-ascii?Q?mGhsQIunfiISAtYOv5hRw4O4cDF5v3YasF2PtygHho7/UuHOy+Bi73Rw5XrE?=
 =?us-ascii?Q?kUw9ID/5GugXU+oXE2627c+nwQOU8ebyTSWQtMSl3zUbCS6aBnxaVLf6xMpm?=
 =?us-ascii?Q?wG4KRvd8wJV8QU/tHqt2qhgK1AKjyWjyaaq0VTQ+pQ79dVCizTPuWK6rmj0R?=
 =?us-ascii?Q?x49mQwvIDkXJ5AUFVto+Zt1iPoYPy/+X9SGKcrZoUOROd6q8HlZa1eDT2P+p?=
 =?us-ascii?Q?JniSRiJHJjXeHJgE1GyedHvfpgbUSe58IFs+6JwCZ9CZduNQezO3k5XeTdQo?=
 =?us-ascii?Q?B2n73KmWUiDZtZD/czirrCxL7F6uu7cHmnTH22MxKka0YBsOidi5rP2Ec5o8?=
 =?us-ascii?Q?uUg1WnGRjTilN6YmGZjariLTThWKejn5yx65Nj3ukKo49zHLV75/O+rJdNw8?=
 =?us-ascii?Q?XB7V737WfISWes5D+HQZtS2SbXF8HX3hHROCbYrsQMiMEKmzQqsb2n1SS8s4?=
 =?us-ascii?Q?ptojMwN5XDDa+OrP4fBlfrZ53pFabuH/JyagZPiu2KuMDlF3wNFw8N0VTWBb?=
 =?us-ascii?Q?0SQ+37dCquIovljtQlitU8QDIKvBzwQHYwzVUVZj72/4QPwNYCrTe4EqA17k?=
 =?us-ascii?Q?Rx+5xBcdv1LC3ChCOR4sLcnlkTKXbHN3yQ7bUe+T5KSwFB65CuIyLy3WxCv2?=
 =?us-ascii?Q?n5WnPT5pqQg9di9govgR3Wng7WmZQbj19y8dC/x/mMcQ5NRCdiQc+g6FmLXA?=
 =?us-ascii?Q?zCiJNb7sxc2e85waX1PRVpBQrglLKCU5YJmVy7PHuw75zB54e9YyiN/UnMSq?=
 =?us-ascii?Q?ziAq7/i+oKsJ60NuLiAogxNGJkR6/pSQPKkD1EbzwP5goy0UilnxdWIl2znB?=
 =?us-ascii?Q?9Pyi2GoqyOYEFTP/PBwtSNNuC50uZxnjY5jOtkI8vZylMGkwPz862NmtswoR?=
 =?us-ascii?Q?2DZ1dSb+arAs3ghXftwKzwbpEbGKJqQJ3yMiQLRHo1OrryF0RFX7es3ZvE/T?=
 =?us-ascii?Q?4712B4rGzLfPmhMGEH9lbhdL6sWQDutr7PqEO2mDe3rjtvyWQYeRSlx1R29l?=
 =?us-ascii?Q?xciMNc4LMBrAj/0e5dg5dVTxyrk8xSKU/esuksy0kB6IJTLCXcUVqOgaWOkO?=
 =?us-ascii?Q?nVkAjCeMTuQJrtHRDpjxByo9Qzn7uxwxgoRs75L+cX3Qxxkz9yXnbuaS+hqW?=
 =?us-ascii?Q?NxY5Xvh6x+9uy5pOTCoOXETtJ2tVNwLUU4zVOWD/6f+uQWC8Q9IyGmpLwEFW?=
 =?us-ascii?Q?NsB54Fv/6rJQNDDi9jIsv6DV0QqawayqBbHJVahBMJ8hy5jsJrXOcIToEBXk?=
 =?us-ascii?Q?iXp4HnIf7kWs6I+sst7VaLuVxEucxrcvQj2KzwoNVQKdxDDc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44785ef6-2685-4f49-1411-08df55f7609d
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:21:47.7055
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m5id0B73L6YOAPBDL0GSbJkabdfhQQHbW7rPOVlT6wqWAroehoRxhX/G2PLeTVKI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6997

On Wed, Dec 09, 2026 at 07:19:12PM +0800, Xiaoyao Li wrote:
> On 12/8/2026 9:27 PM, Jason Gunthorpe wrote:
> > On Tue, Dec 08, 2026 at 02:28:50PM +0800, Xiaoyao Li wrote:
> > 
> >> Drop the ASSIGNED state sounds good to me. This provides more flexibility to
> >> software implementation.
> >>
> >> So the new proposal is, drop the ASSIGNED state of TDI and
> >> TDG.TDI.RD(GET_BIND_SESSION_ID) on longer advances the state machine but only
> >> returns the BIND SESSION ID. And it is guest's responsibility to read BIND
> >> SESSION ID as early as possible (or before the attestation), to catch the case
> >> where host VMM rebind a new TDI after previous attestation.
> > 
> > There will be a mechanism to get a cookie at locked and carry it to
> > run. The guest TSM should use this cookie to guarentee there is no
> > bind/unbind attack.
> 
> yeah. The BIND_SESSION_ID is exactly the cookie.
> 
> > The host TSM should use it to ensure the SPDM session wasn't
> > restarted.
> 
> I'm a bit confused here. The host TSM ensures it for who? for host itself or for
> the guest?

For itself when it sets up the link ide the first time. We still need
to ensure the SPDM session we activate link ide for is the same
contious session that we fetched certificates and measuremnts on.

Jason
