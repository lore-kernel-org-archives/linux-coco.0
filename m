Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790792;
	b=md7wgKaJqyXHifBISYltfY7wYZ0Aqpf2vNjwEE/3+x3Q8He0deFKelbD3WuEmaOsYtQb
	 X1U4NPG7WZvwg2I3DIbbp8BBDhDWSKnDYmNvHOOpZSj78Anezfn3ktHQKhTxCmpaJkL22
	 FYv5y2BT1MBVVqc/GBM42XaSbiK+1404j14Gui1BnX+ZiVSWtryt5YxuccYbuYAWvl3Fg
	 Z27+C4kIxbiFMXSBFrxciATkUidkVIRydFr5PD8wIVYhSFuaygZR2pzsghsJDDsR7lFPC
	 Y7lpziydYCtgXBreTOtyHybvuFvZhDLumavqupgKrSLuK3HWb6YkWWxUKFIVm8arfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790792;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=axvmzX8FKU2wiCt8CK8P5mJInR+3HIZgpg9QN+6psHM=;
	b=xBGRpLlrVMu8NEqvepN04bJBTyepBcib+MsfMqOSi7i00FRI0skpKh5sW2KQgVxDKU6M
	 xv1meIiDwOwhlrpz8SKaSbUxIzJIj7JsYCvv+WfBpTNGnXRgtnrY1mUv/QN7wcOupXaPc
	 wrisNjY0XqLDORyh/WDwnhwL5r4/73Yg+d1DYMA4G/72FaSv29JkoAGM8vBUBK+l6GGFd
	 G9lPoIJORO95JPWiI45XnNKrqIGD5Zw/VhhuhsGtzAsWL0n3SxRhJlRhH1ofSCPbkfHaY
	 FShyZzWh5ga0gVZi5gyIuR0R5+UCqzigTzB3mEK78/fYvYalCPDHuNgcpPDnYwaT8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Yjfnt5yx;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A82606A32D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 04:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Yjfnt5yx
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id D266340E0268;
	Wed,  9 Dec 2026 04:33:09 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kPhPELitDdGp; Wed,  9 Dec 2026 04:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796790784; bh=axvmzX8FKU2wiCt8CK8P5mJInR+3HIZgpg9QN+6psHM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Yjfnt5yxZ9Hy8rYwU4/jZXsEGqHSTK58iO98oMiRANwKmh1+xvuCOAvSa0dRaCcll
	 QJUgtYM06M4V984UCzZ5+rs7T7lIivsZkQ5Tw5z8EPh+Ch1IKm36x6SrRBBxL/TBJN
	 ijvUrN/Fs5E2UjmR0pAs7joZXTbO7oG2hlBNg93s09f/nv1FM/NHPzVK2Yh5vPZlV4
	 ZOMEjOMXvGGNx/bcoQRaeBkyYOQ7F7oU4+cCLItku3liHWHbZJsAPfm1RC489s/ENd
	 xmcpUT8aToFtPqeYJBX9T1eqAUSiE8kIdguiefdFoxRCGhJ3PZkTtAMXbiw4JS+xE4
	 +qbuwGQzisvjhtCrsDnWiR65HdeatMMHVRkKaHHDkTZ6IoUPfhhhPoh95s1dEaE9pU
	 IYP7LQja3nnimVDL7c3xv1uE35uYveBHdjeyOQL0+3V1D6bOT2RLBOF/SLGhTuxdi7
	 VVtJtDNqefKRjScj7cPW2y2an3WAm/Y4CY7YFM7mcAHRtO3seBKFo6fJ8eSjsxDG14
	 mxduiBJPyD9ijwm5tCpDwfIQUcfto1C/dCc1Xoata63c8tJ8j2n+qo4vhH7RJh+thh
	 uDFJvSMXTo5zmkM4XSnBT2EOXCiTTdslFK1oEkrNyqbnwa4WELCXtWYyF3AMG4IHYD
	 Zhh7hy2dO8hikZzedvdN4DO0=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 3460240E015B;
	Wed,  9 Dec 2026 04:32:51 +0000 (UTC)
Date: Tue, 8 Dec 2026 20:32:48 -0800
From: Borislav Petkov <bp@alien8.de>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>, Nikunj A Dadhania <nikunj@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Ashish Kalra <ashish.kalra@amd.com>,
	"H. Peter Anvin" <hpa@zytor.com>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] x86/sev: Fix string I/O count and retry in
 vc_handle_ioio()
Message-ID: <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
References: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>

On Tue, Dec 08, 2026 at 11:24:26AM -0500, Yuhan Ren wrote:
> vc_handle_ioio() has two bugs when emulating string I/O ((REP) INS/OUTS)
> instructions.
> 
> For non-REP string I/O, op_count is set to 1 and regs->cx is left
> unchanged, yet vc_handle_ioio() still evaluates:
> 
>   ret = regs->cx ? ES_RETRY : ES_OK;
> 
> Because non-REP INS/OUTS ignores rCX, any non-zero regs->cx causes
> vc_handle_ioio() to return ES_RETRY instead of ES_OK. rIP stays on the
> instruction while rDI/rSI advances on every #VC exception, repeating the
> I/O past the single operand until it faults.
> 
> For REP-prefixed string I/O, op_count is declared as unsigned int,
> truncating 64-bit regs->cx to 32 bits before clamping against
> ghcb_count. When regs->cx is a non-zero multiple of 2^32, op_count and
> exit_info_2 become 0, regs->cx is not decremented, and vc_handle_ioio()
> loops in ES_RETRY indefinitely without making forward progress.
> 
> Set ret to ES_RETRY only inside the IOIO_REP branch when regs->cx
> remains non-zero after decrementing (ret is already ES_OK at this
> point), and widen op_count and ghcb_count to u64 so 64-bit repeat counts
> are not truncated before clamping.

I just love this AI bullsh*t I have to weed through each time when having to
go through commit messages. Pls go and simplify this text, remove the text
that explains the code and concentrate on why this patch exists.

> Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
> ---
> Changes in v3:
> - Resend via git send-email without line wrapping (v2 hunk headers were
>   line-wrapped by the mail client).
> 
> Changes in v2:
> - Only assign ret = ES_RETRY when regs->cx is non-zero, as ret is already
>   ES_OK (Tom Lendacky).
> - Widen both op_count and ghcb_count to u64 to keep min() type-matched
>   without min_t() and maintain reverse Christmas tree declaration order.
> 
> Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
> error"); compiled arch/x86/coco/sev/vc-handle.o with W=1.
> 
> The non-REP insb overrun was reproduced live on a bare-metal AMD EPYC
> 9474F SEV-SNP guest (6.8 kernel, where vc_handle_ioio() is identical): a

We test with the upstream kernel. Not with something you found somewhere.

> CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
> guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
> PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
> reproducer available on request). The 64-bit REP truncation livelock was
> verified by code inspection.

In any case, Nikunj says tools/testing/selftests/x86/iopl.c is enough to
trigger this. Can you confirm?

Btw, Nikunj, pls send your set as a reply to this thread so that we have it
all in one place and we can hash out what goes where and if at all.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
