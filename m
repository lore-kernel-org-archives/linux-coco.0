Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237700;
	b=wb5NvEpgEyWWtvZILrS+N0afMLUgEvxuGIvdE3PxQtEZQbsHWxZpbTV43EaUueePhde2
	 o3bGJWaqyckM2qAZ5QAa2l4lg2TSbfkOyVKiRDuZTvk/CzgAVuyfYB20XDSvYNqokhwHx
	 So8MRBFTWO2Idjh98SxBdeNyjULQ1KeEnImQLfXHx2F7JpCxmT+r1J3CLrcmC4VJb+VPY
	 oG7o8Cs2YZhR4K6tBnkCvrnk1QhEnA9UV1MnfgVCAjGVgnDbSFXMQxNODoCMom/YDVGcM
	 OJ621F/RIzIFeLh5ndoMvh+/QNIPqFr5MLM8DHgWlkuS+unkgXCrxkFgbNWPKnADABg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
	b=HLlTrDTxcOEAJuyjOPy2GBlJZPEjAHZFQ3adox6qXB8IlnMkxFA3seOAZFurDkoxQzbO
	 3yW4ChYHC654nGfAjuyYXxxI4I9oZbjaafpRjW80045PAGn6s5aNfdCM48Y887gVRueb+
	 NDTgzvlRxA3lwNd597N6EeeuVB9NSvB4ovaXLSj4CwWW3lAroms9kpZm7xW6gWJ5kb2qJ
	 QH2bi1obibCqvNlH9esfokNru6jUrbX+9zpqJpw73Bpcg5GCS3z09f/+ji3RLenYfxb4c
	 4gz0li8iHXUpxTK7qH0JoORhScq4KicjLn/HsTbQvQCt4mb1x2VCGCTU+bBpkrECCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=yp6b7EQi;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDEB606A329
	for <linux-coco@lists.linux.dev>; Mon, 14 Dec 2026 08:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDEB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=yp6b7EQi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so21667555e9.2
        for <linux-coco@lists.linux.dev>; Mon, 14 Dec 2026 00:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797237697; x=1797842497; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
        b=yp6b7EQiYzHf2dWvwJec1YPIBfacv33ryrpZ5+HqU0QdKy7xEXJVWQJt27gw0uoR6K
         /EbaSIjX/PlLC17Ty94bolyHpwbtaT7+rfLf1W4VjMQB6f/C7M5vgUK8CGVd+beUlpxf
         VGGGSSoGfoqDHCbQ+UBYIWfH5f45ou6R69GH4iLxyZICpSMnYYrUwEv+ToFkdLOp2v65
         +CqOQpciKWicPQH6iBOT4bKMF1urRaxySmocNLl5+pP9MXdAHWInIW971PliWdHw2AC2
         mjJo2HelOP+SDDI1Dfi7crNydh4Yrw3gQlWj/BWL1hNm089EYedx1TBDHoWeHbSFYA2Q
         jfkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237697; x=1797842497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
        b=e4tLqT0xMpSnWcfwawdsKVM+GCMga5z0KE/lO/GwQF80lCWmpvjkiUA8+7Cdmx+YLM
         sfESIOh7jfGDLtLfCKz+fmE5rgveKhRc2qM2cmrdj5MqmYPEJ2mu7UkTBueqGiy0BVGW
         IaZhl9r8vcdk6MqNn76r7jb4s7xxjXyhB1u1mIEaFa0fvafTltaEqyoa4V4kQ6ETYSUP
         6IazCDtExYyGgeNyW7DGqoFEJCEXWVfI4S4WKdmE8fbElOaIEJ4wsSEKAc4+zY+Tgut6
         wVw/fjZCwc7+Xo6ReOk4wrfVP3UjwF2V0wswcpNXkFoAVoegvrnOHHn9bqPSvKS3D+PW
         yMKg==
X-Forwarded-Encrypted: i=1; AL+hErFK3+xk57FATPJx7ck2XzBd71/s20yeynwhRSI7zB2FaWEfjiUtrqMKrLYjSoxZWcAjkMI9tH4P6D5S@lists.linux.dev
X-Gm-Message-State: APuU4Z/3D56lntg/25rHvFVaFnlx7mqFvyGGfjILfl2c8t36AJJDnjkQ
	OolR0JoE+atcbdjII8ggsE/WTEQOoxrh1C+/xoEDACemqy8ekLhTzUYSw0Tb/hkuaoQ=
