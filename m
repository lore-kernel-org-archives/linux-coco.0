Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743302;
	b=zY6h7mjV7j84GeCbVd4teybIJOIE5g3ZQUQFmXeLiaMSVLBqNiHK/ouhrlrbqqmhHRRM
	 ZgN3cRyuzOv82OV9dKjSTFpHUOGri3nwksLNy2yEBF3oodok1AwYI1U1rw2Y/+P6SPffi
	 8RiUrM3e7pL6B7iPgRiNqRvpdpudhmG9+Ax5k64mUaKiIk9pC0FKuSerwql87TJQTc5q9
	 jFABFHHFFzIPnCfo0mGwMccMK57mYXV+Jdm0ooxQGoC/Y54jSF8WJnHhQ9A6zW0VhLNrN
	 ewi26D0Xu9+IOpJox3xyQml/SUYlXCaefxG8pRADGEiD8ewFzOLCTd+FE8xhig9/xlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
	b=gDMGRZcZogijAD8AYvHasQVUaI81LIarsGiWQeVpqAss6lWUnQClRPCTwlTy0aI5I4yf
	 IZNf3CqNRnM+9b9t0nLEbIfRhcLfnlnBDziEl6922aLjWFlQBwLINo40Xp/nV1xzIpdSg
	 PEAOzAcKEiCgFN5gqZ+zqlhF15LftpvwwEmyfFLqNdVQbAxD1FpAfZ1h6Z56wDH2wpDyx
	 xw4+47Cv/7jdeKIrZ9UN28A+ChVS1m0bHYWXxEKdHL5PsyhQ+hhJenejrkvXLPXPZ2lL7
	 pkiNAAmlHkUAtAcpVxZoS28K75dqjryIqFr1N6r6XDftz+VAPz2ZtpqJ7ZuHTmINMTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDaifgeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810A2606A68D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 15:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810A2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDaifgeL
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71c180e6d00so831713eaf.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 07:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743301; cv=none;
        d=google.com; s=arc-20260327;
        b=sEzXnMSqM7OaehW1h9/EcuXX9RyUO/eJzJ8ABrgWACzJ4UpjkotTf/1Ps07gM4R0Xj
         RmX4CpNZ7oTFOFoIg3g2unBUVbyLFYA9+tFkLma3EmArj1MgmnDo/MLXJCOH0NlnONjO
         bRH+1sGEpcXS/1Bmlg4Fm0y9qJFhW7mQXNyzyhyklG/DcA/ESvfq+s0S3XI5D4Lo0UI1
         wjogOHTdtBMd+kyCVj8pVwVHT0ZZfTF9u5GyEyi4q/qR4GwKTGb0jF/6AmGYBduI+K1r
         Etf399cKlPmYp9+OIg42UE5BVjt4Yjz8OrvhfnjUWYA9qEUfWZnCYLYxAhynWFdNj/DB
         RB1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
        fh=+QJ54fmw0a1AuUrbCCMOt9MRk0kDA5NYGJQULJu7KNI=;
        b=jDvsGxDGW0UwoINfJ4YS468pMjFsBacjbgt5IWfdJ20H8Vt6FqnBlq4SDVKj4eqcxO
         BReb8/Zx2/PWgww4yfnbcfRQB6oIX4Qq15YK9t9fZBfdyXuuuJ2ajo3qkpM2m5Rs+TD1
         ezYCyRYDxLoalcqujPumgp10W4TEGJquQ9+uHlgqrtD34wLCIYL+smmDjkduH2nO/rAk
         kq4MbgvpnHzeBglLk96yhuhFsk6jsQjkw81ov33u6SzUF3xMyDFKOHQS+/vtiS3AGgN7
         zW/0RzVtSrV9VEI1LzN0zMsTLTgH5E2qIxMloFu1c1qrUKkIOu74UF2y1x/vF/STEVlT
         U8Tw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743301; x=1797348101; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
        b=tDaifgeLVtNfXSHW+6gs7ADQcuiUG6SIr+36MHxh1ZvdJfZDp6rRDoCGKq95HYJBcE
         9bVwNmt/olIqb10TiNkILpBEhiP8LUgn6XGw9xrkMkd8kXXCUQLJ8HYem24y+gOCTYXK
         T4bDFJxWbd3OM5jgt0SkBHiFRS7SZyxzVUxGvpsV+PtDPfmc3NQnBi/YM7sTcwHGhVbh
         bA7vSGd5ktk9T5Mk835Ub5UC5JMzgeAMk3vUzPSCvFufI0Ok53U3bRxlT88rPh3dIz1b
         QDQIbHkPb5693N1mZucRXyny2GIlxoLJoa1JhCnW5op6HTRvk95glGxjuRZl92Fbubs5
         i+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743301; x=1797348101;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
        b=dMtFn2MsSqNXH9bbMpexBKG0eJ2/oNNJ6fk3Ti6cxeqC4e5l8Z0Qa0u2MrNJbE4ZnN
         XbI02fIbxzoifHo68BxVZv4Pai6A1X0U4lB7UQr7b6rCMbqb6FxXb4lyeND2FKylLL+2
         ksCgQnn/A6BT1a6KWvdoCTk7sZ1wmTO+RPlVJcaM6tRj4syAomR35RGUFhXPpkWsknbo
         nulvf9+a91kGlheRBcUfFMZF9QQcFu7CnPcZcjak2WlIqtV828wYtHImE0/f1boyjAN1
         cOFtZJCTCBUxROngIDaMCyv2D/gIMbxowYPDb2HBhWO3WzbFhM1F45wx0jh3Nh8GGKB0
         NSQg==
