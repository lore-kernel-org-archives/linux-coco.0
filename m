Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747073;
	b=IH8sOdLttuZe1EWOE+hhQRS2fWF/W4VunAfsyur96C6+MLyaul6i5rsIIdyId7zsg+OC
	 EgXh5BwTJuV+5YPAKf+0r9AKZQf14cDW+goFJqtSlWKlgyfGJV9Mg1r7dvQYwGzlpDmwP
	 zKNV/U16yAR/8jR03SturAxF1+9m0aba8T6ZhvZPXSfzVQv3jmFR0dgQkrwMtSgukmOBV
	 Um+XV1udsJ+JWCeUMXwYn9GNjyZbUXRqucjwzZeeOJeg5/0U7myPDAXe9dezkTmNgVQDg
	 aH+otxgVg1TcFhxc3ujrQn0U2aDHBC244e6FRSuW4ysxQCnKWzzqCwU6p9NqoAAF0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/31wtQvbV+1/ysv1XE7YXrzoQ2OQYRFjP+0hCLayCOo=;
	b=nU5JOs+nw1Vu+wzUqB8H9KEh3M1io8Y/d/JZDqShpiMvuwLvF1l5B8/jTxgEgs16iiZc
	 Z2m8aHPWSeSQpcbAoeN1nRdSG9KA2duZ3oghiB5pj0Lm5DAbBNEG4INqW1CD4XmkgzeUY
	 00sEdKNFNSB1Ge2hRWW8GaE+pYrlcNbX9LgXD1bWKP2r9tBMI4Lrw/T9t8cPoLkqB8dul
	 LzCliusQhUthvU3hMmtCjO2Wt3I/1HTzWVIFRWK8HUTaSO9rDNsRdhuUWFoL9NPp0K5Iq
	 J8FFLJgzQO2MOL7FOvf2eq0QokSP3dbf+ur1l2e0wk8Pjr2Zh84TEnhUCFtqyMecZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGLRISKc;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92D1606A31D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 16:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGLRISKc
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso4003473c88.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 08:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747072; x=1797351872; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/31wtQvbV+1/ysv1XE7YXrzoQ2OQYRFjP+0hCLayCOo=;
        b=pGLRISKcgUOxz5ueJIrVXEzYQ2Pf1z7bi+3QR9uvN+UZAEBiAS8Pm2dmkoFL1Ws5v7
         XjPtrFiSFi3yBvpjmWJu41E/j6zz0px1UxY3qxZn3YykSP5hU9mmIFGbJXTVzsKjGnVo
         OnbroyIgh3oTFlHMLn9+MIljNlV7saOdIZhriLQLh5GAVLE0/JgpRlB7kdFZK5rYrHCh
         VN3QlOyOO0Pwy8qfbk8TA9h1eBj4w4WECzeFbdwj/PeHDAq48iZu0+1oJxsQhNdyVUrB
         el5Bis/N0H90jAf4GCDEcgxw+2QpjMsUViDTlnSYQj6gx3HPdIlSgbBdXt67J6Xs4Olt
         f3/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747072; x=1797351872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/31wtQvbV+1/ysv1XE7YXrzoQ2OQYRFjP+0hCLayCOo=;
        b=R0vfL/fpPu9O+d87TZZjfcAPhVSBskE4DOmSG+/5hZR2uI6/0XzJzP+MAWHeMsONK6
         JyYaFawlyDJmthbzAv9JLoneI06W7Q9r/d/DHHs8U7qgvZesllgBrdYhEYJbC2JiZjNw
         GI2+yPPgPokIS/W2zlO7VwEuqTXLwgt5uEgr4UvKnPmwmu0FTRRsWCKzL3YTmPTN5cS4
         t/UnWUPd6Y9tdAQGvaMUMutfqrybV7g+pAhJC7QRJOrZBt6V72F6WZnn5E4qcLukb00p
         9KsvR+BaEkQAi5KquIZJanIl8GS0EsRc+X0akLoYc9hF3th+LapubG8E4i0GKele2HYD
         QFxA==
X-Forwarded-Encrypted: i=1; AL+hErFNULO+PI6ZCD5SlULaSFWXpPTMIKSi/hJxbl28v1ozKWUYhR+aghks6J8nY0hicM5UUbzB5c2UlQkJ@lists.linux.dev
X-Gm-Message-State: APuU4Z/6q+WbN245jfvM5CWYmjP1NTcZ5WdI9gE/0C5S+mmuMAWojAjX
	1noUAuUI5QklOfa4OcL37zK+gLh5EgWxhvnF+dhyqEbNw0mk4fijxQ+K
