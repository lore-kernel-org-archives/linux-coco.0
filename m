Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796717330;
	b=JIC4uwPLPf27u6sCJNcGYbbjx6m3UbnZonjuB6/0anZwGbxzIUZgI0ULNTuaMRbxdXRh
	 4KO/iO+Zk1GqesLMcfep5c8s/N6BhjXQRpJ97Fql/ARPy56j5vb8mPl8HY3yIejbl5b5y
	 1mbmYeECoyxkfW0hMh2FuvEfI6sD8UQasavbPaJxc0ThBABWDHHuSflS97xIhjr5RDdo2
	 AVIHBEhLf/c+8Wrim0PmCZ5EdQ6rA0Bh+iKJ0zbn7dUtu5UuQpeyeYQJqc+Ph9sTyE1XS
	 boe9HOihMMjlMpcAaz3pPgMe9XSELQxOyvT7Y8lIK28q1NzOMpquZS/8f3WpER19PIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
	b=3Q4LZzxAELnGb+F55KAaRPi3BbNXn+MvZATkCZa7K5g1MQ2z5LqS8SVX+LkHb9pNLhEJ
	 DF9XSilnl8+Wr3+oHdnikbGy+my29/oWHgCedgi2bcSVx1BjrNfIPHsSoZ1uNMqYOSOWH
	 n4+OsH9aNASTGBdDbQ6sPsffvhRkcK8ro7EgiZcI4I/zHMV9wf7b74OcUbLPJGWurCDGs
	 q4vAhWL+tBYwEtDM1kA5qUNWWHsVaGXwdE0s7DUOuJFViL/WS5lpbWyVlXhdXiKb1pnaK
	 80T+/ld0qr+ucYAQ+54P9VTNGVwypZ+DwZi9+ZTj1u86ttokzAbaRBFBX0VcMKGZkeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpZUIOI0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C41606A32D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 08:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpZUIOI0
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-451a49abd8aso3897013fac.3
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 00:08:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796717329; cv=none;
        d=google.com; s=arc-20260327;
        b=Cr7VyAAqPsmOBij8/xwieptYFhjsSkVqz8LBYJBd72esEjwNQ/PUYtj3KXgtWzB6s0
         Z2/ZoTaZu1ENXwZjD4VftVxbwi13rg1arJ0xahWFTJwKksiAzXkM9cFMgkConr4RWi2y
         ZET/hTQVLtTRdynpYM5D2/635bNN2fS6sv9qCdK6+lXmFYu9GxoiARC6rdoDT+y7k6lL
         op7A5bdt6S/PL8lOFxyfAaq6OmQco6QtB0aKOHJWnI9Ot43CsbsbMrVs0HBRMArlVmq/
         qQSD1GfFdqz3OYWsqE1KlQ4RjWp6ScHjVoWi/XmN/6h/qqa8+Zt7TaPIp0/8JEtaI44y
         Babw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
        fh=zAKyJ6S+JNX+MRW8KZ5Hr0kU9CElLXikRBoQVt8hBnc=;
        b=pqbYxAuzeMaK26SUt9Xa9haUFyQ1VjTehW21QjevGUammk2py7wmbrGrK/zUL0LoUi
         4gTcpWcmTCawSuufV5UfPctj/MK6AGdxNn/jM/tunSRC5axYUzhWUie9zcC+sVq0CiC5
         +cQU+1AZgYZilzGCsDo0NT892Kkda7qpox7cfbg3BYHlHUqAxUdI3VPskjJx6DpcDa8b
         KztWffIAjpPUUAZ1DfLbauvwRBhcWqpUkWtrjNG9zvc1HtSZqR9NwmPY7u2bBNDt3v4y
         Tx7XfAAr+bzZDHRLKrAWSS0NfgTQEqXZ4KODGKlNaYokrIknMA77WN5HiI206v3QH9eU
         8VrA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796717329; x=1797322129; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
        b=fpZUIOI0fglHeGXCTQd9Usmk+SVQRQycMRiq0INsIuKYfxt0tlxPCnR//ShBOgEUmM
         mBZIWGlExnLuFgRFXf8/sRvbIwRz9URT3PXeUy4oA3Ndqv9Ee8SMw5qUDj8C59JjgqSX
         +/EovjMT5cQ/vPIvYEtYgheGNUYrMwxGiviIO+tf2L1fD4iRoiN6nwK6Ef3ef+poVnc6
         f76u28Qkj1wCCD/OU97hdWpUBpIvKQnhfcWX48uG6lTyeCS5u2gt91uKgQMIyAxuY4qm
         jGN6BtTKV7jCe5UoPBMXJTgJuN/JJ+EU3KQWmCa8oe3co4WEKW4PugaD20CR0u3J8tgT
         KhQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717329; x=1797322129;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
        b=g1174DCcVR43B4WyxP0HqKqleYX1JlJSg1ib5T+m/zXBU8rurnvtK2pS4AyswrANXB
         r1Sge73GVLDJwXJBg7040WiT1UP7xlCtUWsxEPUpTJjjA0n54fOkqweAeNH4PtuYiCLc
         MBf14Y11eprnP5jTOnhzAAe/TIQ7S1TPcZggsBdVi3jJynFxBZ+DErSneIWnpCKkHkxe
         GK4XYxcSdU4L8+DX0oW9T+RMZxoYsSNUvKBKnPSzLQ0VYTLR2vU7YnXAUJfrolOkQ8Sq
         QikUQMKR/hHjZttseFqy8uy0JSSqWWd7gtFGQL4kgZckX1dNKgyS2l/LN0keCV5ju4Mk
         EqBg==