X-Forwarded-Encrypted: i=1; AL+hErF4W/kOG2mE3IXj3DlGLfwT/gBzQR2zo4fjsw51FAJFYseTY0nOAHnjOq9q5cxjsVmcOTkjWsxmcsJB@lists.linux.dev
X-Gm-Message-State: APuU4Z/L2FB19VSXq/ooRBSXBYBIrsxC1IxxczG7PbEEBWBPMu8fd5HN
	kEus5GuPG0fSf4qrCrydf/z8wQcaX9HcMSU5gJMZpU3NuLrLqTq4VPnnbRKSD+qGQb5DrWUuHOr
	0mYrdQpDsabZHfr2PvCM7EJV1qw5xxNM=
X-Gm-Gg: AZFdTZeLnxmrjs2HDbqAlw2+3LNQIX54q27j9/Fd8CbtiYYFa1eeodIXVXBAYSZt54C
	gbiEMP1Z6cCSdHOgFgQ6/Qf9cxUPkEbqDHVxEVomxL+mJTxYMqiP9X5fY91/E8f+0qfYka8PyyH
	bRy6LIK0pYTJJrqmmN5M8fu1IwQWCRdo/hOglxvKqisWsT77xYabHaPMpjnsSo8gKYBJkvZpgp7
	AMeCxLAGZLuWVxlEiECdlFOUW1L2Kvd+CgNZflN++CMxwzip5MfaYco/OgIr6d9jPBtJ2pZu2DI
	y4TWpZJXmvLwwepHdVX1za8VRCggJYtEdWhV/Eka51pdPl9Qk+2Rf5nRFAZwMgLHk5KQBKTSPld
	PtwuqXPcMzssUmhmyGHbPmyU=
X-Received: by 2002:a05:6820:f029:b0:71a:e7ba:8aef with SMTP id
 006d021491bc7-71bf1ad5ce7mr11293046eaf.13.1796743301350; Tue, 08 Dec 2026
 07:21:41 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:21:40 -0800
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
Date: Tue, 8 Dec 2026 07:21:40 -0800
X-Gm-Features: Aa3M54ryCldI5Q6HYsg8gYN5RE8WZmWc9hYoVjHslJWwlF-03BrU4CzhVP3D1ZA
Message-ID: <CAOFUVe6kJ4GSFeFEm2La04av2KO49UX0Gw0nrpqH_0WgNFBBVQ@mail.gmail.com>
Subject: [PATCH v2] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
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
@@ -320,10 +320,9 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 		/* (REP) INS/OUTS */

 		bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
+		u64 sw_scratch, ghcb_count, op_count;
 		unsigned int io_bytes, exit_bytes;
-		unsigned int ghcb_count, op_count;
 		unsigned long es_base;
-		u64 sw_scratch;

 		/*
 		 * For the string variants with rep prefix the amount of in/out
@@ -382,10 +381,11 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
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
