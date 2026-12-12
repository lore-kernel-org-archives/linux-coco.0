Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081553;
	b=5jRK/V3/xacL7sdBMa1nHLkc1CDBjR4+Q173J8eHy+9Uc/ZRUOlvdXumMYKyAJ7MrvOj
	 5Bthl/JAUj8qaT8QGVGEOf9KcaFKFErGTNOSWXIsi8GjJXR4KoI0pIr9zWL3F2d8vj0Xt
	 h0Gs6DUO+TnfoPFXkCKR53CWTglJ7EVbPJnv2qBjf0udWZafECaX4RT4aOg9P40T4MPOZ
	 mZcV2jkIAithwbqr2E/fatRlwkHrwFNCAfNe77eL70IAkLDvB9DsfHkoCtZDi4R1gP3w3
	 +lodtC13gIDtZzLfe+Wk404itR63MQBTN2hkurjRlYXoG7prKInQ+WjIJPYexYH6aGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
	b=N0ZDl37GPsXRuPlR9DBDl5rP8g82xNp/spxU0i7I1YjHC9CADX+3+C98NstY7DZXMu/3
	 oXzTHpokhDQMQlmmqnL517AsZfbfzh/P/1w2Nh4ANU4fgkM6gV4PX4+oT1k2S7tL7DhVO
	 lNjZgOFGAzON0qXmnTvBbh2X8A+OTkkgHRqw4Fqg1Z7ei7yc9rIk5jSmKUEDcHwQ0ELaO
	 paDZQktu5jY/j141pWLyprhaXtWP46Nl6PT80eeMO6eS3IpIq1dZhMWLUHHAZqvQ3kgJz
	 s5LCuCNho52dFr1WjTVlhTtV7HI+YnkcCIMEFbRbtBatlbJQepBq92JvWAyztgR5JxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=p7U9dYUN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74398606A338
	for <linux-coco@lists.linux.dev>; Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74398606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=p7U9dYUN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so17721245e9.3
        for <linux-coco@lists.linux.dev>; Sat, 12 Dec 2026 05:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081552; x=1797686352; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=p7U9dYUNluuJmyXVVBbOFTKsmmtEiWYHupyUbuo8s8+9I+8O3hXKmdVMueHTPRpWML
         s/QT7b9dlHub5n4AbYyQMkZxdgihew7BYzQvM+ZJa9yy1JDCihdOPShDqQcuuc4MF8i8
         sJPQ8Dho6P54ErvTvtMXXyw1+ACtMz9ecnZjtIM+Ewm8x6fU9uFI6M/+EdWUBAEcUhLX
         FliqQ8AcxwNo7JmuwwY8YLjXDS80fY2OMXeYq5Bb/1ptJBrjvC063DLUG700Glk8g0pl
         cZupA/5qt+UNrNwrqZm/vK2Ykvmf7jnupFN+igJDa7RVt4+TxfJ/WOhCuvOrPiK7jPoG
         xuGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081552; x=1797686352;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=lW2dhTlDGjpOlDM+jxSeKfxlx+S3L1wF/O9RTSHoB1tviLUnaVqXiZxej0y9f2tyrA
         DXotZaegVUAkn5D5cKtPJuuEY3HeV59qmWNhvCHzJCAH6oATY7275PxyqMpQ5UeLUPKs
         gY2VEL7fwq085cx2gEmpn7dK4RjBB+mI+nqUj0EXvCN66NmldkE5BOAWb2gX5tacDM9Y
         9XVq84AiRNBmkbo6rQh2mNg0RL+VgFKQybpZzenBnhPudNQAOrmGnpjN9n2XDw7wO1h5
         g0a7N0SmV7l7zN9M5lo2pTNmxONBJdGDcXg3yzF28/c/nu/hVsjv8dIj2eGr+upJADHc
         MrAw==
