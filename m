Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660014;
	b=shgDS+Ap4X0ZJ9utcDtVj2n2UiUnnIwtuDS+VwZgGML98ls+qlFDxwujg2PEveDn/K2k
	 BXQ39qNaGU28lbNtwCiL6Nn9c+P7KopuK5Q/n6t682xrmQ+lpG/mQp44J6BESPpsks6ao
	 Bu3LYfcGBFtyCQje7Et4HdrugN05tOeKXhM5J8V+zxwV5JiStEtukLHqxRSM8gMU4lLJV
	 xzSHYynUJ4gr4ntbrSMt96549jX+W0zuFx1jUvLbuL0XclDS9wROcMB/dPiPoOykMqN5z
	 wTgHR7g9GvggrIIU72KdWCoo8SKcfO1tYO6LN7ZhJ5HMkxCz1mylUEH961dn9zE6D+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
	b=fx8LrwouMvsnmucWCZh6FV8LX92VuMJ0BQDnIUKA3OaIs3u6VtdHHYaeC81HxrzeceAD
	 +0mAc2h2BwHksIr+SVNQ9tB2Kr/QQ0h8n7oohKi7n6J0fNxz+gVZi8DCJinntkHg+X4XW
	 CyrGPt0VVM1CZnohSe/asBGytn7RY0wrzw/blhXIinI9woOA5d08fdumoCKN4kVxxwUa3
	 7/Z5FmW4/3hxanCX7yP2WG8wrkz8oyXgSdAXQAFv5NYPbvQmJ7Izv2EZVMwQfp8YUrkr7
	 5xD+UvwFAIvMjh/x/7xHl+wbnmZQH9HU2YWPoede5k+5/+dT1hwSDk8EeM0FYyfz1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=foTKaSGL;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73750606A33C
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 16:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73750606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=foTKaSGL
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55db674106fso32647591cf.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=foTKaSGLkh5ge+DwlHGCiAYUbZwE/6+oQh97CEPtblqR6wlW6Tg2rWeP2DYh9PWomX
         6bk7P8MGoetF5Ec47BoRAy4DfFl7sXSHUR6R1aQpYtZrZcWpdmqbVThEc6HdbknqBHEl
         gc4czceE+FIgulaB/7kio86lIFo1NRJP41TrXHZ3j4ANEtKnSe287cmh3WIcxarBcYaJ
         zqSyyfqK2BbVouWcagGO7kMt459jN5RYWJVpzgtpt9P3q7+vRNqRMiz5Awx0DVlZP+gH
         6UQrxCPdIJqolbe7MDYLg+Y/mNoAWZJqwyKFYayH/za8J57p+UokZkBjoPPem2qTwmB0
         h1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=uSuHz7rziqLpiQCjpF19TwsaWqhmQkj3AT4Jr6HRQBZy+bug42gULMhdhyPGWjL7YW
         /nH/BtXs1d9R+fqIdDsuolG98PvoViJpIS+u2bou+q+wWDNFX5dnv3w3v48Xl0gDqLtn
         X0dZ78ExtuECJgxbAoJwkj0wCIGMGcQ+4C14CK9FseZshQAATgHtlDrLs/1VtHSaUyLr
         Kqh50bDjwZqZkQCikGOYIVzPGZHW0rZV6AyaNlN+mkwCCzToXnAN9puMdSbUudeYuMuF
         2QDjsE7b005nrda5UVJQzUItMfYNEZAuwLl0h8zXgXNEUi9uNjOa1D8QdKtv8INVf2E6
         1fcw==
X-Forwarded-Encrypted: i=1; AL+hErG5SC4SQp5YNQOKwqB5wHS59FEym9CGfFXmUK7xLB7gqdYMh9uTuHqIv9dGQyE5d3UR77Rh0J8jv5gl@lists.linux.dev
X-Gm-Message-State: APuU4Z/nhqVy/KEYUNuFjapQrrlN1XzLSXvRtpc+Qbxe4EvbxQ9sc2MV
	tR62aTKtCtm17EeWypWzYvZbxU0FsLKSR9ledO0VHH6mUR+kxHGf4YpnlbnhBvJESzo=
X-Gm-Gg: AZFdTZfRtP3Vgr7cQ/ldY7H4Y2fB6ADS3MR1Yy+FyxpMHptgM9TVRkM1F8Dwm/fecUD
	pHeor+bAoKmY5NGgfgv0rJ/SFS//e9lCgpo9nzs0WAzgqpdHAlY44FAB3JIu9gQYIZQ2Kx4L4gj
	q6hVs0vUtAaXCdNIQx9guipdB+qmjkqw4C2Q1INM0cgZlVaVHxPt8jEtF7pp8zw0oNXqW0BjmBd
	mKujB+Jk2ob0Py+1DzNFUax7S0DQ7R0HLrcSJmncKXTN9OUK5ZRslmZpxqtW3PWfIS4qzD96GPO
	OUlE0WHCbRNytrf9811LJpIhD6wGOsDkztQ2mup7qtjp2MOQSBbkJIj/HS36HWAHiFTFJO6wwGG
	RbmKEGMZgo233Kh1AaolhJ63sEvlvfBrBJlphCJ0mveHypp+yFfkHhMpqCZfQppwhXJfuN6QJ8O
	SP6iFjC+LlQysHaMjzSan2EwiUCYUbjisdEXkh3NfKW5xgiTUUFqG/wNjstX1bNHdrG6e+QeU3h
	YH28F/EqIBpf55kwHw5ikgUxXnBRGvJFRyxjPfb/ra+eC4702S51/sa4nl+Mi9rk6bn1jXgAjqI
	s5dL43u93EcR2VGjLXbm24E=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabLH-00000000Lt8-3iuL;
	Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
 <yq5a7bhlt750.fsf@kernel.org>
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
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason
