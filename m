Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825229;
	b=rody5RCpG5jPdsu4cgmTJyFNKgvTXSAf8eIiXG5krgt+HIlLVkkaYXfzwag0yPZn+eXC
	 r7v8uKi+AJ5foFoOixJMkAdKPXi8nUhkg7zVeeVjbqr2ldrOkM0BRr2e/JeDGtuxd6njr
	 Yf1okXQXLQeobw8ZLUt+GMDZuaEtogjajX/VijDBu6faSUCSpbbtWG/3iFt+I1dNrtA4E
	 aPvdgz/w0gF9aSPP2VMYOPg3H2nSngYjwt+jC+Nv1W4RurvG4AibYf2PJ9CZt1j4WqBKl
	 OEiwyMo9swBCkq1nOHnJ3kLnwgePqa4TjzVpyDRgWuyhzI/TkOvwuTRtRrqMinQqQmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
	b=pifc9wPEpQN8fhVTr5fIIyhrlxP3bOv2lMXL3UU+FEvFhcDBcKrB3oa+p9HuWw0AxXu8
	 5HD2ZaULokT94JvNqOPonPnQWBl+xcJSldlx6VU9z5Ctd58TOsg3/7u88zK3wtZXmH//B
	 iFqInM3jKG0OfLDzBXETFz8fUhERy0D6W2mxWCnmwiUZ1rEGICEbaDi+tMiXV+TbtXUM4
	 YjbWH1rM5E1sgbbLaX9MgTsuimIbhBc7thpri4/+Q+5K2tZ6AEcjTmH9Q2NM0sUK1LhIr
	 r7Mk+iMzbPvno7RvFyBizy3nHPLHR+QznsPr4HFXu11ymzwRb3X5kqM3bX56VCagL6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="fay/iSRW";
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BF8606A32F
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=fay/iSRW
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso7081341fa.1
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 06:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796825226; x=1797430026; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=fay/iSRWMc8E8i/msu4z/AwtiF6dVl+KdIvEUUO9EtTwL58KoJrtnN26swjNptkU93
         w/4B8x3c/KpuwrbUEkWsucxr2kKl9vOqDvQU+jXT1MKXX19IY78TDRIQetqPj80AjwEI
         RtlrkIgkLDu6MGRzC34osShc4BGzGlaawMHhJWFIrspz0BhgOhNVjVBJdSgAsIdoiG1O
         Dllv4rQ/MoOFZ6+rdueW1daqqckp798AF6buO7jX3vW9T+zVOtXJ13S+wAAIyZGOT9fW
         89lIIMpU2L8QLnVTgLR4QG0WQHbdVddGn1kGeLXcE/ivEqWCWcw8gQNWWpImI8yHArPl
         v7Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825226; x=1797430026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=NFDRlz+wayF2DwwLFP9o5UjEiXa4OfEstnoRApQ6iPYxO74KA3oMPQfkLgE0QqdLTg
         nnBe/cZfnsppg6bgMPAzqRfBjOo6pdAOfaCBNDyyqUbFpDaGXGm1AOF/xD6k69KQF9yJ
         yYcDZATX3BJXCBcZKZPvzAWquD/kXYaL3FmY71V0nFbXzrifBIIHi8Zom5tMpuV3ZBYS
         4c41Nnwijk3keyfv7hCbqfZIc7ya8yICzaJ0TceIkFO3dRWx5oh4jvcCzEoZjtozaPfz
         5iSBIr8gW9ueuVRSb+dmnx34lSN0EPiHx3wz+aHVX1acT1lj6QHoitSJFoWgduGQtKcR
         FsKQ==
X-Gm-Message-State: AB4q+uGKie8MuFN8/DSF9vXPuMLI/58T4S17LFL1/4C9KngrtIX61j4H
	FucoH1K/4fJvzuryh0pPwrFfsz3AYpxDpevAldpS6XoR3UZpH19HSMzL2SGpnS4ADis=
X-Gm-Gg: AZFdTZcvSSrlNg3JdQrispXULP8G9071Zw6gh8g2546TYk9gLAORDwWiurFeuLg0sth
	6zdJoTS2Gz18ZCUGCGixgNppwCI8tYTE8ucfhSzF6FjZXuE7CERqMpgmIjItoNVLWFQ+db/K/8Y
	jNTJxTrYEbE1Mx0aZtjF5kIM5Z0tusIxQn1Pvv13zynXmkebneWRXWL0A/pgENGeJRZbjHRGc/X
	fmONPYjmnOOM1qZWTQsGWpBvn1guwDd3mKFwMN85LYMQeSB/w4dVbxdzlwjoFj3tEBnYzBsYm3M
	sJb3hekQPrM+P61CMufb03RcSJRApikAPNuymabejtNjGc8Y6BCNwYgGoU2MCoKvLLZw+qT8++Q
	cAjAyDvhnvZzZA/D+hkqDum9VlEmX/sA1td7pimCAbk120z0dU8wOhiay+Jm4xr/xLH4517Lk60
	pLkQAfrFZsNwCdKDsL+UjGW2HaSoYgXyME5DBbbu3vYZ29mtrAkNdemRcfhRTVjzN4HZISkqQFN
	YpRs8tMen7qsy5lZYDKuVTqE/9vJ8mK5OhvWdCMM+4RYBCGCoqz6saq7e70s553z9tiCkdQN2mv
	6AJsWzp9sR5xhxW9rNluo1LKvvrhPAGv23A=
X-Received: by 2002:a2e:a9a4:0:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3b04980a5c4mr4675041fa.22.1796825225922;
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743980sm4740191fa.4.2026.12.09.06.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Date: Wed, 9 Dec 2026 15:07:00 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <axlgcvMTqd0ozw0H@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>
> [ ... 1027 lines skipped ... ] 
>
>> +/**
>> + * ctlv_ext_fill - Delegate an extension-point output record.
>> + * @ctx: operation context
>> + * @request: validated request root
>> + * @record: output record selected by the generated helper
>> + *
>> + * Return: filling callback result, or 0 for an unfilled point.
>> + */
>> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> +		  struct ctlv_cursor *record)
>> +{
>> +	const struct ctlv_schema_tree *tree;
>> +	u32 index;
>> +
>> +	if (WARN_ON_ONCE(!record->tree))
>> +		return -EINVAL;
>> +	tree = record->tree;
>> +
>> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>> +		const struct ctlv_ext_schema *ext_schema = &tree->ext_schemas[index];
>> +		const struct ctlv_cursor *filled_request = request;
>> +		const struct ctlv_ext_fill_schema *fill_schema;
>> +		const struct ctlv_ext_ops *ext_ops;
>> +		struct ctlv_cursor filled;
>> +		int ret;
>> +
>> +		if (ext_schema->node != record->node)
>> +			continue;
>> +		ext_ops = ctlv_ext_ops_find(ctx->ctlv, ext_schema);
>> +		if (!ext_ops || !ext_ops->fill)
>> +			continue;
>> +
>> +		if (request) {
>> +			fill_schema = ctlv_schema_fill(ctx->family, ext_schema->family_id,
>> +						       ext_schema->ext_id);
>> +			if (WARN_ON_ONCE(!fill_schema))
>> +				return -EINVAL;
>> +			filled = *request;
>> +			if (ctlv_message_input_rebind(&filled, &fill_schema->members, 0))
>> +				filled_request = &filled;
>> +			else
>> +				filled_request = NULL;
>> +		}
>> +
>> +		ret = ext_ops->fill(ctx->ctlv, ctx, filled_request, record);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	return 0;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(ctlv_ext_fill, "CTLV");
>> +
>
>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?
>
>I am using this for the SPDM changes, which extend the common
>evidence-get request with device-session-id fields.
>
>  evidence-get:
>    type: action
>    request:
>    .....
>      # Optional family-specific collection parameters.
>      parameters?: extension evidence-parameters
>    reply:
>      # Optional family-specific evidence result metadata.
>      details?: extension evidence-details
>
>and in ctlv-attestation-spdm.yaml
>
>  evidence-parameters:
>    # Connection or lock device session ID this collection belongs to.
>    device-session-id: uint
>    # Identity slot; captured host evidence requires the selected identity.
>    slot?: uint(..7)
>
>  # Fills the common evidence-details reply extension after bundle delivery.
>  evidence-details:
>    # Connection or lock device session ID of the delivered bundle.
>    device-session-id: uint
>
>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

Ugh, will fix. Thanks!
