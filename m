Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366735;
	b=C6hK8fr02hudB7PA5OMGM+ciIdlgSFpQihYYPd4ejY9c+Rg6QoRzxEzg/Ln5+zCQWGIk
	 xa6N24N56ai76oaFWdQ0Bs0+KqBEjK+QTzbpEvHz+4TLzfn32Zk7ZSxe75hFNDFMe8znI
	 mU1j6LYB4pTjwTQjUPP5yopIO+kdNllPl6jUPAPvcB1dwO1Fg6dQizqtZjkW0pwvB0Uky
	 bYqM71LIsiAbDpC4RsypY/qGblCacFgsXk/QdYs3jKjGFI29uY1ixs6RVdhn7WzlbS41e
	 WUqZ+VSee0MrF1WnOgsXgxj3rWMj3To6Y6lRBfXk8j5mTFULfP3xWPJV/6M5aWnjdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
	b=DRkoPSGD8ijiIHk/CN3xsZWA9KWFFTEi87pHgAHa8Ysdl6BB6tHI+DMrbnO7adgJzq+F
	 6Zf4M6SIFnzu76YuKnFpbRUEFyQbk2ApIfFtQV4R8DKJL/So3TRcM1wsVQwkfyMGsiEFp
	 yYunllF13a/+jgSLtaA0q/M4QL6Z6opC0RuGYl84hSj1DQm5pYrf8EPI84+2on+lBrRkU
	 oUfOIRBy8C3MtTkRiKFDKErjVfiAUjr+9euBBOGdgXT3fU3Z/0e4oxmPHOknfl2B2H7CX
	 tjL04W1/T4RApWTsokXRJG0K3EtZ6q9ZMIF9wc6o/gVZqYb0d5fm7WORug1gOf4kyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=o8oy+BMT;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4286606A324
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 20:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4286606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=o8oy+BMT
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so9987165e9.0
        for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 12:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797366733; x=1797971533; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=o8oy+BMTcQQSZImF2Cuz6ic+9Qp2ELHed9GTvKGPHMJE7fzyYFeyKayTZMrSjLhoSa
         2oUARwscVNIoK5//IPAgghMihMJ7Gs9PqtzQxfmn5PtwrulqZmctYGBILHQt9pStcRRq
         mwhG2giXJqWH2mRMxe86MGXJTzYtEy6m6RfmQyUhK43BwWOVO3cFXFaHoNKvVmmd8/m7
         PYbdpqvdG5uWyCcVqNm4CclbHciRgH+67AJla6m9OzhqwdUa7hchNB5Zre20PG3d2NNr
         ZLyntO37X6Y/2tP/Ui8l+33waKKocUH13sw/RiH6TGhDJSFWbhysmIONfKNBPVxf3F0g
         iSVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366733; x=1797971533;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=tvi1sEjoJprRkD52FlfPPn7V8uWgq7GOQ6JmJ5IwjLrdDcx7t+eojtVQ6W5bRU2wGO
         +rRErvi1d3aFvcDDOiNQSA5ENyNXLcezVEN5NMwW6NbUnWySqHf7fpNGtx5PwdV+bfWJ
         uwH8pcDOOf+RypAD9RvYsQeJab1dV3Xyizaft93eF2Xd2KD6NHmvwz6ioWlcL/+1htSc
         Uamkqk/cPF/h3mFfZ04ApUtX2tY9NHqPeWT6JSn78b1aNvfm2JqDR9539Ee90xsJMQGN
         gBj1d3gcg3RyOvx+VGC4u3uksDkuVhhBACIBY+dhVjDttmHMdYL20ocowlrgKaIoGRGD
         jKOA==
X-Gm-Message-State: AB4q+uHR2gGyUQfHO4OFkvvAnChYc37WNb1bfJ9vhHBqNLya9rs1DEWV
	haKwYCMWXq/1NlTQtmBVAYobHK1UPVwMtsoSxdxDXerTjYWz17/sldTXVLeqJd9oPW4=
