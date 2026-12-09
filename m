Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795841;
	b=0gVYF2m5NIkFYbyQEmbnAbobtOgxBlVh+q3MqMlu9aFh451Nfkfxp1J5I5k5aHoQDY8G
	 WvN/vMmshdfEeLeYlLtSxarp4J0t8FVgT+AiCn7xigAw5To4Z6xFA+1S3Lf0RLBFUwNIq
	 /r4rq/KO3G7oWRg0+c3gq3bN1nt+0TigYJkbwfUzn6G4qqn2vDQWuR1Xg8b51WGv5TmpT
	 qJj+1V8mkZlqII112gvkZwKVnEDTPC53tT7pBtBN0M9bjpefJGKeBOZu5g1SApAlFDjIe
	 YKLtn0e51I6HnSjoHIRbpyFiYzzCv6x8AIQzLyNq+GQZtxI1kJoary0Tk0mnEvf85vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795841;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cMJvskqcsXXjA907ScETsQO3DSfYHjPDPopku+smUNs=;
	b=4PKBry3ZhrDEEojc/uYKXQv2jSf8jWiuez4Kq4lUBDoUVwJSjYQIBIgi3rr9fLtohHgS
	 +UjS7FY7i/Ogl8FbhPIQe2NC5Dzuw/mkVxGhH38mR1Oh0YQbXsBSYUPvxl15JZWEtYZOV
	 esJv+UJ/ZcbdykZGQL9/auhtVN9OQHbuKqELYX/m52/LEQ2ozdcNaVdMO3C5Y6ISTlxYT
	 C5YTsQFgPZK6zg1Vw6r8dodvk9k4pV97675uzz3leA/0n6KugyckBw177WAPaffEv3w7l
	 PWKe4InDbg2BKwx1hMyLbuiI09pSXJGX1kP283mC1WiXncVU6rY4cligNGRum7FnRnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gw2yuO8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.71
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010071.outbound.protection.outlook.com [52.101.46.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4AB606A32F
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 05:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gw2yuO8Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IijnusXkb4/u6LlD1GquQOAbIQDS8HNT+mGHiPJtU6QbDadgO4NCrFj66gavp2PaPUt0DygLRturW5lnaS1XLwOz+1zqInGQWGYgzoY4DveYbuepg1P2HM2JiyEqAFrWcnonxqHTI+1Iw4iG/J1pL5VQO3Y/yZ1S4DDrGHDUL15u01cLToGsfJMF7qjLrJ6agu4yQ8k92zdMNYUjh/NEYS9RKHWzKQV+F//HKi0U9RM+QFCRe74EQYbXUBqTT+tqLfxOA7U8lNBKISPID4c5kAUUAhxJQ31e9D66Skt1JxHdpBzt+R1qrAGfLmKAbDjS6r6x/vyIAOqVrVCUDA+hfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cMJvskqcsXXjA907ScETsQO3DSfYHjPDPopku+smUNs=;
 b=cGBWB2/yFi8FabxyJTXfiG8f7WWEE3EKnXb92SHj2ewJDsqNCRjoG0kiGUQgXYhTORJXXUorWxcsb9NAqGPHVIGyNwiH7nQRbp4YpeZNDPFeVw0Yp1prDx8ftxzLBY3m8kC0Pm8zg5f6mjNPi2NSOaIOwaQoi8ZiPYZpmhURGcYHZ+dzk3LYnJAG6otGQT71i4b60m5EyTe6qnshFIj4KrqWf3ubGX8QOjEcuaOlRrfqDsizUhkC5Vpmff3Ed1CoyrAhDuagu+WP1qZ8Oqvh2s0u4CV+GJzMxn0xDlyCIHmmqEmsasYkUzkcbI0eFyx6awDfFlLcyYtEQJ3lsjL8Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cMJvskqcsXXjA907ScETsQO3DSfYHjPDPopku+smUNs=;
 b=gw2yuO8YoyxRFTqVfKKUfRTkuCXJ/aBpXnjMnUNKKdXbKKXonPJ8VBh/de282WowWexYciT4l3/d2YnTcCxDw/5PaY4PYfL6Qv5hNbeb006CEWXmBACqcnKCjGIs4AcDVKzdXPWrrWbWbJcrKczm1KxLLw+05AhB0FZ96jhC7ho=
Received: from BYAPR05CA0016.namprd05.prod.outlook.com (2603:10b6:a03:74::26)
 by MN2PR12MB4093.namprd12.prod.outlook.com (2603:10b6:208:198::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:57:16 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:a03:74:cafe::61) by BYAPR05CA0016.outlook.office365.com
 (2603:10b6:a03:74::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:57:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:57:15 +0000
Received: from gomati.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:57:09 -0600
From: Nikunj A Dadhania <nikunj@amd.com>
To: <bp@alien8.de>
CC: <ashish.kalra@amd.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<joro@8bytes.org>, <kh05ifr4nd98@gmail.com>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <nikunj@amd.com>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <x86@kernel.org>
Subject: [PATCH 2/3] x86/sev: Fix the #VC I/O permission check for iopl(3)
Date: Wed, 9 Dec 2026 05:56:15 +0000
Message-ID: <20261209055616.84011-3-nikunj@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209055616.84011-1-nikunj@amd.com>
References: <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
 <20261209055616.84011-1-nikunj@amd.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|MN2PR12MB4093:EE_
X-MS-Office365-Filtering-Correlation-Id: 9436c696-f54d-49c4-7ea3-08df55b9470c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|36860700016|82310400026|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Z/odv611DBxGJmIExuwtLIYiNAdQNgFlPqMYgRduGQvEbUTGy5rMwssC9DbPCLSBPNjF0UHQq8McP/G5bXxj1SMzS6suT7SNn4ILLoonSKdyNOOxFPrmpupcNa7A6ZKGZxUFnWHSEwK3eNuDYqaFxsmTqpvIfGyJFaUClAvnEV6ajKWGuxp8phPsDh+eAFOrhNBKxTdr4U73nrKSJAgsVvD5RNzzjbrzR0KfLOX9vsUufFQhKfwPxhbMygH5evJAeY1BoJhvBY0De01Y57QACNECUVEnHXV5ofPfO+Af8Jnydmg3lmE27SCX4Sn+L3hwJ57G442FAfZXEMMvL4BKOkd8oYESaFiorv8GYOUhedvwR41iONQl4DWGgJUiVMMzBkCCTtdfeG/P6KYwDICMYu+QYWBxTWHPGk1KtJHEBzMy2zvjQ8ZnTh6EU9F/FyUqj3ff+5VqGbkI7dyf/4kHmQ+Bpceq8yfJEXXUFYum1ZT7WuXDoFpXS5PZeowR7PiCTtv9oG2ybJEmzi7Wc4qKGJuMUdjvh3Z3+1RiU+S5jgRLktTwiOKZiN/hX35pQebpxn1b9V5m4Gs9L+r2AQRApqwmSP6JwUTFKrTrx5OBp6CeBfXtOIoCYObZicXK7D3QM4lOk4mG2Nh3M78rC9CMD+MfyQf/ZgFOG3Iy96BPnJI67pacIMG14bC4kc2uVQVa
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(36860700016)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H+yV6+oUHCXYv83jGy5rkqFn4L6d9qn2EnA4F1F0oJuvGDH833BgD0bI/j8mIcTYd/vUdqrYrV4ztS5H1vwu7WZZDri6PXuJm+kziloJQpjsSgYtgZQyNxdDBInRpSm9MflEcCM694VIZbemQRIZvj2DgF3zcMfnyTHRmrsT9cOfyRcJUxiFmudA59YuMyIQzmiN5r7ffWCOydK/pHscbZpnbXRWLXVMesp+7ggWHLDVrNr7GZ7OqQdyaBJhc+DQvtJwMRVDF3g3fT7Sel+gfnl5h/Q5iyhxv10wI9gap6gGtr4OL2UwCgWfmFRfxUPuSu2oEgBsAYE66qCQnrKtsVEVdMXSCVNYl3wPDztSwsfakv5K80dRNKfWjCq2f5O6mRsW70ociZpLrL/vTgHubvLXTRznOKPxRUN3W7BGJ5TWMl6ZIAfFWdv12JcngOyy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:57:15.7817
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9436c696-f54d-49c4-7ea3-08df55b9470c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4093

The #VC handler examines the I/O bitmap of the task before it emulates
a port access from user space. If the task has no I/O bitmap, the
handler sends a #GP to the task.

iopl(3) does not allocate an I/O bitmap. It sets thread.iopl_emul to 3,
and the TSS then permits access to all ports. Only ioperm() allocates
the I/O bitmap.

Thus, after iopl(3), the CPU permits the port access, but the #VC
handler finds no I/O bitmap and stops the task with SIGSEGV. The same
program operates correctly in a guest without SEV-ES and on bare metal.

iopl() is deprecated, but x86-64 continues to support it when
CONFIG_X86_IOPL_IOPERM is set.

Permit the port access when thread.iopl_emul is 3.

The iopl selftest (tools/testing/selftests/x86/iopl.c) fails in an
SEV-SNP guest without this change ("outb to 0x80 failed") and passes
with it.

Fixes: b9cb9c45583b ("x86/sev: Check IOBM for IOIO exceptions from user-space")
Signed-off-by: Nikunj A Dadhania <nikunj@amd.com>
---
 arch/x86/coco/sev/vc-handle.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
index 0daba067ebbd6..1b38c5f77db6d 100644
--- a/arch/x86/coco/sev/vc-handle.c
+++ b/arch/x86/coco/sev/vc-handle.c
@@ -80,6 +80,10 @@ static enum es_result vc_ioio_check(struct es_em_ctxt *ctxt, u16 port, size_t si
 		struct io_bitmap *iobm = t->io_bitmap;
 		size_t idx;
 
+		/* iopl(3) grants access to all ports without allocating a bitmap */
+		if (t->iopl_emul == 3)
+			return ES_OK;
+
 		if (!iobm)
 			goto fault;
 
-- 
2.53.0

