Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048402;
	b=COzFKOKXH/PM4ESQcs9nIgxdRJfa6jjm6XLNlyDreWKEJ7WBczeaMos0JIIe/T9yCQwY
	 SlqxvV6qjtvXYJM/0lccezA55NF7DCaHqNgeXeTHv86r+K0CqjmNiHjgHSffQUJi44wgs
	 2wgGriid7EDRGB705qF72thc1BT7/NciA81zfOscL9Jt+0F5cLn7kCyT4RMsNl3jtpd+X
	 taMTroVkcAmWY9ZTzO1mo9JmIbvgCiEyJbr6a4KYSItO3sUmT/xK+uhcHqnMr2FPrEum7
	 fGBNEhxm015r1OIMovaMgiDmiuCGX6Bd8xgwtXsgULOXmjZ3wXQxJ6xyG6FQUM5St3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7CtcVUGI1/fc//QAFc/0IZQlbIOE8eEHtGptu4HE0l8=;
	b=2G482W5nZPqST/BPdIbsMHn97+ujo28b8xKSIDjSxkxLyYtGDuj/+8Pfv/m0aJ3cq9bK
	 OyxFw27KEhk6G2bJI7qhQVAXyK9oQGX0kh/v+3L0IXelgwjq2Vh/fCGNPe+eAdo3A90bC
	 IksFMpiH4l+neWOt+fkjikoOyBm20uc5WhP1fXD/hIlirThEPRVUCUR+NDtUkjS6GO/5q
	 yOA+rSW3ExXyGhmI5LazfW8WZzTubYUgEbJi0vNaDkRF46GjvAMeTl8/Ooqf7ev7yL4iR
	 yKzMWHc6aq4M+Hem72QH4qwlr6ZgWTg+MIKC4tEpVqa7DSBT4th7Z1yPyr0T7DQs9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=nAaSG3sP;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13656606A68D
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 14:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13656606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=nAaSG3sP
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4fea434bso9868128e87.1
        for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 06:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796048399; x=1796653199; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7CtcVUGI1/fc//QAFc/0IZQlbIOE8eEHtGptu4HE0l8=;
        b=nAaSG3sPnraKMX1jn28BMxZ8g6uC2MyZwPFnMN0fsB0zBUUakkOxnBNfsKpbEUXnay
         1MyzD7Zs5Rfi0tK34Wu2TqZbUrfhxsxISxJ0qCakbosWuNyulyg5AtQIAHYKvHB+Rnkk
         vyRF5AaU8wyHkOwtCMwPXInTvoDE+Y5TBOXcri9SWS8NGPGcDsRDPjuYfDW9kDse+Gh8
         U6z6fFkp+mQXYSjjhebumM6myJ0AUjWgVfUF/Dj60w5G63Nv76NqmekIct0cj6UEHjUF
         V5YnirjO1pBXR4vqWqV1ZMme8oXcyGOsmdO3/5sMiOfghet9ldXof7JrhCwOifz0mIWR
         l+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048399; x=1796653199;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CtcVUGI1/fc//QAFc/0IZQlbIOE8eEHtGptu4HE0l8=;
        b=IVL8W/7lmfFrnx2HGed3KqxsPhLtz9LVah9fUn8ES2cCuJak0wPBlirZSsitGEA7zT
         mqT1bePFCo9twrHwJTnH1IthqU/EG6U1xwLIRJEzfKvHb+oSjZcbgWQ9uw6+XCxWv5K+
         jeOTEXTPG6aNFtG7O9+aB/s/BZ/5sAxFj4JZDYTkBrNX5mzGZnpKkY+Mm3jr3j9yW/5+
         YalIu37AjwgH+3Ol08esaTT+t8JMxMrwz8XVET4U0h1CU+JDWPdkzIDIg+rOfBNAcUDE
         YmxZW+xR+UTyzqYWuYXNthMS5hipdED7fH6CSe6HGR8PeMvQ/9qAboWqLHLEG43l8Lgb
         DiCw==
X-Gm-Message-State: APuU4Z++JIE7VX2NPbPKyK4wcA4yoz5t6/7BX8usNwWOTgvA96OpJJSt
	RIvqd+Yz5mokT9xwIF5sslrTboTOhZPAAz18bqnpKnzs+cZPro3mefqaAauPc2z1PuA=
