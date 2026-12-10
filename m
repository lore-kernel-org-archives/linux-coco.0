Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891893;
	b=HMkQH9rjW6b3jEpFxnkhyZL8ipOSbRliZr7CVNYf4/0G0ULFvSvB6lZq+nTWvPADRXRO
	 x1Fkx7IfcuK5r2vMIpviR75f3jW4qgYsQsBTI5yYtxsznHcpz5qmJju7FdWw3KUazg5R/
	 FRw/ABEL7Jl7uSmm9iQ1eL/NqE43T/2ZurZP1IF3j+eToSevUSbXgOrtn22dSCUYMxegc
	 Tlmpa4N9xfk3KzQI2zWMBkuWAiUdaIJ1oYHdFKV0z37fINQYFPvpIq9qSmFPFImr5fhL7
	 +OKJSEILzbRwuNyyuKt1PUSO8jqe2l2QciWhh4f4yhLNsChqWTqenvHfjbmdSEOe7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
	b=SG37dge5BIzxNgIMHJhbPRB0ywavFCuCymnidDsj42StLXpEKTVEcMv4NFdt+wdnop1t
	 7cu+eNy6GlHgDGK0Bv+lNX4a3JM4IDuuvjYfdujEm8KKbGZq1oo5q7FxNjZLS8N2WEaKf
	 WkmfmticE3MTsg7sZpuTBZFEVPqhrd6yRv20FWr1lsiVCKZj78klQDVUIuxNx300mSKDc
	 IhrzgoxQWgHJm4dlxtnbo1eQl0iwSb6vc1aPxE5YWwBbrmDYSi7Q78mC/wP1KJy3JF/+R
	 IzGhpL92aG6vSWWvEL+agJYZVfzKSiCGpzWBFGV2tVgNxQlWgxa1FQl40d6XZ0tOZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=zKx5+yCJ;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75933606A325
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 08:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75933606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=zKx5+yCJ
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b00573377eso12330861fa.1
        for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 00:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796891890; x=1797496690; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
        b=zKx5+yCJ05EqHf+dT+yDeegyh0OjTRBjqyJdTq2h1AictNbdd2tUVytP6/hOWpow8t
         CMf4nwIM2CTQ+eYTsYANut2er2ObReycjuVA7hLPA++QKV8D5S/QQSyz0QdOwlecieRk
         tkkHDlAdQo7O6pRlXfVaQDIM5IGGn8/ivrORYykfbRSjvUryPp+9kJHnlwDKcD1jydNS
         RXAvdJua/gqf1FCGrHT2xBvWxRd7z4nc/Y555MfR/MM7Lhhgz06eG9F0itjPT7o6tgNb
         FPQT9I14ZB6BDcPOrtACjlCfE2CKVa6eRg0PV8ItucuiXqysHaojy2L87K+jWzC3NZ0k
         NzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891890; x=1797496690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
        b=xQYmH4hklP6LaU6EwTrQvKf6tpHkIFPFnRk/GcrzY2moINZfGRyydCbNOBr2lgHXeT
         8sSy6Us09tKi8N8FAp+SpNO+s6bPIsLoFbOTwsYaMQJcPfZYrVK/l/0McCoy141TJPaz
         n5dHbJ1Zug+ZIlJCKJYVqB1WBmqjz4gR/zQbbug58J/p1pr+2SipChXKUcBX4AFabgDc
         tn+eVl+Awhi0zuS5ixHohZ6Etn993Ovps+RMiDww2mOIrX05WTqdgvXn872ze9weckPe
         iEuL9MJuID4IkqD1XKdgHsAi4L0PvsCxvccgNI40+E9JEHN76Q09CvrAhZO7+2t/zQQc
         g0mg==
X-Gm-Message-State: AB4q+uEUQD53HbDwkghTDhAJ/tNtFb8uxnwqIMHSxOqyXj1M0tqgmPKJ
	zSbI3ZsA8WSd/AaX9dw5023GyYuLRSSDKSqeSQ9S/AuMg13oeZQ8PpWV3azptliA+O4=