X-Forwarded-Encrypted: i=1; AL+hErFt5yiOBUKDtjelO/oQNQ8fUVKctwkFALrX/CTocdRm5QE3+TH8C8S/YW4PgnZeO8aNlQFnLZCJ5tBb@lists.linux.dev
X-Gm-Message-State: APuU4Z/6cHsUr8muZM4VOfr34644LKRt5FKsE2SqsLlAuCsKQSMo3Kix
	2uebLkD4eemojZrp6jdUmcqJfyp2V5S5H2X2WbAM72snqG4JwYVXR1nWj5U0OIpJUqs=
X-Gm-Gg: AZFdTZeeSvBS8BX9e8N98g8FwBvI/BIw9xruvY2WyncyIjG8tPZB7PHACytqT52V4l2
	m9kCC3jXQgHauWGigKZekUO7JFFLvVzzHFOCgmOC+NNEMNhMOUB6Nw6mcyh7fJ67bhmCcXE/f3o
	LbQRIywT7hsKZpRJighHENlCbHlaczeZbzeOQFH2XSM/W+pOopZiIkiM3JK0Nc1HWxgnqCos9k1
	MOoO0i5SM9wdSpFx9ZqBGZBcTatXiY+Ez/CiqpOmQ8z1uksazMa9lnpjW+9bjwHawKQLGAirpyP
	O0FYs2ZA7BXBeNEexG1L6Kb973/JamEv9v0PdvuMMJhfcLaRSh8Xo0f+oJCMK+XJLlvRYozbftJ
	UVf3H1xZU3i6iG4vuiyLpcLltbnb8tJk+gH6nPIL48ud+Hh6ymTnlq5cXj3ujazg5GVU3EyhChO
	rREDJ4HmUl8Ci5bM/iDTLQjy87w9MZDgvKsMj0DZubp+O+bHTWT7pt+U6bRpQK1NqzHLH3EVrZv
	k/lpKk0o2JkgA8Lb0GcCDrhtKBR9pJXGR47wAdjFNQr40Pip4tQsrXFKfD35SAMDQWNUUkzymQ8
	Mrrin/iamdDEpTbWVJCulDpGt/C/JbYJNk2NaNuR9VvpyY9cZjGO5nyBw6Vr
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bc36817ef5mr23144085e9.2.1797081551507;
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm131046445e9.9.2026.12.12.05.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Date: Sat, 12 Dec 2026 14:19:07 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, 
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, jgg@ziepe.ca, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	dave.jiang@intel.com, nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1JfsaaZlsX4hZv@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
 <axlgcvMTqd0ozw0H@FV6GYCPJ69>
 <axlkg64Cb-F3f8Ow@kernel.org>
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
In-Reply-To: <axlkg64Cb-F3f8Ow@kernel.org>

Wed, Dec 09, 2026 at 03:24:03PM +0100, jarkko@kernel.org wrote:
>On Wed, Dec 09, 2026 at 03:07:00PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>> >Jiri Pirko <jiri@resnulli.us> writes:
>> >
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> >
>> > [ ... 1027 lines skipped ... ] 
>> >
>> >> +/**
>> >> + * ctlv_ext_fill - Delegate an extension-point output record.
>> >> + * @ctx: operation context
>> >> + * @request: validated request root
>> >> + * @record: output record selected by the generated helper
>> >> + *
>> >> + * Return: filling callback result, or 0 for an unfilled point.
>> >> + */
>> >> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> >> +		  struct ctlv_cursor *record)
>> >> +{
>> >> +	const struct ctlv_schema_tree *tree;
>> >> +	u32 index;
>
>nit: just bothered why this is not just "unsigned int", or "int"?

True, will change this.


>
>
>> >> +
>> >> +	if (WARN_ON_ONCE(!record->tree))
>> >> +		return -EINVAL;
>> >> +	tree = record->tree;
>> >> +
>> >> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>
>Also, giving a proper name for index looks weird but cannot complain
>about it ;-)

Okay, will change.

[..]
