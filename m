Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797897072;
	b=4nplXGLEVgvWanbD2h7mqx1eegaSbFw4pdZcqrR4dCOCMwMvzCkOy/7tBo+UulGJuHEr
	 +NzX15rS8HcQsMIjQcYIgYUJ3EhocAuk34VSc3Px2AdaX8j5pTATImBDftJfOlx/htiM4
	 Erbjy7Mmh/qQsDIxzffCZZZT93XuJXK+cvXrJyTR6d/MW8vIWvtlYb3+GAeSFD/CiH8pa
	 u5d4T51er07EhkSe6h9E1eheRZfiVWPscAY6InU77Ewb1x0LzOJLLB4mwQNcmm8OiDNh4
	 KrfjQMULeeYqdbe3Sscp4J4gYwUBNGHoj4c8QvYxlWkb8mQ8qX/Eb2J48U79nbkD7cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897072;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Content-Type:Content-Disposition:X-ClientProxiedBy:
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
	bh=GsTTyE79cNFepNYtQszJK8ymz0FmAxZS08MGSgzoESc=;
	b=aZB3j94SJSueJ4rsvdob1yyggx48hXdaRX3a2ocpxACrTmj2q5S7xdoMn8813frCVQj8
	 imH2lu+Xw6KfkpQmY+ggqgOtvJdHlJ6k1hkNSGRUR8FNl05FP8GnGwf32MVC6WDFkbVcH
	 4+CdzsOndm7lsJp1aEGbHOGkd4hxd3Yipvh1iNHzAxUD8mu8PF3Kq2TSPI2RKqpTiX684
	 cHxXg8Bhbq0dgNhGhwfHDpHt82RaPONvjONRpFdZ3nn5dQoNUy2BueN46oq0kjQX0oRlF
	 6rEigbt4H+hDFr/G24OQNKcKKjJ2iOPl2/bpndiPBnMPhLpAHkUYIK6UzKaG0NKGvhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hVf9vdhy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.33
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013033.outbound.protection.outlook.com [40.93.196.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13676606A336
	for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 23:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13676606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hVf9vdhy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nOg20uamBBP1DvMvLTaZ+aqDktihW26DhhPunJm54LMvh4gVXSJ5xJTkPT3oNMuLB+nsjVzi4gYH8RxEsAjp1J2fipKZXgW9KvDQA7GETxtArcL7Goojh0nh9/yGngV6i4+rAafbKcoyYwm84dvoX/WpTec5WYrvBemqq1ixSIE6rcujjLZwtxSGHKL3j52CqPWjIl+ewgqT7x2BaDXDglKGF/aFcJnvpsZVGrzgcanXXwYTDpLCnX0nLsRe06jwndD7ZtAVO1Fpm+XWAg5CDXFQqRzcUTMf0jWUYDzdZYpIu2Pp7gNswPzikDbGmIdwm0MgIGT0iWSOBvQIHqGLMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GsTTyE79cNFepNYtQszJK8ymz0FmAxZS08MGSgzoESc=;
 b=Ia2rwyi0k2lXdoZUOPK1HyU3Lviw5F4fiS5AgjSTnURJb+Ea3EC7sKPXAk+9VeKW/TbJDytBkHN8ym9Q0AJhOvXUrpoZKUFzb8r/KaZ+Na9kVM5m09hDMTCFPSF9Gbv6R4X3drIqWwJIDl+CEy3FFu5/IwIMaYhT841oyzi1Nxf254j2o5K5wWMDAmsDilrr5HbDtpTijUDDBPS1WYDXQQVlMZXkimz1ZSPn322nX9TPEFJV2HC/qAZ6M517L+iFuYeKNTJLzOZSViAIkGwWJlePOhixm0NMH9dH3cTEhEZjW5o8GM1HWSTTn2UEi/JtMbjVYRjkMSqqcTvmwJGh2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GsTTyE79cNFepNYtQszJK8ymz0FmAxZS08MGSgzoESc=;
 b=hVf9vdhyCRmYiTMtzHeAghRcw+jO7WaRixoty7HE3RQMaQTiGfIprf8Dqwx2byV/0BdUCWALiJ0ot29wSCXqS68XfRD9IGz72B0iwNt4ZyefCyssh/cOOiBJn8kx/suapw2w9d1Dd7/jA9I7sNFF/sqJD897Jnp8ebpip7pboxuTuzaI3MNgpe2WBYMQsx2o+figDdFS9waoTTJk5FMGxi50OdcFYiiLjbCUMflSRGhbKkgHM2BJzcijS5HtXBTwuwp74eRF5KbIuXNe5nXAngQHPNZ8GdTgD6qGe87IcSzkHEHk19xi1gF76/WShzs4kIGlAW8uiIsyqqXScL6IqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS0PR12MB9421.namprd12.prod.outlook.com
 (2603:10b6:8:1a1::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 23:51:03 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:51:03 +0000
Date: Mon, 21 Dec 2026 19:51:02 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev
Subject: [GIT PULL] Please pull TSM subsystem changes
Message-ID: <20261221235102.GA401786@nvidia.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ljHaeKm3568bUqgv"
Content-Disposition: inline
X-ClientProxiedBy: YT4PR01CA0360.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fc::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS0PR12MB9421:EE_
X-MS-Office365-Filtering-Correlation-Id: f03e4568-db05-47b9-6638-08df5fbd45c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|6133799003|3023799007|18002099003|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261021135927099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Wo0yYv+1/zEPFdkIXVb6WGwyEOOWW//k9rQHntSzVHptF3BuvKJgNQjI/2zETOQKKsQ29rzkaJcBuYBatIqCy2X8iOe4oG7AqRKhZxMs8Ur6I0M0XypHpX+R3dlJ+C9iLW5hIU1vgBZkZOyKCTE1UBnigA3UzGXM/Hm8F7TztxdI5tY0F3zhF2/OuDwGSNarvQ8orhXwwzfl0eB60s0h1plabA0pS3zNApw+R8kdfZTKPuYe7EzxbstSRKsBOHGJpK0PzTHFNEaxy8uNPoOV47eP7gHfGByM31MAVu/KkCLofU7SVneTdyA1cQ16cYF6SaMjW5KcqchQm/Wt3+8T5gnQqXUDC5TPtUBMJZdR4e6zqw6pmuMxfXiiEUOXWp2DAGrhFCpjSz3jFF+Btxn2Xe+8GZEDCxKnr27VreeLp6Lbf5hpQ40FiCWm/OC8pm9xt1RSahYa26Cj/wsW9UMtbD8kUQGv86Nu4DZacqVsuSWDnRz2czyVEcRtCDGmWYblI/kJ8f67kLWrhTLKx8iIdKKn7Tq0njSuAbJtRO33DKukalsIwh4VWDfw6xCMdhXZsJJ8Rmpx7dk46sJ4AuJUFo0ULHmevFoaPzB6KWimNkHVluRWR12S0YgW2nsBAPZsnsL7OtgZksZRzLfPTj8JUFQ8UtjNFanorXD7rWhc3bs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?faTfpq5jyJg+1gQkPOMwKUug0KTvUGrSjWqC/jfDtMw+7uCFi/YnERJYi9s/?=
 =?us-ascii?Q?3GeCgQBpEAls3yO+ArGOVU3rJr4IdvmBio/AVFeFXNpmI4PqH4g0veQe3Mpn?=
 =?us-ascii?Q?hq9NkKp16PTEFw7uK9Eb4rTPWlRovnvPhTYlHjmHrxSULE2VHX/qL7zLvV3p?=
 =?us-ascii?Q?ROcTKyDn9dl6eXew2nQxH0B7eUjAaCP2gDS8Y0c55qTZWNFlkJkfoVXbmBML?=
 =?us-ascii?Q?D2zhiTNkPe87JIYg3ymdpY3DTnwvAbv4Bv4FQ/J4CMtSJHPT7pL+crglQX/C?=
 =?us-ascii?Q?KSkCr5w4RTv3SuphPPPGAe7w9PReCdrfRBrHLtIqRpFJucV6iZtFFVLXDOCD?=
 =?us-ascii?Q?Dkhn2+lwq+aESabqkvbq2m2r94yXP6nGQfm1X6v0ZpC540ldIlK6iaxcsBhJ?=
 =?us-ascii?Q?JwiqzjNAwRNnsr/TN/6FY+AbvBy9XcxtydcALJSX19or23pQ/gdtEyXjMU6s?=
 =?us-ascii?Q?CaYplqFMcdRhxNQe2BMZS7F3ViXzvV/CaRxX11nI02PNfObjf81WVI7UkLJI?=
 =?us-ascii?Q?0ijFFJCS2IyQ9TVfvzRLFgwpos8R5kc/yNXwmljSZ9AgMVNPu7bn9PzxqSCo?=
 =?us-ascii?Q?FsvbzsTMK4xejWuMQI8p5Xm/u15NnwX+kb1AOWZQV7j1Y2c7wEz8ulkTjIZk?=
 =?us-ascii?Q?FZa8v0zWzPIaxoxNgIqWkG8ITIXsejj+UvZVCa1uQcPpK4w92IzcDJ4xjmS2?=
 =?us-ascii?Q?Fw5LSFNrfIe3DHhY8UKmLlqSRKH1CcJkK1hSxnUadxku6rzYRxO6bciwn+LX?=
 =?us-ascii?Q?K6nSdnyKSTaglvAWO0ZGUFXKedf/Ez5MaNK4fQS0ctvzp4XpofCzJ30OKlkW?=
 =?us-ascii?Q?PWenI3S6QsqKADdWB9AO7h/ZMQCD2UcMJ6oibfEGfIbAAmPqyDpFOo/aeNYz?=
 =?us-ascii?Q?g4ZdvTRasPYMlI2GCayLoHaQZVK4FEKxrguFpK1VlY5hUGYe78KUI3DFcqmh?=
 =?us-ascii?Q?1CINtvvUSoubpmC1nEr/2kZCIFd3N9pxbBxVKfUga42Z8IZNFI07QemUCqMV?=
 =?us-ascii?Q?YaWJqLPcMuJyQJ0OYkH3svpAQ3tIC0dwDXH44EAI7f/eYT7Qnp6wxZ4UoWeH?=
 =?us-ascii?Q?SJ069Rpd0F2tNNF+5e/C6gwssCNnPVPpigcTuMe7H2JvWmQkfFPxLiGkgRNa?=
 =?us-ascii?Q?rx9d5kxjW79N/tKWfS0GfQCIGBoH55ef/3lh+3Ytk6FvMSCnRqMAMKkihj4Z?=
 =?us-ascii?Q?3kUWZvsCzdOqtvBdo4Ttj5E4xGAqKn4Auo2VP/e669M/tKzGZjYOXg2J+dIb?=
 =?us-ascii?Q?aMS3luBVMbHeS7SimqVTQ2wr5aeiP8uCiYrs/RW48n6HmunmuVJsv7hJRVq7?=
 =?us-ascii?Q?POxDh8mdExwME+fvMATcFCoE7UEVlaTJesFySnSLFu2Cjp18lFsa17J5E6Yq?=
 =?us-ascii?Q?FpVO7U+ZrXw8WC6BGd6vQfWnAObY5dPlWZuxyDmpSTwVEQWLb4RveZrFhX7c?=
 =?us-ascii?Q?VGzTNckrp0jBL8WTIwAwG6PQ3tgayySiMS60Fu5IVG5LB3JV7ez0F9oDyJAk?=
 =?us-ascii?Q?pTIoe5KN2RaqLG4D+I8c6YTJmSBqFHnlAWa89CfEGbYdmtBQ6WtD748/2MgC?=
 =?us-ascii?Q?WvYMCkiu4Vr6RNyfJcHsJdKhk3oJLzGSNTnr0WYZxWXu3YdQH2+jxgWg801g?=
 =?us-ascii?Q?SCQ8jjX6DB2UWfOrVAPQC9Iodj1QaE2FV2ZdqoSq4bh2pZkZ+GW553Hh4Nqq?=
 =?us-ascii?Q?0yT3egWbiZJCq7XDeC5ya3I0e2v4t89f2oG2LC4zzdjU1eIh?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f03e4568-db05-47b9-6638-08df5fbd45c3
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:51:03.5153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1sbDUSdXEppH5FxDiF0tVDUqvBjQIXbxbL9RxZum7Wk0zgyNOlJU/U6PHZ+dW7XM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9421

--ljHaeKm3568bUqgv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

We are working to split up stuff that carried the TSM label into more general
purpose subsystems. This is coming from new use cases that have evolved since
TSM was first invented and we can see this infrastructure has use cases
outside just confidential VMs.

The first split out is the 'attestation subsystem' which will be the home for
all SPDM and Root of Trust drivers. The goal is to produce a complete uAPI for
this class of hardware, both for platform ROTs like TPM and device ROTs
accessed over SPDM. From the TSM perspective attestation will provide the SPDM
user interface that has proven to be problematic in discussions.

The remaining functionality left in the TSM driver will be VMM support and
selecting the SPDM driver to use for PCI devices.

This PR contains a basic start. Progressing this split up and building up the
attestation subsystem is going to a focus probably for the next two cycles at
least. The commit message "attestation: Start the new subsystem using
tsm_report and mr" has more detail. Due to the current interweaving of
TSM and attestation I think we will run this out of one tree until it
is substantially mature then we may split attestation to its own PR later.

On-list there is alot of activity we will see in next cycles, some through
other trees. For those following along, here is an approximate list, in no
particular order:

* Use the IOMMUFD vIOMMU interface to link the VMM to the TSM:
  https://lore.kernel.org/linux-coco/20261125081121.379481-1-aneesh.kumar@kernel.org/

* Infrastructure for device validation, and driver core integration of TDISP capable
  confidential guest devices
  https://lore.kernel.org/linux-coco/20261123083337.2731019-1-aneesh.kumar@kernel.org/

* CXL TDISP capable confidenial guest devices
  https://lore.kernel.org/linux-coco/20261105152909.53452-1-ankita@nvidia.com/

* CTLV a new uAPI scheme styled after netlink, but running in ioctl. Attestation has
  a big set of variable sized data that motivates this complexity
  https://lore.kernel.org/linux-coco/20261113155515.2510194-1-jiri@resnulli.us/

* Attestation uAPI scheme using CTLV
  https://lore.kernel.org/linux-coco/20261113160838.2512652-1-jiri@resnulli.us/

* Attestaion SPDM uAPI schema and driver support
  https://lore.kernel.org/linux-coco/20261028152618.1356860-1-aneesh.kumar@kernel.org/

* Rust software implementation of SPDM for attestation. For platforms that
  don't have a firmware based TSM providing the SPDM implementation for PCIe, and for
  non-PCIe uses cases like storage encryption
  https://lore.kernel.org/linux-coco/20261110041832.1730924-1-alistair.francis@wdc.com/

* ARM attestation driver for host SPDM using RMM
  https://lore.kernel.org/linux-coco/20260910140509.868402-1-aneesh.kumar@kernel.org/

* ARM host/platform attestation driver via FIRME spec
  https://lore.kernel.org/linux-arm-kernel/20261127-firme_interface-

* AMD attestation driver for guest SPDM using "SEV-ES Guest-Hypervisor Communication
  Block"
  https://lore.kernel.org/linux-coco/20260916115159.1938195-1-aik@amd.com/

* Intel attestation driver for guest SPDM using "TDX GHCI"
  https://lore.kernel.org/linux-coco/20260924041032.1096569-1-zhenzhong.duan@intel.com/

* Move AMD driver host for SPDM using PSP to drivers/attestation
  https://lore.kernel.org/linux-coco/20261211103813.3880585-1-aik@amd.com/

* Driver core "driver trust" level to allow attesting devices before binding
  drivers
  https://lore.kernel.org/linux-coco/20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com/

* ARM guest confidential vIOMMU support and initial DMA API support for T=1
  devices
  https://lore.kernel.org/all/cover.1796069375.git.nicolinc@nvidia.com/

* Intel TDX host IOMMU connection to TDX module
  https://lore.kernel.org/linux-coco/20261212035940.504658-1-baolu.lu@linux.intel.com/

My immediate priorties are to see agreement on the SPDM design so that the
companies can adjust and stabilize their various FW API design
specifications. Sadly, despite SPDM being a standard, the way to link the
guest/host CC world was never standardized. Linux is going to set some uAPI
and that will drive a degree of alignment at least.

Thanks,
Jason

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git tags/for-linus-tsm

for you to fetch changes up to 8a37805349ebe8079e29b820d90cf358e749a3ff:

  attestation: Move AMD SEV Guest tsm_report driver (2026-12-15 16:34:11 -0400)

----------------------------------------------------------------
tsm v7.5 merge window pull request

This is another small pull request as we start to get things
organized.

- Various bugfixes for AMD's  SPDM implementation

- Initial file movement to create the attestation subsystem for Root of
  Trust hardware drivers

----------------------------------------------------------------
Alexey Kardashevskiy (3):
      crypto/ccp/tsm: Fix potential size mismatch in releasing SPDM buffers
      crypto/ccp/tsm: Remove unused header
      crypto/ccp/tsm: Use TSM API for DOE

Alistair Francis (1):
      virt: coco: change tsm_register() to use a const struct

Aneesh Kumar K.V (Arm) (1):
      MAINTAINERS: Update TSM file coverage and repository

Jason Gunthorpe (4):
      attestation: Start the new subsystem using tsm_report and mr
      attestation: Move the ARM Realm Token tsm_report driver
      attestation: Move Intel TDX Guest tsm_report and mr driver
      attestation: Move AMD SEV Guest tsm_report driver

 .../testing/sysfs-devices-virtual-misc-tdx_guest   |  2 +-
 Documentation/driver-api/attestation.rst           | 36 ++++++++++++++++++++++
 Documentation/driver-api/coco/index.rst            | 10 ------
 .../driver-api/coco/measurement-registers.rst      | 12 --------
 Documentation/driver-api/index.rst                 |  2 +-
 MAINTAINERS                                        |  9 ++++--
 arch/x86/coco/tdx/tdx.c                            |  8 ++---
 drivers/Kconfig                                    |  2 ++
 drivers/Makefile                                   |  2 ++
 drivers/attestation/Kconfig                        | 23 ++++++++++++++
 drivers/attestation/Makefile                       |  9 ++++++
 drivers/attestation/amd/Kconfig                    | 15 +++++++++
 drivers/attestation/amd/Makefile                   |  2 ++
 .../coco/sev-guest => attestation/amd}/sev-guest.c |  2 +-
 drivers/attestation/arm/Kconfig                    | 12 ++++++++
 drivers/attestation/arm/Makefile                   |  4 +++
 .../main.c => attestation/arm/cca-guest.c}         |  2 +-
 drivers/attestation/intel/Kconfig                  | 13 ++++++++
 drivers/attestation/intel/Makefile                 |  4 +++
 .../tdx-guest => attestation/intel}/tdx-guest.c    |  4 +--
 drivers/{virt/coco/guest => attestation}/tsm-mr.c  |  0
 .../guest/report.c => attestation/tsm-report.c}    |  0
 drivers/crypto/ccp/sev-dev-tio.c                   | 14 ++++-----
 drivers/crypto/ccp/sev-dev-tsm.c                   |  8 ++---
 drivers/virt/coco/Kconfig                          |  8 -----
 drivers/virt/coco/Makefile                         |  4 ---
 drivers/virt/coco/arm-cca-guest/Kconfig            | 11 -------
 drivers/virt/coco/arm-cca-guest/Makefile           |  4 ---
 drivers/virt/coco/guest/Kconfig                    | 16 ----------
 drivers/virt/coco/guest/Makefile                   |  4 ---
 drivers/virt/coco/sev-guest/Kconfig                | 13 --------
 drivers/virt/coco/sev-guest/Makefile               |  2 --
 drivers/virt/coco/tdx-guest/Kconfig                | 12 --------
 drivers/virt/coco/tdx-guest/Makefile               |  2 --
 drivers/virt/coco/tsm-core.c                       |  4 +--
 include/linux/tsm.h                                |  2 +-
 samples/Kconfig                                    |  3 +-
 tools/testing/selftests/tdx/config                 |  3 +-
 38 files changed, 154 insertions(+), 129 deletions(-)
 create mode 100644 Documentation/driver-api/attestation.rst
 delete mode 100644 Documentation/driver-api/coco/index.rst
 delete mode 100644 Documentation/driver-api/coco/measurement-registers.rst
 create mode 100644 drivers/attestation/Kconfig
 create mode 100644 drivers/attestation/Makefile
 create mode 100644 drivers/attestation/amd/Kconfig
 create mode 100644 drivers/attestation/amd/Makefile
 rename drivers/{virt/coco/sev-guest => attestation/amd}/sev-guest.c (99%)
 create mode 100644 drivers/attestation/arm/Kconfig
 create mode 100644 drivers/attestation/arm/Makefile
 rename drivers/{virt/coco/arm-cca-guest/main.c => attestation/arm/cca-guest.c} (99%)
 create mode 100644 drivers/attestation/intel/Kconfig
 create mode 100644 drivers/attestation/intel/Makefile
 rename drivers/{virt/coco/tdx-guest => attestation/intel}/tdx-guest.c (99%)
 rename drivers/{virt/coco/guest => attestation}/tsm-mr.c (100%)
 rename drivers/{virt/coco/guest/report.c => attestation/tsm-report.c} (100%)
 delete mode 100644 drivers/virt/coco/arm-cca-guest/Kconfig
 delete mode 100644 drivers/virt/coco/arm-cca-guest/Makefile
 delete mode 100644 drivers/virt/coco/guest/Kconfig
 delete mode 100644 drivers/virt/coco/guest/Makefile
 delete mode 100644 drivers/virt/coco/sev-guest/Kconfig
 delete mode 100644 drivers/virt/coco/sev-guest/Makefile
 delete mode 100644 drivers/virt/coco/tdx-guest/Kconfig
 delete mode 100644 drivers/virt/coco/tdx-guest/Makefile


--ljHaeKm3568bUqgv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRRRCHOFoQz/8F5bUaFwuHvBreFYQUCaym7ZQAKCRCFwuHvBreF
YXREAQDFXDIkugeS7ZHWUIoPaCZDH1T/omU6KPn/nFVUtOIvBwD+M3Q21OziwGck
9lHDaz1KvzrzNEYQs4JuiI0wmdKQ/wE=
=LM0Z
-----END PGP SIGNATURE-----

--ljHaeKm3568bUqgv--
