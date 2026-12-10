Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909926;
	b=n7LChEgBmS0B20vwAwmMmkcqI0SeyV/D+BbPVxRY+1gvoAN4sb8H1xAVVWXKg27dgqkm
	 I8lHGjEsB9Us50jLJwXvvhV4EXYPwzvpPwhRE3NDlvGapRuwuDEnm0DWsTIeExc8dlWiD
	 /+m0PL54GdzHuq0RpRdQvif5oFAuBccrTo3V5uC4WTL8VbFXm8NoBV+wgCoZ3m9Y5V0TN
	 I2nvDra0BYwS7uNWBo/Xz105QkaRMOouOnmJZ7afShKeGwDHF2AQgfIDYT5BZYKgLQglq
	 ZF/tqTHFDBvIn9+m+wuRDsrmXARhvqaAmbrF1UfF9CS75HEzFazaCDGOx5LXc8/fc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
	b=NH6AZ9XvvmBydRa3fovSTsiG6oHAJL0gdaccFjg4c90T5nvdu1ExMwBm3CIwKNbz6Jh9
	 vZlpdVJ5UsSnfWArBPOrAUBuTUoiQjVzQKkpD9hWn9Vene/QXBZAtld9BTLWTjkSWuvlB
	 gbZyBVwkwjIgBe4fhrTDaL3qTZP8ZK08PO23oQpgHKtXZA7Tt7cUSHgLNzIjhOj7lbNiQ
	 fh0SlIx0zkr/7VW6QBlixludPE1E5WWmMo0e6BSGCtpoKnmdDBOja1aI2GxK2DvaKWaz8
	 +gg5xKc7trOD9et9aFlDw3ZJce5Pjw8wkFjW+5yPFtlFoG1VwD06HVuN6i0eGqF98uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=sNIDYXQL;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D53606A33F
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D53606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=sNIDYXQL
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so16768145e9.0
        for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 05:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796909924; x=1797514724; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=sNIDYXQLJpGFXdU2u6foCk7muSomegr6gjubwwW/7Mes3NL1oi+TD0i6i8Y2+MEntE
         kQOefX7uxa4+ItO4vq1Ay4zIvWxz3EoBYn5WVeUt5ZBy5PsNh7QAUvZ2lA09SHudU7GD
         xRDKrOzpEqbvBD1OmBPl+gzuAhdxxwvBM6AEbx+ue7uZLP0ZOJQ9ZAst6oM5+V8f7J+7
         0xTHzAZ1/sTe74tfiWazP2kpvLUSLHTxu4poyLw7GsBMIlmEKnZ1FAIwxvLaKYf4WOau
         sCOkFfTbrySdiZdFso8xGsDgYNLgcCXQNsARz9S40su1Ue289tDZboOGC9BDL3DFpMii
         iaAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909924; x=1797514724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=QDr3EutbBBlRzSnVscSWrttlzEC6d2kZlczwaMn7akOa+pXyV5ouGSAT7/vUePQ/Ke
         +oRtjtXg1CYNI+hpFiH4g9DnM9wpEtdEHXJFkuo0QUO96vBusBJ8iE77qEc+SHiTB59/
         WRWQ+jv0JcIwQLGv0wW3JTB+l13h4BQsZ6TKYeHL7HVxHMuK8s17aaAlx/mhHh9hmZxv
         HIRamHWHAa1dBCAL4oDkXKV4GSAQ3VsTzvKC2YCbvvb5x/xjLjjwaMF+PbZMZGj2lNeH
         Az/QN0RMMaE9PtshmgFfWoNGXxopU1uOZ9srxhS3hl0JFBtPD/NSFXsQar3ast+IA/Gp
         EkJg==
X-Gm-Message-State: APuU4Z/zAKfJ58EoXSksPF9cyMgYv9Ik+2FbwElodHcM4M7ZPq3AVWqm
	br6db22CJsA+Cr10xuqeA+FVLFibHhQAFfslqbItqR//XaGs5EXNjYoIfMm/1teplfA=
X-Gm-Gg: AZFdTZfqxXRJVy0Ye5ZwKxsqqvBWscX3QG+iBZbQYjl5sTTvBwdmgfDIeY7npFYMtoA
	9sCq20Z5UMO3QswrbwS9LHEL8KzL4o/wFQtltGxGxMftcgSgYR4rkd7ciMlZ08cBlTthvkHlx/z
	hOJYewuE1oQljFxrZcEKBbO07yZDr8CRuLlGlvOWOmMkoSqMSCqagd8CIOg3nHafN6LaoCNeNTd
	STakczcZccciWB2tsTOKJFmBoEhLUxr+C8eTsFqgInz+rawBu6w0aCCY9EgaEpAUi5WzqQZI+ZV
	+b8FhiUqE0jFApv1U4DjJ5ENJPo4mEcoGqgyOwU0vd2DeYq280Ao5RNuWdC8nf/4L/II+5hy4uN
	kBRLuRG+3vJf35CZfwA7+DzifaN/25ehUQMO5pXHE9Hf0DJknvovijNYpAIkrWXfYwLAbplbwN2
	1kbmx8FbHPhatA2wUYRR8UBzUMJxf8BgPHf6BPx1BUsbihQABYWueP5fTBaEI0A1CD0ZNJ4W+PQ
	566Vcvx1aq8JR4nlXg3euI7Vi7ILg8NPmf0tVqrKd8uSgu2x4sVdIjrty5rAZgyipposwCWuaRl
	UL5nTGiVV6UQX1wiHUwYAT6199q2oP/cqq7Ytg==
X-Received: by 2002:a05:600c:699a:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc1c5d7632mr37631945e9.22.1796909923946;
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm43809945e9.0.2026.12.10.05.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Date: Thu, 10 Dec 2026 14:38:39 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, aik@amd.com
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
Message-ID: <axqq-zZT0WAZGpCa@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
 <axErfyEaDkjcK5ri@FV6GYCPJ69>
 <20261208171629.GC139675@nvidia.com>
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
In-Reply-To: <20261208171629.GC139675@nvidia.com>

Tue, Dec 08, 2026 at 06:16:29PM +0100, jgg@nvidia.com wrote:
>On Thu, Dec 03, 2026 at 10:14:32AM +0100, Jiri Pirko wrote:
>> >If the tpm-ek isn't signed I wonder why it should come out here?
>> 
>> It is what the report signs, one step removed. REPORT_DATA of the
>> SVSM's report is SHA-512(challenge || manifest), and for the vTPM
>> service the manifest is the EK's public area. The verifier cannot
>> recompute REPORT_DATA without those bytes, so the report does not
>> verify without them. They are also the point of that report: it
>> tells the verifier which EK the attested SVSM stands behind.
>> configfs-tsm hands them out as manifestblob for the same reason.
>
>manifestblob is terribly misnamed, manifest should be a *list* of
>things.
>
>Just cramming a raw ek public in TPM format in there is weird.
>
>We will have to make a yaml schema for AMD to see how all of this
>looks..

Any volunteer from AMD perhaps, Alexey?


>
>It is tricky because the ROT is issuing several kinds of signed
>evidence and then the additional data helps to understand different
>kinds..
>
>There will be a signed pTPM EK as well..
>
>Jason