X-Gm-Gg: AZFdTZc+Sz5XiJpvvCY1FKgSunjsUDPpTtx7Wt57YYM/u6Y1swWENWe1K9ze2hDfk/9
	YOrcd0UN0oOyBt8Y6mMvzyd+VQvgQPhtlGF1qSMSuFIiV8o8okdrjj/D/fqxUSwdIqXA30mwDe2
	hUoVnUsxqbkZrf/WN6uGyHx5nA/T1+uqkF53CXh4fGsJj4NfkiNOlDzhF4FyBd12IZ+nSHmqTG7
	vn1d7CZsPNB35JDlu+zzlkZOc5rF4xswCqw+mD0ozM1lCGKIoQIuQxHc5tEemJX+buubBzmpnXl
	TS84zDgHLghniMIz+OdHq7P1adzmLklDGvPWNha5efSCaCPPqxJGSXp90/zH0AXHObAvYH2idfM
	fy3OGGVNHxt4P6ZJzmXceAEnMBVpLyfH+WCLOu/FEGJcRmTWwNMmutVxS3KelKiE5iUsmK3I1/N
	FiRQzhImyXnxr9M0RrU+wQacfvo4hnuVRjkgLEl08xpv1e3nGj+881Bhv1pN5amCWSymkC4/niE
	nLCOJ9uSMvNpAWLNtiioO35iiGQm26uhuAmeZfeYNieXVekJCZ8FM5W8T5BGeuB0kxCiceAkTbR
	2KiCX1MYZZLHuCFxmonKoX6alIoj6JEw48Tkkbdq
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937e with SMTP id 2adb3069b0e04-5c338ba9530mr3590064e87.13.1796048399105;
        Mon, 30 Nov 2026 06:19:59 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf332c9sm8416352e87.7.2026.11.30.06.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:58 -0800 (PST)
Date: Mon, 30 Nov 2026 15:19:54 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <aw2B8Bz6hClyrtUY@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <179573913907.519186.16798649738277789303.b4-review@b4>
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
In-Reply-To: <179573913907.519186.16798649738277789303.b4-review@b4>

Fri, Nov 27, 2026 at 01:25:39AM +0100, jgg@nvidia.com wrote:
>> Add provider validation, instance registration and lifecycle management
>> for the attestation family. Each instance is a device of the attestation
>> class, with a node under /dev/attestation/, and embeds its CTLV
>> instance and node.
>> 
>> The provider descriptor is one immutable evidence and MR contract; MR
>> state follows in the next patch. The core object can be compile-checked
>> here. CONFIG_ATTESTATION remains unwired until the CTLV handlers land.
>> 
>> Assisted-by: Cursor: GPT-5.6 Sol
>> Assisted-by: Cursor: Claude Opus 5.5
>> Signed-off-by: Jiri Pirko <jiri@nvidia.com>
>> ---
>> RFC->RFCv2:
>> - gave attestation its own device, class and /dev/attestation/ nodes,
>>   each a struct ctlv_device
>> - dropped the goto from attestation_registry_insert()
>> - noted that instance indexes are never reused
>> - selected CRYPTO_HASH_INFO
>> - selected CTLV instead of depending on it
>> - kept each guard() on one line
>> - dropped the journal from the Kconfig help
>> - dropped read(), poll() and the event teardown
>> - refused hash algorithms the hash-algo enum does not list
>> - gave each evidence object a class and the formats it may have
>> - dropped max_total_output_length
>> - took each signed object's challenge lengths as a list, ascending
>>   and disjoint
>> - left the object count and challenge length limits to CTLV
>> - added attestation_evidence_write(), for blobs of any length
>> - let a request omit the challenge
>> - separated the steps of the longer functions
>> - took an MR's algorithms in any order, each once
>> - let mr_extend get the digests of some of an MR's banks
>> - required mr_read of a provider with MRs, as every MR can be read
>> - said that an MR's extend cap is fixed
>> - took the UAPI headers from include/uapi/ctlv/
>> - named evidence objects by ID, and had the provider give each
>>   result's format
>> ---
>>  MAINTAINERS                         |   1 +
>>  drivers/attestation/Kconfig         |  12 +
>>  drivers/attestation/Makefile        |   4 +
>>  drivers/attestation/core/core.c     | 429 ++++++++++++++++++++++++++++
>>  drivers/attestation/core/internal.h |  21 ++
>
>Traditionally subsystems put their core code in the top dir and
>drivers in sub dirs, or loose in the main dir too. The really big big
>subsystems use a subdir for core.

Okay. Makes sense.


