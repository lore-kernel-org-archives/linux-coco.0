Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758905;
	b=udedHczu52MdxXpQNvMdu0DswRw7T0AYwSKTF8PbLjsuzu9MJOMmn5+hHhRwjJJ6wYyd
	 EUul+ZA1pGntKooBCIP/dyBMxypEI0pikKIX4NsumBie2Qqp6hq5CpLxO9gUwhhx5FnF8
	 kGjOs5UjiH7mjVlWD3X4++gOCAlkx6Fa9xOxTPG+Dx3vkttGFhzybE1tH3k82+Rkae8QX
	 zXQfAW4jUDRlFKLCMozwG+V/rdraW+KjXctmOJJFvzZl69ZIpRkc5x+lPcZhutfVqI0SG
	 SW5mX46EEObM9TvKjnPspi5Fi88FyqL+QJQ+o7L+Y1hWNKSd+RaTl/OoFw3UijdByXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
	b=FszKZd3Gyjh2C//tXUWByt4a5QwWclBWLI7xFlMD9rg2DefCWj7yitii8akyui9warmj
	 kuMHKVbIVIOrwbkMGkeu6uIB7CTtOaE99Lh8RN4H+QknOWHXL251kFcnIVLnYdXGqaVfC
	 9Zs/jgMOivnnoaB2S2Okg/L4kvG77xiiJkyphKjFqVF75nLfa3VhLW2oGff2xvwe6ss6y
	 wJoHiBzYjaxgfsNT/DkW17L4SnOfWupYMWGzFF4hAITFJP32W1fmWLCTnEVZCADX1upeR
	 VAdCzyPRVVC0qDPYsxjepN1yegfzrOOupaKQJvzjFMy7AiJtT1iGrA4GwCpFNXIOmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=J0+TdNAR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391FD606A32F
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 19:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=J0+TdNAR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so1040505e9.1
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 11:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796758902; x=1797363702; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=J0+TdNARdTYXL/3cfX+q3arDyPYByg4Bk+HoNlvTveZBrIx7zw1k6vDEILVoRv710o
         D1LrOmxsQAvKbK3LpmBbPSKsEtU6edZh+4R5lR+nU1X2iRJ+ziy3UoIs4PyLhK4AgehI
         oq/wlbytP3E1rbUt5u6VSyjVnce36IUAB8UPnf1dByWafZKJJPh2KdMlxcLXBEfLVt2Z
         jlN1LNxIK2Fhy4h6g5qofO3fsIzo+beAE09LM6ZXPtQm4J8tXGHB1fbosU1inTRSvS+W
         JEHi5R6IhtwncfLSs3H2OCYCaUW/uXkSvf3kDtuMNpjXb7vs3hTUVVMO9rrRCoG4EAM3
         4UuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758902; x=1797363702;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=MjFb/oTG1G1DcQRA1Z+4yM5e3kwa+MuZi9JXl7ZJY3vL83VOdRXcoSd3IXlRO8dxvK
         v+bA50JWTuhQK4WuRI7fMTZlAGoQuzq/AjPZJM3Ukk2EUSLKDjJzY6C/s8XjbB0Gzl2e
         0oKoqXKIBevQp1dZaikFSAVsnk5pMn8+xT+BYpMQ8CcyCXkL5oEI0Wk7zT/jfB6qplQz
         i7XlEWWGzbo9FAThubo6lEOEaJ7adBOl1rr6LUGfjmwbAznzVbIsyb8B5i8LlxdwxbPw
         RQUkh0+KLL3SMvfLwzgg7bQ+/S+CfIZ255g2bvjlix6T5fyr/Jcv+aUuF8mfM+dQXaaf
         J+8g==
X-Gm-Message-State: APuU4Z+XV4CVjoD1/Vhjw4jDRzB0YvB/tFqdGcZ+LYGrS3vTJyaxjjiO
	gZGWzgLVCr+Xqo3tzQ87obNStjbEVSr7sk/JZRaekV+XQfkby4xXsxyE/1D1GBxNosM=
