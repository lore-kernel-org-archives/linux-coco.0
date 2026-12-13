Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146184;
	b=zzbxdITEHe0NV9dKAi9Z37p74wJkewjHKoqT9BjdFEnpmMu19RJOUTRPVHWEHPrG5eNV
	 55fWKrNQrfI5Mb9kfKW+//lvZjIkcgRlEtZc/Q8/Zc9Z1JYbY1vZguRvRx2hHMzpURrii
	 kKL/KSi/iykTEp/dwZtx1jiz87rFyNNLgdsbek2ZWlH2HhdHsIcPP8XaTcoISU+EJAxJH
	 QAqA89mL0T+hvojLpfvgpq1co5RQ7fGfooVkYUl8T+5bbsLDiLeWEC8vGcyBEFCJKMFkX
	 NFLFR3/3GuibyVMnjBsyufWkMnsc4bxly1+95W3ZkwWp/j+4Og3X1chh/iYuADfc0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
	b=iiczYdZHJ0HZlHmlM/7L4Z23v2myrSic4dg7n0edW8sXCBJlfODSEg50WPoj8TzcS+E9
	 65ndJI2pw4xcVQDVeWMKa87xyCirGu2OzBfMjD/ku9SJAbxWjE59kR8RfAd0k7Jdd8Sjq
	 hjCGUudBVC6XfQw5bVD2q4v0mf2zIOhvVtXjj7Jc27VRfdtx8P5nIuux8M8jjcpSNY7hL
	 w7nDSSE5xi+82KsZauuuQoVY8me5T/mFUGelVgzrV1ZoCOB7mn6RnCIEoi+rkpHeJOq/t
	 5cvbFtRRf/uKXG70fdbGyGbJySQa2O+jk/LD72pDvDAqvCg1sI6aLSSCBBIAk6F0kxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KPlpiRHt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC805606A327
	for <linux-coco@lists.linux.dev>; Sun, 13 Dec 2026 07:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC805606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KPlpiRHt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so2742825e9.0
        for <linux-coco@lists.linux.dev>; Sat, 12 Dec 2026 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797146181; x=1797750981; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
        b=KPlpiRHtet38pUoIyAzs9dr3MviWB8SWhzy+tBzDoJlmBvOnM0+EmWniA0ic/MHtO4
         +zExv6ZPRL/ELbmTnv7TjH3Yx+Bj2qe3bfT9mxIyVBJR31gwOFh7dRANxDEfTFD93b0n
         TyEhbdBQunKoTUGxKFvaLddi7vXrp9dYy0BKheA4GBxRYjrH8DsQx51AKMUnYn7PASsj
         iuy6vKcfpwgfotRJN/tbgCGzhpcHm5+N/qRH3UkOT8q3UyBmU/zJI3p6uXPli6A+mpvr
         SWCfLGBaGjX5JwB9FOeoHjImX8QR0bc3EQZJJWXDrxPpfA+Vrg5/07DJ+t0UFexUEUoM
         /ZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146181; x=1797750981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
        b=xRsyGpWaYyneb9QK8VhDZR9TrkgC5nY8yFHlJDq+JxyAk3Kmj6va3yuC7ii9YyYmJd
         lnfqVoOXzdzjQTCAcXUU4f49M1cz2DvTJIB4/1DZtM6cS4hX+nORj9iFMygQBxxD6C+O
         oQ9s1PU3d4Ks/YrWYJM/3TUtZR9gCRygsbgB8XlSBxi9JgxwHSUp1ISiuyxof2eXzwhk
         7ANWZa1AZgov0Vc3wHGmsnxwdz0qWjTa5d+r0gOKKOSxZJZoxSTEZWKNYDYLkM+Y8DmU
         L64Dadmuq8+gd96ry9lixcm7QAhgg/XpBX7rV+YuoebVN3jj9I6WUuY9KyvIn4MY/X8k
         lYjw==
X-Forwarded-Encrypted: i=1; AL+hErHfTDOfjhDDu6pdiUtRqPoRG42JlL6YhaYehXCFP2x3oaJECiRcgXfcRmdYsf5PlT6hRQUq4UZ/pZWS@lists.linux.dev
X-Gm-Message-State: APuU4Z8he9wreMMbfryBty0HxY0pB/R/bj70h3ZUot+BY6YFBpzn2JCE
	nAEdKIymYLovrS6PWNrMDkXp7B1xzMgH1LY8oqUcLouRTJaqICDw8nu4gylff1VyTZQ=
