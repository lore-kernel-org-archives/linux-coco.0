Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808826;
	b=Fjr1rUx5hQ9R7eSZi2ENFYV533ec1b0w7rYQEMVaDO2A5+mC965PdP4V9JRV4TgL5ltq
	 RxB5lbldYMgNZbPk/c+LL2NnMYiAlKpW0ZiSnY4rqnLka2Rvpx7aFZedEeKrcYDTt8qia
	 UVIJGjTGC6FBxQArtH6rU4GEYMFrLaBEhrB/isJQtTyIsBVZOfVEdlNBfLn3m2u9TWh3b
	 VfgI9SyLhnTS7pjPG7ykphzo9pp5mFYggDUd8FdiqZzgDqicdBqxJpIB66JKgHwu/T0Rq
	 7ebWt+hCfEuHLS/zlJUR2qIW26joH8LmDuN4C/Q5ThnvU8rDXR9DjOrDNDyE7acor4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
	b=VOAs8fodeB4iN9/fu3F+6T5BOj8W9zM48C1KuEiXTlxVeV7wJ68Ap4/ai6zklB+RxX7J
	 ip7mHiH0MOH6MCg0w822tbDCNOBKeosmZqQ4ACcAEL9zT15OP1GIYmqbGClZMnDQI14FR
	 peb6zr/4hEH39c/PQ/OVbLsfnygYPTCGYAcDCkWV9wmGPHRYFapCleqU9bcFcGgHSbnwO
	 Gmt6J3tcMIfCzXACJjvmu3NmxgXzntXQwLQarBv0yMfOoIzxJTxCMGFTpALGor7fus67y
	 P+OQhYe+Ah5SDH7upTGRXUO2/tMMQPRNH9nbwk/HeLdJ9SUx91zOqCM64BSfDsRAKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=rkakpzk7;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FEB606A336
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FEB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=rkakpzk7
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so730399e87.1
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796808823; x=1797413623; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=rkakpzk7VRAPfU3B0zzZpIqoIv4IzNMkbAkioUKUA1+jAFqYXhcgEeZ9pSUw73h+Ro
         VITb0g5rSF2jZNEvEPFBO4EDICbKYBB3d9IdzibBBhMHnHhePdcGmmtKUeVUdzCyHCC2
         3xU83h3fT8INtjuErYW55PqGxENbmvFAs7zRtGOi8ev+9ez7XSvmTbqwcTRuWGpYb8FX
         AjQzKRMtFLxxPqq2mvx9m20B9uq0QkL0ifs5n95bzp/W3jH5+fYz5fG3G7N7QlTK8J7W
         cD1CFkCQbfWCD63OfrS71HxEcnKMFQaVQ1NRyy29dlTO7v1f4eOWxaqO2pDckT3fctWB
         5mRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808823; x=1797413623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=id/1nhc3F9u1vjbfOmWKOi2vnHrUge3Mf4+/nnYnd1owWWnU2GuWoTnOC9v/4xi8Sg
         +bC+gKksYHjoa9WLN47TCtg1RM8HMKYusu5UeAsxZsKyd162/+K/ygk5Cdi/2ziz8wI9
         kLzotbrSQ/Ir/TtgsjLhu/lANxvHhC8LMUvB7HRCaPbcRjQvjUk2EhH+KWjzCGrjqNvt
         GEbBwdK6B6KAbuIqRmFZ4SSXMYJidJsFpBvH8RPqKjt58Rd3r4VYKtjsWSI7AFwtF5u0
         89l7PrgWTDUV6H8Q41+LPXRrkxsNqN+9TEjt4/L5Dpe3SLbPzZOwzY2Cs12C4pMV1m7A
         gTbw==
X-Gm-Message-State: AB4q+uF7DeDSPDtkhcyjAvWUF3cXO5TUwoZJmfg+Dty4HhJWbWauBtTT
	Hh2XDOI5ZJNjK9ljlI1m8ePYfoeOhTcbutxDMAz9vwcOPnAut5Aw5/DqvXp3C/0vqBk=
X-Gm-Gg: AZFdTZcyZr9uumHB3nP6DjkAAiNDIyB2Tu2dZFKh9YGWbRT044HBaCpY6GV7LgdPSfO
	qVTLauFaDoBQmHtaHJIRwOYkW0dO2s1Le4IqOEvd75sGwro9sxy9m4cRYa5lsomC+lKXP5hNcTC
	ykZe/+9h/B9HPQ/4lGprDkhuBPc4AC4WvL8J2qNnJQmmdoJUVyzEVSex1soD2BEMoU4fnagPaXi
	qlKwjbSA+yx2nD0xexnr7c8ZknZN6YYLDRaLuEJLHEzylSKByNNR+MZTapgeNnGAfhF8WHk3mMV
	6m0D0+tEe9IR0EplvTzUx+knnY4g/XP7DaGecZwzNWPTJpL+oBU28QOY8EzuMcX0qeyj/Eht6AF
	MLjzFU73yA37eDGW410jFNaKWi59kl9TThnxiry9mew34KoQIlANkBtXJZDtlh9DYUm+ApFZssp
	4+8Ga4BgyaX1B1OT9kZLGPmwFYAGoliisZ6PTq1ScGrE8f/stoDq2U0r1EPA1bbasHs5+rp5h6e
	S73ktVBBR0lQVzKQfOtE/nwtgrdSz3H5/tXciNwmI7GvUk0vmhgcgb7Mg0cKMyhRg41BMMC3TmR
	trirWwPsvumbGuQWrHRGqpfhlNEitSKZM7NOtw==
X-Received: by 2002:a05:6512:2528:b0:5c1:4e18:39d7 with SMTP id 2adb3069b0e04-5c3b4bc648emr581619e87.12.1796808823355;
        Wed, 09 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1d5sm418736e87.84.2026.12.09.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:33:42 -0800 (PST)
Date: Wed, 9 Dec 2026 10:33:38 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axkgGDTgQJ40Y-BH@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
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
In-Reply-To: <axkDeGQRmONSOvmj@kernel.org>

Wed, Dec 09, 2026 at 08:30:00AM +0100, jarkko@kernel.org wrote:
>On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
>> >Measurement registers
>> >=====================
>> >
>> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>> >when the current locality is not allowed to extend a register.
>> 
>> Did you think about NV indexes measurements (TPM2_NV_Extend and
>> TPM2_NV_Read)?
>
>I thought about this. Yes, but they are an expensive resource.
>
>Side-effects are numerous such as the loss atomicity for doing quotes,
>evidence bloat and slow as hell roundtrip time ;-)

mr-selection field is used during query by userspace to explicitly
obtain atomic result for selected mr. TPM2 provider could check-refuse
that for NV-index-based mrs.


>
>If they are used, I'd have a some kind safety explanation "why this
>ought to work" somehwere, and write all down.
>
>Br, Jarkko
