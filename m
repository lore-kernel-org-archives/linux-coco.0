Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450057;
	b=V5xMlJpfS1Z26J2hf1IYUhkTxXyOdqbLUHdGbUvo+Z4Pyjri15NFM7Q17BMID64uEqzO
	 hUe3jJnelIh9ZO1+M+d6ao9ZYcJN4PFRwsqIOXVn18bD1Fa4fj69rw71ZdyVBxAPUC0yE
	 C35u0F+Wje/vi/Po2RdtZ05we5ooJQwyMTL98cVy2hST0+N75buatToRNkzOus7T8WRd2
	 9dq09W/O92fk4w+jnJSBsB2QTF4aTL6+tzUk7A6FaevCfroxUxSSP14lWcHkmWM65zb4T
	 2Y9FZLZH/Te4csuuL4zhz6HHPsBrwNFi1avS+XbqC3JtnVFrNTYdUtp6EH3J3vx204w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
	b=DErq2hILf4VLgQOhpmp0wQIpsJai7qpqG4u+/SKWyKXhoGSb7BWVG2D0lfNDw5Qkl7t4
	 H70OBe1Iunrr52i984YE3deFZ+DRJHqCXJNGk2Av+uYb3v97fssT1fKiQxVtul9erx19t
	 sKj27CZAo2KWEo/CdjHF3ZV8ELu+XUEERjz4flImoKKRWLsPEwRud5Z4XAALHBK/aVWCM
	 RYFkwnWBcj/W2fi04Dl1dlQZxoh0BxFHboVLunZjU/3HZwj+tAcr4D8orV9RlgPKBuDC7
	 ccREjFcXLv8lizvIXvmhWEvMMwjVyv0LCef4kp3oZKWssLEi+9RK4Jz4SXleHZmvpzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGuMwBjG;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6667B606A33A
	for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6667B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGuMwBjG
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05c68629cso24246015ad.1
        for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450056; x=1798054856; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=dGuMwBjGVsEXHgJrY4tm3br2YxEXZLanYBaY4ZXJNwUdwKp35MvbLLudk4VbkKJOHH
         ncFw6RCXoPaWr3mpNTfPWasAwDTYXxFAm5r9SBU9ZaI0IowwPkxvgvYFjJtEicId1dWt
         DgZDEY+7uHm+5pOrBpSUN8BE+P8OaNIR8T+Sv9tJJ6jrxCqZmdbIBBLxNbc7s9CYq5jM
         el5rY6Imz3cJkXsvmbrDfNItvqkyq72O4D0ZTsub5TBW1dPrAi4uY21EkbhBtBZImwRb
         PBv7Nf7ZxcN0dGGJegWtYk9jiMz23h1Dm/u/2e1Vh7ACP5pWzaUFO/4N1e02R5BWnMom
         /yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450056; x=1798054856;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=w+McG7xM3LqZF7W1JSl/cOrclOmcN/EpAdY1DV4V3AGMixyKp07k/wlFxrZyudZLTf
         cojhaOdJ3bslqPlKKj5c5p2FeQt6mCoTAQB7FXzXX8d4xD//1Y1tx4Ypbqiiuawz71XF
         pASMKJQVhV2o0dSLih1xwqIBBlWR+9MmZ6rpoNY0Qi/FBaEvY07MvlB4OzP29gmO30AR
         SxJdqm1Ou26pLtYOYYSJdF2gwQqryIBASsR6ruqsAsIE3XhSWnnZQ4Pwca7vYhJqnCs9
         KEjPcP2Ia0nXw7cMn3/sa3HEmsqsj2TJ2Og4uy3sLXGd6AQnP97FgHu5A8GkXmGutcUq
         fIAQ==
X-Forwarded-Encrypted: i=1; AL+hErGl5s0PgALoThYegovIuM2EJqdvtn0FCS6BP4Z/+xpLJI3+wQnfhGbDcFLhYe5CBhhuXKZFYNgBmL5q@lists.linux.dev
X-Gm-Message-State: AB4q+uE/r91w7z2eCEmqk+ukuG2ddltMtRHHYxeoYkAMM+EsO4rSiVW/
	sq2f36l3xq+cMrnUuCb8twPbmikjvHaE8ZiRYjyd4qcp5pZkl9ujqQgT6Ep9SRlut0MbiGvIu8W
	xMv6vkw==
X-Received: from plbmp11.prod.google.com ([2002:a17:902:fd0b:b0:2f0:5e19:1ae9])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e846:b0:2f0:2250:7abd
 with SMTP id d9443c01a7336-2f52121d701mr33277415ad.10.1797450055401; Wed, 16
 Dec 2026 11:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:40:54 -0800
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal> <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
Message-ID: <ayLpRveuH2VcVJJj@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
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
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 12/16/26 11:11, Sean Christopherson wrote:
> >> So, how about this: As long as somebody who knows their stuff in this
> >> area, like:
> >>
> >> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >> 	M:      John Stultz <jstultz@google.com>
> >> 	M:      Thomas Gleixner <tglx@kernel.org>
> >>
> >> gives a broad thumbs up on this (not a detailed review), we can start
> >> peeling off the cleanups or other independent, reviewed pieces of this.
> > I think that's going to fail miserably.  This series is bisection-friendly and so
> > can be taken in chunks, but in my experience, decomposing this into multiple
> > independent series is a fool's errand.
> 
> What I had in mind was, for example, trying to take the first 10 patches
> of this and applying them so that you have 41 to deal with instead of 51.
> 
> Are you thinking that would be a fool's errand?

No, I think I just misunderstood what you were suggesting.  I was saying that
trying to take this series and split it into 3-5 _independent_ series would be
a fool's errand.
