Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809841;
	b=S+/544cAEnXXssgVVeaFLOlE5gvh50TFfyYXjJYLXjJtF+JA98po8TupKYmpYundW+FC
	 Eza/pjGV9DgMhmxlQvk32WwYJ1ww/g5yY5gHRoIQ/M2U07Is9fRVd4ZETrHG+l7fqioAl
	 BNVK4Sd/SP888orSFbRuP9AExxGBgqvJfPgPPaMFT80OYBj8cGbXzzJZJrI9JL/DjX/P2
	 opwi4thClBke+ZaSvKTYetj8BsDBkZ0s8JRRAMWKtWJvy815zqVJh+gfBDj/3HYpUzdgJ
	 7hkF3vdXrEDjX7nwQezF2tQ6V3aU4/lHsBn44eE63lI9rmeFtR+Pt/1DB7dBHNuXNMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+G0ItIuTvzdWruVD+CrnSme0uEWI74J8HXJuPKTbCDQ=;
	b=j6SI3cvxOCc5GEyVvYs1jXqMFqsQVnmTA5vEa1o3ifMkp/rtVsSha9saTwfaO4uDH3nx
	 kVS8azAqvzo6y5tPWgI+6DM3F1o0f3Lx+Pm9Tfzf4n3FYyzsWAhpYmqKuP87BIopbnXMc
	 3sdMY9NzH6bN68xrTnmc+gnBwsKxRdt+c9KRfPs0xeZOwciLqPGQNdHwiTSmDC/BM6BJq
	 P6zs57sK+jGSdkh9/zDjtLVoRlNCWsTbVmhnbW3WIKnMZuS5p0W/Jr023OVEqfcdedWF2
	 9pQkJtrNBMAlTNGmmwp/vBEeOVUxBRHWHoazdrRoOcgbbpmGgZrLK2VU/aaEvQVYmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RrhcQv8k;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08976606A330
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 09:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08976606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RrhcQv8k
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so5067075e9.0
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 01:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796809839; x=1797414639; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+G0ItIuTvzdWruVD+CrnSme0uEWI74J8HXJuPKTbCDQ=;
        b=RrhcQv8k6E23qBkkSf7bdpXSpm2+dcQTtk+NyD5SHqf19rP9HZSMBWxVDj0Lx4CBdU
         3CGrahiO1XPHzn4C555CF2f9V5+z7rbMVngrPhM5u2Epgzu9o5aFkQ3mlmavueiE+JFx
         s2riwL+8xZtYWBEI+2dGzKwnf+Rm7v5YBKl7ZzgcuDH2efxEbzV/ETnHoMvm6Ql0RlXW
         J6HlMf6GG3aScZM4laB4qTmI18/9cUGi8sStaNMkK3cOqsg0nm5MBIVf21An4YBBTreK
         dj4tRSf4ONnASG9p/FptHT3ziGVxRlhQluQnRZA+eEaEF3SE9MvF/yytTStPEEnMnUzG
         d7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809839; x=1797414639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+G0ItIuTvzdWruVD+CrnSme0uEWI74J8HXJuPKTbCDQ=;
        b=nr5jDWT646CbI2lsgfpYEuD6Fz3gHvv/xRmX00kV1DMV7qDTtWPGi/P+ctJwDq0+rT
         UAeQcQL3LENVytChqapn2uNfDXjbEkJx/W+PtbJ44GST0Ci/OUsN9Ps4mHR7MBGZB0JS
         qAa/PUAVpJphOrms7ZmWsufHnV5gzImsRgk6L7q6kuxase1PJdjdzWNhakvHVOZSQzp5
         TLVSWm4rDjsWbQsWhLpakvEivQh02xkM0siciq5d7CxZw0B4xjpxT12E/+CNUErkQxj8
         uS/qtsOrZlohlDwRLUBM9UJavLc6wrqZWErNZX9Lmk0hktSkDSbInfU3MJuiEuvVfeCw
         YCbA==
X-Gm-Message-State: APuU4Z+vXq/i51hR5hbHkJ1fnMA8+YcaC4e379JLOcWrfeUoCQg/rr19
	poweL9VZbIcqFuSeGtD7h1BcwJH3zqcf7sjrqPTyI2fjNdiGc/Xqqf1JVr8cU7GBWyI=