X-Forwarded-Encrypted: i=1; AL+hErHTalVkw9QNGuS0H3tbCwzGGisyynJZqaNEPFeQFn5hf9kvuFnu8oIRecYG0lKO5ZAd8hE+nv+6nZjf@lists.linux.dev
X-Gm-Message-State: AB4q+uETmJBCPGHKIb7zhnk3yZCTfCNJLGK1pQRq8fT59Ueck5+3K2YJ
	KUGeU89/+EkZ7lRljrDFmCnOLofJx77pJKzTcrz98DxdbcOZCjxIdzYXpjT2WQiA+rdPH14cL39
	vNe0CaaUoPteVmiV5dWlIxHi3Jb8Bqs8=
X-Gm-Gg: AZFdTZfdRksLZvy6XogN+NkMocAVs4w+6WYxwGeJXHYiC52m5b23QqJICyE9x1QXbe4
	IXm0QIgyRBn+vpR2rkBHztE3J21dAsdko67lpU92CcwugRbRO3jj3MpJSGyTeWBL4VSxpdqKZg2
	aS1NDwv0j0SbPSpcKyH53+hzuDiZGW7aTkEq/B6WuAmI4FoJclmWi60QNinrsjkGG1Ox3/9GCkG
	PidA1RIqdMruxpHenYuGKoW1jKTlC2y/yNryYogs/UBxs7tePwdfG5Fc4aX358wCJ8uJUHaejJ5
	aNLYaRrhHK0/zr0gUmp950cYPVZSVipo0Ytb4Ymz7I5prIVm/zpxwLY6zs7Fo8UmmyQOgmF49cB
	ubFAFLbTtk8jonrNkJP53b4jDeS/ybzWWGn3vIQ==
X-Received: by 2002:a05:6870:1595:b0:475:e066:770e with SMTP id
 586e51a60fabf-4e3d5d324c4mr12278632fac.21.1796717328958; Tue, 08 Dec 2026
 00:08:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 08:08:48 +0000
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 08:08:48 +0000
X-Gm-Features: Aa3M54oj6wvDY3cNvTksYi8ghmPPExrI11PtgNC7wrqj_3Xp5k66qlXVGzhGcNw
Message-ID: <CAOFUVe5OvJw7SKNLc=9MG3BroVcavz+6q6N9Eg2ZtmnDHVmNZg@mail.gmail.com>
Subject: [PATCH] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Tom Lendacky <thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>, 
	Ashish Kalra <ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vc_handle_ioio() has two bugs when emulating string I/O ((REP) INS/OUTS)
instructions.

For non-REP string I/O, op_count is set to 1 and regs->cx is left
unchanged, yet vc_handle_ioio() still evaluates:

  ret = regs->cx ? ES_RETRY : ES_OK;

Because non-REP INS/OUTS ignores rCX, any non-zero regs->cx causes
vc_handle_ioio() to return ES_RETRY instead of ES_OK. RIP stays on the
instruction while rDI/rSI advances on every #VC exception, repeating the
I/O past the single operand until it faults on an unmapped page.

For REP-prefixed string I/O, op_count is declared as unsigned int,
truncating 64-bit regs->cx to 32 bits before clamping against
ghcb_count. When regs->cx is a non-zero multiple of 2^32, op_count and
exit_info_2 become 0, regs->cx is not decremented, and vc_handle_ioio()
loops in ES_RETRY indefinitely without making forward progress.

Evaluate ES_RETRY only inside the IOIO_REP branch after decrementing
regs->cx, and widen op_count to u64 using min_t(u64, op_count,
ghcb_count) so 64-bit repeat counts are not truncated before clamping.

Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: stable@vger.kernel.org
---
Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error").

The non-REP insb overrun was reproduced live on a bare-metal AMD EPYC
9474F SEV-SNP guest (6.8 kernel, where vc_handle_ioio() is identical): a
CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
reproducer available on request). The 64-bit REP truncation livelock was
verified by code inspection.

Identified during AI-assisted code review; root cause, bare-metal
reproduction, and patch were manually verified.

 arch/x86/coco/sev/vc-shared.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/x86/coco/sev/vc-shared.c b/arch/x86/coco/sev/vc-shared.c
index 58b2f985d546..e51f38061914 100644
--- a/arch/x86/coco/sev/vc-shared.c
+++ b/arch/x86/coco/sev/vc-shared.c
@@ -320,10 +320,10 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 		/* (REP) INS/OUTS */

 		bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
-		unsigned int io_bytes, exit_bytes;
-		unsigned int ghcb_count, op_count;
+		unsigned int io_bytes, exit_bytes, ghcb_count;
 		unsigned long es_base;
 		u64 sw_scratch;
+		u64 op_count;

 		/*
 		 * For the string variants with rep prefix the amount of in/out
@@ -335,7 +335,7 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 		ghcb_count = sizeof(ghcb->shared_buffer) / io_bytes;

 		op_count    = (exit_info_1 & IOIO_REP) ? regs->cx : 1;
-		exit_info_2 = min(op_count, ghcb_count);
+		exit_info_2 = min_t(u64, op_count, ghcb_count);
 		exit_bytes  = exit_info_2 * io_bytes;

 		es_base = insn_get_seg_base(ctxt->regs, INAT_SEG_REG_ES);
@@ -382,10 +382,10 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 				regs->si += exit_bytes;
 		}

-		if (exit_info_1 & IOIO_REP)
+		if (exit_info_1 & IOIO_REP) {
 			regs->cx -= exit_info_2;
-
-		ret = regs->cx ? ES_RETRY : ES_OK;
+			ret = regs->cx ? ES_RETRY : ES_OK;
+		}

 	} else {

-- 
2.56.1
