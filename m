Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451291;
	b=bVkn28gTF0//UkwAspXvd8rukPgyVBJwgryjt2mO8ZuKsWB5rMFlx5PGJugtkJ1u5ffo
	 ioB9qFLZctLYx7vnUTf5zDzI1M9idtcXag/hswL5ciGnxNViYxW2WwQTPx0ug4ckxE4In
	 wjWf/jyUBj3LU9+g1SyL5Z+dHkiIvNtHPVFGfYPIWBLxIzwprZ4lRnkNGibtpSztBZsLa
	 5PrZC+EEFgZvBGhTHW61fHbEROz2Cp6qXODDzNkPls4V3QFOULMhsGyj1Ru9PcJdcUUDA
	 AXoFQKwqTY75pWvklFLSrM9N52e6ZSgIZpwq+0JK2oAfEb8vUWcPFstPIFdHOqamWZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
	b=4mZE7Pa4OF2wwcsylJ9Oe3H1aAdG15iK5657N26S5rHwkKfs3zN4xfeSx6Mq5LICIMVw
	 tlN9wWHuV1I6mY71EiweeBc3bT1+flxSB8H+kc8qgaUHBCzDzO3Oao0A8KjO2UtxcekgA
	 xssyRo6QIXYGJaoYRMLFlGN1s/MSFbF9ay/prkQa1hobJPiJLpIzuLsvgyuHzaP7j0BfV
	 VK1AzxeyN5Rm4i1x9rrZdiPKIafsvj4UrbTrI3e8mW6fZ+X3lT3yIoND1l9RBpKvSqefH
	 vq6UeuZwQocFpKRJm1XM0k6kPKgb3qxDJASiYh4d6LgjAQKFzHaVAARHTol1mHnJbTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OaLSi+1Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED76606A320
	for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED76606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OaLSi+1Q
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1874226f8f.2
        for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 12:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451289; cv=none;
        d=google.com; s=arc-20260327;
        b=He/4Ga+fYTtbGzFIMR6y5c3iuGtiBoIh6/MlybwRP2TvKMdeAVPtn/0C91YKWAQa9U
         i7Zp2EcOTqBvCBNxA6dSJ7RrHqJt4ZEWyewP63uDWrDEW92bveD+jbXYeo1RJES4TJ6a
         zROmMs78zjOdlKo0ZnoG8gZKPm7K2z18ew7SH/q4NjK9xqDkX03+9a2uR5zm3u1TjFUw
         UAISOHfa85o8TbMJmlkSKiIX/ig0mBQVu3HarVx1aL44Q95wPphkT2j8X4rCnWvosZ4s
         jm9lnb+jRfoYcqKO6objVEseJm+a1OnQ5VG0XOL/KPLZDFp8s7379dpLX7GhbxWs2OIZ
         jUyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        fh=JpWsaqYhwRArhIZ2ETmUdz+XyQ52u1YDovTCb6PNUj0=;
        b=oSKjroA/TWkzwWLbh7iTF8T9n2jhQ40GK7qkyUzkQPhyXWpFiD5SdZES26U+wIHmbG
         ZJW48/lcjZXk5OAL0AeuN38V0rqOCJowHcnulnquU9xUsgQqxm0lfhMTccyf3/P4wm+v
         Fk09syWUHeC77B4XUj1sFgdYGmjXvHXya+VvAIOO3IoUwk8QEpAy/QtRoyRN5LKoFmix
         Q8fRHFtMNPqd7Xr89ObXd1VQ5cuHQRG5yQ7Jrsf1rcuQyFQIQ/wLw2MjuT9+kQ3zV/5K
         bjjmJPHmqKiyEp6BI2C+rbH3t2qg78SoHjQ/yvz23pWhiViuOKKP3m0zMvC5pg6lHasA
         lDmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797451289; x=1798056089; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=OaLSi+1Q7W1pvPaEGNu31YjH0Vh+acAXH1c6Rpod8W2JN/7ThY+YClqYxzCi/ohJIg
         M5YOPUKZF0SLT5me2I8L94cj6nRGj+27Qa3baA8BaWejYyL0EM6INQsv4CJBDt1DVq+W
         Vi5j8m8XkgHAyXh16wpvB60KHhifpAPTZbDsamCCscuaiMppmYoMLUuu7f6VaOqsaRs1
         rLR9E7hoYgrY8J4DQFCeKPy69gjxrnfcla/MZc7PFf0FOxQVZp9s6sEIogknDR3VAV9f
         UTdmzGu7oaO2raWRZzPA9Ehj2BYxbz3omYxUgwZ8h1OIieupxBlaOS4/09li27WP8QAO
         Nc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451289; x=1798056089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=njqH/tnwcAhiSHHgHAqo//gsptIzS/kulvYEbA8EznE+gO4xffYjXrBcz8l/9JA+3q
         yF3u43y8y6EBxaPOAlxQJnPET8JNv7CIqrelpjTwPVu8J//OammJJEP3XRir/Hf+HBvt
         qW5aPrGQJwC8R9xTQfNLyngXZb4nkgw8C+cpIQnHU2WzNZ5JGL6M4r63z2AO1u8rsAsQ
         Gnnv6j+rSdvH/8xcDeDURzCdyxVS9LkkH06/kwb88dR114y4Yu+BS/Rpub58G7S4haax
         1QdVkCySDLA0hmKwxp3RGppMWFByvcQ+NXpiBjQiWKfzp4t+hU/D35uzhih01vrEL0Fr
         eQ4A==
