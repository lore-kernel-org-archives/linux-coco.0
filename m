Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653061;
	b=pwmJgKCkNrq4kks0pvG6gcO5o+XcAsuabjdo1PPkM6nJjQ0IV+JnMdHILwN8ES/G1ynO
	 IL3IccRBfxVPFaZyM76bA+4KLLfeV/pTrjhfInA+tAkZyPD4HYFeNDa6nVwn+hI3obZsP
	 MvcurQy+h1uSvgDNHeAVgW5/ZH2LIptIOxbf4blxt1N0qzWxpEcql2KpO50DN/y4UPPfu
	 PlI8JyA+VAWwKHolMehaqRPu69y1XBU5Bqr+ZQoYfToeWMXl5hTXWoLC2Lj+NP8QYDu/W
	 3x4iMsA6/kt2dex/ums+k66SKP4ALgCVQOvzBXszuaCxTcb9Ni0JoRYAz/OD59xX29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
	b=gcYPxOPofuDlsSaWwI/Q21ARcXSHZfd283iUc6D6o8TNGc12S5OACIfeH+QbeTL8aHZ3
	 eYzGRzyXUc6cSe632oPI0xyToXQD8Z2uEC/CUUONgprm5Wey4Xh4B/ntfao4hKlVx3toP
	 5OKgM5wL+Jnep5BB9i5a9YaNDMsLQxjLvYXmY7zkuqH7WJSo/FO6UkM/GhsvAi2em4pDS
	 0vNVWJjZt4W6qQAbnsDG6rvEWq+hAy4sHyKFMCYIIoC8nPevTNRi8ZSeFHAETYmhgyyCN
	 7x1mbsYA8ivxVQ4hM/64araXeVcTUBrQwZ+fw5wpd6/J43GGVAr34cK8ZG7uvl0Jp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=QfxGn2jZ;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CF7606A333
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CF7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=QfxGn2jZ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so672304e87.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796653059; x=1797257859; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=QfxGn2jZE9oC4BggIm7Pr/NHz0dkiZlS0UMH3ysYvcXHyM42l1Ir92ldZlbTk62u10
         NfQ3/8Z16baSKe6DVqGHh/x5BkdYEVQqWO73uzVr5HE+3+0QHBY5Ys4DPXZrAVlB87sp
         FMATEQxvRjHbB44pHcSmCuWtKWkO2CR/2UCkK7g+I4esAfPkEZ0KsgxjcJzUgKE7o6KE
         NUS+fdiSq3TfpEvFnp6ICFsUg9RiEv3rArZZxo7jh75pagfVTpLm/OjuPjnESQ6oV5/N
         WN1mzcREurAmkfEDPH+Ci/pBLVMQpeVBTGmRYY4j+b04b+9uucEKSg+eGZQkJChek0O1
         siRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653059; x=1797257859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=VBM/YVtilPRK2YXiyP5Ktz5R/iaXvrdxfy4k75iWmThrdcHULXn6oEXHk1d0/1s33M
         YaHVfC/e0iGI2GCiuFZyGh28NaDjAtWvAn3HGDiBUEQ+bIoTZvamw3s3hBhLl6Jk10BP
         3KMUVWKGQBvjjPnNc65UJURfeXcynlYGvG+tj9yyMhcrTuBGfvfcciokexXjcKDRjUXd
         u/TjIvMrvxicYHaz/8fa7U/+UG9nlJsMYx+fDnyX98u5nhdhgJSzt6/iuZIkZHL/xDMM
         aFuO8uQMKuJ3udjnjoy5NKlpo0JHl8q/PBEoLqdyEXNRGWWZcgH6jYMbTo5P/otQzPNj
         wOIA==
X-Gm-Message-State: AB4q+uE2pli/nnjBKHHbzzHjUIzy/Ytijn+BRk/uiKXcWke38E17b2tc
	KUOgBP3uSmo1mHjAXyb+SvuD50pfPL/SQrtoXbnd5lX0ytK3f5J3FIDKCNyMiE8/uhM=
