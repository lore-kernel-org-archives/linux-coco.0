Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796827496;
	b=5QKszpQ9WCi4+oCdVUstlvuhEhPRKj1nL+fLZXVi819BazTsbrAH20nBtm6w8CCM3GiR
	 OPOKhji6zU1y4+Ly0yQa9LjRIGZmzn5ACdfvb8ne/agKps6W4KhRxciLaOlrP/HVcArm+
	 Eov+u7ZFN8mw5e6cWNJtb5Wxbt/Jq/kt3rNi4lZ4OomU/rgWdf+rvEUe0nPWvip56ICut
	 7Uuv9Ub9CI5096x8mYD7Lk4eLITL1lckWZ2NqxBbR1QF/mgjC6KeiX3GMHxerRs+2GnLD
	 pvnRg8Zgkley2goKCTDCg2c6eFO0X8OR6ROWzbgUa+YTSZtkC+xCCm6IRC24TftxOZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827496;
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
	bh=2LTeg2CsQyyl64tcqNf85Mq5mn4PO8RmJiBdQzte2jM=;
	b=i9NQRT5TErbpO2fIITtfFHUhKFIi/emBztAwwD2LVR0hE8H4YoyhPzE1q4Uol00sZl/m
	 BGnOLgNKfSWCxTfxH3IQBLqgUYAr7ZoFVMrThZCpJQ63TDRaqN4ejSiAPeObI0stO2f2S
	 TEb/u9vAxjcMbSYCX/btYZ2lQmNKw0i+eWDdkjcYTciZuiI6P4zDhv2dO3F1oqPSt8o1B
	 YREKRpqjxFUHybDs4jrE2TlQMenlDwEJH4w9xS9nQdXU+08rcUp0sX5poOokVoGhNEnpW
	 FQ3AEfEUWbAMN8RwxeOJTp+IR61eJ5A6fiyKIUGeKc8O8TSL6oYrtwL4HJozTULSqyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oRdrRzK0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.6
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011006.outbound.protection.outlook.com [52.101.52.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCBA606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oRdrRzK0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sbArqZ6DwaQp7pAjYQEF9SHz6u23fIBwXnT7mj82zsu+dRYaHEAvXWuaKs3sbcoJ1e/9/EaCeH6yOA6s5b6EUR6bffDHve+igRp8Rf1UAs+cfEoKVQyqgfX6PRrQl+jhmKXqukYmAHTxYZYZjL2Auf7Afc+jjVvUNzFMJzlFs/SRU9trzRzBQ4+S1KdqAUw2y95gWd/zL5934iBxhWf1N7PrvzTDHwCEouPcduLEKMAHlsR31ewuGDSKS40ru5U4tpPEtdCi3XxNfxz1aV1AYzzZfkJ8KqxFzOC/16YAbqziL/ZIoIM131cus/qKG6jSH6CTLOaOa0xpnP1FSGWB0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2LTeg2CsQyyl64tcqNf85Mq5mn4PO8RmJiBdQzte2jM=;
 b=UA8hFjb5yGa+Ucs68KGs11jGqj59pSrTRwjfbsEzN9hMfZitUrfYKb/mu7bIOKcTEUpyk9p6xaSFGwNppUX0UcoHjMfR3c6e9HH5DyHsWv6N7wT3KuqA2YR5Dy9/HUh00Ol+qD+0eeGU50GLQAn3JwsFEGclVA1E/t2wVUpdAeqfxE1N6yxVCUBXpMkVsQjV8tVuuWHdhHKVqBkOujE4PybN3SMBuzd4grY2clI9iMQTSUZLWqPvAi7hghutaHL/JKrOpW9p8bnqG93MktVGaAphPFdB1xAX0KxIAuX9bYLUuuPqwXqhp2Tft/42kpIKzKewKJxLwnjEnLgmHk/zaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2LTeg2CsQyyl64tcqNf85Mq5mn4PO8RmJiBdQzte2jM=;
 b=oRdrRzK05osF+p5MOCPg9BFAz7GkiJW0kFJWE2CdOJ8PO+FJwIOWKzmnfCFUsuCeHOAFo5nAIjAuc7P6DNBpLOZtke3jW0Jx8DG3Bpmc5x6p8XzKDpw1EzUr/XibO3NZbdWQ3GP9KR3K2Lzlp2o1ovYjxNej2RPwST1HX04ufL4LZWK4439H1P8vvm59ILPjM8a2UF8ipE1vB/KnyDtfBPxuy42UcYjfLeLEfiPsoP/uU/VF3koFuILq0fxbnnLkQTYfy9Wq/xIwytsTcoAprszfZn6a+bPk+QUbiPbCcvySk7zyxoepcv+6oXjXdb3zwXEOL9EyCYEMvDBnvasF2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB6577.namprd12.prod.outlook.com
 (2603:10b6:208:3a3::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:44:47 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:44:47 +0000
Date: Wed, 9 Dec 2026 10:44:46 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Lukas Wunner <lukas@wunner.de>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH 1/2] MAINTAINERS: Update TSM file coverage and repository
Message-ID: <20261209144446.GR139675@nvidia.com>
References: <20261116075420.76205-1-aneesh.kumar@kernel.org>
 <d3ddb1a9-51d5-474c-8dd1-b52865b880ba@amd.com>
 <yq5a4id5bec9.fsf@kernel.org>
 <2a158114-4d2d-453d-9d3f-e84795766ebc@amd.com>
 <20261202135705.GA868208@nvidia.com>
 <33ace785-744a-41f0-a386-7dcdc11adb72@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <33ace785-744a-41f0-a386-7dcdc11adb72@amd.com>
X-ClientProxiedBy: YT4P288CA0032.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d3::7) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB6577:EE_
X-MS-Office365-Filtering-Correlation-Id: 5918ef95-07f9-45ba-a10f-08df5602f89e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|22082099003|18002099003|10067099003|261026140227099003|56012099006|261009223027099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	AL0HjxV0R6x39T+ki5t1RDXrBSdDH+/eXycUqWdW939Ub9XXLoLnSMz9R7zuzfOZw0jaZw+mahRfViUxhV9ZJdBnI+eqevVQOWWpQ/4wVw3GkAuPo4S9fO8SjCIMunKAwHEq9IV+NpKuDYgCJxTFxf5frkU5i9/oti0sMqISeqguI2GMoCKekDMiQL0LOGiDxEpIJZetnKugocotNqT/24nn0r77Qt67rLk0wqZBylkvy4MQCC3SbcWUcTTJMb9Cjv5MZEUhJI1nXE0c/sDs5akzwOmMQULRzkiuWVm0XRNiVtCJtyHWG30ek3k1wi1B5HnpVnbiHVodTTXgSH+I/BYubF4TsLtT1kL6TDEDF3Saj6T4BJNeM2Z8d9x6JYCqmlYJTY7TBF9q8QxG/khTeRIuBLNqC4mPu65+WruwIo2i532YYYjGW7dGbwzYbsViM2R8iV/1ov9YYVqrj92XkoalmPqv8gWtWzNF9axeXPqbJk92PWO0z6RC/hthgkr7xwfOCg11IkY3hevsDqZ8MTiQSaF69wNLC6OiZaA51Mnv2fi1UZyr3F+HgO7K1ado9hJuORrmAiZIOyljWAPaaGi4B1RVPF+sEvcSyJoaAJk1GQMbAh4Rgq3EIjD649h6gYWbNRTmZkHboSfybFKqbbwgCt42mTYTvbSzQPm96hY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LE8CXGR78zCPYG5SDiprngXVScZfhkYJ+VPyUVzizolO124ZAxMv1NhSqkpa?=
 =?us-ascii?Q?iV+DGWxbmtYOGH/HLaZwPdD2FQY1DGdXu4QGD0fQ9K+24XEqRj6xtMic1pi7?=
 =?us-ascii?Q?RAXlNsAQQjgVDCG2vKIRvAN78cf7ltNFJ8cp+Dd7fNhRIteTW3xZiB4dZkbi?=
 =?us-ascii?Q?mv2QsD8IXb0hXgsFhhE/1eFNyIxjRMQ2y8+qXCtiM+IJkT7QRlBdWmyLTygG?=
 =?us-ascii?Q?kpHsJrQ6yUlVaUnGi3ZDv/9Wm5fYyL0X0Iqf3JC2MCZmc2VgepYTUlyDR+/e?=
 =?us-ascii?Q?CCecs/4RquwNPkSGkqKeB2+unDeEXcl22zIaLOScMFABbt+PvD293V0j64+S?=
 =?us-ascii?Q?8rcElfMpHUIviiL19okdBmMdyfSadYUchc5zFanyt8LbGuXE3R+8XUmto8OW?=
 =?us-ascii?Q?BSe3H7Ey5L3r5qkJLza1Xuo1N+z9qOgJ9jOvJy8Kd4S+uzCYc7mJ2qhTBdpz?=
 =?us-ascii?Q?yZ4MgP3IXDtSXmBlgIsmMokkgj8eJc5/kEKUeK8WhFdtdPKIhvQcPGP5kQW8?=
 =?us-ascii?Q?hjSuRxYvE5osHGPVJwRpttAJbnuBBw4JoUBrYcyKzZX45270ESJh+aUIH2Mf?=
 =?us-ascii?Q?qZyVW2mj5YFBTfKakiyXZ1z8ivXdmgDTjjU1wanYct2+QvAhXKbyiNabixQQ?=
 =?us-ascii?Q?gBBnyIS5AsJn/amP5equLvGc9XKKwhzQgbb7Od6PMaRUhk9WY1WwOEgGr1R/?=
 =?us-ascii?Q?luCdpsnhSx3O2f0zqODyu/pPo+Lr0rBHLAp285rR+0qE+uVtLOjLsBAJFiBt?=
 =?us-ascii?Q?aJISKcyftajXEMoabr/pyvjeQUl1TkZsWFduD76cvi2NUEovkHEikb9CysGk?=
 =?us-ascii?Q?mbkeScvHq8pyRB63Fig7kgisnUQp8Mu9h5T/vPZdeWMG7Rh184dk7MNwcQrm?=
 =?us-ascii?Q?j3G3/NXhXWs9+jkFEcTIEc8y4IGHjWvqO8+nWjz2yD0aPwJ80QlWFogaF/Aw?=
 =?us-ascii?Q?GyHHVLKsaHWFou486Q6jU3ZmyxMMnlDeI8vLfovO4mMYcHHtrzmTXYdj1MLi?=
 =?us-ascii?Q?2Md0cIYz7kX6T/yJkbzcBt/uIHbVyGuz/vQpC+GU8SIOfiL7ZM9mc8lU2Xs4?=
 =?us-ascii?Q?AxWomv0dhvkOi0TeQXkTB4Xgk44jkXUmsxwYjfBYei8U2QuBtp/GCLs8pMSe?=
 =?us-ascii?Q?le4WJ1s3CDDQ1yeEz/mBdyp1hyxt176WRjhnq74r/L+lU36Cd9M3dReFyiIX?=
 =?us-ascii?Q?q/PxH5ZsfgYJw0f2d4LdPhLJTqa6vmSp1vNcYyXxipyBGnEpPHAaL77PVTUV?=
 =?us-ascii?Q?ndi/JXMYVVAdLDZ3wVGlGyuWyOCtzUyxEbNkDTfzncjXCRvCdl2Z/9yTU0XU?=
 =?us-ascii?Q?RnO/iiBirZW4TIQKn8SlrpIKphnIgs5B4uZ+RSFTOk1sATdiEddTZOTvHIcB?=
 =?us-ascii?Q?1rRQTU/zgdMSxzZlCDDKKqWhyCDcy8870LodX+UV4S7pxa1BrHCiWbLNXF/H?=
 =?us-ascii?Q?KJA5tOJWKMNLZbtAsD4YUggojh+F/KOLwELALrMJIRhVvfdsTVZEJj8Zkyf9?=
 =?us-ascii?Q?tJErGDXn/v2UldWyQR2EG8EXkLNt1xgd1HInbA1oIk/XzsfytjVb/edmOPci?=
 =?us-ascii?Q?TupBioTYxmn/dOJBrJRt7m+SXP++tRZYvF+cJKZZBQPXPa9FKLn+GIsXtdBx?=
 =?us-ascii?Q?+QtwXLwkj/lJSddo4zlM3JU/b9NBwGLV7BATthphMY0y10UEp/Yu77R0x5bd?=
 =?us-ascii?Q?kVNYJqIJGKUkx5eQiQpNvGsOegfrBnDsgoujl95l3YmImRRw?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5918ef95-07f9-45ba-a10f-08df5602f89e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:44:47.1996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ay+xxQMgAra3dFa1mDavYXKDO3tBtwE+1mG/WFqcXINfCvSfDvdiwWeVlvCLR/Vm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6577

