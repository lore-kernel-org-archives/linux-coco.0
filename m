Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795833;
	b=5fcAhh8PsqRlcrXPP49XbO7S0fp6gEcW4eghIHA3fh4o1S3x68ymuOwmVXcB73VatNPk
	 wADdDSeuDuutlN7W6g8gdYo5VSw2ZTu956fa1JBDpxA6iD3J+BsDklyxk60bvModK6+7n
	 wvafSiGhQqsznzMTMD5ZCVZApmFfIRYHz7Q0jTrCNVRaSWp7zO05yxd/Jf5m+GV6e7Jcg
	 HbYkoSshMl9xHTH2zPa2tQx/dMQiOF+vkVMG9X4Cq6g33uLZY3DUrTZlXKl6ooq5HQR/x
	 hga5VeQKsT64dFZ6YvFJSJx/4BtJfk4PSPrQVzw03vg9b5W4XpX3sIYOhveWa3LaO2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795833;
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
	bh=Wt1w6WqJXDM5k/ogQ77bXwjpT7m+7YWovq/bH9xNvUY=;
	b=D8GJ5NUs8ABFPhozAeNpxgZYizrDOHeEDTTdtmabWp2jgfypK5wtPT0EfdwlVzrx0hV4
	 /s6hDiFOtSwx4+jdEn4QngQfvtgLRWauDyJsTU66iRpeP4f9jb0jccWCSnxclTkbhI1Oc
	 Uk64ddKaw2Wpvq2ZgMpKo0eSPiWRxlE14nCWi72YgWtE5V1MG8b0pJwRdhz24iCAKpogJ
	 R5z1hqkWz5vsg9fHRPVEPx/wB+OaYHAXzsraN93QikhBW5einaPlS9S+6OLrhJFAIPhNB
	 oW9IeCBnU/f9bFVRcWv1mIVC1GecpJy7vvdIW1xjJWtI/LNFjRB2RkSh83i8B421dCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eSdctJn2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010015.outbound.protection.outlook.com [52.101.61.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C91606A336
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 05:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C91606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eSdctJn2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=guJKfDZIRJQwT97FXuo0x8iT8ODQ/XleaaB1EErN9465SQ8PtLkuLC6zVW5OhfTAR8siP773gm71xs4uGujoGpeg6tBr2EDzvl7X9rTm5dkMxaWMQD7LODIxsfU9Fs+6Hu4QhT7611BqO2kzwuQAugnOLTSBRljV1Go3UPIp/KK/xXZ7/Mfcci/QX3zkSPLKf/UCDj6itNhaSB0V2Hs+P09caC+VPET0bDFt24QPg9/rSxVH5h3L0L/8d8JlTBL/WMEaJ4JYNpuIcB33LRVI5caRoEcsW0diBUPzhDB/pRBIrt482loE2cfMRb+gQhGlZRoZAXgg7uyA1+K7RKPmuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wt1w6WqJXDM5k/ogQ77bXwjpT7m+7YWovq/bH9xNvUY=;
 b=Kn9SeLxSLdLNMNeD/Ceym77/hW0UQGhRsJhvIwOG4G9bw5iWcZrje2ZQidvN5FW+5HDajyc79ztAAlcdmZn6kUOchkby3DYSdSuug5wJAOaTj1/mNBAu8gJhNwlVNdY7FONpdZdv73MGqBVq5tTyvS4Etr+67mjyuaP2PWo1fg3XbaNUq1nSh4je2YdljlYNMWaBldsFBFPQc07FjKVWA40jYgCkl5lPIJiDOB9nV0169OdbTscZOLUhG08fdhhALkirIL6+2tU8gdMWMFG74HHcVRMUPUxd6S30Kwph1FCMMbelojoMaCmK4N+Uc0YXVQ9bY+Vs+Rb2dyhS1gMzjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wt1w6WqJXDM5k/ogQ77bXwjpT7m+7YWovq/bH9xNvUY=;
 b=eSdctJn2QDS149akOIb4fgjrS26uZDSc1AkbLBRTidfCrtnmrX2oE20w8iXsp4rovVYvwJusf+FNpACCMrVaL8yKyLs/L9XA28GEn7SgryvCdLg3D9AN0XCWpwyHkqLfJK12FCo8Tj0Q5uMJX8e8XEnOpvXZPEi+NUvyvDJ51OE=
Received: from MW4P222CA0024.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::29)
 by DS7PR12MB6285.namprd12.prod.outlook.com (2603:10b6:8:96::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Wed, 9 Dec 2026 05:57:06 +0000
Received: from CO1PEPF00018865.namprd03.prod.outlook.com
 (2603:10b6:303:114:cafe::2c) by MW4P222CA0024.outlook.office365.com
 (2603:10b6:303:114::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 05:57:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CO1PEPF00018865.mail.protection.outlook.com (10.167.249.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:57:06 +0000
Received: from gomati.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:57:02 -0600
From: Nikunj A Dadhania <nikunj@amd.com>
To: <bp@alien8.de>
CC: <ashish.kalra@amd.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<joro@8bytes.org>, <kh05ifr4nd98@gmail.com>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <nikunj@amd.com>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <x86@kernel.org>
Subject: [PATCH 0/3] x86/sev: Fix port I/O bugs in the #VC handler
Date: Wed, 9 Dec 2026 05:56:13 +0000
Message-ID: <20261209055616.84011-1-nikunj@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
References: <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018865:EE_|DS7PR12MB6285:EE_
X-MS-Office365-Filtering-Correlation-Id: 1164e22b-332a-4939-31b3-08df55b9412f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|36860700016|1800799024|11063799006|6133799003|261009223027099003|3023799007|13003099007|22082099003|18002099003|261021123027099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	J2M2wWRqlT/mfD6F29pg4XLqj0WFfzH0LyDT1cJcJIbOlKB5Bh5vY4k5JsOVjQqRV6olaRFKfv8YoQozKRbOla8UhrkMI8y2QGXoytZZFhmMFAbuazCbOwdUYIvF+HiqutlUfZL5GEPlw59S0BGTcJYn/ve5J6GtH0tdZPhb2q4zQs6+/Dho+40GJ7jUPoD6B/asbu+msGWdYLhl7N3WjM8kI8QKUuSLlhbN6Oi43XqTOd4D0PBaCREccobSmJBKXSh/avaWaKx2AA/jy5UzQf8Bo4/430V2VUd/YkU59I0SbdioKWEabkHWFuxZFkdpuh7zUkgqxIXN43Satr0Qd63KInM6BhPgAnF16TFLI1iRecIQizNic1Md7zKFpp/v2IO2hcn9TgmTcHFMqIHEf+SNuMnni5bBHCibugdWTn0iZxv87oh+f/vBhdcPL2ryqElkWv/06/3smXn6M+TtLolhtqXL64PicwoBAQJFAETalFUcY8I0y7QRVnjppAThHISZXdd44jdsYoOO9omL/qhUU+cCDSxo8+oYpRY2boc9WqtqhXWAUaMvin9JIpa/6/ggHhlcF9ZtvE9PuK/QFwGlOf7n3AVKkqrMeBvefD1TDG/DMZ1rHg7D60RlhRMYnD1F/09DIS/KmRMpAK1eaitVB/vTF5CyqCgJGu1RsZE=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(22082099003)(18002099003)(261021123027099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hh4KGAAkr6eFU/ebk0XfaYE4uawi31/C37mCJJl3+bBssnWA9rLR6RgGyk5tUxRtagu3H26YS5FDzzoF4TR7aCyz8gtnuEjLHcG9zxpFxNK+HjVqY//GYsMkU4ANAVzXcbmhxr4dlSvkru/VDzGMvD9Al6YvG/LUvhQi7N6wNL5Z4pSKvsKseZKTvpeRbekQhnylTFWTD3KvWbQb+aXoqjyvdNavyqmJz0zORFF4yFfwFrHP/T35e7oN41GjY0NyVc0H8HIVFWbXNb90V+/3p2Hu9oDG1xmKq23jidV6y7+sLznvRZbAUiQNP1yAh0hjQzQPSf3rLkdxR+I8bqKUpjBdb+DYPxcjzfS5p0qLbS9k3eY6RMGN63j5P0faXH42aascq8BGNrNAI0/K5gm3d64oDjo0L0NTDclJ99uNa17fNsuxKElh5l2vp4lfvDql
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:57:06.0094
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1164e22b-332a-4939-31b3-08df55b9412f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018865.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6285

Fix two bugs in the #VC handler for port I/O (IOIO) in SEV-ES and
SEV-SNP guests, and add a selftest. Both bugs are visible from user
space, in a task that has I/O port permissions (CAP_SYS_RAWIO).

Patch 1: An 8-bit or 16-bit IN clears the upper bits of RAX. Use
insn_assign_reg() for the result, the same helper that the TDX #VE
handler uses since commit 941370fc93cc ("x86/tdx: Fix zero-extension
for 32-bit port I/O").

Patch 2: After iopl(3), a port access from user space stops the task
with SIGSEGV. vc_ioio_check() examines only the I/O bitmap of the task,
and iopl(3) does not allocate one. The existing iopl selftest
(tools/testing/selftests/x86/iopl.c) fails in an SEV-SNP guest because
of this.

Patch 3: Add a selftest for the architectural behavior of the string
I/O instructions and of IN from user space.

I had a fix for the non-REP INS/OUTS retry bug in vc_handle_ioio() as
well, but Yuhan Ren beat me to it [1], so I have dropped my version.

The selftest checks the non-REP INS/OUTS as well, so in an SEV-ES/SNP
guest it passes only when [1] is applied too.

Testing: the ioport_insn (new), ioperm and iopl selftests, in an
SEV-SNP guest and in a non-SEV KVM guest on the same host:

                    v7.4-rc6 (SNP)     patched (SNP)        non-SEV guest
  OUTSB, RCX=5      SIGSEGV            RSI += 1, needs [1]  RSI += 1
  INSB, RCX=5       SIGSEGV            RDI += 1, needs [1]  RDI += 1
  REP OUTSB, 5000   RSI += 5000        RSI += 5000          RSI += 5000
  REP INSB, 5000    RDI += 5000        RDI += 5000          RDI += 5000
  8-bit IN          RAX[63:8] = 0      RAX[63:8] kept       RAX[63:8] kept
  16-bit IN         RAX[63:16] = 0     RAX[63:16] kept      RAX[63:16] kept
  32-bit IN         RAX[63:32] = 0     RAX[63:32] = 0       RAX[63:32] = 0
  iopl selftest     FAIL (outb 0x80)   pass                 pass
  ioperm selftest   pass               pass                 pass

With [1] applied on top, all the ioport_insn checks pass in the SEV-SNP
guest.

The bugs were found with the help of an LLM during a review of
arch/x86/coco/sev.

Based on v7.4-rc6.

[1] https://lore.kernel.org/all/20261208162426.76369-1-kh05ifr4nd98@gmail.com/


Nikunj A Dadhania (3):
  x86/sev: Fix partial-register writes for 8-bit and 16-bit port I/O
  x86/sev: Fix the #VC I/O permission check for iopl(3)
  selftests/x86: Add a test for the port I/O instructions

 arch/x86/boot/compressed/sev-handle-vc.c  |   3 +-
 arch/x86/coco/sev/vc-handle.c             |   4 +
 arch/x86/coco/sev/vc-shared.c             |   2 +-
 tools/testing/selftests/x86/Makefile      |   2 +-
 tools/testing/selftests/x86/ioport_insn.c | 210 ++++++++++++++++++++++
 5 files changed, 218 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/x86/ioport_insn.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

