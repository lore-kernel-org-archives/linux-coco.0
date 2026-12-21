Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882478;
	b=bLDQVvQLYSXyM/oiu/V/zE3D4/Lk8Ljw3qCj79vjf2txJ8tbZfCMkCgMasRVdgypbUJI
	 KuPPJAD8OB4gl73zKei2UfvRUeunxTyCG2VFkzDFRyWNqXsViFhatlbAPRvmSXWkDHTPO
	 TZaSj4fgwT0BtCosuYra28V4q1FbzV+/FilSprUell4WASa9nXS3geOoxZN0TheZoQg2C
	 d+Fxnw2znM0epSreBRSdPw9Dv2+UZyW2ipeNwYOd6zUwgc0E7N0frSsrMVw8Wr2Bnjqvi
	 M94l+8I4htzrTmDZJg/3cAQCPUCKCQEypvhFDcFYKep9hNjocKf2ir0XG2O2lbTroMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
	b=Bn+YtqluC+CkiZ/zqc4C7avvSxSgAsqr4o6tLIkE36S3J32dkzYgIqfM2hzuMAIAMIKW
	 t0NfgZh5GUVUBk+x4bzzEUQaFY36/a90igyWs7rUpl8wIw9LgA1C0o7WDfYsvTVPcrhyh
	 Q5B+cWPkIcsVp+XfHyVCwO0g+lU58pJ++uzwCLu4sG9o5WvlqkIkLFt0hOlc4KHI/NiGj
	 l5sh9QJr+avxKustgBQr7MqDLwOBlIgictx7wts8dkcr4WAUlFeYpgeFNV24wsm8O1SPB
	 yC3aFBEF6MQjnAuGlx6RZx9i4VF4ifSz7kaH+tLQucXXcRVnaJhs8X6MPimLnsmjZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C0B606A330
	for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C0B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-953020da262so236876685a.2
        for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=nw+z3u2lRDa2O+SnVH09qq77cfVVPQN720874OSFJmTHdmtm15r8wGxSVdE+ZEB0XA
         eUuNZdCixqq74tSmwahRUgFNCKo8NxhAaLzIs3uAumtzwS/Pr4AIsntJ2LocbI3R6/dS
         MQ0mAOqpHhMFaOQOistihl0nZuJRV5KIfpyT6EncsH3U2oUOkvhNTAwm3CrlH9pBGTUi
         OsOG7wTqgN1nFyiN8C+vffK4gBN3iXNfrdZaQAMVRwV8+Vw7TdmsyOmBnBQPr1QR6h5c
         JL3dMV1zF8QcqfGInnwx86LBZQko0HNPiR8NnQQw7ZD0rAl+qBjOh/Q4ym3IO35uLULT
         OX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=AUlBdJhFjs5SwWc/+jZGF9vrqOzy317ChX0nQYOz03VJGqWgPR6+O4Fq8RTFiZ6D8T
         khInbZN9r8cxfcBSHvPzWYRpszE0kyUl/lfhXxR1RVcdonPk4LG3wJ0DmOfJMpgEe9NV
         Mp+gcY9JX+xWKpWtqAZwuAhsCJjI7IW2oe2zcrGQ3L1jderRMCbTzKMV5cixqDmgKreB
         VI8QWNDE8KH1WFzWhgwlGJAFe+oTpSJ1qEGopPpDr9Dk2k4seCgZ+jYAvQqsabLNSgOj
         QTUcad8d7Ds56x3IdbmYyRrbNNhtY29xYr1sF5ZqO1uvBThK2mq0pUzRjf79ndqUlLuq
         ASag==
X-Forwarded-Encrypted: i=1; AL+hErF7dsT/UHcn4xr4Ptm9iOgSwB6hHkAv/pTzSq7o2yXHvu6E4xpmQ12Epv19iXUiEQRgXZPwosQE8o3T@lists.linux.dev
X-Gm-Message-State: AB4q+uHAqiF9q1Bl3ZbOEVBZJyVzhaodgNt0jVl+pe2xcYnpxL5gukY6
	LlqWgngLA5ugy7xiDVv3JKWULr9hb6HGlCxDWRPl55yhxlFZeZceZBx3j9BhVroowJA=
X-Gm-Gg: AZFdTZdCNpGnmV6ZozhLfkuD6y/J6h7TH7w9mBqSSoY/OSpPL+6ibl+fc4D0TkIh5Vp
	IM574Ff/aHa81pdc0XO5EW6FxTrJjjsWPaT4Gzil+kHjoO8MVJmrGpG2FYxT5ZOZXoE0TC9zoIp
	fWZE/UCj/xWmSHSeeeIqsXvRPDLLy/cPZ/KfmsFf79B1ttyqEI/krfuq5YoC914rV/Rc8/jtKEo
	SJffSFxvT+ybqC8mTCrrJ6wl+o6CBfuRtp6SwDdPoWz7oyDUXfHYA+zC/NAVoF2f8pZhMevy0K9
	YIri/xWfDxW0dwtwrw4opU+xdUmiNb2ZXih5L07VDOWAmQegHwlKuN2zFruCkd7KlZ3J/5AGw7T
	aEhAAX1Zl6Lnk7L/ZWZnQ7MI0iN8I0NbBiIH+4PdkLExTQS0Q6blqO8ZDZyLrM8eWGXT9bStXN3
	arg0t12ozh/2Kwc3Cy6H1liYn6sAo+gXz6eKlgbIuNmf1o9JrRE7rFoZYtKt/8Fsju9QYp9l3ES
	JhWPOdkfrCeiBrZiCEAQijXzFZWkZs/k0V4Fmges+JQ3Iv0xTpirEJfp8iIAH3g0JFZI5mJV4zy
	gRfl46P1BqISqUs2iT3Isi1VRRNHP/wFLjPdcRiDLHju7A6PDT42vEqFqC2I0+lydGOZDlGpZWM
	1emhlOrF99wiFUR0ODiImI3TacJhUduM=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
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
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason
