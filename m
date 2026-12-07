Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649388;
	b=Kq8mlmo7ysSJGdhi5EauMn8e0ncWaBHi8ce7KJFrr4zVGuiNGFlVeMRm3+sUKTe2WaWt
	 1HLk3Tcd4oJd/RcisWwz17/u8R4ocfwCq36MdRlFXoblc1Onunik0K+BVbXuY2/FxwgP8
	 ifPWIVXBcvP67NzhUaAKO+QlAYCgxGxvtN98aRI4xZHAxXnwVLJIEP11gOMzV+UM//7LJ
	 Y41b6istWWs70Z1yVK28lKuUVxiw6X1zh8LgodrGxMyHbl68JbQQZqKpHllqcTcPGuSQy
	 AFy0wAHMS6Ltd4GOQt0QeN/A/zO8YFWLMypGxwdCtLlFBUReQ1RvkZuS443TUdR75EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
	b=jHSVMBo56FiryOMalzozaN9+/Q91wZAXXKoNXjzN9PBBj67sbX9RBFJXjxoCbPLeElau
	 gIuBBzK/7+FawAI4rl0rigiuknsLgOEd1RCWpo6g3w+4fKxMq94XCl/qo9XmT3cfgdwWp
	 uWH7o0Gpjo4vs3JR5xN9XEXTAE/6wl4eLMA13PuaTYWbKPmvX1BEUdF6mkNTgKjWCob5M
	 FsrFmIK25DyiAB4+Tj8GvTi/uM0ij9RY8jkcZAkoTVCLnIyqHPGkZMALg8ahGsNMYXVWe
	 V3gqtZbv7lepcRJuNYumIBQdNl3H2ofPZ9KMu5S/2T3T24lfmCM0Gdu9XavxFvUVBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B9D606A321
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 13:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B9D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso440112e87.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 05:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796649376; x=1797254176; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=d6iS6TSghbPl0CNdKxfkA99caK3+LCf04bt8vgY8YB3B89htwdwgIVEEXn81oXFkjq
         XMurP6ZxPkjBBfJr3SPEYeo7PgjJUliTOaqGMtWtwUzYglZAxd/VtvDpp3Q2UDY2LFqu
         4PdJZxtFnAOjPFJWpuqpKTC8mpKZmxxJmG7Qc5Pagr+q/A8j8z/Sz42q6O88/Cn1dXDe
         JI0d8U9tZepoG0mGQ0ChczquWk6qWXPpHCfpCPHq0lV755B+A5KwJMMEOx9TvK5WlPi1
         Ttj+gHXuTvhGvMgIqL+aqTNVGWnYu7VVAdKs0I/7/CoHGer33FwwrTmdfRDtZoM6oWQy
         rARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649376; x=1797254176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=NAXAxjRsn84Gok3Ju+4m1c9X14Lkd+K51ErSJxqISXh76E1lVbZxnIM/SVIMoXMQjK
         EU7veR4qXsVVIwOXWoP7SHajV3IjV+3TEYY6dTc256xLXY0S9rNOJ870y2KudW0kuUEQ
         1hnls3+l0shmKCKUwlReWnbdYFS/V0pEm/UprW6j3VfQTGEuMpTsjyQXbM8khZlNClcv
         HaBms9igfMwSSEWa/YcF0kVXRfhnXZLwY8ZeMbrf6EC7Q24AjR3YWhmncZW06tcooRtC
         HUImSTfiIXNW9ZmQ08TMn/bMOJAC0ADLfiRhlOLfsSJRH3cQlv3irCug59m2R+LEQHXD
         wRrA==
X-Gm-Message-State: AB4q+uHknEnN1hDk4LLHmeE0OH4zHIQTpIcR5FWZx+r01wPCFQ0U1cVc
	Ra95OFcpe3Yx3cKCfWkcZceM/QiorKClpevFpk1QtNTvWOBHj7/0DBbvVLisqXeB6fs=
X-Gm-Gg: AZFdTZf4DXIFvpb0++RlemRWYetLvs6Nx8WfGdGwKMIJbDM4KvGSHa3yMjF0zsIdArL
	nSULBqEalv6kneYzcAC3stAxgS1ZDmv7cRU2Jg5IdR4BqvuzlAYx1dgMecbvh+MNfigKyflDxqt
	uoWI9IAAcPrrJ/TnhhRsA07AwpMIygrmc1GFK9uwog1V+OvG7gMXQsKhoFHEPWBGrNJ0+qedOWx
	Gzor1XUEQGLyNxgy+D5LDy7q9Yse7h7QKkF2Ht5uBM6zjZGYJruUpXh7AUzE+gM5+wL/X/82lTx
	7WtgJIgZx/749u3/EB4XYQ+m7ZDx8ejn5A/+9XTcaGRYjbLdDI9rq/pwkvTFybSNxh0kFBjidyC
	lHDtwT2LWu8v1uD9xs7KpBjqsvyw1i8qSr2o/+rMUBaryry9E+muT/LkX8Jc250y8cHv0NVIQsM
	aL0C/7+ig9v01YZfzL5GNpFS8uxy+5U5fUsV8TW+K6uhzABT9uX8VLH60o4wPqcjmzHJOAjpuOO
	oEatZOaVlB+U7BxulF1N8JtUvOYbNSeiEuQe0LG6OdkykqZrh+O1jAjmuEf2mkViwwmuSPJVYFp
	j4nTZ69pZQqx3wdyML8qFsGpB9WWdDZKseAE
X-Received: by 2002:a05:6512:1243:b0:5c3:2502:b4e0 with SMTP id 2adb3069b0e04-5c3861d729amr2566458e87.59.1796649375851;
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1655905e87.77.2026.12.07.05.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Date: Mon, 7 Dec 2026 14:16:09 +0100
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
Message-ID: <axat0UH0kEm5JNpL@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> Linux has several attestation interfaces, each tied to one technology.
>> Extending a measurement takes device-specific flows for TPM, CCA, TDX
>> and SEV, none of them discoverable, and requesting a signed quote takes
>> another set, SPDM included. A new root of trust has no logical home
>> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
>> reports alone, the MRs went to tsm_mr, and SPDM fits neither.
>
>Here's my initial thoughts on TPM2. I considered this additionally from
>SGX perspective too but that hits the wall: the trust boundary i.e.,
>kernel TCB is untrusted in the enclave threat model.
>
>This one possible breakdown for ctlv-attestation-tpm2.
>
>Protocol
>========
>
>/dev/attestation/* should be auth and policy session free and statelss
>meaning operations such as TPM2_Quote, TPM2_ReadPublic, TPM2_PCR_Extend
>but not operations such as TPM2_Create, TPM2_EvictControl an
>TPM2_ActivateCrendetial.

Agreed, that is what I had in mind for TPM2 as well.

>
>Signing
>=======
>
>TPM2 has no implicit quote key and EKs cannot sign (they can only bless
>AKs).
>
>Using pre-provisioned empty-auth persistent siging keys (i.e., AK/IAK's
>blessed by an EK) is what I see as the only possible option.
>
>Evidence 
>========
>
>Initial right of the bat specs:
>
>- signed: TPM2_Quote over active PCRs/banks, and bound to its signing
>  key object.
>- auxiliary: signing key TPM2B_PUBLIC.
>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').
>- cert-chain: EK X.509 certs from TCG NV indices.
>
>E.g., in this laptop:
>
>	$ tpm2sh memory
>	HANDLE     CLASS      DETAILS
>	01c00002   nv-index   rsa-2048:sha256
>	01c0000a   nv-index   ecc-nist-p256:sha256
>
>	$ tpm2sh memory 01c0000a | openssl x509 -text -noout | head
>	Certificate:
>	    Data:
>		Version: 3 (0x2)
>		Serial Number: 1298017026 (0x4d5e2b02)
>		Signature Algorithm: ecdsa-with-SHA256
>		Issuer: C=DE, O=Infineon Technologies AG, OU=OPTIGA(TM), CN=Infineon OPTIGA(TM) TPM 2.0 ECC CA 042
>		Validity
>		    Not Before: Sep 16 22:18:38 2020 GMT
>		    Not After : Sep 16 22:18:38 2035 GMT
>		Subject:
>
>The drawback: while I think certs at NV indexes are common, they are not
>unconditionally there. However where I've seen them being loss, is
>mostly gaming desktop PCs, and I see this like a data center feature for
>the most part. So would not think this as a show stopper either.
>
>Measurement registers
>=====================
>
>Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>when the current locality is not allowed to extend a register.

Did you think about NV indexes measurements (TPM2_NV_Extend and
TPM2_NV_Read)?


>
>Open questions
>==============
>
>device-get assumes the list of evidence objects is fixed for the
>lifetime of the device, whereas user space may make an attestation key
>persistent with TPM2_EvictControl after boot.
>
>Should a provider be able to update its evidence objects dynamically?

Yeah, this is changed in my working tree now. RFCv3 will have this
dynamic.
