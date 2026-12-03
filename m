Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291613;
	b=3X07WOC1c/eHl1vxXgvhpY+gD1PmZCyb7egp8utpeGYZw5X/Z+l1LsMs0JH7LuE0SNx4
	 m7Bhc412sfUMokw2VXgvIUkpO0o9QOXoUYhAXw8a7mGjPRWZl0tKwFPot52GnXtuvdGam
	 CyZ/q7vJNWfjfIa0ku/FOqOVC7qhcIUohQXamWVdeKb6cQmvZBc6FpK0I2aYaXATnMaJq
	 rBYWT/iCfH4KxIJwjpDcg5r8svR7XePbsWYK4nscn2z1jhLOJ7aGZEAjYoDffGo2Lb5wB
	 LcgUnYnj+1DLSqJ1GmR5R4ZUF/7LRl7teRloB7Vmdxsz61yyxHvQceJUuXw5ZmmQ6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LlB+imsVQh/q3gTLv5fXxRflRqbhTrodQ3P0dMl6D2I=;
	b=j72KQ5TOf5ydr/1b4hcp5CAvVVsWC/SWfcF8MyljpIbDthKONA3K5yWbG5xm3YxsZPd3
	 JHy7H4jUAXtfCLUHy/jPHtQLSVKcJKL7vVxBHfQAZSVlwVUZz38SrUsKyAiSp+JqK5G6S
	 K289WX5madKb0BFxqmAs2ahIEcU/QG02b9gHhrQaEyi8OEd2hNTr8rCvqqVOyFj1YcKmp
	 kMVIhXNtbUYvmtljmh7T7JN5TeQZ20vJcskP3GeFutj34ND5sIeYfb7Ll+fG8p6yHKP78
	 UrK5UsUlVFHIZFjYdwPWXrSTWKpC3pyYw92asRNE7YdaSSb0xN23MZ4PFvOIZF4jYtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mQ4T0ey1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914F3606A322
	for <linux-coco@lists.linux.dev>; Thu,  3 Dec 2026 09:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mQ4T0ey1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so9024688f8f.1
        for <linux-coco@lists.linux.dev>; Thu, 03 Dec 2026 01:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796291611; x=1796896411; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LlB+imsVQh/q3gTLv5fXxRflRqbhTrodQ3P0dMl6D2I=;
        b=mQ4T0ey1DxQ+FlKYYo+suAmq4l8FNR+s+KXZBY1c++ILIBoNDOl3gPlyRCS6pnxM2T
         WCyyfE3902celpuTqyH+Q/sYEvgeQgJi4XWXfz57jmec1cgu+z9AvvQB8GV1VTA3wa0K
         ccJcPZBc2CIXsg+D0DKOJsashG/PTM5gOzV1ZCrT3L+fpmZNdM+pLLVudUi0stfn6U8Y
         XwlIT9IHOpcejck0EopZf4u69BlmOI0XmxHT5aEGZBU/3whz1oHjcU4xPYFd5LHLrLFJ
         ZF5sJ/Pn5u5dGsKWaV4fjkGEvqSqtMCKZ8cbBzDYyFfCLKlu9aVYJdtmI+6OtftoqWhi
         iHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291611; x=1796896411;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlB+imsVQh/q3gTLv5fXxRflRqbhTrodQ3P0dMl6D2I=;
        b=NRWUFJ0vYXfq3BMXWB41hTvDrm2m2DDqaz3P2IOtI795d5gj/C96peSO7cFgVxhmPT
         trBYRoLU9wRo/+YIGzX1Hp1XLKQTJC5Y5/H+snRXGI0gi8cPpsLOpQ3JP8/jC0p0uCR3
         jNkx4d9Ibax+5byQ8vJh2FlcnJgJy/oDioHkCHo/tmr+t7ry8yCuuOmrrC7R4HLKTy0O
         GZpFtsMYbjQ8lYV2o8KY9aUeypMpYEltwaS8l2VV0+RKpqeTWv7DgbF+Yb9ykUkullxT
         UTBwKmgG+/QWpmbtm+JumgTjQyLMV4bM6/SNP7iED83Y2aQGQt7vgeu+vpRGlqwnBDxM
         NFdA==
X-Forwarded-Encrypted: i=1; AL+hErG8VSF/Z17WUsaCaSPLQOU0xxP1vFQF4dwitNleB82Xk1REz62KpQ/L6I0kJnckmPi9thZeKT3yt64C@lists.linux.dev
X-Gm-Message-State: APuU4Z9C2lGjDA9NXHxeSF+L2suFsAPYO9svLaPibA8HfBLpqySHd+82
	mw9YbqBZ6PYenYWDBmJLc+io9ve2aMZV9ObBW3o/QtOUau8keD0/c+cGYvI3I2UeJA0=
X-Gm-Gg: AZFdTZe2FwSsnI3DihVrK3PM3oqitWe4YHGnhVoZ+NjnQ/BDrRpfdIu9BZyNWWoqTCh
	1s0EfDcxlALg57IWrsucRC6vg67DinWGgVm86fP8xct9D9pau2QoC9SoTqxQEeGo5DyAHptrsX+
	bKUd+iiEFtSqdzME7cIDSD2jeyFUNDq2EKByntaWorUBNQHCtwVprIy6fsebbxYhsq/ycoeeIei
	CW6XbtPDH6zuyzDNHgQjh6OyuiMkxrkgNNFb5v9rvUwD4PwUc29oH66aczMAved4mX9MEzV8vQ8
	R14FIwhKlRHg4TWFR4btO7dCLG/Wivy6j6nK36loLl5QCAdA9ZPc72vkCMUHaY1lpGYWAP22EEm
	peUSHZ1DgpVxfTruj4wwd4dzDAHzqbwUGTncOkozggPmpLOTCdBlULuPIWhtYf+2vay5OgZYC6L
	R7iHlqs5xeQoiKh4rkax8B7jR2KTZWgqJPJveSDENQ9FqJJVm6JXV/f/tN6C86jXxoDdmvb7cpb
	0g2PN6HmVAFtgkHzIDS7ucmNdoRny4nXbnTaD2RpTjtXtgeZ/LGQsm8M30aDppShZFVotlhcqBk
	VApN0MR2CnBqhxHj9jodqjPCpdG7ml++PrI6zE8=
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr79230515f8f.36.1796291610743;
        Thu, 03 Dec 2026 01:53:30 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm5027600f8f.59.2026.12.03.01.53.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:53:30 -0800 (PST)
Date: Thu, 3 Dec 2026 10:53:26 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axE7wbSd4S7dVTV2@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
 <axCOTHnGiBPYWppc@kernel.org>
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
In-Reply-To: <axCOTHnGiBPYWppc@kernel.org>

Wed, Dec 02, 2026 at 10:31:56PM +0100, jarkko@kernel.org wrote:

[..]

>
>One more why that came to mind from this: why yaml? Not for or against;
>I just have not found out so far where the roots are for that pick.

The spec is input to a generator: the uAPI header, the kernel's
schema tables, the user library, ctlvctl's tables and the ABI check
all come out of it. So it has to be something a tool reads and a
reviewer can still read in a patch, with comments. The kernel
already writes its netlink specs and DT bindings in YAML, and the
tools to check a file against a schema exist. Nothing deeper than
that. Looks like the best fit for the job.