>
>I think in this case we should skip the core/ subdir. Linus has also
>complained about the directory name stuttering like core/core.c in the
>past.
>
>> [ ... 78 lines skipped ... ]
>> +/* A reply carries only what hash-algo in ctlv-attestation.yaml lists. */
>> +static bool attestation_algorithm_valid(enum hash_algo algorithm)
>> +{
>> +	return algorithm >= 0 && algorithm <= HASH_ALGO_SHA3_512 && hash_digest_size[algorithm] &&
>> +	       hash_digest_size[algorithm] <= HASH_MAX_DIGESTSIZE;
>
><= HASH_ALGO_SHA3_512 should be < ARRAY_SIZE(hash_digest_size) ?

Sure.


>
>> +}
>> +
>> +static int attestation_mr_props_validate(const struct attestation_provider *provider,
>> +					 const struct attestation_mr_props *props)
>> +{
>> +	DECLARE_BITMAP(seen, HASH_ALGO__LAST) = {};
>> +	size_t index;
>> +
>> +	if (!props || !props->name || !*props->name || strlen(props->name) > 128 ||
>> +	    !props->algorithms || !props->algorithms_count || props->algorithms_count > 23)
>> +		return -EINVAL;
>
>The magic numbers should come from someplace..

Agreed.

>
>> +	for (index = 0; index < props->algorithms_count; index++) {
>> +		enum hash_algo algorithm = props->algorithms[index];
>> +
>> +		if (!attestation_algorithm_valid(algorithm) ||
>> +		    __test_and_set_bit(algorithm, seen))
>> +			return -EINVAL;
>> +	}
>> +	if (props->extendable && !provider->mr_extend)
>> +		return -EINVAL;
>> +	return 0;
>> +}
>> +
>> +/* What device-get and evidence-get carry, as ctlv-attestation.yaml bounds it. */
>> +#define ATTESTATION_EVIDENCE_OBJECTS_MAX 16
>> +#define ATTESTATION_EVIDENCE_FORMATS_MAX 4
>> +#define ATTESTATION_CHALLENGE_LENGTHS_MAX 8
>> +#define ATTESTATION_CHALLENGE_MAX 4096
>
>> +/* Moves with each value appended to evidence-format. */
>> +#define ATTESTATION_EVIDENCE_FORMAT_LAST CTLV_ATTESTATION_EVIDENCE_FORMAT_CCEL
>
>Should the general schema processor be checking these? Seems odd they
>are just open coded here when it has the information..

Agreed, The generator will emit the bounds the spec declares as
constants, and the core will use those, so nothing is open coded and
a regen follows the spec. The checks stay where they are, as they
fail a provider at probe; the schema processor does check the same
when a reply is built, but only then, and with a warning.


>
>> [ ... 110 lines skipped ... ]
>> +static int attestation_registry_insert(struct attestation_dev *att)
>> +{
>> +	unsigned long index;
>> +	void *old;
>> +	int ret;
>> +
>> +	guard(mutex)(&attestation_registry_lock);
>> +	if (attestation_next_index > UINT_MAX)
>> +		return -ENOSPC;
>> +	index = attestation_next_index;
>> +	ret = xa_reserve(&attestation_instances, index, GFP_KERNEL);
>
>This is usually written as xa_alloc_cyclic()
>
>> +	if (ret)
>> +		return ret;
>> +
>> +	xa_lock(&attestation_instances);
>> +	if (attestation_parent_exists(att->node.dev.parent)) {
>
>Why? What's the issue if a device wants a bunch of attestation end points?
>
>> [ ... 19 lines skipped ... ]
>> +bool attestation_registered(struct attestation_dev *att)
>> +{
>> +	bool registered;
>> +
>> +	lockdep_assert_held(&att->lock);
>> +	xa_lock(&attestation_instances);
>> +	registered = xa_get_mark(&attestation_instances, att->index, ATTESTATION_REGISTERED);
>> +	xa_unlock(&attestation_instances);
>
>No need for the spinlock here
>
>> [ ... 50 lines skipped ... ]
>> +static int attestation_op_pre(struct ctlv *ctlv, struct ctlv_op_ctx *ctx)
>> +{
>> +	struct attestation_dev *att = attestation_from_ctlv(ctlv);
>> +
>> +	mutex_lock(&att->lock);
>> +	if (!attestation_registered(att)) {
>> +		mutex_unlock(&att->lock);
>> +		return -ENODEV;
>> +	}
>
>I'm struggling to figure out why there is an xa mark, it doesn't seem
>needed by anything?
>
>The revoke flow is already handled by the common code with:
>
>	scoped_guard(rwsem_read, &ctlv->registration_lock) {
>		if (!ctlv->registered || !ctlv->family)
>			return -ENODEV;
>		ret = ctlv_op_exec(cfile, &exec, snapshot, &reply, &reply_len);
>	}
>
>Why does it need two layers of the same thing?
>
>In fact, why does the xarray exist at all? Its only purpose is to
>de-duplicate the parent, which seems pointless and not something a
>subsystem should do. Seems like it can be removed. It is confusing
>that the xarray gives an id but then the ctlv has an idr which then
>gives a different id.

You are right, nothing in this series needs it. It is there for
in-kernel consumers, like IMA. It selects an instance by its parent
and holds on to it by index. I'll take the registry out of this series
and leave revoke to CTLV.

After IMA is work will be posted, I'll look at finding the instance
through the class device instead, so there is one ID and no limit on the
endpoints of a parent.


>
>> [ ... 146 lines skipped ... ]
>> +static void __exit attestation_module_exit(void)
>> +{
>> +	WARN_ON_ONCE(!xa_empty(&attestation_instances));
>> +	xa_destroy(&attestation_instances);
>> +	ctlv_device_class_unregister(&attestation_class);
>> +}
>> +
>> +module_init(attestation_module_init);
>> +module_exit(attestation_module_exit);
>
>subsys_init

Okay. Thanks!

>
>-- 
>Jason