X-Gm-Gg: AZFdTZfi0vlTH5PzZK1G8LZWK/14hLG92rJdS39q4oaMxfT+F5ncWNEQ6XGF/g7YxQV
	fi7uiR75xhXNK0AqLutaXXVIcAFLSI/3oVYYP/nwe24fniNZ9Y0qFXs48fzw9C4MEIt51MYJXeI
	7T60lzou96loaFJ3ovjHar3I3w0G6Z3F/9UKEQ8Z41Nqh/3qsz37+45Y4p2vQuN+Wde34Ed20Ae
	tTtW//aH5JkZ+pHhgWz8/SMANftGXoddrVq/MWPTjNVumfMmN8YzhjXg7D7Rg9oIJsNG6tOFDQ4
	P+rRiMMU38GBy7gPmvvAi9w6nrjy1mRXJy+KzfssVPECrwAOf11a/OXyXMwKh5T3N2rPCwZIPKh
	y1j5mQYM8l8OZQms4gBUbnhSBhMzPJkNSehpJcwBJwwEB7L8woeOGn7zcqPtQwg7VLDPpTeFQIj
	hcEavnOfnWW666ieQcJd24q9TL9u9bchK3MadkTtZYQRAsjgV8JyZAEYpzKsgO+LRZ8aNyXYbiN
	O57LMuSG9iJpCMCpk5Ds550N6i1YzFBjDwPtMRyd+L266kI7/q1+c+EQU8WdCbM4eMSbmRZd+HH
	bknEfSaxgWZZtLl2cbOf504ELWjPXg==
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1b5d70d1a4emr13640617c88.15.1796747071822;
        Tue, 08 Dec 2026 08:24:31 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43633477c88.15.2026.12.08.08.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:31 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: Tom Lendacky <thomas.lendacky@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
Date: Tue,  8 Dec 2026 11:24:26 -0500
Message-ID: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

vc_handle_ioio() has two bugs when emulating string I/O ((REP) INS/OUTS)
instructions.

For non-REP string I/O, op_count is set to 1 and regs->cx is left
unchanged, yet vc_handle_ioio() still evaluates:

  ret = regs->cx ? ES_RETRY : ES_OK;

Because non-REP INS/OUTS ignores rCX, any non-zero regs->cx causes
vc_handle_ioio() to return ES_RETRY instead of ES_OK. rIP stays on the
instruction while rDI/rSI advances on every #VC exception, repeating the
I/O past the single operand until it faults.

For REP-prefixed string I/O, op_count is declared as unsigned int,
truncating 64-bit regs->cx to 32 bits before clamping against
ghcb_count. When regs->cx is a non-zero multiple of 2^32, op_count and
exit_info_2 become 0, regs->cx is not decremented, and vc_handle_ioio()
loops in ES_RETRY indefinitely without making forward progress.

Set ret to ES_RETRY only inside the IOIO_REP branch when regs->cx
remains non-zero after decrementing (ret is already ES_OK at this
point), and widen op_count and ghcb_count to u64 so 64-bit repeat counts
are not truncated before clamping.

Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v3:
- Resend via git send-email without line wrapping (v2 hunk headers were
  line-wrapped by the mail client).

Changes in v2:
- Only assign ret = ES_RETRY when regs->cx is non-zero, as ret is already
  ES_OK (Tom Lendacky).
- Widen both op_count and ghcb_count to u64 to keep min() type-matched
  without min_t() and maintain reverse Christmas tree declaration order.

Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error"); compiled arch/x86/coco/sev/vc-handle.o with W=1.

The non-REP insb overrun was reproduced live on a bare-metal AMD EPYC
9474F SEV-SNP guest (6.8 kernel, where vc_handle_ioio() is identical): a
CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
reproducer available on request). The 64-bit REP truncation livelock was
verified by code inspection.

Found during AI-assisted code review; root cause, bare-metal
reproduction, and fix were manually verified.

 arch/x86/coco/sev/vc-shared.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/coco/sev/vc-shared.c b/arch/x86/coco/sev/vc-shared.c
index 58b2f985d..bf9120029 100644
--- a/arch/x86/coco/sev/vc-shared.c
+++ b/arch/x86/coco/sev/vc-shared.c
@@ -320,10 +320,9 @@ static enum es_result vc_handle_ioio(struct ghcb *ghcb, struct es_em_ctxt *ctxt)
 		/* (REP) INS/OUTS */
 
 		bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
+		u64 sw_scratch, ghcb_count, op_count;
 		unsigned int io_bytes, exit_bytes;
-		unsigned int ghcb_count, op_count;
 		unsigned long es_base;
-		u64 sw_scratch;
 
 		/*
 		 * For the string variants with rep prefix the amount of in/out
@@ -382,10 +381,11 @@ static enum es_result vc_handle_ioio(struct ghcb *ghcb, struct es_em_ctxt *ctxt)
 				regs->si += exit_bytes;
 		}
 
-		if (exit_info_1 & IOIO_REP)
+		if (exit_info_1 & IOIO_REP) {
 			regs->cx -= exit_info_2;
-
-		ret = regs->cx ? ES_RETRY : ES_OK;
+			if (regs->cx)
+				ret = ES_RETRY;
+		}
 
 	} else {
 
-- 
2.56.1
