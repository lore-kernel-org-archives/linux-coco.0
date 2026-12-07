Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651370;
	b=zukGsSp2xvdDlH/HewRNc8FpnrRrYJ1cWp4nIPnDBdr7zuNW/R5SL7Y0jl4oYNBYFMhJ
	 0keaRs+c8QnWGrEh29pM6ugWsUOV6bYfYQfHcXZKQTxyUjjORARcMvZq55s/bEZKErITe
	 hz3JoDCKpFFHCGz0ucR51z0fsUOh36eYGgJt9l79Lg6YDrLEs9mheP5tA427l9Ozz8g4y
	 sf004Xy89LrsKi25vRYbptyaM5UMP49g1+PK/520mq2SkAycjcNJsoIDUWntbUXuuwShy
	 CY2vE4m6azD315akxUQ9PcmgFfqLtG3G93XYnwBfoh4Qy8sLoGuhyNL7O6c/+hT1t7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
	b=v5xuEqa7QAqV51AagNmPIo9ObdHtS3V84ISgYqm+sOmL8BjoxA3H4w4d5AsXqBl0spXv
	 BGeChin4X2+5qmqQAxdJg+gQLu/eWgp0d27mo/B5j1O0TA6q1EHhoaGc0ZOD+zCpUkrej
	 4JDv3z6ewndCLpoHpSOlN2UVf9TwG6FrsYCy2bcSWP/YF/CyAH9oMmPNufwE6C3153fd9
	 9rEt1u4jdJMShBe5up1J/ArW3NNVcA5rvtaK9GdTrwAMilU2I9I52+B0IKAp2CM7jLfVg
	 J+ilMY8hi1wu6mANNqNrS9w8WwMij9QTPJpCVvOC7vmLFnCrwoY0Cv4Z3lAwim3AKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=FX3tse3X;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69024606A322
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 13:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69024606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=FX3tse3X
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2225706f8f.0
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 05:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796651368; x=1797256168; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
        b=FX3tse3XgUL/AoVwiLNsmPTJVx8u1H2qLe31AmaSJf8U4vlRJm8PhEvH1NQ9OJ8/uv
         YBLEpfxvqj7R3VfVGiOOQCScBsnKZcxDuwwYFG+mOPrDlXNjVzqt+eD5eTFqrTSWAuD1
         kbrTlSZMwxR7x4BYB/eWLN/uIUrW7H0KvIt3ZduYmzEk1tLs3F5D3/i9c55t5T1wVuD4
         fwVVYtsyTAzy7GCu/kFbC1R5NeSFQIb4QaNbnqzGKQoPPgOR7gNwxkpAr78A0grLmUUm
         xnBU8llw4ZdKDv1Pv8AsM2M9OWGpSvLmZlmBXkJwOhbs8c2fOophSPtgd7wMiGO3SzmF
         fEfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651368; x=1797256168;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
        b=B/02NAa4rzEtHO5pe8N33+VaenIxBlcJbP57keH4bh4ynnr+DhICbrHWvsYVfYbxFe
         tsKHSpeHwmcpTJG/tE6bMAVoaXWywjMwDtbkzpoKC9X8s8dX4euU5fxnw/sUWAd5VP6k
         Py+a9q8vi0fOqnPDxfQVt1VX/z29t5NDl4sKe92EVpFdKyVY2dBzMTjg+PzGu/I4i09q
         baTjVvwfOu1rnrmoEWYNZ6QBOWQh5IBxM+x4Zc/Tj5ro9LT3TTBLJvF4h8tcwhMg7mEL
         +PVWqx6mmwSMNgMPNHgvRCcLJZMgG5kyVr2c4Ivbm+gV2SmYH1PjaK07x5JfCus+d6Bw
         LXSQ==
X-Forwarded-Encrypted: i=1; AL+hErGZHUHZn3B6mU7NA8kYNvxFYZMJ7hn78dUA01AB/OodV5sS7ics93y0EspgQP3g5aeZqiJFf6S04b4U@lists.linux.dev
X-Gm-Message-State: APuU4Z+u+5XpFu+dZFcZ6izT0wzs7S2gnHAKs/Cwyup46xQg5g3w87wg
	J4trmA++bTbxSinIof44DuYqNr0tkVKIHbmAUOWANZHOAsbOPWR1dBRIJEtBKKZiWLM=
X-Gm-Gg: AZFdTZcGCKO/qAVlE2EkncSXsPQDdtmazFe1Q75UCP5W2LKoZqtI0LoBlao43ivzFoI
	rlImvfQP97m5/wjiatQ1Mq0/bjck17A5wUww207b7WvbilVe3JXWLbsPQCSdPqsp6XTgJiIOT0C
	BBxes/8LB1Ls1cP4xBsR8AyKE8lp0yeWOJR4jOar9hCEMNMTY4UN6zT2Dr4pv85ebeg9K3w2EJr
	sPsHLogZGCVxoB34IotiiLsqYyAJNeYcLnBt9fIuigCiTSD02teWR2a0OcBDCk7xr+/+dGdqPeE
	6mFIgCfnXjSpebYouX6VCM8+tO5rb07J95KaHbhGbqYUlTvSDBK5lr4bL4s0AX4Zzi1zS+2//Cm
	hcvJiulB6fV/QtsYrQaeQEPlEV5yQOsq4F9mv7DNDeTl+zgCJCwahUCYK8mQrXiSKuksWqSew9M
	jYPy7qxUgZm+gst8fTHVievaDgWh1P9D2UIo2ddfTTBoTiHlVlKuJ6Jj8gbqy7M6zmMlkw3+0H9
	1oBmDAaiKpZkTk5KOJGA7zX3dTcPNx9Yeon1cSCbLW78PDWnzjy4KPiWluS3NJc7U81ExYiT8lk
	LXUez0ViYx1mrK6BhaE5qPwNoOrw57qYLLDV
X-Received: by 2002:a05:600c:3b1d:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bbeb8df168mr196804825e9.33.1796651367573;
        Mon, 07 Dec 2026 05:49:27 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm267145555e9.13.2026.12.07.05.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:49:26 -0800 (PST)
Date: Mon, 7 Dec 2026 14:49:22 +0100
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axa5KNdTgiGop9RV@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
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
In-Reply-To: <axL5AoaIN8KYeaT8@intel.com>

Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
>On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> 
>> [..]
>> 
>> >>> >The comment should be improved to define what consitutes a 'format'. I
>> >>> >was advocating that the format should define enough to check the
>> >>> >signature and the challenge universally.
>> >>> >
>> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>> >>> >
>> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
>> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>> >>> >challenge and uses the CWT packaging which defines how the signature
>> >>> >is placed.
>> >>> >
>> >>> >I think ARM uses this format too, IDK what AMD uses.
>> >>> >
>> >>> >The EAT itself should have information inside that describes the
>> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
>> >>> 
>> >>> Perhaps we need 2 attributes, "evidence-packaging" and
>> >>> "evidence-format"? This is a bit unclear to me to be honest.
>> >>
>> >>I think for now we can just have the packaging, the "CWT EAT". It is
>> >>supposed to be self describing so userspace should be able to
>> >>understand what it is after looking inside it.
>> >
>> >Okay.
>> 
>> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
>> find this anywhere. Could someone from Intel jump in and point me to
>> where this is claimed? Peter?
>
>Hi Jiri,
>
>The public documentation is not out yet. Intel should publish something
>in the near future. The DICE-based quotes will be in the CWT EAT format,
>but I think the exact details are still in the works.

Okay, thanks for confirmation. I will make this a generic cwt-eat format
then.


>
>Thanks,
>Peter
>
>> 
