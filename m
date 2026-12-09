Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795842;
	b=is9e4Zb2KiKIKmuhS8bOL/WbLmYlBdXvtkCeevXTpiDG0fOP2iryY+K1NRPsX37ChGvR
	 HfSySSzCcAob6sPGNVSJFAEUhGYk4tT4nlUVWxrdNmI4tkz7pnt3JJmotGMCV/ZwJcXOB
	 tRVtEnmR+rA/a6ZQw2SccHJrtZHMacBs9IYKoS65esZhKPsUf6asDa4BYVj9r8TTU5fOu
	 02ugSiusmR5or3SI2v9J1rdpKMS94m3w3ivy2W6pzDy4HTSlk+Lyc/kJc53XlliIue2W9
	 5/9ZpPs4pJ79/ukldNW9OZGoD8VKm01zOsHjAcmPcgbb/+fjdbbUdf9Q4gH7HNfOrDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795842;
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
	bh=J61hnruEG3pBiSkWQVUEMvQhSABmWxfvGnMpfZLNe4Y=;
	b=L+JfcQbq8qNCGMtn8hacc4cMiECFvfq2NkCa679TV6pgaIJb/LAoZcE5VcYNcPt1OSPc
	 DDbEe36jDuLdR2J/vwgah/BFPbk4sd2DZqxsQ5gn6CoKhxEZsufcWC2ViNzS3WUGCDQJj
	 WE95ILx6ULgNIMCF4540+vtiotsLPztx+APKppCUelAuhYqU3Uxe5RzA3cQ8D60EYmNFP
	 DWvdbQvfLi88AK/fH4b0WNr2i7L9TvUEDD4SPq7Nb0yZ2i8+OHxuSXaOTkc24KCJmqMqt
	 VLRAN/PArKEL/0M3hl5lJ/IBHgvzAp/fKmRS0XA9EK2chzOXlV7LxQji1MYKophxTAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DS5S2yAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.14
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012014.outbound.protection.outlook.com [40.107.200.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83574606A339
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 05:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83574606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DS5S2yAi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQPYE2qoqclTDbCm2Ua7RXA09LQBiw7T9cGmJ6EiiSZ4BAUZTVRptk/TQwcv8wZss4pdViHVktGIG9lr80cN7YIIbQkOnx4aNU76kgOzUEh4MUQc7BnmG71TxjrI1EE2OWQ3o/RrPgq4NmE2lALe4osTDpJz4gnaMU86lAMeh++ozq4XEwFjDpnG4CnxOzgaexMf4eE1FVwu9aluWgtXpuHrgtL2fANvnZJyv4y+R7oFxNLS3fG11og3ZP33qCRduLLpbpImnFpnJpdbeKM4uZPsX9kgRxIPMnh+T69dJxokcSTvCfzyt9A4oY3ba4O1Pn9j7/NMlw160XaQkVP4SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J61hnruEG3pBiSkWQVUEMvQhSABmWxfvGnMpfZLNe4Y=;
 b=Ooeul4ODESCqplGkFCy1nU2W21Yl5ziqzlYvZjG/IMGAYGY7wkLwa+thO9LkndOnaWF8Ke7DkPisAi+YTi+xavqvc3Vt8GKs5xGkaNf/kyVLyVRot26rs3CJGugru53+YKiMsRyIHMOsXRKaE2mNF5Vgr8efQUGxwiCYXZl/5Jtmtn5VwI9EQPZJt2r5gGsfy7eKRiHyhW4sYhoWfRJG0LZ9oGi/LGjaOVdOSz3I0pCcPLQoC5IKsfBBZM2QQaoNFf+eWJGwZcGClrFGxMieqxulvWxzdt6ECA6ukgI+467Iy94N5U/mcTF4HxvQ//3H80FgVZgM/gm8vx4fSJy/xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J61hnruEG3pBiSkWQVUEMvQhSABmWxfvGnMpfZLNe4Y=;
 b=DS5S2yAi0mzLEUyEYG6GDMlSD06xXs8TBr3moIW9UztQY5ygLfmn98xgwig2vcHgtDKoeQBSrCDW8aYZE1EuFSfX2iDZs1nywBFGoqWnk+CZe1T/q9lyLQDYJ2qn73i99wN7tcmFOfxaEc5KA3LYmqKm0VLj+ZdhY7D5LePNW78=
Received: from BYAPR05CA0012.namprd05.prod.outlook.com (2603:10b6:a03:74::24)
 by BL4PR12MB9506.namprd12.prod.outlook.com (2603:10b6:208:590::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:57:14 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:a03:74:cafe::13) by BYAPR05CA0012.outlook.office365.com
 (2603:10b6:a03:74::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 05:57:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:57:11 +0000
Received: from gomati.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:57:06 -0600
From: Nikunj A Dadhania <nikunj@amd.com>
To: <bp@alien8.de>
CC: <ashish.kalra@amd.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<joro@8bytes.org>, <kh05ifr4nd98@gmail.com>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <nikunj@amd.com>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <x86@kernel.org>
Subject: [PATCH 1/3] x86/sev: Fix partial-register writes for 8-bit and 16-bit port I/O
Date: Wed, 9 Dec 2026 05:56:14 +0000
Message-ID: <20261209055616.84011-2-nikunj@amd.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|BL4PR12MB9506:EE_
X-MS-Office365-Filtering-Correlation-Id: 484539e2-996f-4c25-2607-08df55b944a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|82310400026|376014|18002099003|22082099003|56012099006|261021121427099003|10067099003|261022075727099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Anq6a44r+F3qeLdByWHZa5pQWqlPHyYaPi4AIZBgps66S96tM0grajecTX+qFbPdHu9ahCYkINunI3IT90rwt+/i00MVwOhK88KFmSVzQ+rgPta45lxC0mA3iZPXSx3B9EPZ3APFsSzqLeZyNqmq4OHM4G6xFd/a7d/XJTygAkvyKMmy89F2n1cciKtNRP1L0c4sDit3vslraCNc4LGMCJ3cOoHNRihp+Nu/oQHIRQBedTR4aEVpphx9ZAiWfz2+WWx/hH+D2I4vdm49rnJHUDDZXR+QUVCpJoeYlLWiFR6SfAEA7X4GvCxQKPyKwadbd7rKTsqrEd+orNM00c9beF3m1S7HLAHi/aswitnpMj7pridZUvqZbIx7hmF+XEIYApYC05yOgYdryttsy8HMXdaN7xRnvWNaArlyD8sHl1P40Tmn8ChsHxGoht6YypkGFeby38zquefBjD+mqVdT7fbjWFI8Cnq39i0rFOkkPenynusB4Vx0/qV3pT92yzGM9UnESrq1xUM0zJinIJnb50qXjMmQck0mizpdMJK61ojuEpoxigfphGU+TSJ8K716XxGN2+rr4BNeQzAB5P9y/Rn1WmJx4vnSmZ46u9evb+dVBwqV4O/vgaIMnr4Bh0hde0lOQgPUqv0ydqWG2Mu/5CLY64NVVbIEjGCMdYmehQQJ+FT3RTAEvf9XPfyuWpT6
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(82310400026)(376014)(18002099003)(22082099003)(56012099006)(261021121427099003)(10067099003)(261022075727099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	utXToRXKU7bTHVffbtna59bVZpnA4OLqHgae9luf+7okfZCkFxPwFlnpfogK1RewGNzDZNRe8l/cOHl/+Fcq1ScRsSeY3nTP+Lc2bMg2HV/v1lu93uqSrPp/DaCKpUjSNw/7cN0GHGac9u6r2BrBuDqBn3i5HqMTKSVTB/9ayj64Q0pqT7tUBvVEp58+0tzN9zKIokALAQYb+2tALtsaQtfoip/3cuSjkZLs9+Uu86M0EAcqgJ+jRLX+iKaY6dBj/ECFn37VanO99iq9lKzPd7GyptLS1+KwiJ+L77sqV/Nf5xwgAuk0nC/vkRupsoX6UoYMaREDtYTwf/wsIn3Jlmq1LVzq4bKR2nb1a4j6i1QEKgcMLur4MihkrEDabq6RppkhyJ1XNorQYVcGwH0nc4rwWs9s0wqVrbEFAKejeXKzc2Mr8J8YSMx+MYjVhWOs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:57:11.7200
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 484539e2-996f-4c25-2607-08df55b944a0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9506

According to x86 architecture rules, 8-bit and 16-bit operations leave
the upper bits of the destination register untouched. The current
implementation of vc_handle_ioio() assigns the masked result to the
whole register, which clears the upper 56 or 48 bits of RAX when an
8-bit or 16-bit port IN instruction is emulated.

Use insn_assign_reg() to write the result back into RAX with proper
partial-register-write semantics: 1- and 2-byte forms leave the upper
bits untouched, the 4-byte form zero-extends to the full register.

vc-shared.c is also built into the decompressor, so include
<asm/insn-eval.h> there and drop the static qualifier from the
insn_get_seg_base() stub to match the declaration in that header.

Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
Signed-off-by: Nikunj A Dadhania <nikunj@amd.com>
---
 arch/x86/boot/compressed/sev-handle-vc.c | 3 ++-
 arch/x86/coco/sev/vc-shared.c            | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/boot/compressed/sev-handle-vc.c b/arch/x86/boot/compressed/sev-handle-vc.c
index 030001b465541..86756cb742419 100644
--- a/arch/x86/boot/compressed/sev-handle-vc.c
+++ b/arch/x86/boot/compressed/sev-handle-vc.c
@@ -7,6 +7,7 @@
 #include <linux/kernel.h>
 #include <linux/string.h>
 #include <asm/insn.h>
+#include <asm/insn-eval.h>
 #include <asm/pgtable_types.h>
 #include <asm/ptrace.h>
 #include <asm/sev.h>
@@ -60,7 +61,7 @@ extern void sev_insn_decode_init(void) __alias(inat_init_tables);
  * Only a dummy for insn_get_seg_base() - Early boot-code is 64bit only and
  * doesn't use segments.
  */
-static unsigned long insn_get_seg_base(struct pt_regs *regs, int seg_reg_idx)
+unsigned long insn_get_seg_base(struct pt_regs *regs, int seg_reg_idx)
 {
 	return 0UL;
 }
diff --git a/arch/x86/coco/sev/vc-shared.c b/arch/x86/coco/sev/vc-shared.c
index 58b2f985d546d..eeea8698db681 100644
--- a/arch/x86/coco/sev/vc-shared.c
+++ b/arch/x86/coco/sev/vc-shared.c
@@ -406,7 +406,7 @@ static enum es_result vc_handle_ioio(struct ghcb *ghcb, struct es_em_ctxt *ctxt)
 		if (exit_info_1 & IOIO_TYPE_IN) {
 			if (!ghcb_rax_is_valid(ghcb))
 				return ES_VMM_ERROR;
-			regs->ax = lower_bits(ghcb->save.rax, bits);
+			insn_assign_reg(&regs->ax, ghcb->save.rax, bits / 8);
 		}
 	}
 
-- 
2.53.0

