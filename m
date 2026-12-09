Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828104;
	b=Q9JCbH5N5K2EdUC8sOzZK4YQ/tBhrh0m5HHrbha0OuoYPUI3VUrsZS6fDqmHTsD79plK
	 lBqJmqXIszpbXVgtXjpwVe8meXEslSN5g/1qidTDTJaqwaDYbAJaDsobqHOX9oLnb1dWt
	 u2KflQYF/p5HiyAknWrUqPAhv5lrMIxWfxw59E4FEE5KUW8kbgac+dYWuFm//z4vcJIki
	 y5TVcYzaDIfeAJKXjETPVsi/IuAZt8pJhHUQfdDNZIB981iL92GtApHwo1lK3XLZptfLh
	 rUrmRBz3nH0xYopRavIWWsblJTLO2CEfqdJHPZGIUYhykRoo+s8h6ZJ+fx0AK/UJrtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
	b=nNvWgxIRxPJwinVk/x3FV+HMrLkfd+i4FxMqRlU4tKgI59wcS3asUrluYFMQLfkJMkFy
	 HYIcUDegLfPxrNG/1BOfA4sx+qG8X+cHO826BTymb65djy68XZUcplFMRbZg397sJT3Ro
	 hOdkFd7ooI2kPQEVYNXnBjhwtEQX3SEZ2qfZ5YzgouFrf1PwNCVpcTUd7Fc8rawERyU/8
	 yEDZQX/DBDSCw543YHfufrujrvyfIhEYcp4Z7CQrkty36sk9qeJ6jOQyTl7mPmIkxNNx5
	 Frh/dGFto7MHWMc2dewvmX0RoIliG6TR1Wfm2mY94QPRT17Gr+LWzx4szNsK5BKT5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=C1mtALqV;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA08606A687
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA08606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=C1mtALqV
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so747789e87.2
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796828102; x=1797432902; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=C1mtALqVHYt9u8SY5fOWBHgzQFpD50+1bqY5HSOHaSRv8pU3enlQH0SGFcEYoVCJWz
         F5MAtI6efyxA5wUVVdRSM0EmcmpHXWk2qH993OGM6ufhaMqmZkbTSpkbrD62nZUBiwoG
         McaaiiHsSmAkQUvMi3aIuXdpmmOoNosx3FTr/CbMsIfQ63Ct+r6t7FMZ+Q7xHL91MS9F
         lKNPAIiP226fp0mK53ejQ3pNP9T5GiM4ByiaYp+5bDPgv4OStcJJGW5IWhwXnQ4g03Cn
         zr0/coGRvk67JB4oFz6drPCLs5g63SXWXPT1FxpycXjG8ot6HvpbZdadOqj59V3A6jFo
         QKyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828102; x=1797432902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=XGuaez5xF/lw/L/uMs+mM02boocsHQk1CQNwjEIZLWkkXOhwPILZPf8P+RE4taAxa5
         lAb/imN5OrqCOKGGDU2qG7BVFuLqqUo2T9OfyNcy18EXcSm3G23CIvCIEhFQWkrCZHn0
         Zyv18sx23wLG9BuOrdhRkF6/trESNHau6Vr8ZxbBlI+4G5rb//lBlS0PrzODZX/kjfwc
         RPnn49E0lYcx2NnrOlM5QOdmc2smAyaWYxX8DQXJULDXDJSnFX7DjtFElSr6alFHosD+
         9S5k26yX/4aexEGzBM62PP6xXtfjlOUvt+XBh3tK4QljFu5l48LLmngyhLFEoj0B2/0U
         hRhw==
X-Gm-Message-State: AB4q+uEU3QOhJj1pPoy9MVEsW4kevMF6A6vRk21350exPajGBLYHScvf
	bnkYuFRKqSJOMMHaIWoHwBpPqYCzvjZvbK1YeDmEUKW3I9d0uNtyLUgSnmeG9dOZKrk=
X-Gm-Gg: AZFdTZfBZSKV9I6pgZ5RafBcAyXrnIkcbr+rhWI3sBnxJgsVf73nyKSAhGFb1awoJe9
	viVIZDcqbdBo8SOmRX9IEt1j+0Q18IHirhEKVKjSApuPjMEFFAoHzu3PhEVBE1zaaCPKBsJMEdx
	jRYlMuGzIvPZW7mOFQ1NR1mkFCs2UYFVfDDEhNQrzkVsKbSOH3MxnHVFCIhmA8Bj+7uKqT6018X
	VouqAxuHI511SHZQ25Kkx5b0PreqiyA2W66qCs3HOYDJfvGlnKM8W5fVZPmQ3Mag+lnWnVGMmLb
	i9DLfjwUEfc5VVoHSa4vGkh6B54WhgLR/Q6SO+Q+zAUpOIxbflOAiCRIMXSsop1hxuCUjLJEHjz
	IVd5rm5mSsxN3dPyRFy8Iq6UpfW6vxj2S/OmZEhtbWKiNWEp/UE36upVX1hTyOIzgJEfVSA2V8W
	TgBZm3pGtqsS+sLzOe8jS7V4KRNsw3br3jtdSJJlhmGc1hdSQJSvGGRVwUraloTB5zDQTpXW8xW
	HODGdndNWRI5OIuiGwnGrFL1zDfWbcWVDRxMU57Z3oo/FY54fSM2xCj4SvuFy62A9ZApiwZKD/y
	RW3haUGRedrg2yP0TJkSMP7/bMafTdUvlL8=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c3b4bc58eamr798229e87.40.1796828101580;
        Wed, 09 Dec 2026 06:55:01 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm613740e87.29.2026.12.09.06.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 15:54:54 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axlq9OdfXKPDN9LI@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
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
In-Reply-To: <20261209133339.GL139675@nvidia.com>

Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >In all three cases the values are reported in the signed evidence, not
>> >sure the use case of exposing them separately to userspace..
>> 
>> Exactly. What's the reason for exposing them in parallel? If userspace
>> is interestested in them, it can collect the evidence and parse it out,
>> no? Why kernel does need to do this job?
>> 
>> I'm inclining into just don't expose this "personalization" evidence
>> part.
>
>Well, AFAICT the use case of the personalization is to allow the VMM
>to inject configuration into the boot process of the VM.
>
>So, logically we'd want things along the systemd path to inspect the
>value and take different actions. Parsing 3 different incompatible
>token types to extract it is not reasonable. It is why all three
>arches gave a way to retrieve with a direct call.
>
>It should be made easy and uniform so personalization can be useful.
>
>I just don't know if we need a sysfs file or if a ctlv is good enough
>because I can't guess how people even intend to use this in Linux...
>
>But at a minimum there should be a uniform ctlv, I think.

Fair. I looked researched who reads these values today::

- Confidential Containers and Kata put the digest of their "initdata"
  (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
  the agent in the guest compares what it was handed against it.
- Azure does the same with the container policy hash in HOST_DATA.

So on every platform it is one opaque value, 48, 32 or 64 bytes, in
practice a digest of a document the host passes in.

The other two TDX values are different. All three are set by the VMM
at launch, 48 bytes each, but I found no reader in the guest for
MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
ID block fields.

So I would do this:

- device-get of the base family gets

    # What the host set at launch, immutable since.
    personalization?: binary(1..64)

  filled from MRCONFIGID here, HOST_DATA and the RPV in the other
  providers.
- ignore mrowner and mrownerconfig in TDX provider. A verifier has
  them in the quote.

