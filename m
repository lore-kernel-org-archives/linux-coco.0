Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658438;
	b=SYgQF81KhJa5TOd4EmFbz4/Do7HaonI+SVchD68DaFoYLMzx016TzVtqVMQraCyjQGrU
	 jzdnusKQJPTOL/S9GYNrR5SC+ehfE7ArBLsqW4/u30kTdzQta4b17GpTJSyq9eHKTWi+i
	 OLs2VEBRz0r47SLSKOjuwu2Ocpgf1DBe07fzlwDEInBUywdGRvrFFFeglKUlA08T7sDdJ
	 LTu61aSsjvSLwPiUSv6BWKf3gH9J6RUxzVf5YBSE4yrwnNkAh+cbCmlDepuQywBpH5EYy
	 ZyLraWe+b+UCunQmUdG9QJXaXvK8Zq0uN7Eoiev8e5FPzLXC+oKJnrfd2OWFbH8cEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tkzb6jhc054yOb4dtExpC/bZKQ4z6FFDWFFHSAg3h0s=;
	b=hiG/8x4pHj3QyjlUC9bpIHXtBdl6YsJt902Of1hzhfVfYHq2lkDgT3uHo0p/HJNQB3QR
	 oLV0K9CyMIoGXTJWY4ZnwEbrrKfBj9IxebRdHKcKCODYDK6TmXzqWhyF5LV3j389F84rj
	 P3tMFlrkKvojw+KS35k5I6R9/2lQK3EBUf/Q3v7LVrrSDFt9aOOe1j3JX4NAI5NWG1vTI
	 cnbj7eL8NsBpmbQoSW0wtv3K3ROIVwbq1DTAYTSnhksfDqR6SdWq3o/FWasaXz+SIC+Ox
	 qbBBHtbHI3Nb3VuyUNYLZpec8oe2wjbrZrOqgh+4it8qS7wUjH2h/7cIliOiwjTAYZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=O6+4rzKX;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C506606A324
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 15:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C506606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=O6+4rzKX
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so31811755e9.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 07:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796658435; x=1797263235; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tkzb6jhc054yOb4dtExpC/bZKQ4z6FFDWFFHSAg3h0s=;
        b=O6+4rzKX0Js2vk58k3VI/tp3v72Q3G3vgu1+rptIC/kO7l90Z3Vs0H5KeSD4zlFfHT
         alJLP6fupWXsuokskrXklNENHr4oLs5gD/VxzVlgPIR/eesLnV+OVgUiSccRyFuu0Oeu
         23xjr6OjRunnkE1hyejNCeYJ3XWvl8RgvKxu130JlldiUga1+cCm1XSefR/75lfu2vIH
         /W8sc8juI/2yzMGeChsyFwfd+fyvlyKVc6qD66xECqOTnma9paNmvlyNGdZoJ5eHXJhQ
         GhcAb+vcoTuvPg9+QwSxwxCtYlhzT1cb5qXvz6ECQXReZ6th84u/i3l0avDX+X71rkbm
         0lxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658435; x=1797263235;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkzb6jhc054yOb4dtExpC/bZKQ4z6FFDWFFHSAg3h0s=;
        b=VlbvaaC+znkGbXu+DlpLa9TdTU4wxT6tPX4eO3siGh4WePpd49NK6jiTo4LtlIakM+
         pZ/2Fd56KdPuMDpy59usn6F5O6tMaiTDkPO+eqdOz/8CxfkLP6ZEaGDIifzdKm9D9If9
         C6rm6BBQrGJwEC9Xh2OoS5l/XMzgQEO/nlGWr9+WataKdZIeQpIoi3t1Kcq/85czF6CX
         r7tnQ9zIQIRjofVGURWqhxb9DDGhjdUOcKk1dRvc38eyV9SU2wMWsFeJTJsy0Nj8EUgG
         K+rPdr1gV9a5/la0/gFITmH+g+KfMzSTtMCuRNZ12KIxDuorMVw2/Utd3T6cXJ8ZJODx
         CiIg==