X-Forwarded-Encrypted: i=1; AL+hErFDuhajJSZlKPhatwsLdqaK4fw4KrRs7YyvggRS58r9IooswWSJcxZ+Mj7ta+mqoEil2AN5najrnHqq@lists.linux.dev
X-Gm-Message-State: AB4q+uHybDjUiYZ8h5Xja/E4H2WB+dW4jJJKHRp76vzKdA/mY56kEYZL
	x/3JTx5P3vnLg8paXstAYk0bxfltHj8u7OYMittF9bJ9rrYe3GUM8cd966ZBlybCVjNn+20fhXF
	ddI4Ux8VPZfIWOKTRkMCmMSNJxlOMGKVNuhuONso=
X-Gm-Gg: AZFdTZeFUG+Og5P6c7Dt51rN2oaMsZQQSV5d9vg0wikU8XDuhzBBWgE0OUbYutILyv/
	isVQga51tsSF0VGcjf54iNdo7770oZBVUctY8fjnZ+j32VQPBq4tw287HVuA4EBO1WYxCK/apK/
	urlnLcADx9y1HgE95I5Fo4EdI9q7XNRmqtHjoFdULl89AK/IjtHomCEkI1rnUUYDYdA6+DIV5HK
	yBe8Fz52lV5Kg5h2F6+sAO9JfxI9ji4lv38dDG1dcuDsE9IQxVG9jd7A62FDBLPLCQ4cTjTRVJH
	hiSlsE+9+Ha/YJFnRw6Dd52Q9OJCwt0rACHQ3FvbTRn0xGX3N+VlQ7qZemrbZY4vM5TcuAkbSFq
	iLpqhfONN18cV7J+S1HLlzXNLmRdMRJM8OqSPW7Tn0LV+zoIYA+XBzhYT/kXmWwncJBODGJzPHP
	jE9bTpJmWMMkYLlKQ3kNrcn1rQumdyt0SQvrhb2aHjIKZ0J4y0ekg4HE7mp9Z0xrRnoVnHClac8
	kP6JSP/HREFQlggEFqKLiQjWO/GFLnzLLLRs9VJRlhK6DT074R8fdcLhcByatvV7ICO8fDD8a4=
X-Received: by 2002:a05:6000:2510:b0:4ea:2128:dd59 with SMTP id
 ffacd0b85a97d-4ea7a886b5fmr6985570f8f.6.1797451287882; Wed, 16 Dec 2026
 12:01:27 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: John Stultz <jstultz@google.com>
Date: Wed, 16 Dec 2026 12:01:15 -0800
X-Gm-Features: Aa3M54rkIHlfUMKV0wLwWaVIYOf88X2CP99RDEjAhuRZf58VFItFavR331KPmUc
Message-ID: <CANDhNCpyzQW_EC-ozoDRXnXuuyQLLqJ6CMXrB8aET1GMnwbhSg@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:11=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Dave Hansen wrote:
> > On 11/4/26 11:37, Sean Christopherson wrote:
> > > Note, this also provides meaningful hardening for SNP and TDX.  /me s=
tares intently
> > > in the direction of Dave and Boris.
> >
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.
>
> I don't care if it takes multiple rounds, but I've been working on this f=
or nearly
> two years, and have heard little more than crickets.  And I put a *lot* o=
f effort
> into ordering the patches such that the more urgent stuff is earlier in t=
he series
> and can be grabbed in stages.
>
> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time,=
 and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by eac=
h supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the result=
ing mess
> for the 10+ years that we've been piling PV hacks on top, probably precis=
ely because
> trying to properly fix anything requires touching three different types o=
f clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to fo=
rce the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively be=
en piling
> on those types of hacks for *years*, all over the place.  So yeah, disent=
angling
> that in a way that is remotely reviewable and doesn't break existing setu=
ps for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendl=
y and so
> can be taken in chunks, but in my experience, decomposing this into multi=
ple
> independent series is a fool's errand.

Hey Sean!

So first, my apologies! As someone who's been maintaining an 80+ patch
patch-series and trying to trickle changes in upstream over multiple
years (and somehow the larger series never seems to shrink!), I can
understand how difficult and tedious that can be.

But since I'm already unfortunately overwhelmed with my own work, when
a 0/50 coverletter shows up, it instantly overflows my review ability.
I can't even pretend to put it on a todo queue. :(
(And that's before I glaze over at SNP and TDX, which I have no
familiarity with - can we maybe point to the LPC discussions - I see
there have been some - on this to help ramp folks up)

Now, I'll admit to my capacity running too thin to properly justify
having my name there in the maintainers list these days (Thomas has
really been carrying all the weight for a long while, and I'd be eager
to promote others, maybe DavidW to help).

But for reviewers' sake, I'd recommend trying to go with much smaller
patch sets (a quick patch or two can often be a really nice break from
whatever of my own troubles I'm currently stumped on).

thanks
-john
