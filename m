Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883119;
	b=wEjD37aqJ7xem/O3SaP8ChoUlZbfGc3i3cyyGK/i4etKQQs/CgB4ZTzUVWuVYbzdoD27
	 jFcvA7aSNs+Sh4tJtau8LjeL2cX6HqtpTduCIXCREoi7t5j0Zz+PDFHSf6ovU8/rqNA/M
	 ymx/3NWLot9LB6W+YQwhLTnh+gvvzMbMtIS12X4peIMmC6BZzWaDecCtviVLtx6GKnVJ2
	 mmVSIzaBl9kF1tMQ88AuaEElnwKRR0NWJTQWJpf/IsgsSLyQVc3NzXGkuzoxCmpK8DanP
	 aWA3wvR7anZPW4M/k5wuaCdyVrBITaVQj9/LEPYlZywaqJ8PGNZGRtOz5tUlUwVmJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
	b=oaO7hV+lS5rjerWNlHA3oFadiDCGi9ztdn0E2Puu91GKWd/L4XG4YQL3i8zELrCKMAbu
	 uJbHlhNlrUKBArGewox4DuFIAo88LrtR/G7K+vrnwMmWXoL85wBV4kFnNb3Dfcnb9CqbK
	 8idOuaitK2+8QXqp0eyBnd2QPNBhK5kzEhGDcM3O87XMhoV31yv2rLNApbOGsHgT3H8Tx
	 UO3J0FyCd2UqrZYhhvmtT+M1hOSMAM/9rhA6MrEMXqkZp/pXBpbc+axehqxLUe0leNnwP
	 fhVXCnwk/gjvvlj2vIdyWNn5vNFe3CsTN1Wz/kenVZfdRDroB9ByPU93nv7fQUqfrSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=atehiBGz;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEB1606A338
	for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 19:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEB1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=atehiBGz
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9247e3ea98cso108566d6.1
        for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883118; x=1798487918; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
        b=atehiBGzNwzjPsC7Es0gms/ZNoElArghQmxblVtD4atU6R+7ril31JFVT1zIelIV8f
         +NxAjfUUZ4+QIIJImYjoMCkw8Xo/pMX8UWjNpsMnYW4aQZ+gmjFU3bQdlWnBMCWu5sWy
         NgHIrwIFhiqbXOT09fI7VjnfR3Eho70XPNuAM4ro0VLCQ60mXyaaLWv0AJkPOuHCXUMV
         kXMcs5mxcCAMQm3Vsn7TUV9wgwVDU35EmVmrSOU645nCOgjpcHMt5IqJKVdfHAy+R6+C
         RQDfqdWuywTkHPS/mLgxlJMj8tAVXjfDwY1++sjZhZH3qf1SZKm5uDXPCg8IhMta+F/W
         YSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883118; x=1798487918;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
        b=ijkkQTnVW9gfSDxddhPLNdm9fmg3SwDIjxYect8JqzaIzPxdGNDphkXUw2VYnz0ePL
         3bNIvLpwu5zIEWwLWm5RJYSI8e8yMWpFGwGWp4eEvhW5R8yNu58hyx14VVQhcrhyDEdi
         qHJ52NfQj5ttHB9uSSD0tiekhv9NShJ5fnWdPKHI62KgPKJ3RVuy/QwPCmaLOc3uefJE
         TwbOrCyJtUpHnFVUiOTxjcj8HO5rhQK1HLE8O/tEGCss4vvzeoQi1aScU+y1mm9ITYN4
         vmKPwUTteEZtqIaTVc8FBzMep391mKMDjUCfo8Njf6Njhd9m/GyPw3QydmKro7/qdzEg
         2hbQ==
X-Forwarded-Encrypted: i=1; AL+hErFNBMch98ZjZSBWrM1aR0E5tnjvZTgC4rioVYYZKvdJcDeMwxSFdiuAzyz2yBLljmbQJ5gfpm73r5xq@lists.linux.dev
X-Gm-Message-State: AB4q+uFzbGk6muGHTxp8N2ogDyV2PNAAiUaT6qlEXhvhR6d16LwKYg9k
	CJnk/W2aPPSv0g7CZR1y8xfp7sk+kQPavvYh1XyvDm+jHuyoETjOXjuIymElsoOkMOU=