X-Forwarded-Encrypted: i=1; AL+hErG+DBhQJV2O28oBgI4tgToerjdvuw1TfkdiJ+STvnr7HonyfXb8C2U9B878Jiu5ddRMOvob/0S/fU9x@lists.linux.dev
X-Gm-Message-State: APuU4Z/oMNc6RYU5VO1glCsdhpiZYdzINO0+jbefHnh+auv4upLojAKi
	obHmL3/P7N9JhTfYrvuwB/d26H7F8Jx9BSnoQKFrW0HczVEe9EilV5q9fZmRZR5kyEU=
X-Gm-Gg: AZFdTZfw+9giKAeiCFT51HUGgW6VUo2mXO9ys2lNLxEVVpHnhSKmCvKWS9nOjlbbVI+
	ulRTJo7VFtUNynVxlS/DklTUqKC1IW689lWAagILcpxpmRv6n0EVl53NvvOGl3loTFldvfOQRJH
	MW+/9e16qIO6YoSWmDIXpIpYPqqXroVctW6P729M6rXI+hiarDRCT2j7xPvnuOmLsIAwsApGo/l
	XRKHpNCqdZEClrm5ujFEBeG/sxcqtNgwd/Ru32BavKiwE6bLQkDtu04McURLL7qIAYID2IPeAvK
	7KJE96uSD95SbFqQrvJrYghdfTL4jHyloP1lexzeW+711Zuv3RfZzaLqwPac6i0ZenzSTFupa7T
	hK+2tdzvT9cqz/iC3hr/7BCBGqbrMSrqGLk5l/F9VB7B2jrCYY6QnhCbTfikcLQLyiaKb2KVM81
	iyRMpTNMT3kJqUQDEA7B2OVZZpK4UcARddKifMgZhqMPDvSuFVExf4wvxl/RWwtGygzmVJ2z2ok
	u3efTS7A7Mkk7VEEnxV9BpETg7MWWEmwU1maLeIEI503sWh+1Nh3owCX83omtUDEAycupWNqfKp
	ssET4fB374HgjAaunOakzyuaaPeYFToYDvOp
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bbeb8bf40bmr222652735e9.6.1796658435586;
        Mon, 07 Dec 2026 07:47:15 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm141516405e9.3.2026.12.07.07.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:47:15 -0800 (PST)
Date: Mon, 7 Dec 2026 16:47:10 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Peter Fang <peter.fang@intel.com>, linux-coco@lists.linux.dev, 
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
Message-ID: <axbOhaGYLd6J3q6o@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
 <axa5KNdTgiGop9RV@FV6GYCPJ69>
 <20261207135522.GA4186851@nvidia.com>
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
In-Reply-To: <20261207135522.GA4186851@nvidia.com>

