Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882181;
	b=LC0LpXra5IzfR/3av8QVAzcu/s/4JRQAQMlfwnpPo3QvHVr7bFQZO9iscWC/RDdu0rqc
	 VBz4peEFUNkx2eSwtVABwBio/Zr12w4gniIO5LOXTK1+o/ijQYezYvRMZkflzMZGvFO/p
	 ajxGmW1sLBpenGmzzRSCpRt7bhe+5IAE1AcozmD+7FhcHEbGhiyeKQrYh7EcYI1hIjwp5
	 2GZ6v+OmjZNi1Hy0auSOubtXqvrecb3WQQREza8EAVmj8N5+RzsIa+PQnfogHN+swP17x
	 PMkQZxyx/Owju6KDokr0MiLVTQnrgIIA+vT5OA/V2PPnoaYkRJYDmC7jo+V+ylq/H8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
	b=EM310OXSQ8G9B7GNDs+fojVeJ/qT2WT0U72nu+FZ41OxPctb3KMx3/P6z1eO5mkH/zq0
	 Yd5cvEWJFg7BJWQ9Y9plc9PgjGO2zzyAaHuuK4ol/tKgS55l4icqNQDxo/ZMBKmGce/iy
	 1x4a8vVpgy/n09EGJ3DSb3xqi1s0m+1cJOj8brSRGK4eW8PFddmrCmw4aCgSHNCGuMRp3
	 9XxwUiKAZgajPTyB8I2RcwaaDaYYRpieXPKEW3lZByjSU5/VxWpdmvbeLREFBbeRxIzg6
	 tBFIOADewPti8j2guaPFdCc4RB6bcuEHLsH3ZtpeMpbdp723AwJlLAJarANQbFeMg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e5WtG8Qp;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FA8606A330
	for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 19:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FA8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e5WtG8Qp
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce18f535d81so9628a12.3
        for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 11:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882180; x=1798486980; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=e5WtG8Qp/6d8cgVGyaJk5PAztSx95E3v8rj2Jwqs31MiEH5ISggK26fLUtHopofDKE
         g8sxEZU1nm26YmHSW/j8d7Sl7GngQXtQoylxasnCux6tWW/6RjSDwhvc1HUSAd2l0wI4
         prxTWxhYoigBq2Fu4dTA8d+S+M5zNYBbzRp44/huUY01sziRqGh6XVdwhMHFmnyDJbBX
         PRVht//hDUhEhvjBTzChD/V7c4HhhnMjUfKZQhghVwj0npd1BvZaFiat7kcVtiji+rr7
         Qz7OLi6hHIge5y29pipmfRGEo/KiT0tNlJ7EghytflU+7/LpPFzTUd3DmBN6inWsGV0L
         xZhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882180; x=1798486980;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=PUW5ieAd67+DFOc506GadwKnJRkwMa85oGDKtjxF0n+JMciFkW+fsC76D6HGwvpRec
         bKmghY91PNbRL/LBukKdUf/Oo0uZt5PGAYR51S8xsAvwosSDXuuFKUp47lYDZCryzVNa
         8WrYQihCxxijUem90rZ3SqoTE188AAR7yp01E1rQEL0hYUqI2e9VSzOj57DM/i/jH7rI
         XGct+Qy4tvCXBK1cNRRutY/vlHgb6I8YALXOuI0nu/5+Pm4X1CcBDACarBLtl7xKE54U
         h+NdZ87MUvF+WXq+36Xk+vh8XGbAanFBQVcwMK7Xg3q7WjYjKnpHadjsu/5oODNVW0Yf
         X56w==
X-Forwarded-Encrypted: i=1; AL+hErETZMrSYg+f7FUB0Jf5dMTDKyQP1VqjfTkTxsHdrDqfhmRCSuAcIR0E90CCZRU0eX5dG4jwqKeZJWKX@lists.linux.dev
X-Gm-Message-State: AB4q+uGkBDbfyoN4nnpIuvQuJy+YIwrGrzGVUWWKwVZKeymTtoJAgWQc
	+kGccCbsuTtVn7g7CnqHYb+IqGf1q4XNb8SgpOVYZV08doZxUx4FMKmC3+2RhWZ47o3A1mYKHOc
	Q/l/9Dw==