X-Gm-Gg: AZFdTZci9IUpCcgbCio+wsZovlkrpnAMZwyfnhkjUlQKkt+GlCevgw7PO4EiuQuQzpw
	W8Z2/V7KsTeiRPj5mhVEZ/yz8Oo2ivTOLD+RWO7vOFv9BzFMYaUz9Der/DxNVvAiFeYvnDgxXUB
	heu9qby7X5KB7jghwoxZRijDJNjhM6Ge2wVa3bBGJ4HgJX7QmjYGHAOKwXfc/IimnSlFbTMBxT4
	NDHo6+DOoFulTEaP9ssM9Kf3GDflSLe5ifoeR6DnEbc+nfdQSEvWyajM6EZEYf5m6oHaQ9Vk8x9
	gbmrwss15vyXs+Asyb6+GWRIro6APTPaztrusSxirK6EdixVp+St2OMziWS0yqNHG74DoB2uWat
	brsQ0K+tNE3hVWY/zsecrwVPYHEfU0ryWmPNbcYOieLgT0EeZpEeSUD8XOgRekW2eZ3phfwErqr
	gDB+P9s8e6emCgM7y+/YkkLv3Tys9Mw3WZ22gjGwvQlsT7+NaRcST9l7sWNGPy/kDbhd2aKHyAZ
	r9eJ3Q1dJIFj9jXyrbfabkHXzTpgj10NCgXR3lC42/lCBojGVrCTRDdSOYsvFaT76KPM0P/dxGJ
	4JGF7Xx3c7Sp+Gx35oKT4dHUquKTEqgUxQg9m/cwSIFmJIiEw4ouhZ+YKtCEcx7ZOccKKhSHA3y
	u0Y6KWwH+zYvOpWHnbZFJcFW7vw3I9Hw01484ekKmoNIAxAwNt6vB
X-Received: by 2002:a05:6214:2507:b0:924:97ff:b26c with SMTP id 6a1803df08f44-92497ffb2e0mr46599386d6.50.1797883118414;
        Mon, 21 Dec 2026 11:58:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm19621256d6.26.2026.12.21.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:58:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjWn-00000001Ogz-1Pgd;
	Mon, 21 Dec 2026 15:58:37 -0400
Date: Mon, 21 Dec 2026 15:58:37 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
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
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com, linux-integrity@vger.kernel.org,
	GONG Ruiqi <gongruiqi1@huawei.com>
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261221195837.GG134039@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>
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
In-Reply-To: <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>

On Fri, Dec 18, 2026 at 03:05:09PM +0100, Roberto Sassu wrote:

> First, a RoT needs to be registered very early, before IMA starts or
> in general before the first measurement arrives. Requiring the core
> to be built-in is not enough: the providers must be guaranteed to be
> registered before IMA initializes too (tdx-guest can still be a
> module). Currently, if the selected RoT is not registered yet, IMA
> initialization fails.

Sure, I think if anyone wants to use this configuration they are going
to need to built-in alot of the attestation drivers. DRTM needs them
too, and it will need them even earlier than IMA.

I don't know if there is a need to further try to split them into
smaller non-modular portions, but that is an optimization we can
examine with data when we get an idea how much size we are talking
about here.

Maybe there is some merit in trying to split the uapi into its own
modules so less has to be built in but I don't know how complicated
that would make things. We did some of that in rdma, but I don't think
it was that useful in the end as we never split the drivers..

> Unmapped TPM algorithms (those without an enum hash_algo) must be
> handled as well: currently, the core accepts only enum hash_algo
> values, so such banks cannot be described.

How do you propose to handle them?

> The next step is the unified log. I understand the need to coordinate
> PCR extends on shared PCRs, so that the log can be verified. But
> coordination requires everyone to use the same interface, agree on the
> log format, etc. That removes a lot of the current flexibility, and
> every attestation solution probably already has its own mechanism to
> achieve the same goal.

I think we can push a shared log even further out, if at all. I think
it will be hard to fit everything into 4 MRs like TDX has, but perhaps
things will work out.

> I think only maintaining the ordered list of RoT/PCR #/digests extended
> should be in the kernel (along with an option to stage it to user
> space, like IMA does now), and the rest should be moved to user space.

This seems like it would work to me if need it.

But this series has dropped all the IMA bits and we are working on the
ROT framework, particularly the uapi side with an eye to having things
in a shape that can get to the above.

Jason