X-Gm-Gg: AZFdTZcFW7zkIK/n0hyZip6IrnL5vVrlA12I6cxO1Cvy0cHAgnImqfkXCa3DIVvp+Pc
	5+vHr5eoXNETbp44UQw29CBr7CJDSg8u74FT26dtAJHJnZVGDEkSusGi4TJuDcJS0qoaXE6Tnkn
	+ehyZcS691a8DQj2S/eb4r1L07GvckfBF0rDbJhksMVLJykEVyhwYN1CuClJk7j/AVY2mE6KJcA
	K8bLbP3PYhJ2dOAwZeS8uz9P3X3lMk+la4XKA0Q/OUIz2fFN1HdMovQlXVSFlKUfgkbhYzZx6Au
	sN/39MJXvHk1Zk7CvrCAPzVx4Ik78J02Axdk8zM6WiBhPf5QP7RJPPiKxelafIpcXHP3q9gARQK
	Fk8FaYVlqVmFSK1FabFP/yDybt3OK/mq1eJFIHjZzjx6RBBAlbjBB0HozmaQdgORj1PMKg8HqGU
	HmnSF9JSnnbYlfBGwP7J03vuxPRlRo45PvqpHzLr0z0pzvC+V61GvxUsb6YT+A7DCB9/JdxJXJT
	YEKG+YL0FvBb08OJF2iJ4oB7kwEr3iUc5VEvtQN4L1056AsHA2Vc77McR6OeW2ICoMjupjNQRy/
	Tkf+yVirUgYd9MG1tW069K1jxbvR0VZ1f0iEGQ==
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id 5b1f17b1804b1-4bd46dde71fmr59290565e9.26.1797237697366;
        Mon, 14 Dec 2026 00:41:37 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm8527936f8f.58.2026.12.14.00.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:41:36 -0800 (PST)
Date: Mon, 14 Dec 2026 09:41:32 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <ax-rrtzCzMyQw0e7@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
 <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
 <axxsURu5RY-REPQq@intel.com>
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
In-Reply-To: <axxsURu5RY-REPQq@intel.com>

Fri, Dec 11, 2026 at 10:34:09PM +0100, peter.fang@intel.com wrote:
>On Thu, Dec 10, 2026 at 09:38:05AM +0100, Jiri Pirko wrote:
>
>[ ... ]
>
>> >> 
>> >> Fair. I looked researched who reads these values today::
>> >> 
>> >> - Confidential Containers and Kata put the digest of their "initdata"
>> >>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>> >>   the agent in the guest compares what it was handed against it.
>> >> - Azure does the same with the container policy hash in HOST_DATA.
>> >> 
>> >> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
>> >> practice a digest of a document the host passes in.
>> >> 
>> >> The other two TDX values are different. All three are set by the VMM
>> >> at launch, 48 bytes each, but I found no reader in the guest for
>> >> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
>> >> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
>> >> ID block fields.
>> >
>> >Yeah, not sure about SNPs other stuff myself..
>> >
>> >> So I would do this:
>> >> 
>> >> - device-get of the base family gets
>> >> 
>> >>     # What the host set at launch, immutable since.
>> >>     personalization?: binary(1..64)
>> >> 
>> >>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>> >>   providers.
>> >
>> >That seems a reasonable place to start.
>> >> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>> >>   them in the quote.
>> >
>> >It looks to me like the two owner IDs are also intended as
>> >personalization information as well (and nobody used them). Why they
>> >split them formally is mysterious.
>> >
>> >I think Intel should decide here if we concatinate all their values
>> >into a giant field or we expose owner as say personalization_owner
>> >with the two concatenated?
>> >
>> >Though given there doesn't seem to be use of it already maybe it was
>> >just an idea that didn't work out and we can ignore it.
>> >
>> >We need to document the mappings for some of this stuff so admins can
>> >figure out how to use it..
>> 
>> Peter, could you please provide feedback?
>
>Hi Jiri & Jason,
>
>It took me a minute to poke around and do a bit of archaeology on this.
>These 3 fields came from some learning in the SGX era. Some SGX users
>wanted separate identifiers for their environments. For example, in a
>secure container type of use case, MRCONFIGID could identify the runtime
>layer. MROWNERCONFIG would be for the workload running above the runtime
>layer, and MROWNER for the owner of the environment. This was previously
>discussed in a QEMU thread [1].
>
>So in today's context, I think MRCONFIGID is a good starting point for
>the common layer. I think not mixing all 3 of them would be better,
>since they are intended to be used separately. Leaving MROWNERCONFIG and
>MROWNER out for now sounds okay to me.

Cool. Thanks!


>
>Thanks,
>Peter
>
>[1] https://lore.kernel.org/all/31d6dbc1-f453-4cef-ab08-4813f4e0ff92@intel.com/