X-Received: from pjbpd14.prod.google.com ([2002:a17:90b:1dce:b0:3b3:e9f1:8371])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466
 with SMTP id 98e67ed59e1d1-3b9b3f24f72mr5979214a91.16.1797882179331; Mon, 21
 Dec 2026 11:42:59 -0800 (PST)
Date: Mon, 21 Dec 2026 11:42:58 -0800
In-Reply-To: <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-12-seanjc@google.com>
 <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
Message-ID: <aymBQnzso8z2STkc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 11/51] x86/tsc: Add dedicated hypervisor hooks for
 getting known TSC/CPU frequencies
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 8/6/26 16:35, Sean Christopherson wrote:
> >  .../admin-guide/kernel-parameters.txt         |  3 +-
> >  arch/x86/include/asm/acrn.h                   |  5 ----
> >  arch/x86/include/asm/x86_init.h               |  4 +++
> >  arch/x86/kernel/cpu/acrn.c                    | 10 +++++--
> >  arch/x86/kernel/cpu/mshyperv.c                |  6 ++--
> >  arch/x86/kernel/cpu/vmware.c                  |  8 ++---
> >  arch/x86/kernel/jailhouse.c                   |  6 ++--
> >  arch/x86/kernel/kvmclock.c                    |  6 ++--
> >  arch/x86/kernel/tsc.c                         | 29 ++++++++++++++-----
> >  arch/x86/xen/time.c                           |  4 +--
> >  10 files changed, 50 insertions(+), 31 deletions(-)
> 
> I think this needs to be refactored. This is both adding the new
> hypervisor hooks and the code that interacts with the platform hooks.
> Simultaneously, it moves several guests over.
>
> I was also surprised that the TDX/SEV hacks here:
> 
> >  	if (cc_platform_has(CC_ATTR_GUEST_SNP_SECURE_TSC))
> >  		known_tsc_khz = snp_secure_tsc_init();
> >  	else if (boot_cpu_has(X86_FEATURE_TDX_GUEST))
> >  		known_tsc_khz = tdx_tsc_init();
> >  
> > +	/*
> > +	 * If the TSC frequency wasn't provided by trusted firmware, try to get
> > +	 * it from the hypervisor (which is untrusted when running as a CoCo guest).
> > +	 */
> > +	if (!known_tsc_khz && x86_init.hyper.get_tsc_khz)
> > +		known_tsc_khz = x86_init.hyper.get_tsc_khz();
> 
> never ended up getting replaced by a "x86_init.hyper.get_tsc_khz" even
> later in the series (unless my grepping is failing me).

Because they aren't hypervisor specific hooks, they're vendor specific "arch"
hooks.  Critically, the information from snp_secure_tsc_init() and tdx_tsc_init()
comes from trusted firmware, not from the untrusted hypervisor.

> Some of this:
> 
> >  	if (early) {
> > -		cpu_khz = x86_platform.calibrate_cpu();
> > +		if (known_cpu_khz)
> > +			cpu_khz = known_cpu_khz;
> > +		else
> > +			cpu_khz = x86_platform.calibrate_cpu();
> 
> looks, to my untrained eye, like it is simply adding functionality for
> (known_)cpu_khz that's already present for tsc_early_khz/tsc_khz.

No?  tsc_early_khz is a user-provided param, and this code *sets* tsc_khz. 

> It _seems_ like something that deserves its own, separate patch and
> discussion.

This is that patch.  I can elaborate on:

  explicitly prioritize hypervisor-provided frequencies over native methods

if that would help.  The TL;DR is that hypervisors have been hacking in overrides
of native methods for years, this just formalizes that with dedicated APIs to
clean up the hackery.

> I _think_ I like where this is all going, though. This does start to pay
> off in ~17/51.
