Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826635;
	b=JQDxf6cmyEv5PbiCK2bvvmu6tt+FIQYFS0E2ZVHqqFgVxUJlRA2q0bjUkPqgCI5MOxt9
	 ngUu5JQ8lYcUM6XvewaHwLS14KwEmr0q/fW3ZSoZxDK+SL29auX1VtnzXSjBxm5zGc/LL
	 sgAfni0JBocbv+fWDBU7qkY0oqRx4kwvphl7qoLCCu+tuYn2US7zejLiGbuEPaOKWPJut
	 wnoGb8iUO4eo4rluCBwWQCqV4KClKMijycmKc1DOjIyUIhIDIa8P/6kXmZGLdiM7GSfX7
	 8TxtWr6EX/KGnMzzWFeUqkzDgEXhQMA5UTqAM6xPb9jDHWR9INQfrUt+nAHm/4Bv3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
	b=PHlXjCNe6UQ6fsGnZf+MyjxdpQ/FcpHFQ2mwpsEWG79w4yVWxBLUm9AEOq8nZUAIK2Lc
	 HrxxBtdVzFEVmOaJlUxaTDmjZJlOqYiJT6VITQSr6O/xpDj6tAFHr59kC/Qep/5ekQ0Em
	 zuechSsyTv9X1o8Q5rHIazPsMcmHKfFwFZMOPPEfVEINXghGIgH4DPu9jHewY9+SKuhvA
	 oockhdxSA3wBYXlsGxI8M0PHZDFBvJMGtqOVEs0xHIEn7DFJi1xvA94UdZirvuNOyT3ss
	 BhidL4tKGrycysU+xSneEpOIPI/UErYRckFEKJUrx4kJuBu/zo0nlQY6l6g2+f5LhCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzjUC15u;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B34606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzjUC15u
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1413478c88.1
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 06:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826634; x=1797431434; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
        b=EzjUC15uYo2ftUBUbuMD/vYpAJAh8w4xcEDQJhrghMafa29l5zzTN+w46/4tYYSVda
         M+5D6+RSQjQqqb+jYntPxXhZIj8NT70CVNGqIilQGFNmY18bvvTZF5FAqP07CnvGu0u/
         nEEilycWDwhYRYJDyRtAMqdjFq95J8BTC/m6CEYJy9Y8DKYDsEyE1M2bj7b6CTY2NPHo
         1rtZff5R66kxM1xXUfZyqP3OplBN9zFgT2NIjlU0hJjI0zjpc5nWQ/PAt1fBp+y2kDsU
         KdtYBmgsSIZyw0GMnnlbpMyeNUosSztGHEYJ5BSWccGnmQT6A8CJupP7RlKVpcIkJ3di
         uGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826634; x=1797431434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
        b=iWrOlTErOec9kA1/u/8pLW/e19qMcciweQGUkLc4sCCb+fuM+AbowolwfSo1M10I58
         5HF8EDKzXj8Xv3Lk1Tc/59bhqiqLZf84Zc7r97iTYIA/IodhhOvlVYV8AChqdljRUgx/
         fTH5nigwmu9tq/3iR9h4458NDxRD1S/Ce5ktK6X4NSBnqj6PU/twvQX4q6wYONYlRb9b
         3X1jwbOK5EKPZ+rbV9vzQ15pQQrYbPiF+uULSS2dHH4Bc4rMz/IanK9rP/U9PQ6pWE/A
         4WT56fR60IjP2us/nqX7m4apCu9xcN0CIVU0xqiI7qOtTSP++LQVy7Lebf+HYk+6JbCZ
         TD7A==
X-Forwarded-Encrypted: i=1; AL+hErF2Lw9I0V0StgN/j6dfqRd9Do9sz2Li3wYvf+xUukwJmzVELip7mIW3D2ad420T/vPlTFhbNZ87IrvG@lists.linux.dev
X-Gm-Message-State: AB4q+uF18ViPtWtspk/SWCTFDZLCrlX2jn3H+OGCnZSyayhsrMeOKX4f
	l947c93/hZOcnd8y+Fpbzpd1LJuQg9OV386polt0FL/2NqJA+6JKg6zi
X-Gm-Gg: AZFdTZdldWLUF7WNQU9JeyQfGeS4YxUnGUV6PGQuEJ90f5ZKkjDYlkKhfnJAlDdz1YC
	06ybVqyLrudyCA0MFe6beXwnK3lahMXsOFgwGUfZUC0WAuDXF1t1U3CB/EchKcv/e2BGLV1TCLq
	Z7xE2JQWSZlwOcaEV7U7ZfKtEPZ5U2moXh9qR0OIZ9KlBgRZheGRUE3TVo5DJ2UKkNoRoTK1vsr
	WPsD7QzaWov1cbklGiA6/4ezXxO3ceThnpWQAIXw1FQ8ZENqMqybyDJCa33mMqHq2ZPPxDb0hx9
	mM0cwMf1bF/cPsbvqx5ZErV5VuMUze6iPv+N/xBqmm4XwVjZ/HIP/vIN+nfGfmgvli+PfQDkOfR
	utFZVFchKYEU9QjuotDRe0aNEqfRGQLNrh8opNbx64Ek3JNKw4OcopS9tnI5k9RD/FQH8mCZ+bD
	Hd5ykBhshQhRjhs7zrjriloNPnFWSSfWc1LmxtCddOR0fwFRFEWs7ShQlF7UdR/aTIgauFeMiff
	EQVTzRLk2qHpfOLU0KKV0LZs59SpvqVfEJK/ZCMTupBt0Ug1HLPsVDP4HDFmRkq1BRvxNhJIqbD
	KtpSdNgA7NDl2T5y3Yd1ZoWu8v06xB+QOYy1G1qzMEhZ+ihoL7M=
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389bc42d827mr3168409eec.2.1796826633582;
        Wed, 09 Dec 2026 06:30:33 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm8410160eec.20.2026.12.09.06.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:30:33 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
X-Google-Original-From: Yuhan Ren <Kh05ifr4nD98@gmail.com>
To: Vitaly Kuznetsov <vkuznets@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted() failure
Date: Wed,  9 Dec 2026 09:30:28 -0500
Message-ID: <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com> <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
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

From: Yuhan Ren <kh05ifr4nd98@gmail.com>

On Wed, Dec 09, 2026 at 01:09:29PM +0100, Vitaly Kuznetsov wrote:
> Another idea here is to do the same thing alloc_dma_pages() does: try
> encrypting pages back and then only leak them if encryption
> fails. (Maybe we can have an API which does this combo?)

Thanks for the review. I did confirm this live on v7.4-rc6 in a TDX 1.5
guest (possible_cpus=65, failing the kvmclock MapGPA with EINVAL):
unpatched hands the still-shared page back to buddy where SLAB picks it
up, and the patch keeps it out of circulation.

I tried the alloc_dma_pages() retry-encrypt idea on the same TDX boot
too -- set_memory_encrypted() does flip the PTE back, though tdx.c's
nr_shared ends up off by one (32767 vs 32768 shared PTEs) because
tdx_enc_status_change_finish() skips the add on decrypt failure but
still subtracts on re-encrypt. A shared helper would want that sorted
out first, so keeping the one-shot __init kvmclock path as a plain leak
seems cleaner, at least for now.

Regards,
Yuhan
