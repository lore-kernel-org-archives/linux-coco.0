Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795845;
	b=EJdRCBOyqi+wAI2hY7BKp/S3OST9QW9XfzaOjXWB2gOEmEbMMsgxGrE/cVBtfuAi2skv
	 By7ViaIhNG90ZGyjA6GWzo1obrKz8WEwEpWyHyoc1L35Ro0wVHu01NChJpf43oRWhod8N
	 e+/XmtD/bAArX+aJT9KkHKuS6n7rlwMGEJyohkxl9kPGQKMahhnd2bFU9hdr7k+Ajxxod
	 BerP9QTNtTN/K9VXyDNgjcAXfNHLPT2uQP/KigFeHuEvQAG5skAXhEXCvuYtmdR/pIjDe
	 PTiRROR54sfX4shhFuGywowHBh0LoGTwy/a5iG5q69wXjeatlVU6TdCuqIBnypdlklA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795845;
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
	bh=dCPFx2jTD7+QwbtNsPOesTNiAzrtOf3wis2SchVrkaM=;
	b=4/ateZ0eWwJ1YSHMTcHMoLM8cwnLsfAOJKYFaFoYWTiMk5GPON81LGjIt2OMtHC+MePj
	 T6ryN7353rb+d/ZdLgSYBCGN+cGXpNcwBDfLaI21dHOCNbRyR8TsgP95LUWrlHMkbdhXF
	 KwY2aWtGbU6JIrLS4RnSBp5a8s3bmtMQcpS4G5RI8F4cG3bSyP5RxPpDHkhEqxtSX77p3
	 p19WJ6OlwYQu+SH3DTlDACmT8qkFiRsTugqXaWrNh3bRsv7Q197SKqnRUI0EViB6OcuZw
	 sO37PhKSOJkhiQxQ2td32nrPlc5fYwdGN1uNRfBryQ+r7oW2gyEiKdvE/xVxeFeY9Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oNPX8Gb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.13
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012013.outbound.protection.outlook.com [40.107.209.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886BF606A320
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 05:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oNPX8Gb+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fV7w/lGS0TZrgSSCacgntVJUXm8PcfemIKTsLayhaFKtNLYG/E9M6/xMqJUM8lGp4qwUJhsYfMOYYiitfaRAshMM7MSgxQ8OYTg1iBUJ6XMY5lEd3YXY04pVXd7bRhA4nhbFIfnJU/MODhvxprkt1LkCNugOoIzehwy+jKtuIQcHZePCnhwMtjca3EAdPgNQq7yJVeUuVUgOrAlOke53k9Wyr82XpBUCGsJhW2lQEZJRZswtvzyoBC+lBkb9BHc4913W5U12RIQAREXqhs2M+Qf6QK9O2N7VOEdOnJNzXAz5yFTErPsvLmWF16SeqqUTXAz72cxvwafxMoByt1vz7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dCPFx2jTD7+QwbtNsPOesTNiAzrtOf3wis2SchVrkaM=;
 b=Aj9H5HlJy5j90PSVSZpXLogB8Q4xZGLs5ppQQ/EC/0OLbk+hf7Pr1sQq62i58bertyogJuHeP5dDtvWwKO5Xly/Uj40o6of4RH0ItHIS+fEwhvx61RvJsv2WC3liMJ2pr3LIEJtT7LwV6iyqvwKI208ovOODXNFbllaIpbQ3a0edr0ag1Y2Qm0N3OtYH2o974ApfUzWAwo7tAkdLhWUhCJFjcedLz1Z8By+ubB0+Uo05M3fErhJh5prnxGStV7eKOiG0q6PyU8ybgS0tCkRdIAeXSBcPXQhuuG0JQKCZW44Vl7ykafEQOSWvntxtsLOWEK2Fw9igbO9cb1h0Oqx1nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCPFx2jTD7+QwbtNsPOesTNiAzrtOf3wis2SchVrkaM=;
 b=oNPX8Gb+PWauh6rb5TbNLC5v+qekt0sGDRKfAifFZiCk+SJua8PycEizUtHfKpnPmVbWNbtffLVoWuJZmN9x1rtsXdVh32urGjJKbvY+7Jqm4foO5oxvw0wqwO+d1lfAED3a2nqs0MVma+BZ2LIUhVvy66jZdpgw7pl/w0E8N18=
Received: from BYAPR05CA0019.namprd05.prod.outlook.com (2603:10b6:a03:74::22)
 by MW4PR12MB6976.namprd12.prod.outlook.com (2603:10b6:303:20a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:57:19 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:a03:74:cafe::87) by BYAPR05CA0019.outlook.office365.com
 (2603:10b6:a03:74::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:57:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:57:18 +0000
Received: from gomati.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:57:13 -0600
From: Nikunj A Dadhania <nikunj@amd.com>
To: <bp@alien8.de>
CC: <ashish.kalra@amd.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<joro@8bytes.org>, <kh05ifr4nd98@gmail.com>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <nikunj@amd.com>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <x86@kernel.org>
Subject: [PATCH 3/3] selftests/x86: Add a test for the port I/O instructions
Date: Wed, 9 Dec 2026 05:56:16 +0000
Message-ID: <20261209055616.84011-4-nikunj@amd.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|MW4PR12MB6976:EE_
X-MS-Office365-Filtering-Correlation-Id: ba8f128d-3422-46de-b2f3-08df55b948cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261022115727099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6ZR2VcJ7Oina/wyFAbpsKKLaS1djF4E+yQIWL6xgn6yfFsxe6Yk1GD8rPE8U47uz1ZNKJ5tC8DLYu5Wu6p8VogUJjXYarcCqV1jd+oBRhoDZVl8Qja8Cca6xMNtDQ4VK7aBq8+Mg3aJZnxgG2AZV6Yue3fpsk7UnJhv5JXwdoNbk+jFnBF2Iq/h4zlSJ5+3z6n6ZAf58SDdbvjXQw51TNNjeNv+4w0Cf7D1fGAtX3qO0pbvbjdkxc9B7VHczeEGbg7diaq/C42Ux9h5CUoGtQaiNlso9ac2Atm5F7DXwVd3HWS5J9vnghsdqy2cYp0K8wycs9714KOC8wNI9er9ccqSkQhF1d7Rai3CbfZsDxhDI3rEsTDkgXKKuSzxW+f8slq0L/9rAxl/0EvrfBLcq4f4EVJNTSxnzaz1vq9rll7j7F6/whAIffta5coWrBErLSXfAWlP8Nu7V+U36pial5dqQ5yoX9D+9wnrWxRAliiSwtKMk4VtWnoCYlKXHYpjQppYcwXPfiKy1PqVCXFJ/QUgucHw1IQ9mXEHTfMJO5iCC1cSgGmhO7JLp23r3i0SHygqn4m/bZplEPsRcsoRcbgP+lft8O24ET9ZUbLBAlf2Wv4hqnHgztAqTTS5d3I9IoJ6L33/JamLb1eZznUdiOL9FS+FXZtg9t2Uk4UbYx0GkcRulrXgojMPamAGtz0En8a6trK7bZtZPPm4GGgVKmQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022115727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ldraLQrU4fyWkS5fSAlWJ2qDNYQUsCEbsC0Sy6bT+hynbD89jRSoNzdwC8rZxpT7RDvcEczFOz3Ikzvv7jJR5mdPmcSrl0VaP8mdVB/0UZ+YWQ8+lXtg9Y5rWF/31YHVZ+KU1awW/UX/3vKudIT2u5dvNRAGcFY3AK1zkgFMlY4Y369W7Ho1Ogaevz3cSX/0LH+Vew5bajbgnS1IAIUJyhpME9bqX86zdKFomJCk5oJR9y6mmmmZT/tprd8qYgHrnEs51nagqi0J19UUZIa1lGq9rwir3cA2bAM4Mak43TvMZkqmPp60eQLbexeP0HDNZFLtLOeYIyZmOXfbECsQ+mTOdY/Xj6sczHyoSU82ksafosxJBjKhc4CG98QcbNm+AgvNAMd85BgD6HjpZt3dULKXh1i6VnpC55eXq4zpv1WrG3APbhYGFj7xe6r0F1F+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:57:18.7815
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba8f128d-3422-46de-b2f3-08df55b948cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6976

Test the architectural behavior of the string I/O instructions and of
IN from user space. The test does these checks:

  - INS and OUTS without a REP prefix transfer one element. RCX is a
    count only with a REP prefix, so these instructions ignore RCX and
    do not change it.

  - INS and OUTS with a REP prefix transfer RCX elements and set RCX to
    zero. One of the counts is large, so that an emulator can have to
    do the instruction in parts.

  - An 8-bit or 16-bit IN keeps the upper bits of RAX. A 32-bit IN
    zero-extends the result.

In confidential computing guests, the guest kernel emulates port I/O,
and the emulation must give the same result as the CPU. Commit
941370fc93cc ("x86/tdx: Fix zero-extension for 32-bit port I/O")
corrected a bug of this type for TDX. The ioperm and iopl tests do only
OUTB.

The test reads ports 0x80 to 0x83 and writes only port 0x80. It skips
if ioperm() fails.

Signed-off-by: Nikunj A Dadhania <nikunj@amd.com>
---
 tools/testing/selftests/x86/Makefile      |   2 +-
 tools/testing/selftests/x86/ioport_insn.c | 210 ++++++++++++++++++++++
 2 files changed, 211 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/x86/ioport_insn.c

diff --git a/tools/testing/selftests/x86/Makefile b/tools/testing/selftests/x86/Makefile
index 7565d2cf6a3c9..6413f50c281ef 100644
--- a/tools/testing/selftests/x86/Makefile
+++ b/tools/testing/selftests/x86/Makefile
@@ -11,7 +11,7 @@ CAN_BUILD_X86_64 := $(shell ./check_cc.sh "$(CC)" trivial_64bit_program.c)
 CAN_BUILD_WITH_NOPIE := $(shell ./check_cc.sh "$(CC)" trivial_program.c -no-pie)
 
 TARGETS_C_BOTHBITS := single_step_syscall sysret_ss_attrs syscall_nt test_mremap_vdso \
-			check_initial_reg_state sigreturn iopl ioperm \
+			check_initial_reg_state sigreturn iopl ioperm ioport_insn \
 			test_vsyscall mov_ss_trap sigtrap_loop \
 			syscall_arg_fault fsgsbase_restore sigaltstack int_signal
 TARGETS_C_BOTHBITS += nx_stack
diff --git a/tools/testing/selftests/x86/ioport_insn.c b/tools/testing/selftests/x86/ioport_insn.c
new file mode 100644
index 0000000000000..3a9cb2671018a
--- /dev/null
+++ b/tools/testing/selftests/x86/ioport_insn.c
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * ioport_insn.c - Test the port I/O instructions from user space
+ *
+ * Check the architectural behavior of the string I/O instructions with and
+ * without a REP prefix, and of the partial register write done by IN.
+ *
+ * The behavior is the same on bare metal and in a guest. Some guests emulate
+ * these instructions in the kernel, and the emulation must give the same
+ * result.
+ */
+
+#define _GNU_SOURCE
+#include <err.h>
+#include <stdio.h>
+#include <signal.h>
+#include <setjmp.h>
+#include <stdlib.h>
+#include <string.h>
+#include <errno.h>
+#include <unistd.h>
+#include <stdbool.h>
+#include <sys/io.h>
+#include <sys/mman.h>
+
+#include "helpers.h"
+
+/* The POST code port. A read or a write has no side effect. */
+#define PORT		0x80
+#define NR_PORTS	4
+
+#define BUF_SIZE	8192
+#define FILL		0x5a
+
+/* Large enough that an emulator can have to do the instruction in parts. */
+#define REP_COUNT_LARGE	5000
+
+static int nerrs;
+
+static jmp_buf jmpbuf;
+
+static unsigned char *buf;
+
+static void sigsegv(int sig, siginfo_t *si, void *ctx_void)
+{
+	siglongjmp(jmpbuf, 1);
+}
+
+static bool do_outs(bool rep, unsigned long *si, unsigned long *cx)
+{
+	sethandler(SIGSEGV, sigsegv, SA_RESETHAND);
+	if (sigsetjmp(jmpbuf, 1) != 0)
+		return false;
+
+	if (rep)
+		asm volatile ("rep outsb"
+			      : "+S" (*si), "+c" (*cx) : "d" (PORT) : "memory");
+	else
+		asm volatile ("outsb"
+			      : "+S" (*si), "+c" (*cx) : "d" (PORT) : "memory");
+
+	clearhandler(SIGSEGV);
+	return true;
+}
+
+static bool do_ins(bool rep, unsigned long *di, unsigned long *cx)
+{
+	sethandler(SIGSEGV, sigsegv, SA_RESETHAND);
+	if (sigsetjmp(jmpbuf, 1) != 0)
+		return false;
+
+	if (rep)
+		asm volatile ("rep insb"
+			      : "+D" (*di), "+c" (*cx) : "d" (PORT) : "memory");
+	else
+		asm volatile ("insb"
+			      : "+D" (*di), "+c" (*cx) : "d" (PORT) : "memory");
+
+	clearhandler(SIGSEGV);
+	return true;
+}
+
+/*
+ * Without a REP prefix the instruction transfers one element and ignores
+ * RCX. With a REP prefix it transfers RCX elements and leaves RCX at zero.
+ */
+static void test_string(bool in, bool rep, unsigned long count)
+{
+	unsigned long exp_adv = rep ? count : 1;
+	unsigned long exp_cx = rep ? 0 : count;
+	unsigned long ptr = (unsigned long)buf;
+	const char *insn = in ? "INSB" : "OUTSB";
+	const char *prefix = rep ? "REP " : "";
+	unsigned long cx = count;
+	unsigned long adv, i;
+	bool ok;
+
+	printf("[RUN]\t%s%s with RCX = %lu\n", prefix, insn, count);
+
+	memset(buf, FILL, BUF_SIZE);
+
+	ok = in ? do_ins(rep, &ptr, &cx) : do_outs(rep, &ptr, &cx);
+	if (!ok) {
+		printf("[FAIL]\t%s%s faulted\n", prefix, insn);
+		nerrs++;
+		return;
+	}
+
+	adv = ptr - (unsigned long)buf;
+	if (adv != exp_adv || cx != exp_cx) {
+		printf("[FAIL]\t%s%s: pointer advanced by %lu (expected %lu)",
+		       prefix, insn, adv, exp_adv);
+		printf(", RCX = %lu (expected %lu)\n", cx, exp_cx);
+		nerrs++;
+		return;
+	}
+
+	/* INS must not write more than the elements it transferred. */
+	for (i = exp_adv; in && i < BUF_SIZE; i++) {
+		if (buf[i] != FILL) {
+			printf("[FAIL]\t%s%s wrote to offset %lu\n",
+			       prefix, insn, i);
+			nerrs++;
+			return;
+		}
+	}
+
+	printf("[OK]\t%s%s: pointer advanced by %lu, RCX = %lu\n",
+	       prefix, insn, adv, cx);
+}
+
+/*
+ * An 8-bit or 16-bit IN keeps the upper bits of RAX. A 32-bit IN zero-extends
+ * the result into the full register.
+ */
+static void test_in(int size)
+{
+	const unsigned long init = (unsigned long)0x1122334455667788ULL;
+	unsigned long ax = init;
+	unsigned long keep;
+
+	printf("[RUN]\t%d-bit IN\n", size * 8);
+
+	switch (size) {
+	case 1:
+		asm volatile ("inb %%dx, %%al" : "+a" (ax) : "d" (PORT));
+		keep = ~0xffUL;
+		break;
+	case 2:
+		asm volatile ("inw %%dx, %%ax" : "+a" (ax) : "d" (PORT));
+		keep = ~0xffffUL;
+		break;
+	default:
+		asm volatile ("inl %%dx, %%eax" : "+a" (ax) : "d" (PORT));
+		keep = 0;
+		break;
+	}
+
+	if (keep && (ax & keep) != (init & keep)) {
+		printf("[FAIL]\t%d-bit IN changed the upper bits: RAX = 0x%lx (was 0x%lx)\n",
+		       size * 8, ax, init);
+		nerrs++;
+		return;
+	}
+
+	if (!keep && (ax & ~0xffffffffUL)) {
+		printf("[FAIL]\t32-bit IN did not zero-extend: RAX = 0x%lx\n", ax);
+		nerrs++;
+		return;
+	}
+
+	printf("[OK]\t%d-bit IN: RAX = 0x%lx\n", size * 8, ax);
+}
+
+int main(void)
+{
+	long page_size = sysconf(_SC_PAGESIZE);
+
+	if (ioperm(PORT, NR_PORTS, 1) != 0) {
+		printf("[SKIP]\tioperm(0x%x, %d, 1) failed (%d) -- try running as root\n",
+		       PORT, NR_PORTS, errno);
+		return KSFT_SKIP;
+	}
+
+	/*
+	 * Put an inaccessible page after the buffer. A string instruction
+	 * that does not stop then takes a fault and does not damage other
+	 * memory.
+	 */
+	buf = mmap(NULL, BUF_SIZE + page_size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (buf == MAP_FAILED)
+		err(1, "mmap");
+	if (mprotect(buf + BUF_SIZE, page_size, PROT_NONE) != 0)
+		err(1, "mprotect");
+
+	test_string(false, false, 5);
+	test_string(true, false, 5);
+
+	test_string(false, true, 5);
+	test_string(true, true, 5);
+	test_string(false, true, REP_COUNT_LARGE);
+	test_string(true, true, REP_COUNT_LARGE);
+
+	test_in(1);
+	test_in(2);
+	test_in(4);
+
+	return nerrs ? 1 : 0;
+}
-- 
2.53.0

