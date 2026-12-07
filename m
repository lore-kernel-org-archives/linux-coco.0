Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659798;
	b=ZeYf3hUFRlEz19BbXdnZLH1Ovg5+QEMattEHN/EJM6yka7s/F9jWl95JEaMoOIxSh8k3
	 fmr31TSF55OhzGCypkOj4ASDNkgiUxFQi58gjUfgo+ieOr45mzYoFWl0cSCoWiTlxgqu7
	 DftvNE0OXfSzH5V9wqder5APNFLwVdGI2aSetMQtWPPmTnCOyQrahRsVOjzIzUxW1Wpiv
	 WNsQpG2R97vf6jorjxhIWe8fxMlEVQPj0u4RuYVEvJ5l0kvJdMrbYG4MF2POt6IXQxUUM
	 GZJDC13jIudrcB6d3CDv5ptmyREDUCUcHze+lO+Z8zw+FGo5jBeL9+WAjYlNhvK9ksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
	b=3sGpA06tYaRTnMpiVjv0KkxRQ6VGWY0KcpbiwU5RwyylyBX902tZyh1fX5hm4oY2o8Nf
	 baQCoqibiwPsDydx0M7cOIP9dTmfKqfoZwPZykyEmRFazhP8R22rdk5CAMLnjft9JTxcq
	 05L/95cS2eyb804riF7zXNJCviioZJgd3o7kbfiBksdD54830Qe0q/ehLWaL4dNR3oICq
	 Y58a5L9qPOzy4HbP0GyhBdxNEx3MdPd+mPU1xQTecxKZdu3RxY3GZxaZ0syamVcB4dJTX
	 oY0RLVJkPboft0e3Sv8JVH9M/+QPVTkmu9YcpAPZfQRmeBJEwTffAfvDqosJTmjjTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=IPQQ3Ys1;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C89606A32F
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=IPQQ3Ys1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso39241555e9.0
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 08:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659796; x=1797264596; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=IPQQ3Ys1ZGha0StTkjyeTE5ZxOLbw8t1gkMGDAXEG5xyZPpSwC7JQYia6k75fZcRUJ
         4y/c8ZiVEt8tSC4TKztfE5hX9XOlJuBCBOmJFNHPl0GU4hg9Sk16TXCq/LFO6lHDmyhq
         zbtOblfs38v7PxceD7C/aIpZkFxYQryl6LM0/8gKzzO/3xu0DwnngOgd8slavKN/L1L4
         zQpEJoDSGKqqUrV3mBfpRAbF7RHxlevbB2WRGLisq17vDIb89D6BwNRwkPtxDnxwHf8i
         TBXBZf4zhXQhovluYn5CuIsfXOFzYweK4WeomCvUlu8OM2DrtZ4MlwfP6hsdpDdvT1aP
         sGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659796; x=1797264596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=Hj349y0g63zwTXPPR7dgTwusnBAeAiSAAiZb5pXR1xAzoqLaG2YMNLlrS8HjiMiS1p
         pDSJO3JW5+npMZLshPRGdyIWZVPV1tv5JIDY2tl7CDU7TuLu6gZGNGnPFeRaXp0Cuaxi
         D3eSGKso9ImJhJQg4IjV+vtpvJ8C58nVr0Ajfjjxdaj/6mRpClcY9XzBY3AiS6/3qW1R
         0XmrkOXmseYczD419hJQyh0+1Wbaze6hzJ2KVDY37Hp8giO6ZLaEiUpq7EeHYl4Nbzao
         BN+kfBRvic1+4jt2GHGNw2Z9i3GKZ5O8h5zz+43qdXNY1QDV51YuWlN8oANaZixr79kz
         qa/g==
X-Gm-Message-State: APuU4Z9xcL2ajlZD6PEW80e1kuk6uYCndlEooTl818wqQOWUWc6/sXuq
	ORkZ35D349DAA6qaeAc1/586pGfWwGa1C4rZ49a8cyneQxIfZSAMHe1wGKmSF9TaCDg=
X-Gm-Gg: AZFdTZfZiJyK2TTx/wo+s9lUBmJKZSfF+fG/yhWcWlbYpgScsv8y1OvoSoveaK6XrBt
	QWCyX9i59RLGosCjtHlyaYL7VAxWG5FuAXud7Js/51NmlobOXJRqS9FgxLHz98qQyR96z52eFSp
	w8ECi06Gd3GkU2fW3jTjIt3TGpSLFmLnk0xXOmkCPzxy+i/V4kKxbVveq9KAqug9H25lmksFDW1
	+YeoOR8bPaV0X9HsCg8jIxXuT4hGHRKZAHE+UV0iP4o4OoDjqbVke8l0OffVV+jDSmg9Rpr9JUq
	cQGxmmDu3GMOE3N3sl4P4jzCk2Gbon6pPHYLrgPner1IQSUidOYIojU6kUuQSM08hTjOu2s2XPi
	8Puh9RBrWSw3OnrC58rwLU/onccHuM6GdeiO0XA9BmvIXNUHe0/WO6C7OmcquSyBpWLDjixlP5T
	Vm72YFo2ZmPZ9kwpksI36otqFkBcA0oWlanuYT/HtQvce8CaO32YOO4fdDKPTHOD0NFRHSv0qy5
	H9+GH07McyPchzdvmE8LZtNgfUhpd22zBS3wFlR5VXETdTeuZaKsH9LjdbHnNb/+/6jEFcYjL1E
	9b1RI4EIpZ5l7yuDDc13xzw62Q0NS+2RwHfa
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr235518905e9.3.1796659796460;
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm24099179f8f.55.2026.12.07.08.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Date: Mon, 7 Dec 2026 17:09:51 +0100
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
Message-ID: <axbZjG5SxkydgL97@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?

I did this for v3. A family now fills what its ancestors left open in
sections of their own, one per kind, as a record and an enum are
filled differently:

  family: ctlv-attestation-tdx
  inherits: ctlv-attestation

  enum-extensions:
    evidence-vendor-format:
      - quote
      - quote-dice

  record-extensions:
    device-info:
      mrconfigid: binary(48)
      mrowner: binary(48)
      mrownerconfig: binary(48)

The name of an inherited extension point anywhere else is refused, so
whatever is in enums: and records: is new. A name in the two sections
that is not an extension point of an ancestor is refused as well, so a
typo no longer silently declares a new record.


>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?

Global to the chain. A family has exactly one parent, named by
"inherits", and a name is looked up in the families up that chain and
nowhere else. Within the chain a family cannot declare a name an
ancestor has, the generator refuses that.


>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

I left the family out of the key. With one parent and names unique
along the chain, the name alone says which extension point it is, so
the prefix would only repeat what "inherits" already says a few lines
above.