X-Gm-Gg: AZFdTZfTCrU3FVPiFpcw8wVckdJh+4opF+LLxyohT8XO+IASasBEfc3dVhExm+flwFg
	4Ff7ospKoybYpuxYX40VNRRL3+AgJOXPo13uqvYrcWHNxbLn0N0FssknuTZTrSnS5VUE2tpsfF/
	SkqqNsUxaF13JDfzKv+3UbuPU4FTaLqTD+RmyEhSonCY69HXkj4+3g0hXrym/fMiWHFWeGrqp/c
	YJBoFh7GIOkm3Gn9r+DVTyJ3PmjhNnEjbbue47mPjk2rgCh1zqFtgi1s/ATG+OijsrCqBRg5dUq
	vZfGI3uLT2YGWLw9jPAB65gIZpkGJQxpDNZkts81bMCwiFFOqGTZc2mPtkyykW03jFovA+jefLB
	z5OVHTmbu+bjhWK33MciQCV7RCJdgzKVZkGmI9pRk84O3/fwBNE47M4+hKHkZ0++jgB7qzkYusD
	2rBoLdQl7H6lHcJueB9cEiGVXQU3YEnvKS+sqzT4uegMEnT9ZXfTD1MmIwTrH7ek1rw76u7ujra
	vsd3CrKCnjuyCp3jWWC/BatLY4Y5Dt+alPAcN3xZsNtPtIhN04VO4/xKEoyZuwMypg4cSggyoOs
	fRuNKsctFCXoPdLcI+O/rHXNTdOxu6+0BdMP6dnT
X-Received: by 2002:a05:600c:3d08:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc31c48bdcmr78541705e9.17.1797146180508;
        Sat, 12 Dec 2026 23:16:20 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm82243295e9.9.2026.12.12.23.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:16:20 -0800 (PST)
Date: Sun, 13 Dec 2026 08:16:15 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, 
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "drdeeglaze@gmail.com" <drdeeglaze@gmail.com>, 
	"James.Bottomley@hansenpartnership.com" <James.Bottomley@hansenpartnership.com>, "aik@amd.com" <aik@amd.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Xing, Cedric" <cedric.xing@intel.com>, 
	"alistair.francis@wdc.com" <alistair.francis@wdc.com>, "linux-api@vger.kernel.org" <linux-api@vger.kernel.org>, 
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>, 
	"ankita@nvidia.com" <ankita@nvidia.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"Jiang, Dave" <dave.jiang@intel.com>, "Quigley, David" <david.quigley@intel.com>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>, 
	"jpiotrowski@nvidia.com" <jpiotrowski@nvidia.com>, "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, 
	"lukas@wunner.de" <lukas@wunner.de>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"jic23@kernel.org" <jic23@kernel.org>, "ksinyuk@kernel.org" <ksinyuk@kernel.org>, 
	"sameo@meta.com" <sameo@meta.com>, 
	"sathyanarayanan.kuppuswamy@linux.intel.com" <sathyanarayanan.kuppuswamy@linux.intel.com>, "qinkun@google.com" <qinkun@google.com>, 
	"pgonda@google.com" <pgonda@google.com>
Subject: Re: [PATCH RFC 20/20] attestation: Add the TDX family implementation
Message-ID: <ax5DREt0LSqhMPp6@FV6GYCPJ69>
References: <20261023220030.GM3977851@ziepe.ca>
 <7843a833723e3aad40f8fc4de3a83f5a5059280f.camel@intel.com>
 <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <avNfZ0lLl-OrkCHs@intel.com>

Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> > > > So we have this SGX based quote format that is fixed because it already
>> > > > exists
>> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> > > > format.
>> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> > > > in
>> > > > each blob we could check that could deterministically distinguish between
>> > > > the
>> > > > two? To do this we would need to analyze the quote formats.
>
>Yes the first few bytes of the quote are a tell. The SGX quotes start
>with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).

Getting back to this one. The TDX provider tells a DICE quote by these
three bytes, and I can't match them with the only public sample I
found [1]. That one is a single CBOR item and starts with:

    d8 3d    CBOR tag 61, CWT
    d2       CBOR tag 18, COSE_Sign1
    84       array of 4: two headers, claims, signature

d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
(RFC 8949, section 3.4.6). The sample does not have it, at the start
or anywhere else. The parser that comes with the sample [2] detects a
DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
it would not even take a quote with tag 55799 in front. The quoting
extension document [3] only says "EAT encoded as a CWT" in Table 3.8.

So what does a DICE quote returned by GetQuote start with?

1) tag 55799 and then the CWT, as you wrote
2) tag 61, as in the sample
3) tag 18 directly, without the optional CWT tag

Is the sample perhaps older than what you describe? And is the answer
going to stay the same, or does it depend on who produces the quote?

[1] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/testing/testdata/quote_sample_dice.dat
[2] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/abi/dice.go#L175
[3] https://cdrdv2-public.intel.com/874303/Intel-TDX-Module-Extension-for-Quoting-Service-874303-0001-26022026.pdf

[..]