X-Gm-Gg: AZFdTZf9hblpL+W6LUh3qoGNwk4xJUwXARZCkl7iVdcNdV9MJwy13zSE6O4yVW3estY
	Y+0r5zCvNL5UbUaScsKnmAp+xIF/m6BU18UdDcn73KDlhGcl9B4x2dAZJ7CmIc10Q2gIGlfsmlI
	5Qg/s6JLIbNO9/HZc9jSpFrRINdOTDkVgoHi6xitJhRcDUGO6mUaIq5NNV6r4BsJYryrpFNZA+c
	RRVc60HQfq3gjPkcoxMwMExb+fnJdUmcV52AkxbiAD3WrIZyyjc1S2dcRnY+z0qNPlJWrVHMDMq
	mGPpCzkv6eDxpEvDWkxj8yvr5ZViccZHpRj+dx4Y+/z4u0P+r6bz9wTwVUL2uaFRRVFMziRHyU4
	jymxpr4TlVrH156j55gNDtdD6dCrqB/zdhepm533rGGqcTdi5w7uV568aemK2E7rpA+1MxG9eu2
	OBbHQDHs5Fls+35/JlYTuISy/CD5hbrbPAG9y9wHzbnGgLLVJ9TNIo8lmvAOQMDXqwQEA8EeXTw
	OoWVw3ncCmlNNP9wt74VbicUqiDrIYWHgUr0/cMGt2LdKXKvuDD+3PbaOqafUP0ne6ZeDdPVXFa
	0pul87LStFYJ+MAmKHrtSdG2PFucumY3keiWVtI=
X-Received: by 2002:a05:600c:4fd4:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc0ed3a664mr45252495e9.11.1796809838773;
        Wed, 09 Dec 2026 01:50:38 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm22849465e9.1.2026.12.09.01.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:50:38 -0800 (PST)
Date: Wed, 9 Dec 2026 10:50:34 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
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
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axkkAlhECrhp6HBX@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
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
In-Reply-To: <20261208201716.GA1125654@nvidia.com>