On Wed, Dec 09, 2026 at 07:28:07PM +1100, Alexey Kardashevskiy wrote:
> 
> 
> On 3/12/26 00:57, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 04:23:32PM +1100, Alexey Kardashevskiy wrote:
> > > On 25/11/26 17:43, Aneesh Kumar K.V wrote:
> > > > Alexey Kardashevskiy <aik@amd.com> writes:
> > > > 
> > > > > On 16/11/26 18:54, Aneesh Kumar K.V (Arm) wrote:
> > > > > > Add drivers/virt/coco/tsm-core.c and git repository to the TSM entry.
> > > > > > 
> > > > > > Cc: Alexey Kardashevskiy <aik@amd.com>
> > > > > > Cc: Jason Gunthorpe <jgg@nvidia.com>
> > > > > > Cc: Lukas Wunner <lukas@wunner.de>
> > > > > > Cc: linux-coco@lists.linux.dev
> > > > > > Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > > > > > ---
> > > > > >     MAINTAINERS | 2 ++
> > > > > >     1 file changed, 2 insertions(+)
> > > > > > 
> > > > > > diff --git a/MAINTAINERS b/MAINTAINERS
> > > > > > index ccbcdc0799b9..720fe907885b 100644
> > > > > > --- a/MAINTAINERS
> > > > > > +++ b/MAINTAINERS
> > > > > > @@ -28545,11 +28545,13 @@ M:	Jason Gunthorpe <jgg@nvidia.com>
> > > > > >     R:	Lukas Wunner <lukas@wunner.de>
> > > > > >     L:	linux-coco@lists.linux.dev
> > > > > >     S:	Maintained
> > > > > > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
> > > > > >     F:	Documentation/ABI/testing/configfs-tsm-report
> > > > > >     F:	Documentation/driver-api/coco/
> > > > > >     F:	Documentation/driver-api/pci/tsm.rst
> > > > > >     F:	drivers/pci/tsm.c
> > > > > >     F:	drivers/virt/coco/guest/
> > > > > > +F:	drivers/virt/coco/tsm-core.c
> > > > > >     F:	include/linux/*tsm*.h
> > > > > >     F:	samples/tsm-mr/
> > > > > 
> > > > > 
> > > > > I wonder if we can/should also do this now?
> > > > > 
> > > > > +F:     drivers/crypto/ccp/sev-dev-tsm.c
> > > > > +F:     drivers/crypto/ccp/sev-dev-tio.*
> > > > > 
> > > > 
> > > > I guess we need an Acked-by from the crypto maintainers before I can add
> > > > this in the next iteration of the patch?
> > > 
> > > We need, and I've trying to reach out to them but no luck so far :-/
> > 
> > And yet the patch is already merged ?
> 
> sorry for my ignorance, I thought it is only _merged_ when it is merged by Linus (now I know).
> 
> > Oh well, I think it will be temporary, I want you to move that code
> > out of drivers/crypto as soon as we have better places to put it.
> > 
> > Half will go in drivers/attestation/amd/??? and half will go in
> > drivers/???/tsm/amd/??? I guess.
> 
> Is not drivers/???/tsm/amd what lives in drivers/crypto/ccp?
> > Move is probably the wrong word, delete and completely rewrite :(
> 
> I got a WIP tree at https://github.com/aik/linux/commits/tsm-next-wip/ with everything in it and attempted to move TIO to drivers/attestation/amd/host:
> 
> https://github.com/aik/linux/commit/8fed54ea2d24dde5b1fb0232cfb41be4413cc534
> 
> and that tree adds drivers/attestation/amd/guest as well.

You should base it on my series here, not Jiri's:

https://lore.kernel.org/all/0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com/

Since it makes the directory and kconfig. I hope we will pick it up
this cycle so we can get things moving.

The file name should be more like amd/tio-host.c ?

Maybe some prep patches so the rename is just a rename?

Do you need to split the tsm driver out as well during this process?

You probably should use an aux device instead of hardwiring
things. psp can fork off a TSM child device which binds the TSM driver
which creates the attestation device?

Jason