X-Gm-Gg: AZFdTZcjgk1sNgvH57xC3YIBZyW0bjqoeEwxIrU8I46UFq1qd3HaD7Facxa3tiOiLmy
	xs0pm3U2p5HWc2FkCRDKBA8u2xhbYXlubv7VioJ19OIeaO605MAj/u4sJRbpJXGfTMKTs9Td57R
	mjTylJZ06aMKBYx+TT/IFvKODxsM9Z4XvDzMrdqsPpRqzIFBomjNJmehY+GPOje8Of+A6u7AMfp
	0uIPCGX5b6oXcN5nY44toyXREgDS8IY61h4m5p0vihZPMJ6lICpeDTZou0u2hq7ZcAWUk2/ybV+
	jUW0KZ/lcwyOrTge37r+1njo6NvM6gNiYgjKm4luy4KoDp/yZPC/yFI8QRcEWWaujO8BZO8CTnW
	274pKGRqhfqh9lkO0M3xqB4PQ1ppFkdatS3rrgOOt9hExb3HSmqx693nrAQdXYZagYfHR815lrR
	+SZPqwLSM5RwjYYXycySyOrU0FRAM7ApXJ4edEmqvqzK6ZtTTcjiU9khWveueBp+A/ItTOtJmtl
	Gkirw9hmY4nMGgpLdwR+h9VFoEL3ZMtZLEeQb01PCblHk8IZk4sYTtvmi0rQUAzbLPAvQyBT7ii
	zXQreKXtM25rofoMFpYVzgr5q3zaL7Kdr3O4
X-Received: by 2002:ac2:4bc4:0:b0:5bf:f39f:cfc1 with SMTP id 2adb3069b0e04-5c386188d30mr2750844e87.31.1796653059255;
        Mon, 07 Dec 2026 06:17:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb97sm37233281fa.35.2026.12.07.06.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:38 -0800 (PST)
Date: Mon, 7 Dec 2026 15:17:33 +0100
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
Message-ID: <axa9Zw07B2rlh06m@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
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
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>

Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>>> >> +  # A layout of an evidence object that one vendor defines, given by the
>>> >> +  # device's family.
>>> >> +  evidence-vendor-format: extension
>>> >
>>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>>> >artifact of the compilation process?
>>> >
>>> >This would be more usable if there was one enum but both this yaml and
>>> >the driver yaml can contribute values to it. If we made an 'extendable
>>> >enum' then the values could be full 64 bit ID numbers with the tree
>>> >coding so that the extension works the same way as a op and record?
>>> >
>>> >Though I'm a bit nervous about what happens if something in a driver
>>> >turns into a standard. It would be nice to be able to make the
>>> >driver's ID promoted to a global ID without changing the ID. That
>>> >sounds like something the generator could learn to do later I guess.
>>> 
>>> I see your point. Bit if we have 64bit enum value what included the
>>> family id, we still have per-family namespace of enum values. Hard to
>>> "promote to global id". We would have to have one range of enum values,
>>> some of which would be driver, some global. How exactly you see this
>>> happening?
>>
>>I would just do the dumb simple thing, if we put something in a driver
>>and realise later it was really global, then have some syntax like
>>
>>  xx:
>>    - new_global = 0x1212342345
>
>Ugh, hate this... Will try to figure something else up.

I was thinking about this:

Say we have extendable enum values, where child adds values prefixed by
it's family prefix. It is a bit confusing to see such in userspace, as
the parent values do not have any prefix. So should we add the family id
prefixes to *all* enum values according to where it is defined?

Also, regarding promotion. How likely is that some vendor-specific thing
(format, etc) is going to get promoted to something "generic"? I would
rather think that instead something new will replace it.

I think that 2 fields, evidence-format and evidence-vendor-format give
to the user very clear distinction about what it reads:
1) evidence-format X -> generic format
2) evidence-vendor-format A -> vendor/provider specific format
In unlikely scenario that vendor format A is going to be promoted to
something generic, X is going to be introduced and both evidence-format
and evidence-vendor-format can be passed alongside each other? That
would maintain backwards compatibility.

I would rather like to avoid oddities like mixed enums and promotion.

Makes sense?

[..]