X-Gm-Gg: AZFdTZd/JhoEnXGXncM57l7hf8cRdfgpsM1YiRFZESLW3YIGTT6/qpk4lJDjlN1Pmy7
	imMyygeGPl7OLyHuV629p81yWCV6/oI6McshSgMxN1zPVa56xbKa+o3w4nL0XvvR5wAOnbE7vXh
	2FXJ7GFMLlLn0xpIA5YlI+8c0tXOfGZqwaNiX7ZCwszB48/3oovYfutpNcTaeOZvRTP7jBrliv7
	yGSEdi8EjNdvDZahtcTbXpxcOyWASXyIDeYOHXt6o1y8D1qQS8JLX+SXOguAW4eVxA7CFGZqs4H
	ttTc29H2nXhUKkPT6Yml+Ruj+RZ/erMlrtRej36pNrkCKhE4H2yE1963NksT1SxsYUB9ViA362k
	U/JvPAcoQWds5hH6ngH0lBZ+SFkC1rLSH3pFT65e6rhEK+Q+PBS7lghaeyImrmME2cmJJaQj7wl
	cwHRHbW1T8bj0cGvfdQlOS1ndF/a7OwIlYBH2DxYYJ88Ziq1xsaCWOFOOb/DLX+gl6WoTmN+Lp0
	A0iNwXQ5Ps9QgeC35UJkaF4uMII1fWURmQ1FHrWoZ6JcuRWUokFg06KQkxpSy9e+qt4vzpJ69sm
	kr8+WPrtaQubThaJ+3IJaVkHytv5Gl6GcCqM1A==
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr2633105e9.33.1797366732489;
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Received: from localhost ([208.127.45.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm65326875e9.5.2026.12.15.12.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:07 +0100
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
Subject: Re: [PATCH RFC v2 15/15] tools/ctlv: Add ctlvctl
Message-ID: <ayGjYwSoA2gRFEgO@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-16-jiri@resnulli.us>
 <yq5atskt1mjr.fsf@kernel.org>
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
In-Reply-To: <yq5atskt1mjr.fsf@kernel.org>

Fri, Dec 04, 2026 at 09:23:52AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add a command-line client that discovers and queries any CTLV device,
>> with optional names from a specification directory.
>>
>
> [ ... 182 lines skipped ... ] 
>
>> +In JSON, a blob is ``{"file": "<path>"}``, passed as ``va`` memory. An input
>> +blob holds the file. An output blob is written to the file whole, so give it
>> +the ``"length"`` the operation writes; without one it starts at a byte and
>> +grows to each ``required-length`` the operation fails with, the operation
>> +being retried. An ``inout`` blob is read from the file and written back.
>> +
>
> [ ... 1376 lines skipped ... ] 
>
>> +/* The device does not say how much it wrote, so a file gets the whole blob. */
>> +static int blobs_save(const struct blob_files *blobs)
>> +{
>> +	unsigned int i;
>> +
>> +	for (i = 0; i < blobs->count; i++) {
>> +		const struct blob_file *blob = &blobs->files[i];
>> +		FILE *file;
>> +		int ret = 0;
>> +
>> +		if (blob->node->blob_direction == CTLV_BLOB_DIRECTION_INPUT)
>> +			continue;
>> +		file = fopen(blob->path, "we");
>> +		if (!file)
>> +			ret = -errno;
>> +		else if (fwrite(blob->data, 1, blob->len, file) != blob->len)
>>
>
>Should we limit this write to the length returned by evidence-get? IIUC,
>blob->len is the output buffer capacity, while evidence-get reports the
>actual evidence length in results.length. That can be smaller than
>blob->len

You are right. Whenever the caller gives a longer "length" than the
operation needs, the file ends with bytes that were never written.
ctlvctl can't use results.length for this though. It knows no family,
so it can't tell that this reply field belongs to that blob.

I fixed it in CTLV itself, for v3:

- A TLV of an action's request may carry a new header flag,
  CTLV_HDR_F_WRITABLE, by which the caller lets the kernel write its
  payload. A family declares which of its request fields take the
  flag, integers, bools, enums and flags only, so the message keeps
  its shape, and op-schema-get reports them. The kernel writes only
  once the action succeeded. A failed one leaves the request as it
  was sent.
- The blob descriptor got such a field, "written-length": the bytes
  the op wrote to an output or inout blob, counted from its start,
  and zero for a blob the op did not touch. "length" stays what the
  caller sent. The core fills it from what the family wrote, so it
  works for every family and every blob with no code in the family,
  and op-schema-get says which blobs take it.

ctlvctl asks for it and saves only that many bytes of an output blob.

[..]