X-Gm-Gg: AZFdTZe2Tru39PTZV49EHsi3YqMGqtsWzurvJKfUmk/luBHT0GsoUDq+ivOayZen3UG
	OQfEsZjvV54w4L3nUAnCBdJMkseIJGpwLqHGcqCbaz4cMd+JXGtyQm8IMNNbmRi18UWR3KARkKv
	7sH15Zpza9PSQ38hMY6ZcfJ7O3MlHQAWiNF0XW1l9b0KZHG2TigfH20e4Oc00qHZdrEgcnlUuY6
	YA6ELg5jZq/avTMDlP+3apbfFvGXgIPF+2aEFychrT4PdmlE11N0q8JbhR/3pwtSAtLVsRZH2kD
	7pYCCnuSrXpVd4UcbZKngOoB9jRKsJozL1w1MXcNd56ULLFgqp3elCbgxssJtfj8FpBwcITdTv4
	8BFi0ckdLzzwotg/rj2CAL8PboA9nmjy7H5gJluvGiqFwY/dh+IWrPCoLtU7MSnhcsjAM5ADrMm
	YzV/VYnZmfdKrPRwp8LvqujPxg7EaQP1y0m+AYjmBV+iez4h6KgVfjFXOSa62XFiNY0/VAoSdG4
	lFf79fLvNYjxsfvGZggevt677O7Q0Bv7IFE0YSfP3JdlgBGtzsX/zZkUZyu0Z17zE2tLCRmPezS
	a44WIwuBEAJ9PxLqBiNJPMRMcK7cifDgIeNh
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr8073195e9.18.1796758901704;
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ec5dda6sm8849375e9.2.2026.12.08.11.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Date: Tue, 8 Dec 2026 20:41:37 +0100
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axhdAjPGvwVCrCd5@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axa9Zw07B2rlh06m@FV6GYCPJ69>
 <20261208172119.GD139675@nvidia.com>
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
In-Reply-To: <20261208172119.GD139675@nvidia.com>

Tue, Dec 08, 2026 at 06:21:19PM +0100, jgg@nvidia.com wrote:
>On Mon, Dec 07, 2026 at 03:17:33PM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> >>> >> +  # A layout of an evidence object that one vendor defines, given by the
>> >>> >> +  # device's family.
>> >>> >> +  evidence-vendor-format: extension
>> >>> >
>> >>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>> >>> >artifact of the compilation process?
>> >>> >
>> >>> >This would be more usable if there was one enum but both this yaml and
>> >>> >the driver yaml can contribute values to it. If we made an 'extendable
>> >>> >enum' then the values could be full 64 bit ID numbers with the tree
>> >>> >coding so that the extension works the same way as a op and record?
>> >>> >
>> >>> >Though I'm a bit nervous about what happens if something in a driver
>> >>> >turns into a standard. It would be nice to be able to make the
>> >>> >driver's ID promoted to a global ID without changing the ID. That
>> >>> >sounds like something the generator could learn to do later I guess.
>> >>> 
>> >>> I see your point. Bit if we have 64bit enum value what included the
>> >>> family id, we still have per-family namespace of enum values. Hard to
>> >>> "promote to global id". We would have to have one range of enum values,
>> >>> some of which would be driver, some global. How exactly you see this
>> >>> happening?
>> >>
>> >>I would just do the dumb simple thing, if we put something in a driver
>> >>and realise later it was really global, then have some syntax like
>> >>
>> >>  xx:
>> >>    - new_global = 0x1212342345
>> >
>> >Ugh, hate this... Will try to figure something else up.
>> 
>> I was thinking about this:
>> 
>> Say we have extendable enum values, where child adds values prefixed by
>> it's family prefix. It is a bit confusing to see such in userspace, as
>> the parent values do not have any prefix. So should we add the family id
>> prefixes to *all* enum values according to where it is defined?
>
>I think if we have an "Extendable enum" I would follow the same ID
>generation scheme as ops and attributes. No need to differ, IMHO.
>
>Userspace should never look at the values of these generated IDs. The
>generation algorithm should be entirely opaque.

Okay. Makes sense. Will try.


>
>> Also, regarding promotion. How likely is that some vendor-specific thing
>> (format, etc) is going to get promoted to something "generic"? I would
>> rather think that instead something new will replace it.
>
>I don't know it is hard to predict. Hopefully not likely.
>
>> I think that 2 fields, evidence-format and evidence-vendor-format give
>> to the user very clear distinction about what it reads:
>> 1) evidence-format X -> generic format
>> 2) evidence-vendor-format A -> vendor/provider specific format
>
>I really dislike the vendor-format, an extendable enum is much better
>and easier for everything to use. It fits in more logically with the
>rest of the extension system.
>
>I want to make enum extensions for things like SPDM too, those should
>not go in a vendor bucket.
>
>My main ask here was to remove it.
>
>It seems trivial because it is just fully re-using the existing ops
>numerology..
>
>If it helps down the road for a promotion then that's a nice benifit.
>
>Jason