Mon, Dec 07, 2026 at 02:55:22PM +0100, jgg@nvidia.com wrote:
>On Mon, Dec 07, 2026 at 02:49:22PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
>> >On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
>> >> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> >> 
>> >> [..]
>> >> 
>> >> >>> >The comment should be improved to define what consitutes a 'format'. I
>> >> >>> >was advocating that the format should define enough to check the
>> >> >>> >signature and the challenge universally.
>> >> >>> >
>> >> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>> >> >>> >
>> >> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
>> >> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>> >> >>> >challenge and uses the CWT packaging which defines how the signature
>> >> >>> >is placed.
>> >> >>> >
>> >> >>> >I think ARM uses this format too, IDK what AMD uses.
>> >> >>> >
>> >> >>> >The EAT itself should have information inside that describes the
>> >> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
>> >> >>> 
>> >> >>> Perhaps we need 2 attributes, "evidence-packaging" and
>> >> >>> "evidence-format"? This is a bit unclear to me to be honest.
>> >> >>
>> >> >>I think for now we can just have the packaging, the "CWT EAT". It is
>> >> >>supposed to be self describing so userspace should be able to
>> >> >>understand what it is after looking inside it.
>> >> >
>> >> >Okay.
>> >> 
>> >> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
>> >> find this anywhere. Could someone from Intel jump in and point me to
>> >> where this is claimed? Peter?
>> >
>> >Hi Jiri,
>> >
>> >The public documentation is not out yet. Intel should publish something
>> >in the near future. The DICE-based quotes will be in the CWT EAT format,
>> >but I think the exact details are still in the works.
>> 
>> Okay, thanks for confirmation. I will make this a generic cwt-eat format
>> then.
>
>But just to be really clear, use of the cwt-eat format would require
>that the eat be self-describing, ideally in a consistent way.
>
>IIRC there is a standard locator in the EAT that you should be using.
>
>I'd really be happy to see drivers come with dumps of what are in
>their tokens before we allow them to use these generic
>interfaces. Just so we know it is being done properly. Maybe that is
>too much of a dream..

Okay, I'm starting to be a bit clueless about how exactly to lay this
out. I used AI to decode the CCA and TDX DICE samples. Here are the
layouts at the same level of detail:

Arm CCA, delegated mode [1][2]:

    CBOR tag 907: CCA evidence collection
      map key 44234: Platform evidence
        [263, byte string containing CBOR]
          CBOR tag 18: COSE_Sign1
            headers, Platform claims (including eat_profile), signature
      map key 44241: Realm evidence
        [263, byte string containing CBOR]
          CBOR tag 18: COSE_Sign1
            headers, Realm claims (including eat_profile), signature

44234 and 44241 are map keys, not CBOR tags. 263 is the content-format
number for application/eat+cwt. Both members are CWT EATs, even though
neither has the optional CWT tag 61 [3]. The Platform token binds the
Realm signing key, so the verifier needs both. In CCA direct mode,
the Realm member is a bound claims set, not a second signed token.

Intel TDX, DICE [4][5]:

    CBOR tag 61: CWT
      CBOR tag 18: COSE_Sign1
        protected header: signing algorithm
        unprotected header: X.509 certificate bag (x5bag, label 32)
        signed claims: eat_profile, REPORTDATA, measurements
        signature

This is one CWT EAT. The nine certificates in the sample are carried
in its header; they are not additional EATs. The sample carries the
challenge binding in REPORTDATA (claim -212), not eat_nonce (10).

Intel TDX, legacy DCAP [6]:

    Intel binary Quote (no CBOR tags)
      versioned header
      TD measurements and REPORTDATA
      quote signature and certification data

The distinction is at the outermost level: CCA returns a collection
containing CWT EATs, TDX DICE returns a single CWT EAT, and legacy
TDX returns a binary Quote. So each needs to be treated differently.

Any ideas?

[1] Arm CCA token draft, top-level wrapper:
https://datatracker.ietf.org/doc/html/draft-ffm-rats-cca-token-05#section-4.1

[2] CCA sample:
https://github.com/TrustedFirmware-M/tf-m-tools/blob/2508bc0da2e6e71ffc44700185743a3b7bf8d439/iat-verifier/tests/data/cca_example_token.cbor

[3] RFC 8392, optional CWT tag:
https://www.rfc-editor.org/rfc/rfc8392.html#section-6

[4] TDX DICE sample:
https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/testing/testdata/quote_sample_dice.dat

[5] Intel TDX Module Extension for Quoting, Table 3.8:
https://cdrdv2-public.intel.com/874303/Intel-TDX-Module-Extension-for-Quoting-Service-874303-0001-26022026.pdf#page=19

[6] Intel TDX DCAP Quote format:
https://download.01.org/intel-sgx/latest/dcap-latest/linux/docs/Intel_TDX_DCAP_Quoting_Library_API.pdf#page=39