Tue, Dec 08, 2026 at 09:17:16PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> Define the TDX attestation family and reserve family ID 2. Add its ABI
>> snapshot, registry entry and generated kernel and UAPI files.
>> 
>> The ABI is intentionally specification-first. The generated descriptor
>> is linked with the provider implementation in the following patch.
>> 
>> Assisted-by: Cursor: GPT-5.6 Sol
>> Assisted-by: Cursor: Claude Opus 5.5
>> Signed-off-by: Jiri Pirko <jiri@nvidia.com>
>> ---
>> RFC->RFCv2:
>> - generated the kernel files into drivers/virt/coco/tdx-guest/
>> - dropped the family's priv lifecycle hook
>> - generated an extension fill in place of a stub fill
>> - wrote the spec as op trees and records
>> - numbered every enum member
>> - moved the generated UAPI headers to include/uapi/ctlv/
>> - documented every item of the spec
>> - put each field's doc above its generated helpers
>> - gave the legacy and DICE Quote formats as evidence-vendor-format
>>   values
>> - said message instead of wire
>> ---
>>  .../ctlv/abi/ctlv-attestation-tdx.yaml        | 21 ++++++
>>  Documentation/ctlv/abi/families.registry.yaml |  1 +
>>  Documentation/ctlv/families.yaml              |  1 +
>>  Documentation/ctlv/generated-files.yaml       |  7 ++
>>  .../ctlv/specs/ctlv-attestation-tdx.yaml      | 25 +++++++
>>  MAINTAINERS                                   |  1 +
>>  .../coco/tdx-guest/ctlv_attestation_tdx_gen.c | 65 +++++++++++++++++++
>>  .../coco/tdx-guest/ctlv_attestation_tdx_gen.h | 44 +++++++++++++
>>  include/uapi/ctlv/ctlv_attestation_tdx_gen.h  | 42 ++++++++++++
>>  include/uapi/ctlv/ctlv_families_gen.h         |  1 +
>>  10 files changed, 208 insertions(+)
>>  create mode 100644 Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
>>  create mode 100644 Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
>>  create mode 100644 drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.c
>>  create mode 100644 drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.h
>>  create mode 100644 include/uapi/ctlv/ctlv_attestation_tdx_gen.h
>> 
>> diff --git a/Documentation/ctlv/abi/ctlv-attestation-tdx.yaml b/Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
>> new file mode 100644
>> index 000000000000..f8dc3c085c71
>> --- /dev/null
>> +++ b/Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
>> @@ -0,0 +1,21 @@
>> +# SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause)
>> +%YAML 1.2
>> +---
>> +# Checked-in ABI snapshot of the ctlv-attestation-tdx family, from
>> +# Documentation/ctlv/specs/ctlv-attestation-tdx.yaml, written by
>> +# "make -C tools/ctlv regen".
>> +#
>> +# Updating the file is how a UAPI change gets reviewed; an update that
>> +# removes or renumbers anything, narrows a bound, or makes a member required
>> +# is an ABI break, whatever the file says afterwards.
>> +family: {name: ctlv-attestation-tdx, id: 2, inherits: ctlv-attestation}
>> +enums:
>> +  evidence-vendor-format: {quote: 1, quote-dice: 2}
>> +records:
>> +  device-info:
>> +    id: 0x00010000
>> +    fields:
>> +      mrconfigid: {number: 1, type: binary, length: 48}
>> +      mrowner: {number: 2, type: binary, length: 48}
>> +      mrownerconfig: {number: 3, type: binary, length: 48}
>> +fills: {device-info: device-info}
>> diff --git a/Documentation/ctlv/abi/families.registry.yaml b/Documentation/ctlv/abi/families.registry.yaml
>> index 7a5c6af29565..0f55cc4f2e35 100644
>> --- a/Documentation/ctlv/abi/families.registry.yaml
>> +++ b/Documentation/ctlv/abi/families.registry.yaml
>> @@ -6,3 +6,4 @@
>>  families:
>>    - ctlv
>>    - ctlv-attestation
>> +  - ctlv-attestation-tdx
>> diff --git a/Documentation/ctlv/families.yaml b/Documentation/ctlv/families.yaml
>> index dbb0243b873d..27bafae3ca66 100644
>> --- a/Documentation/ctlv/families.yaml
>> +++ b/Documentation/ctlv/families.yaml
>> @@ -16,3 +16,4 @@
>>  families:
>>    - ctlv
>>    - ctlv-attestation
>> +  - ctlv-attestation-tdx
>> diff --git a/Documentation/ctlv/generated-files.yaml b/Documentation/ctlv/generated-files.yaml
>> index 00a56634805d..e78997f13334 100644
>> --- a/Documentation/ctlv/generated-files.yaml
>> +++ b/Documentation/ctlv/generated-files.yaml
>> @@ -23,3 +23,10 @@ families:
>>        uapi-header: include/uapi/ctlv/ctlv_attestation_gen.h
>>        kernel-header: drivers/attestation/generated/ctlv_attestation_gen.h
>>        kernel-source: drivers/attestation/generated/ctlv_attestation_gen.c
>> +
>> +  - name: ctlv-attestation-tdx
>> +    source: Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
>> +    outputs:
>> +      uapi-header: include/uapi/ctlv/ctlv_attestation_tdx_gen.h
>> +      kernel-header: drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.h
>> +      kernel-source: drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.c
>> diff --git a/Documentation/ctlv/specs/ctlv-attestation-tdx.yaml b/Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
>> new file mode 100644
>> index 000000000000..0093015b4991
>> --- /dev/null
>> +++ b/Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
>> @@ -0,0 +1,25 @@
>> +# SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause)
>> +%YAML 1.2
>> +---
>> +# The attestation device of an Intel TDX guest: Quotes of its TDREPORT, the
>> +# CCEL event log, MRTD and RTMR0 to RTMR3.
>> +family: ctlv-attestation-tdx
>> +inherits: ctlv-attestation
>> +
>> +enums:
>> +  # Fills ctlv-attestation's evidence-vendor-format.
>> +  evidence-vendor-format:
>> +    # An Intel TDX DCAP Quote, from the host's quoting enclave.
>> +    - quote
>> +    # A DICE-based TDX Quote, an EAT in a CBOR Web Token.
>> +    - quote-dice
>> +
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>> +    # MRCONFIGID of the TD, the ID of its non-owner configuration.
>> +    mrconfigid: binary(48)
>> +    # MROWNER of the TD, the ID of its owner.
>> +    mrowner: binary(48)
>> +    # MROWNERCONFIG of the TD, the ID of its owner's configuration.
>> +    mrownerconfig: binary(48)
>
>I think we should do something more standardized for this.
>
>In ARM land I think these three are combined into the Realm
>Personalization Value (RPV).
>
>AI tells me that AMD has the same thing, it is called HOST_DATA.
>
>The general concept is the "personalization value" which is
>information the VMM can set at startup and remains immutable, and
>reported by the signed evidence.
>
>I strongly guess all of this should be made trivially visible to
>userspace via sysfs or something so that scripts can see the value and
>change what the boot does. But I really don't know what people imagine
>using them for in Linux. We can defer deciding on sysfs till later
>
>But for the yaml, I guess these should be their own evidence kind
>"personalization" ?
>
>Intel, why did you make three values? ARM provides 64 bytes, AMD
>provided 32 bytes and TDX provides 48 bytes, but weirdly split.
>
>Would it be reasonable to concatenate yours into a 48 byte
>personalization value so we have a fairly consistent uAPI?
>
>There is a similar generalization, in the next patch you added the
>non-extendable MR "mrtd" but that is the same thing as ARM's RIM
>and AMD's "LD"
>
>In all three cases the values are reported in the signed evidence, not
>sure the use case of exposing them separately to userspace..

Exactly. What's the reason for exposing them in parallel? If userspace
is interestested in them, it can collect the evidence and parse it out,
no? Why kernel does need to do this job?

I'm inclining into just don't expose this "personalization" evidence
part.


>
>But if we do then they should all be exposed and I think we should
>mark them in a similar way so a userspace can uniformly discover the
>launch digest. Maybe they are evidence not MRs..
>
>Jason
