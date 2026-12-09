Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795671;
	b=dbVXe+GY2FaAb01d14AiJtCj9yHNu9/X/k1lqHaeqZpZSCdi0HEtRUU8OC4zIbxka4MR
	 BuH2uQh1LRWxT8JQ1Mi7H54weT1R1MwIa5BJc4CZrRrhS0iwjI34Nf3xZm3jFXNAfiUrb
	 LRgVL0TbwV2qD8wjWZ4vKz1XCJ5gfi6nkUImgmpJcbg1sOmnrrq1ztX2vYoVUnliZyfe8
	 qQhUHLto81kQHjlZznBor70DvmTXBEAtPEtBaNfXbXHAE9yLBCkLCY4sIQbhiNgebF7IB
	 o+uOGyX9vMNLB2lIczUOM7E1tEk2jKq3EBbFZ0mboa+GHXPlm59U70bPBWFi8cdD7LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795671;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PUmv9gw8Axj3Kom815VHw5AgOgIsTC3c4natVT0UNbY=;
	b=ZcN6Co6hflqhUneT0UbTleJ6OZRlur+iF/by8ONlnDyXJjkezMdyTnFfRfFZiKrEUPhP
	 erBIBeHM73/Y37w2Q/5D4IxdTUGYgkvtQCugn10kIF4kwWDH+oKup72TucoG6CsSJqOV/
	 /zYdonofyMRFfRuqsrPkw+SV8BrGZCvcm6Yd6iQ6jja4jnv0ZAZaubrFr+kULWlMFS1So
	 hGArMeaKFPA3vclO9wqzC7cAtZ7xYE3DTt5aHfkoa1PqytkWufDecJ/fZv5XfxVHymqnG
	 BlZ+AWdD01dHSD7vISs1ThoGalsEQXSFauRUEe6luzrz/uAtna4XnYIowZoA7xIBNuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xQyIA2EM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.55
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010055.outbound.protection.outlook.com [52.101.61.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07EF606A320
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 05:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xQyIA2EM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Td1EmwTbaJtN+wNIizj9saoxKS2+d1ACVATjTThcO5k4K9yLiKRQh4kZ51BsXFbZeV0BRQPSEZ5/4ooFlxW93mdKDZCQ2iE3E5mYd8FufZdtyIlrwulbWwW5lpou8y2qYll4rnn+TIV70GSljdMdLy3NNqaEMA3itwo7Yhdt/KXksMi0IECOUFVWOGYB15yQ5K26tDF7+bErUaUNmLq+VTqnAPrXQhM6FphjfFnsrsl9liMFJlasoODvsqdx1oxYiTQNe+sgBOg41ZmNk6xEDFe4Cma27+/QR/xMYt7oRbPyNaYua6EkWNGLngn8v+iW1JHUHgcDSGIy/ib6j0LTJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PUmv9gw8Axj3Kom815VHw5AgOgIsTC3c4natVT0UNbY=;
 b=fn0cZxr6mqJgutRDEDlcZ8Vs5hDEeuUqYhxGUkpHVCa48Ysukhx8bRLxbgulLiCvAYZsdKMFVicM6NNJ2bfD/X79NwRaPZOSmrx/McDL6WiOShdU8TE4N5BwOu3hoNkkeY7LiQMcKgFoENV1vwg/VE4u03UH0i8/WzUcik3NBmI8blJ9mQbB51FA3oDqT0HqEFQB68eZ8eEOEGpySz1zMfZcCenBhs3sMaMFWaE9yuUBLA7NXkngaT22KNoOV3TOtWJaaRaU3AnruiD4z9f5Yy1FwD2EPcLFSxUx6AEpTsNvDrUCTl+7AFVqhiMFVTAFoJ4Xx5c5toV95DGmAeX4Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PUmv9gw8Axj3Kom815VHw5AgOgIsTC3c4natVT0UNbY=;
 b=xQyIA2EMXBWNsjEm5rsEqdFjI5i8OXm/PLz98GED7J1sxjAlHNnhyzsJ/KhWA7LZ6Ldg7pxfYY5WFpWrqoOaXjHnKahSl23nHrIOJD4TzeQyqqsll4Q7hBmKyxNRCDGVD1L17tdEzXoWHk4VUKjAo8bu9VoAoyXJ0k2VsNN2zqQ=
Received: from PH8P223CA0010.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::20)
 by PHXPR12MB999232.namprd12.prod.outlook.com (2603:10b6:510:3cd::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:54:26 +0000
Received: from PH5PEPF0000002C.namprd04.prod.outlook.com
 (2603:10b6:510:2db:cafe::20) by PH8P223CA0010.outlook.office365.com
 (2603:10b6:510:2db::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 05:54:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH5PEPF0000002C.mail.protection.outlook.com (10.167.243.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:54:26 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:54:25 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:54:25 -0600
Received: from [192.168.88.3] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:54:21 -0600
Message-ID: <c1f74a53-18c5-49a5-a14b-54ed226fa409@amd.com>
Date: Wed, 9 Dec 2026 11:24:20 +0530
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/sev: Fix string I/O count and retry in
 vc_handle_ioio()
To: Borislav Petkov <bp@alien8.de>, Yuhan Ren <kh05ifr4nd98@gmail.com>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>, Ashish Kalra
	<ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-coco@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
 <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
Content-Language: en-US
From: "Nikunj A. Dadhania" <nikunj@amd.com>
In-Reply-To: <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002C:EE_|PHXPR12MB999232:EE_
X-MS-Office365-Filtering-Correlation-Id: e2038951-1b8a-4e48-85a9-08df55b8e1e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|7416014|22082099003|18002099003|261028144727099003|10067099003|261102123227099003|56012099006|261026140227099003|261022113327099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	tlx9RnPoejytZaYUeq4nb/o7+ecXEbGH2QGGN9dWmPz4+826AQSge+bRcDPq6JVGtGZOqpuovxKCp9gUOzuN/zaT5jM4TqPjyvGkySWdW/eCAveNfhZStePG8FX3ySFy8Lzdsj/U0nNaMteCaGZFcpktyGiKyu9YJikVJbrHmH6Gx5hUCAnOFLi4OVvyExSxhB/tf/+eirtvvSMyBkBZ80K2as4NmRPncGh7wjIoq43lMiPc0k6m8Ia0AeIlEyp9ypCdB+mJ6BkQ4MVksaDp7i8Qu9eCWzqwxTPrcjk8DIuA9b7y2NW9h3+E3JwQi+Umnajp5Pk+HG3hvSdqaTiIJGD1YzEea8tuAElJeS8V20oiMKTfJbjn/OsFZju8MJztPnAivE1V0f+uGZPNshZ7rXeQS3zHy1FpIRv32bynHqL9kNcc0mPJchSN/6jsRDZPDhsnIkSk0Shdl/R8QUwchNsErZWSgMRgSlHbY7gU0pGsHT53aTpkoNNcyx3b1wiN1oYRczv3Rc8JoSobLr48bRBu7hfeyUkjz0S/dReP6WVEL7Myh5T98uSBVMsC0mJpZTkH5S5bxmZYC4P5pZyBofJoNvoYiucqzieHUznSxm7skT9aPK/RxOTE0sOj94K35GGramTvUwWUB6lUGOJlHcv8p2glWibbukK1AYUEZ7aOvRYmIyJrh7J+dBHFks4knd2Dr0xZAnrn9m5drhoeNg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(7416014)(22082099003)(18002099003)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022113327099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XC7btFyOC1ogYhrpFhukw9IHG6LvJY6Jt+IUq0A3TjpocU+kkGBLyghGswd8zyRE80LTgSf2Jmd9aPCpOy5o+org4VRpTR9+2zA9lWJ+P9GM88kxgrsokb8PJnQrhbUdUAszWwI2jlvaX8/w22QEsDMoXoAr/H0qwBegfTPMxEAxCuTWV45QP96Blu6KW5YQAlKoJvYlqW5edXrtBTWWxQjE/Q88PVwTNDzJni9M7EnrGiBowkVSstKs90qjQyyx8QiKKTwPWyEtLDyvPxMQM+XAORUlH/m9OA0Hs48+adt4HCpiEd2Mu4D8BbAW1HvLv8CHiPM44cArDynhFrOlynbJC6ZJinyLPMUXCzaoq598t1KOGqIHM1SLKyHhtPjgCZGmvCR1gsPqZBtZSZJvPkCb1HxbzwntaDzQZD4TXDmttJ5pb177zZrBaoIGgZ75
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:54:26.1233
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2038951-1b8a-4e48-85a9-08df55b8e1e3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR12MB999232



On 12/9/2026 10:02 AM, Borislav Petkov wrote:
> On Tue, Dec 08, 2026 at 11:24:26AM -0500, Yuhan Ren wrote:

> 
>> CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
>> guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
>> PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
>> reproducer available on request). The 64-bit REP truncation livelock was
>> verified by code inspection.
> 
> In any case, Nikunj says tools/testing/selftests/x86/iopl.c is enough to
> trigger this. Can you confirm?

A correction here - iopl.c triggers a different bug, not this one.

A simple reproducer from user space, with the port allowed through ioperm():

        lea     buf(%rip), %rsi
        mov     $5, %rcx
        mov     $0x80, %dx
        outsb

OUTSB without REP writes one byte and does not look at RCX, so this must
leave RSI at buf + 1 and RCX at 5. In an SEV-SNP guest the handler sees
RCX != 0 and returns ES_RETRY, RIP stays on the OUTSB, and RSI walks the
buffer until the access faults. INSB does the same with RDI.

> Btw, Nikunj, pls send your set as a reply to this thread so that we have it
> all in one place and we can hash out what goes where and if at all.

Will do.

Regards,
Nikunj

