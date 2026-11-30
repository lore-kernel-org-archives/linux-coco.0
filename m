Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076020;
	b=tIu0JRp6RtLEAIwxxnMdppwnzcugukRxGCoc5ThGHt6Jh3vLysjjEHjjTjgfMwz6SsAs
	 uxcBQczFdUHMzHdfh/rq8cXuG9hBHKM0Nq6m0vN1HNKtiIjXzwv0vCOSupzg68mtEsZhH
	 cNSBHLzvVGequvNO04CbsIGDw6nPyTuR3tzTBJ0XrK6ZcgcydMfCt3wCb5wX5Byo2Nav3
	 CmXobx6X904YZpwFMghpiUW5c6NaHO1IC4qeGiV8EODFQaKR0TMsllq0pedtUOmq4R2Cu
	 gVv/3jEoJh1Cm5umA992YR+dX8Up8gwXjd3zqt9YWIM/PDR7VBMyWh7nZwY94NQXW8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076020;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=v5ax7mt86jXX7Gf/3IGdhWwHwaqL9BHdyt9hYFWOC3w=;
	b=h1OBVKUvyCFxwHVy+rnmw8Wib1CwawpUmMBpZJy8CKRTSBw+ZcqtVYLj4dECAlTMopVv
	 rjtiulHedOivou/tr7JrGDDTuRMV9Oaw+tdtUcW0MD5bl66qQKCmgn+PuBlAI5SwXcDFG
	 kzac38ZZ/D8NnDQfwiyE3HRaE2ZeEQrqMbvexLvlb9KyY6dDy1MSzhjVrvfXzQhvJwTpe
	 1g5Zg7NyK6R0viQiAn0X/uU607i8KDyusH1rDoQcU6/EzoHGAUqvwARK0vaqmI+H8Yzxv
	 e+BYm2gcdGMHQqIWaZvuYf5i/6Ua7eHcRVbYan1IdUYuy12erqvrKLgf/3t/NysTZag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JhUOnb4k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAD8606A327
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 22:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAD8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JhUOnb4k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796076021; x=1827612021;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=v5ax7mt86jXX7Gf/3IGdhWwHwaqL9BHdyt9hYFWOC3w=;
  b=JhUOnb4kisO49xRdohpZgmdfsA7Jod9+KF5mqqzyk5Hxyxndht260But
   OQhU4UkKgrC0ue3c6R5wnrhl7kYN2mt0icrqmwvIcHS1apDpz9We9ia0c
   uh9S0pWv6emSUkbjYfTASLzb2ex83qEVvoHLCNKyeg7FKJdcm+35LdCMG
   lz0JvD+dNyPFnaIyobJCxfFdS/5/JD9VLV6OpDhRNbGJ8tGwwNBOuV+8D
   c2/I3pM++dgndB60w9MBTGDJ2XycHuqyK2hZNYoWfLKV9bX/CrKcad0Fr
   zLcfhd5BlVYxhkuLZS+GAru9WYAsE85vyc9yowPK5e8AKX25v9fEjLR+K
   Q==;
