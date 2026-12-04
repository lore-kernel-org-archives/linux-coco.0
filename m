Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404866;
	b=CFMjt/vLTbi0jw1QRaf9SboaDiYd/r8ZZHfgR8VuNRlO1F9LgSZqaXWVjrYcXuExn11M
	 vlsymOobKd65eOo9unqE1C7hrgWKaS/DUkKwNQbEIk6t2IbwZjzI+q1Jx01GBndJnnu1J
	 SwS/Dn0zpL9cgNziTHnHT9or/WvhHDy9iQrkBj6wMXtWmQTNsgAghr3mwyP8EF275ufBh
	 nwSbYrfpcfDVx7qsqzKF6hb1yMPFuE6nATVtHQn7xiZF5j/sltsgdwUXCZO1TMBO2BVN2
	 U4R/iAAHigWHQdoVCI9SVYU0nb8qWseBWo2puR4VUp7R5nPW7bNR3kbe1O7EcnEVl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SgTdisw4weFFU/SSoSfjlYvmRDI0fwmEGIQGk60hXDA=;
	b=CJ0uzeqOcHWfbtktR9+rE1wHdSgHX9xi3NmgTJsybUVjgCX6QHmeNk81+Nj0zdf3yg9S
	 t6uLWn/+0EcxUj+1WEQz9LBghuAdxBCZEofIx9g1FI9oHqL0XIp6pzy4ze+qeqpVK12Q9
	 iSJ6Mu8txM2GLl5A6AppxS0TVkij2SKEArZ+Cn5kzqr16tiJDw0YAaI4Wuxewcnsrb18B
	 kYKE03i8ypsXJ6OB77qIybAjnC2wPkDL6RdfmP4Mn3jt4HIdA+lijNqSDHy4wJiJb75hw
	 T2k4DtfYoe0bdeK4PlqYwzE1ynEz/QHqZi9kMmpEAuJ2ZJskvmRqpgfT+ceBofqmczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="dFXFZ52/";
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC15606A32F
	for <linux-coco@lists.linux.dev>; Fri,  4 Dec 2026 17:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC15606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dFXFZ52/
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57f16997391so721587b6e.1
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 09:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796404865; x=1797009665; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SgTdisw4weFFU/SSoSfjlYvmRDI0fwmEGIQGk60hXDA=;
        b=dFXFZ52/9SWfjthNIGjC+0ZGCfLGSD8TMy6gCwO/EnQ2veRHMjV+0FcahPd9L4tQ3X
         GUA7sqao8omyexz/JKvfnHozuwTMmnEBhOuNG2kAOvqgP2wDEBuX5uZw5HkTM4aWbprF
         lYD3Oa+BmymLPED803JC3n+9TyHGmlZoJ9v+RuLvmDnhKGM5DxOlU4d85d/Z5HV6rmHZ
         iXi93hPSNZjryfyQKteDEE039nE+E2ARGCNiS+f2mkOyhhJ/oEt7KumNNR6DpmWKOw3S
         CKPXbepPjM2c7j9nC4RTJmxwNPQWwY9p11wcCjeF9DS1VrZjOMJWb5gc7VDIOTsvMrRU
         jhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404865; x=1797009665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SgTdisw4weFFU/SSoSfjlYvmRDI0fwmEGIQGk60hXDA=;
        b=ro0H+kjtRGE4GjDZ+qTibLQo53beKOWAIHeqjQCGHzSYr9ZjpRaVt0EUMIU+yZhmMx
         yX7GLYTx3Mnp0+Iec1BoB3Hb/CGAYGRckKBSDo5jiXHyVyILR5y77EILDa+1MbXpjMvR
         M124ozBefWNuxjjylzHY9AtWp1fNQrDa9B91YjWnhr8EOTNvuQupyKZJwR5yB5AzAt4z
         0ZyzPNYLOKU08t0PqYR38h+Zxx2rxorFL9WkwDtcKCaRHMFBjdwxgZXarYEpp9iTIlMA
         f6E13Jp60YUT/lGr/wgiIHUVd24xCalS782aixcZ4sPAlDwAoHxznIrbPfla465Exibk
         UzsQ==
X-Forwarded-Encrypted: i=1; AL+hErGLr5owDjnbUBEIxY/GIQfA7iOJ7ZV1+NoKolQzJKHeIqjGVTraUb1+eLKSWfDi/gnALj/2rcGT1VWg@lists.linux.dev
X-Gm-Message-State: APuU4Z//33jYELE5wo/X2MQWcPdVNDZk0i0x4ltdo7+BxJIo2FjyiV1H
	XEXKYJvFXliXVH9cVzbnAUkzj19dfFqjn4jGnp81brUiUEAt6uy8uWVQJGtwLMkdYoo=
X-Gm-Gg: AZFdTZeA3wXdUe/uZylFvfNZASUI8/oNSTOKwS5QWRYN7iUEt8qjx6XCU1PfJi5vNMZ
	vU7stZG2gAtyllGEN06FEW4BzDwmMTRB6rhiNpzKbSpNt/OPuKvn7Lh1zEAvuFuvLTRTmjiTCkw
	wSw5dovFzDC/3bjnT252QHj0qdH0r98uM/7dYSBoks/vIIMKKh2Q35Srmw2rNa4ciJ1gzSTdr9O
	J1/zyW49XD7MrSgs2FpZ5+IG4bCmuxwpm1qBP9K0UeTFc3CcRcNkSxceqEltpf5eu/VrXHOtONg
	O/P8Or8j1nSa9bUzSGR4W5/33bq3W7oJrZAi0aTVMK4LO5DFzWFz6KRaLxiYUtgOuWwIQHnp4lr
	VkBlH8O0GuyYirjTNNo9bFK8Fmf4++x8jvu4hE6WR1thz/vz/n4uubeDsqq1jguRmHxUgTLtsvJ
	It/X3nrVKM8zDQaEAXta6BByrBYkQ3aJ3chB/lhTXrHliaBNOlQMftYUA8BvQlnygbDOIyF1kYj
	rzATHVAxC/KD/AZf+VQb9AtjOLJLro8S3ZmP63SsD0Wby+v6X4zhjdoi8GXWgskJIdVeGqLIVoM
	zQ==
X-Received: by 2002:a05:6808:1a1e:b0:577:2888:47a6 with SMTP id 5614622812f47-57f209213a0mr2240341b6e.66.1796404865168;
        Fri, 04 Dec 2026 09:21:05 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a839csm2003312b6e.9.2026.12.04.09.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:21:04 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZWxy-00000009m4R-2C5O;
	Fri, 04 Dec 2026 13:21:02 -0400
Date: Fri, 4 Dec 2026 13:21:02 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261204172102.GJ1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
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
In-Reply-To: <yq5awlpp1nre.fsf@kernel.org>

On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> and ctlv_publish()? TSM drivers may call attestation_register() while
> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> taking registration_lock here introduces this dependency:
> 
>     pci_tsm_rwsem -> ctlv->registration_lock
> 
> CTLV operations hold registration_lock while invoking callbacks, and
> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> dependency.
> 
> I think we should preserve this lock ordering:
> 
>     ctlv->registration_lock -> pci_tsm_rwsem
> 
> and avoid taking registration_lock during ctlv_publish() and
> ctlv_device_add().

That doesn't seem like tsm is using its locks right. Lets not create
another rtnl_lock :\

Jason