X-Gm-Gg: AZFdTZf1IKJt6st210ZGBk8iin3W7l5O2H3Epsv4r5ujn9nvB9iVV1yLJrqGc3GJNAP
	b2HiLvjOEyj6oVg2SK1PLRbYbSYSWTlgoHdPt2Try8pqUQyCBcvtAxr3gBLXrsgrNNH0I1LnctL
	UoqA7HqMtxsd6vewWG0ik+hLhO4zwxxjJyalGgof/v5dRjr+g6FPyNSbH+aeXhvASTlI3AHAy6s
	iOfWEgWksgo3ah0xhOl1OTyu1stvyXZdmKr8uGDldzPQ2cxL1cuQ+dAAeBeJfs02U69mcPjWe6b
	vgZjXLxRU9W2xHBzYGv/05DF7ExgS0iDVFUw1FctRHd0C1VqpwbFKf4IugSEh5cGOpq811fBAD8
	D1C+CZbviK1ftek6XZgaTSuH0E9RRDwD8fLiib1FMP2jjTr3x+7iI6z7vFZPcg0QvTWy9EgfBPX
	l7xYn3oZ2TgtPxhF+IS2RJYjyVlpOLHtrbb2CCNohs87SNnQ48mz/Wd6Pml4GiJxKH7PTkJkeES
	7ostQzmmJ6mgyCdCWBy1pbtmtX8S50JY99bhEh5X2+6TlltuFjR7g1VeP6cxMWdJtyiv1UEheNm
	3KwkfGupiVy8J42l1msaqwt1UY9hs/ZpVcgHTUk=
X-Received: by 2002:a05:6512:3b92:b0:5c3:b41c:dbdc with SMTP id 2adb3069b0e04-5c3b4c322aamr1426685e87.17.1796891890290;
        Thu, 10 Dec 2026 00:38:10 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4596317sm1053320e87.28.2026.12.10.00.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:09 -0800 (PST)
Date: Thu, 10 Dec 2026 09:38:05 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, peter.fang@intel.com
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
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
In-Reply-To: <20261209151122.GS139675@nvidia.com>

Wed, Dec 09, 2026 at 04:11:22PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 03:54:54PM +0100, Jiri Pirko wrote:
>> Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>> >On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >> >In all three cases the values are reported in the signed evidence, not
>> >> >sure the use case of exposing them separately to userspace..
>> >> 
>> >> Exactly. What's the reason for exposing them in parallel? If userspace
>> >> is interestested in them, it can collect the evidence and parse it out,
>> >> no? Why kernel does need to do this job?
>> >> 
>> >> I'm inclining into just don't expose this "personalization" evidence
>> >> part.
>> >
>> >Well, AFAICT the use case of the personalization is to allow the VMM
>> >to inject configuration into the boot process of the VM.
>> >
>> >So, logically we'd want things along the systemd path to inspect the
>> >value and take different actions. Parsing 3 different incompatible
>> >token types to extract it is not reasonable. It is why all three
>> >arches gave a way to retrieve with a direct call.
>> >
>> >It should be made easy and uniform so personalization can be useful.
>> >
>> >I just don't know if we need a sysfs file or if a ctlv is good enough
>> >because I can't guess how people even intend to use this in Linux...
>> >
>> >But at a minimum there should be a uniform ctlv, I think.
>> 
>> Fair. I looked researched who reads these values today::
>> 
>> - Confidential Containers and Kata put the digest of their "initdata"
>>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>>   the agent in the guest compares what it was handed against it.
>> - Azure does the same with the container policy hash in HOST_DATA.
>> 
>> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
>> practice a digest of a document the host passes in.
>> 
>> The other two TDX values are different. All three are set by the VMM
>> at launch, 48 bytes each, but I found no reader in the guest for
>> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
>> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
>> ID block fields.
>
>Yeah, not sure about SNPs other stuff myself..
>
>> So I would do this:
>> 
>> - device-get of the base family gets
>> 
>>     # What the host set at launch, immutable since.
>>     personalization?: binary(1..64)
>> 
>>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>>   providers.
>
>That seems a reasonable place to start.
>> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>>   them in the quote.
>
>It looks to me like the two owner IDs are also intended as
>personalization information as well (and nobody used them). Why they
>split them formally is mysterious.
>
>I think Intel should decide here if we concatinate all their values
>into a giant field or we expose owner as say personalization_owner
>with the two concatenated?
>
>Though given there doesn't seem to be use of it already maybe it was
>just an idea that didn't work out and we can ignore it.
>
>We need to document the mappings for some of this stuff so admins can
>figure out how to use it..

Peter, could you please provide feedback?