X-CSE-ConnectionGUID: 4YrkZuxhQsyeMo11QWFoGg==
X-CSE-MsgGUID: T/T3D30RSZmAe443YZuxvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4816886"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4816886"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:00:20 -0800
X-CSE-ConnectionGUID: hmoQFZLlSQe+BGxn+R1x/Q==
X-CSE-MsgGUID: RlXvM5yqSXSFnRltbZxUzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="15052034"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:00:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:00:18 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:00:18 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.36) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:00:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yUowb3vrkuiNi3Alo1eXV1SCzqkR1Hcfp+kZ59f5m7PIGd85f6GVS182WeMoqCI5Y4Nl9O/tP4QY+w3ZMRInYaeIsjh1A+8B/yf8OhqeVY25ksZS6X2DbYwYapT9p0gdzeCROR9qblccPzO1z/g5LzlvXC1Dxh9NhJqH3j0m8IPJDvPa51Nqer1BQX4INmYIsUcK7QNAbnPMvKciJBy9yb0r2fKXhPHi/i1aBiGHqk0BCWr02g6+6ibkBOPogyJELJH9ajDEvRDJIALZ2JFui1anssI+TQAvnDynKMN5qYqQoXXpug+iMIbLosXr0DboJO7nZfbMqy6cfJdi6WJgGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v5ax7mt86jXX7Gf/3IGdhWwHwaqL9BHdyt9hYFWOC3w=;
 b=C8udeMaekgxJwBLK9PNYEqqvjK/LpGdZrNZSOrDKkRMcJQddL6bbWoyxfRPQyTlU7MDZ5+ahVTs5PD7ClcKN0w89jVK5ZrVV0gybo7GczYgEWnfId0Xf8TcsJC7PVg8OeC0I8222ph18dC8rGhS+g6MoY32PQyi9pbpkTN3tQAGWjSxnAphFQXnimZBKf6NEhlS3lHoqq0xGrsrTZJqGR82GNoZwJEZkA0btl1b2zgtJWv1YFrQ3i/SUUT9gtRWscKKGVuj1+YL87S0MPDa69pIbBV1nc/czGuM4T9isP6k7GrNdue10/vyOXXwh2jEoGuo/xPviIVGvZKILQhZc3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by IA1PR11MB7680.namprd11.prod.outlook.com
 (2603:10b6:208:3fb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:00:12 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:00:11 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"x86@kernel.org" <x86@kernel.org>
CC: "Hansen, Dave" <dave.hansen@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>, "mingo@redhat.com"
	<mingo@redhat.com>, "Peng, Chao P" <chao.p.peng@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>, "Tian, Kevin"
	<kevin.tian@intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, "Verma, Vishal L"
	<vishal.l.verma@intel.com>, "hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "nicolinc@nvidia.com"
	<nicolinc@nvidia.com>, "bp@alien8.de" <bp@alien8.de>, "Gao, Chao"
	<chao.gao@intel.com>, "aik@amd.com" <aik@amd.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>
Subject: Re: [RFC PATCH 00/15] PCI/TSM: coco/tdx-guest: Implement TDX-Connect
 PCIe TDISP (phase2)
Thread-Topic: [RFC PATCH 00/15] PCI/TSM: coco/tdx-guest: Implement TDX-Connect
 PCIe TDISP (phase2)
Thread-Index: AQHdS9qwc0OagGwQfkqUpDLO231Klbc9GswAgADlJoCAANdTAIAAmviAgADxFYCABzFMAA==
Date: Mon, 30 Nov 2026 22:00:11 +0000
Message-ID: <60b6b60059c2027752d416243eeafad6955215dc.camel@intel.com>
References: <20260924041032.1096569-1-zhenzhong.duan@intel.com>
	 <de1262f3-4097-4aa0-bcee-0dad05ec5538@intel.com>
	 <8acf514600526e3a2b0af151b0fa8a7b7a779c81.camel@intel.com>
	 <5b6837a8-f8bc-4e7f-8419-01853eecd531@intel.com>
	 <244d504ddfefd2c2bfc17da62f71685dc8b4205c.camel@intel.com>
	 <b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com>
In-Reply-To: <b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|IA1PR11MB7680:EE_
x-ms-office365-filtering-correlation-id: 54ab7a66-8ace-4b39-2fed-08df4f2d4e35
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|261026140227099003|56012099006|10067099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: DJbLQCBLkCEpfqmxqmufiIyyErcHOAlGv8fSfc/YnVIlD01DAxL9pkbm6TbYzS9dXB+imZiN6pFuYhbxCOGC51yonSxY3CoiHo+82z5SfgUo0rF03IdE5dROoAmUnVXLa7RPbqFUtW7I9mJdKcHIGHjbYRoxcps1SwyCx9VJzNZXpaysHiQv/NrabFCP61kAfqKpWxDZn+JT88Ni+72S8rond0cDzzv0LvrfGEKguL2CUbxS+QkanLKn2mqBpGwGdbUGDm/Nx62Aji8SZZTbjMf4ZyGbtqN+9fhTawdQiV1GJ4o1dm5nIcEpQd9DYe/9fBKNj6Z1ZcB9cvSmOHt5IapsK0hHUY1ZKC+LB0/BXXhsCnWta6zMfST/SrUA/Iawj97s4666iamYu7VjtT/zk/VyQY57DhLdMnlyLctQZMSbm/8SujUY+dSx9nKWEJfjGroMqrzGEwmzaZzoBLc8DIH0qKnNvDjIC6Joufkt4CU0coOvXaabKKzn6TK/0MR4jqtKzB8Lp9DQzzt2mLr41q3QIqMf97/6pYW99BznKUf/1TswCBpDbhmPJCjplfzTUfBJcvWnLP45qxoZNnXII8UmDGIf0i8P8QlhKcOhawnrkPrhBt75VxoauzJ2+ohx/vfe+9Si3sBsI7656DBO5Ft/RfaKd5bSETUJx2kXqUbucYmNslYHouy+omL1t4qWsRvnGTBj5BSZcKyQMpk3E4I6LSfJ0rDz20w0XA48+LI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dlVmYUNGc2Y4cEUyR2ZjdXR2dkFnbjVhaDR6VXlDTXB1QWNNUGo4T3JyVTVo?=
 =?utf-8?B?V2tFUjJzMGlLUGsrR1ZoYU4zdW90U2xiM1hFekU5OVZhLzZ2U211OTBLelVH?=
 =?utf-8?B?OUtocE1VNnFrUVVxZ0pxanBwcjdFL0dWTmNjbFB5dmNrdURsOVQ2RTJuK1Nj?=
 =?utf-8?B?aUxNck5Jb3MwcDBkSHNmd0cxZUhoYkM4Z2V0U2FDNTUzemljdXJXbVROeTh1?=
 =?utf-8?B?RXB1QTRvS3BlQlAxWDNVQmw4QkVtMUF6Z3BOMU40YmZvY3UwZ1lneGxVSTJP?=
 =?utf-8?B?S2tJclZZekV2UE0rb2FLT2RxaktjdmNlcWlZUWJSTGJGWEhnVlozMHBtMVRL?=
 =?utf-8?B?eVJGdVVLMmE4ZjM4eDJzV2pHcHBTL0NlRFB4aUpJaExlelNvdGZFV0dtOWdq?=
 =?utf-8?B?TE8xc1kxSjdPQ0RWWHE1SW9VMUtoZXlNN3diTEN2R004NXREWmFEdHVjUVlY?=
 =?utf-8?B?dExGc3g1dlJwSEwyaFBMZlluSHRTMXRYYWxWMHRVcmtaNk5Cd3UyZVZ0UmQy?=
 =?utf-8?B?ZkUwcWtseEFXdnVZRnJMcURKUFZoZnE1bFJBbGdhUVRzRjUxYWw1WWdLaC9n?=
 =?utf-8?B?dG5RSkVBcWJkblVuQjE3Sno0eXp0NUcvVlRXb1ZXOS9tcUsyWm1aK3MxYVEv?=
 =?utf-8?B?YW9hSE1UcUpyM3lsTy9ZazBsckhaM0tvanZ2LzNDT1l6NHpqbXVRVFJIOFV0?=
 =?utf-8?B?SHNVazc3WVgxeVgvamRkR1lRMEJuayt2QlQ0UmEzOHNxbFpWZ0xxWWIrc2Fo?=
 =?utf-8?B?MWk4K3pyOVdIRzRNd2wwWHBqWGphWkRwM3IrVkJ0NEtNNlJXSjRJZUoySHBB?=
 =?utf-8?B?SnhjL1VrOHhYNlU3Y1RyUXhxbHh5bEdkQ3d0UDNJZWFkRFFXeVlzNjFqc1o5?=
 =?utf-8?B?MFRYOHNDVXlCSmFLODhVTXVVRVpTeEcvamlnb29xR2RXMHlEMk10NGZ5WjZm?=
 =?utf-8?B?MEQ2QTFPQmNGMnBuenllM2JjYUFWcm81T1I0d0EwOGpaa3d5QW1YZWJCLzRq?=
 =?utf-8?B?OFNYY2RuSmJPZmJXU3lmRnVaWml6WUQxM2R0NTR5b0ZBc2dOWG9aYmFWOU9N?=
 =?utf-8?B?RFErQzcvaC84c3BjNzM1TFZUL29WZ1FwOStHclJ3VnR1QlJMSWcvdm41WjFv?=
 =?utf-8?B?bGt5YitUYWpRZUJOcVJVdGlxaHFGbVBIbm9EWmdtTzY4T0pnSlVraFpyaDlV?=
 =?utf-8?B?ZC9NWDloQ0ZPMlFWbzEzMk1zK1NRamVzQW5XZ2VkN2NLSjlBNXZKbHJJZ2g1?=
 =?utf-8?B?Lys0Zm9sTDFucGhPSXJYZWZqZ0pvK1NQMmliSkxiNzRHSmEvMS9VZHppb3Ry?=
 =?utf-8?B?NUlaaE9zRElmVm4zUEtyd05za3NCYXNLZ2M3RXNxZ1RoYVpxandTNjJyeGdE?=
 =?utf-8?B?RVBuZE1DcWQzSndhV3FPY2l5WjV4UmZjRXprRXQ2dkY5bVhqNVg1Z1lSay9Z?=
 =?utf-8?B?dGxzbTdMcERtMjJ3bmxteHdYMDlLeFBzajFZaGF4S3lTZnlXUDNXNUtQUnVR?=
 =?utf-8?B?eWozMzQ5dmg5Y25lbnJwUTZ1OGY0RzZxTzNmRDNrS2xhbXJwN3Z2YWlMQ2la?=
 =?utf-8?B?MzYzeWFnSEJCRWY0M1RzTmRjVXJYbXFnM3lINmJqcnpxYWdRenV0YUpNTXNz?=
 =?utf-8?B?MnBuS3MrREJzZ0I2WXRWYUhVSTlVTFR5RG4vQmE0TWt2R2NaSW5kN1JEMlN4?=
 =?utf-8?B?YkFzelE5TDQ1NlhZVlJyZTZPdmY5MjNVWXJOUXFSa2k1OEMyTmh1Zm9ZWmY2?=
 =?utf-8?B?QlV3alRYNDl2WlZlNEk4eVhpMTRuRCtNTzg1OVBjSHZ2UythcGMwT0kzai9U?=
 =?utf-8?B?b2toZk5XL0c5MG9iTlNkUStFOWI0WXFPQTd1dklxTDV0ZFJFVTRreGJ6bEZn?=
 =?utf-8?B?MTRZazJYaUNqcTlIMDU1N1ZLRi9oQ3pUZEhwN2dHU254MEw3R0xENHl5Wjli?=
 =?utf-8?B?UDBsdXBML1BsNzlsaStqWnV2bm9uMHBYdzNRZ0ZSSWtoYTZxSFpWdHFJSjVr?=
 =?utf-8?B?OWc3d3NzYXBsUGhEdFE2YW1DWmhUL2ozd0JmWisvMHR4L0djd2p3c1NXR1ZI?=
 =?utf-8?B?bTZFL3p5TmI0dWJmQU5RNkpKc251M0FUQjJjeDkvVzBna0UrL2plWUJRNnRO?=
 =?utf-8?B?WEdEYWdINHBoSmhVNkFuU203K0pvSWlVcHcxbjdPWEhjSXdPQ0VIQldPeFM0?=
 =?utf-8?B?NENCWFZZRmYyeW5WS3czUHhOenB6NDRzdlpqbURuaG9aU043dDdPQThGNnBB?=
 =?utf-8?B?cVUwenJUUmdxdkNJUWYzdkRIVTlCVkFGeVJ5YTUzYXRFTFRaaFJmejVub0Q0?=
 =?utf-8?B?dkFWSFZ5WmFiQ2gvRnV3TDVsVmN2WkVETzAvMjR6Y2RxRG5ic01lMnNKSDZr?=
 =?utf-8?Q?GkbIGTn/DsmLkECU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2AA623360D981D4F8998AAE7A73552ED@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Bx+oVdCSqG+tA8PeC6jSMlZdBCQ1rk17e0fhvndJCha3UXcrKv9h+mC8XeIwqCb4NZPg2S6U4V4OcrchjaE6bJgyD9cxN/hWAiwc5nm9+3LWNxKwQ9/HfxqL4CbqFCSaAwqdikPHTBetQvsSmhDaYd4Dzrn5f+gW7Q2xcB7XVagjyCtRgaBzFCi17fmyn6cx/Wu7TsEx7vDOU4kfEoZuQE5HrK5tKq+2Gxv03KNjSu9wWsqNnMgBV/EUUpw5XleUU3F53KW+s70M/sLVahQG3kirWRi7ZaoUM5ZGmCiin4BB/LHpErK7PpNACgmgnoV+uyYp2K212zs8Ljc5ppdWGQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54ab7a66-8ace-4b39-2fed-08df4f2d4e35
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 22:00:11.2127
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UPpfAjuUJWtniJoC7Ur5O+ar/p8QerKLKJDCPB0p/hv8lSGs2GVf7k/ktD39VKk7ukMJKFvAkFeK8F74vVgB3iOIF/ufBSX8btEL3lhr9Xw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7680
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTExLTI2IGF0IDE2OjA5ICswODAwLCBYaWFveWFvIExpIHdyb3RlOg0KPiA+
IEkgdGhpbmsgc2F2aW5nIGFuZCByZXN0b3JpbmcgZ2VuZXJhbCBwdXJwb3NlIHJlZ2lzdGVycyBh
Y3Jvc3MgYSBzZWFtY2FsbA0KPiA+IHdvdWxkDQo+ID4gbm90IGJlIGEgYmlnIG92ZXJoZWFkIGdp
dmVuIHRoZSBhbW91bnQgb2Ygb3RoZXIgd29yayBoYXBwZW5pbmcgZHVyaW5nIGENCj4gPiBzZWFt
Y2FsbC4gUHJvYmFibHkgc21hbGwgZW5vdWdoIHRoYXQgd2UgY291bGQgbm90IGV2ZW4gaGF2ZSB0
byBtZWFzdXJlIGl0IHRvDQo+ID4gbWFrZSB0aGUgY2FzZSBmb3IgdGhlIHBhdGNoLiBBbnkgY291
bnRlciBwb2ludHM/DQo+IA0KPiBOby4gSXQgbG9va3MgZG9hYmxlIHRvIG1lLg0KPiANCj4gSUlV
QywgeW91IHdhbnQgdXMgdG8gc2V0IGFzaWRlIHRoZSBkZWNpc2lvbiBvZiB3aGV0aGVyIHRvIHJl
bW92ZSB0aGUNCj4gcmVxdWlyZW1lbnQNCj4gb2YgIlI4LVIxNSBhcmUgcmVzZXJ2ZWQgdG8gMCBv
biBUREcuRE1BUi5BQ0NFUFQiLiBCdXQgdG8gZXhwbG9yZSB0aGUgZGlyZWN0aW9uDQo+IG9mIHVu
aWZ5aW5nIHRoZSBTRUFNQ0FMTC9URENBTEwgaGVscGVyIHRvIGFsd2F5cyBzYXZlIGFuZCByZXN0
b3JlIHRoZQ0KPiByZWdpc3RlcnMuDQo+IElmIHRoZSB1bmlmaWNhdGlvbiBpcyBhY2NlcHRlZCwg
dGhlbiB3aGV0aGVyICJSOC1SMTUgYXJlIHJlc2VydmVkIHRvIDAgb24NCj4gVERHLkRNQVIuQUND
RVBUIiB3b24ndCBtYXR0ZXIgbXVjaC4gSXMgbXkgdW5kZXJzdGFuZCBjb3JyZWN0Pw0KPiANCj4g
PHNuaXA+DQoNCkxldCdzIHRyeSBpdC4gSG93IGFib3V0IGEgc21hbGwgcHJlLXJlcSBzZXJpZXMg
dG8gZ28gYWhlYWQuDQoNCjxzbmlwPg0KPiANCj4gPiANCj4gPiBJbiB0aGUgcGFzdCBkaXNjdXNz
aW9uIG9uIHByaXZhdGUgbWVtb3J5IGFjY2VwdCwgc29tZW9uZSBtYWRlIHRoZSBwb2ludCB0aGF0
DQo+ID4gcmUtIGFjY2VwdGluZyBtZW1vcnkgc2hvdWxkIGJlIGZpeGVkIGluIHRoZSBjYWxsZXIg
YmVjYXVzZSBpdCBjb3VsZCBiZSBhDQo+ID4gd2Vha25lc3MgdXNlZCB0byBhdHRhY2sgdGhlIGd1
ZXN0LiBJZiB0aGUga2VybmVsIGlzIGNvbmZ1c2VkLCB0aGUgaG9zdCBjb3VsZA0KPiA+IHplcm8g
bWVtb3J5IGZvciB0aGUgZ3Vlc3QgYXMgcGFydCBvZiBzb21lIGF0dGFjaywgb3IgdGhlIG5ldyBj
YWxsZXIgb2YNCj4gPiBhY2NlcHQgY291bGQgYmUgc3VycHJpc2VkIGJ5IHVuLXplcm9lZCBtZW1v
cnkuIFRoaXMgY2FtZSB1cCB3aGVuIHRoZSBtZW1vcnkNCj4gPiBob3QgcmVwbHVnIGJ1ZyB0aGF0
IHdhcyBldmVudHVhbGx5IGZpeGVkIGluIHFlbXUgcGFydGx5IHRvIGF2b2lkIGFsbG93aW5nDQo+
ID4gc3Vydml2YWwgb2YgcmUtYWNjZXB0aW5nIG1lbW9yeSBpbiB0aGUgZ3Vlc3QuwqAoYW5kIGNh
dWdodCBieSB0aGUgYWxyZWFkeQ0KPiA+IGFjY2VwdGVkIGVycm9yIGNvZGUpLiBXZSBkaXNjdXNz
ZWQgaWYgdGhlIGd1ZXN0IGNvdWxkIGhhbmRsZSB0aGUgZXJyb3IgYnkNCj4gPiBzaW1wbHkgcmUt
emVyb2luZyB0aGUgbWVtb3J5IGFmdGVyIGEgZG91YmxlIGFjY2VwdC4gQnV0IHRoZW4gdGhlIGRl
YmF0ZSB3YXMNCj4gPiB3aGV0aGVyIHRoaXMgd291bGQgY292ZXIgdXAgYnVncy4NCj4gPiANCj4g
PiBJIHRoaW5rIGEgc2ltaWxhciBjYXNlIGNvdWxkIGJlIG1hZGUgZm9yIE1NSU8sIHdoaWNoIGlz
IHByb2JhYmx5IHRoZSBwdXJwb3NlDQo+ID4gb2YgdGhpcyBlcnJvcj8gDQo+IA0KPiBSZS1hY2Nl
cHQgb2YgbWVtb3J5IGhhcyB0aGUgZWZmZWN0IHRvIHJlc2V0IHRoZSBtZW1vcnkgY29udGVudCAw
LiBCdXQgcmUtDQo+IGFjY2VwdCBvZiBNTUlPIGRvZXNuJ3QgZG8gYW55IGhhcm0sIGFzIEkgc2Vl
IGl0Lg0KDQpSZS1hY2NlcHQgbm9ybWFsIG1lbW9yeSBlcnJvciBjb3VsZCB0aGVuIGp1c3QgemVy
byB0aGUgbWVtb3J5IG9uIHJlLWFjY2VwdC4gSQ0KcmFpc2VkIHRoaXMgYXMgYSBwb3NzaWJpbGl0
eSwgYnV0IHRoZXJlIHdlcmUgc2VjdXJpdHkgY29uY2VybnMgSUlSQy4gRWl0aGVyIHRoZQ0KZmly
c3QgdXNlciBvciBzZWNvbmQgZ2V0cyBzdXJwcmlzZWQgd2l0aCB0aGUgaG9zdCBpbiBjb250cm9s
Lg0KDQo+IA0KPiA+IFRoZSBndWVzdCBjb3VsZCBnZXQgY29uZnVzZWQgYWJvdXQgd2hpY2ggTU1J
TyBhZGRyZXNzIGlzIG1hcHBlZCBhdCBhDQo+ID4gcGFydGljdWxhciBHUEE/DQo+IA0KPiBJJ20g
bm90IHN1cmUuIEd1ZXN0IGRvZXNuJ3QgY2FyZSB0aGUgbWFwcGluZyBiZXR3ZWVuIE1NSU8gYW5k
IEdQQS4gVGhlIFRTTSBhbmQNCj4gc2VjdXJlIGZpcm13YXJlIHdpbGwgaGVscCB2YWxpZGF0ZSB0
aGF0IHRoZSBob3N0IFZNTSBoYXMgbWFwcGVkIHRoZSBHUEEgdG8gdGhlDQo+IGNvcnJlY3QgTU1J
TyByZXNvdXJjZSBvZiB0aGUgY29ycmVzcG9uZGluZyBoYXJlZHdhcmUgZGV2aWNlLsKgIEFuZCBN
TUlPIGNhbm5vdA0KPiBiZSBjb252ZXJ0ZWQgYmV0d2VlbiBzaGFyZWQvcHJpdmF0ZSBiYWNrIGFu
ZCBmb3J0aCBydW50aW1lLiBEdXJpbmcgdGhlDQo+IGxpZmV0aW1lLCBndWVzdCBrZXJuZWwgb25s
eSBuZWVkcyB0byBhY2NlcHQgdGhlIHByaXZhdGUgTU1JTyBvbmNlIGFmdGVyIHRoZQ0KPiBkZXZp
Y2UgaXMgbG9ja2VkIGFuZCBhY2NlcHRlZC4NCg0KV2Ugd291bGQgbmVlZCB0aGUgaG9zdCB0byBu
b3QgYmUgYWJsZSB0byB6YXAgdGhlIE1NSU8gUFRFIGFuZCBtYXAgc29tZXRoaW5nIGVsc2UNCnRo
ZXJlLg0KDQo+IA0KPiA+IFRoZXJlIG11c3QgYmUgc29tZSB0cnVzdGluZyBpbnRlbmRlZCBhcyBw
YXJ0IG9mIHRoZSBvcGVyYXRpb24gb3INCj4gPiB3aHkgZXZlbiBoYXZlIHRoZSBNTUlPIGFjY2Vw
dCBpbiB0aGUgZ3Vlc3QgaW4gdGhlIGZpcnN0IHBsYWNlLg0KPiANCj4gV2UgaGF2ZSB0d28gcmVh
c29uczoNCj4gMS4gdGhlIHNhbWUgZm9yIHRoZSBwYWdlIGFjY2VwdC4gQWNjZXB0aW5nIHRoZSBw
YWdlL01NSU8gYnkgdGhlIGd1ZXN0IHByZXZlbnRzDQo+IGhvc3QgZnJvbSBtYXBwaW5nIGEgbmV3
IHBhZ2UvTU1JTyB0byB0aGUgR1BBIHdpdGhvdXQgZ3Vlc3QncyBhd2FyZW5lc3MuDQo+IA0KPiAy
LiBURFggbW9kdWxlIHdpbGwgdmFsaWRhdGUgdGhhdCB0aGUgaG9zdCBtYXBzIHRoZSBjb3JyZWN0
IE1NSU8gcmVzb3VyY2UgdG8NCj4gdGhlIEdQQS4NCj4gDQo+ID4gU28gSSB0aGluayBpZiB3ZSBk
b24ndCBuZWVkIHRoZSBlcnJvciwgd2h5IGV2ZW4gbmVlZCB0aGUgTU1JTyBhY2NlcHQgY2FsbCBh
dA0KPiA+IGFsbD8gQnV0IHdlIHByb2JhYmx5IHdhbnQgYm90aC4NCj4gDQo+IFRoZSBBTFJFQURZ
X0FDQ0VQVCBlcnJvciBjb2RlIGFuZCBNTUlPIGFjY2VwdCBhcmUgdHdvIHRoaW5ncy4gV2UgY2Fy
ZSBpZiB0aGUNCj4gTU1JTyBpcyBhY2NlcHRlZCBvciBub3QsIGJ1dCB3ZSBkb24ndCBjYXJlIGhv
dyBtYW55IHRpbWVzIHRoZSBNTUlPIGlzDQo+IGFjY2VwdGVkLg0KDQpJIGRvbid0IHRoaW5rIHRo
ZSBsYXR0ZXIgaXMgZXN0YWJsaXNoZWQuDQoNCj4gDQo+ID4gQW5kIEkgYWxzbyBkb24ndCBzZWUg
YSBtYWpvciBzaW1wbGljaXR5IGJlbmVmaXQgdG8gZHJvcHBpbmcgZXJyb3IuIFdoYXQgaXMNCj4g
PiB0aGUgc2F2aW5ncz8NCj4gDQo+IEl0IG1ha2VzIHRoZSBndWVzdCBjb2RlIHNpbXBsZXIgdGhh
dCB0aGUgZ3Vlc3QgZG9lc24ndCBuZWVkIHRvIGltcGxlbWVudCB0aGUNCj4gc2tpcHBpbmcgaXRz
ZWxmLg0KDQo=
