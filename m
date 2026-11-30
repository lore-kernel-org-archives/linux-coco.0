Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047248;
	b=WytfZio4t4ocmj3uCsEh7CqawgAqzbMqrWYJJ9gKSoyLFD80HCjOfb7OCEpYnLEcrMzG
	 xZ9GCDW0baLJ+J2wBaVKL74wD5brBBRVU54O2d/a2BZE5gP9YgiAMeuKvYl+9V5oTtOMX
	 iNeZsPEzFJS7vBFTecRvdmfqOT0kJ4/U3SZq/7FyzC0lTg/HvGxJKLxMHmOncb6xujyEJ
	 HupkRyfyErm9wJWOFeNo3SojypPxJ51lddrcwZGI1O6utABA1+OrK9bqR8XiV/P5mFZxg
	 SuPhEf5A/t8fQGts2FAsmLhU1xXy1eAcGkxLjIYlJAI9/3Fh5xOgh5dqo7ZyQdNrEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hy4/oI3ySaB85XdRkuZNz/jATFZltjkt8o1uB0Hl8dU=;
	b=darWnOSNNZMfjkUaqz7ZMP5d9R5SNdwRQEFICkm5g9XCTuQEiVMDCE9g5h1xHKOGzETX
	 jz7W7imSXgVYyH/fnafhDaxM4asFeAI4hWVYhQq0GcE94/drcNcnxKcbwu9cp2LnxSgCh
	 7dL+vd6sGslrApu3Mqc4dCAJMXM76CFTB03JOAdM2HXPdBOVfo/PCpuA5dfK++2yZBA5F
	 a70adeeBz1sWdXaAWjixhWjd2iYyWg97gYMFj5dRQKnOqA8ybzgbNDa0+1D7jhqsU2/0Z
	 jmPL7wHw06iVipiTC33wsbpV+nk/8JamSo40DNdR/fMklhERvIbc1nMBhRHhA01D0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=gtcifJxO;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A930A606A31C
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 14:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A930A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=gtcifJxO
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c14a204305so7023529e87.3
        for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 06:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796047245; x=1796652045; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hy4/oI3ySaB85XdRkuZNz/jATFZltjkt8o1uB0Hl8dU=;
        b=gtcifJxOW2h2Hjd0tbhZx4vNlojvmvTX4r3R6lq+tXcpO6uMgmYoD+ZdWTjbEmCxEA
         9gry8CZiGxUWh+JGo3IyjZHqCVGoMHrNACrVt5jX+bfn/PxNKm308cMC1cUkbHNKvKvA
         S20yitgsphBlkIJ3exCrgodzB9Ht9PUZdEtY0nZ6JHAau6zfEQYqDi/OypRdwFTZsOc2
         o+8Rx9/u9FX4ypvBdBR21YHwMZBM3a4IqG8yifUhQKYZDOcf+lYGAl9EZghDQHFPXNxe
         OdFdju2z4IOsFoNq0gNwyi92FzTgvLEiJdV1I4GZdfEnLNy+CqoBiNoIcz6CdhNkIZjB
         fZsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047245; x=1796652045;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hy4/oI3ySaB85XdRkuZNz/jATFZltjkt8o1uB0Hl8dU=;
        b=rjBOrud/F+ICAPXKFUKdHY6h9XTUa3L2uT3x05u7sQVRCWTp4dl4p/lUlOXALLROqQ
         s+Me1atvB30b6G/WyURo/BJLP0CjNc3bOvqJhPi0UOg3LeZIwKNSA/jEI5uz2rpT2dMM
         Sk5nBWeNzvhFHZJpFcsp5yD92HuoidKUOP2/DajDxgIJqb/49E0q00jl0pdWPy5Z+vMG
         ljDRDpiciM32LNSf5Dn0QCoKP7Fst22tTfliSvjzzPXzvWVUr3vEDUh4JtQqvVGJyZVk
         f6JSaeGPqQvCENIxDLekLdB0NPTRU/afRfj0hhyrgWtFSBrdyma5MRxDK0ZU/qcLZDDx
         DsCg==
X-Gm-Message-State: APuU4Z+MwLQN95s6SvkG8Ij3ZGTMHigCoKGbCQNXUI/HScB0kPmD06jO
	VNdVX86g1IvAqN6Z2h5+hB1qSWEZZdAEnMIkFrfE0y6yiu88JGVxrZLFBAcTbnoHUcY=
X-Gm-Gg: AZFdTZcnV/4MByPShKGlkveZy/bGuojFp4NCm0ou655S83TmPeo8Ox33qIzpb7XSo1W
	El8naSAA2vfxV9iNqatkuYYbcCxIpVAk+J26LxKs8lcTERlPBwGNNLDSBZFXsoeIftsCD0o8lMp
	5Exx5mRW1SD6c9bhxaLM3oDmS0B7hFguHiuR5mktca8fpnN6odzHQJgFgghsLPmUHlEICo8tTIZ
	JKh7PgxF68zWjiIx7cuL7WmMQDVuF9ncCJDyE6ZTOm375IuA7KKHPKCQMumxtKgo8JXVOKBPvAT
	lO6RhbvF+SlVQt26M7aSo4KccPZxuMewYhaJzTCIqux1uPRXFx8+rfGd8HbEK3jT1VAR0gsWLB7
	h1L+mWy6CgVTMFnSAprgbBvBCRyKC6GuudNyVX9Y3j6pALDjzDcx7tVLw9PCOYV5/XcnTArG8BW
	C9JnNDYNk9JzBVasN5xO6UPhM5uNDJcSSGOK83ONVd41yQ6kXGaW2qmlh31Y6Q690hL50Y2YmJy
	8x8MRYtUD04LC1/VUrgSqQMJxxbhgXfOK1Uc2e4uivkDLF/kz0TmlCdYC2ghD9bRwHvfMGho+ZM
	e1nQdaQyG0HR0BRpWeXvJXfK1hCv0SC3iD7C8+Gf
X-Received: by 2002:a05:6512:b91:b0:5bf:ce1f:674d with SMTP id 2adb3069b0e04-5c1bc7b5b0amr10194378e87.15.1796047244374;
        Mon, 30 Nov 2026 06:00:44 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afd7653359sm314311fa.16.2026.11.30.06.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:00:43 -0800 (PST)
Date: Mon, 30 Nov 2026 15:00:38 +0100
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <aw16t1hwXcT89wRd@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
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
In-Reply-To: <179573913907.519186.8407997114208887089.b4-review@b4>

Fri, Nov 27, 2026 at 01:25:39AM +0100, jgg@nvidia.com wrote:

[...]

>> +ops:
>> +  # What the device can do, and its family's fields.
>> +  device-get:
>> +    type: action
>> +    fd-access: read
>> +    reply:
>> +      # What the device supports, fixed for its life.
>> +      caps:
>> +        # Present when the device produces evidence.
>> +        evidence?:
>> +          # One per object evidence-get can produce.
>> +          objects[16]:
>> +            # The device's handle for the object in requests.
>> +            id: uint(..15)
>> +            # What the object is.
>> +            class: evidence-class
>> +            # The layouts a standard defines that the object may have. At
>> +            # least one of formats and vendor-formats is present.
>> +            formats[4]?: evidence-format
>> +            # The layouts its vendor defines that the object may have.
>> +            vendor-formats[4]?: evidence-vendor-format
>
>How do we want to fit AMD's unique GUID scheme into this?
>
>I'm not sure we should be passing a GUID from userspace to select an
>opaque blob. If not then the kernel could have the GUID list and
>report the correct evidence formats as options here?
>
>But then this is maybe a bit limiting because the format is supposed
>to be the basic envelope, but the AMD version uses almost the same
>format but they are still different. Though I suppose the difference
>in the nonce calculation warrants a second format.
>
>And then how does generic userspace even know which one to pick? List
>them all? Should kernel give some 'default signed evidence' ID ?

Nothing in this series takes a GUID. The referenced github all_2
branch does, for now: its evidence-get carries over configfs-tsm's three
attributes as optional request fields,

  service-provider?: string(1..128)
  service-guid?: binary(16)
  service-manifest-version?: uint(..u32-max)

all three or none, taken only by a device whose evidence caps have
the service flag. That is the GUID from userspace selecting an
opaque blob that you doubt. Perhaps we can do this differently:

As I understand the SVSM side, a guest under an SVSM has two
reports. The PSP's has the challenge as REPORT_DATA. The SVSM's has
SHA-512(challenge || manifest) there, the manifest being either the
table of all services or one service's own, which is what the GUID
selects. Same structure, different binding, so two formats, as you
say.

For a guest under an SVSM that has a vTPM, device-get would list:

  id  class
  0   signed      the PSP's report
  1   signed      the SVSM's report over all services
  2   auxiliary   the services manifest, which 1 binds
  3   signed      the SVSM's report over the vTPM
  4   auxiliary   the vTPM's manifest, its EK public area,
                  which 3 binds
  5   cert-chain  the certificate table

each with its format; the last two classes are on the branch, not
in this series. The caller names a report and its manifest by ID in
one evidence-get. The kernel maps GUIDs to formats and learns which
services are there from the services manifest, so no GUID crosses
the uAPI and a new service is a line in the kernel's table.

For the default I'd say the objects come in the provider's order of
preference, so generic userspace takes the first signed one whose
format it knows. Would that do, or do you want it explicit?


>
>So many questions :(
>
>> +            # The longest the object gets; a blob this long always holds it.
>> +            max-length: uint
>> +            # A signed object's challenge lengths: each entry is one length,
>> +            # or a range from min-length to max-length.
>> +            challenge-lengths[8]?:
>> +              # A single length.
>> +              length?: uint(1..4K, bytes)
>> +              # The shortest of a range.
>> +              min-length?: uint(1..4K, bytes)
>> +              # The longest of a range.
>> +              max-length?: uint(1..4K, bytes)
>
>The comments should be more prescriptive on how userspace has to
>handle this. I guess if length appears then that length must be used,
>otherwise within the range described by min/max length
>
>But I wonder if this is worth some additional schema support to define
>a tagged union?

What if we just simply drop length and just have min-length and
max-length? Then min-length==max-length is just a special case.



>
>> +        # Present when the device has MRs.
>> +        mr?:
>> +          # The MR operations the device provides.
>> +          flags: mr-device-caps
>> +      # The device's family's fields.
>> +      info: extension device-info
>> +
>> +  # Evidence objects, written into the caller's blobs. A signed object is made
>> +  # by the call, over the challenge, and never reused; the others are read as
>> +  # they stand at the call.
>> +  evidence-get:
>> +    type: action
>> +    fd-access: read-write
>> +    availability: dynamic
>> +    optional: true
>> +    request:
>> +      # Bound into each signed object named: pass a verifier's nonce, or a hash
>> +      # binding one to your context, never data a peer chose. Present exactly
>> +      # when a signed object is named, and of a length each of them takes.
>> +      challenge?: binary(1..4K)
>> +      # The objects to produce, each named once.
>> +      objects[16]:
>> +        # The object, by the ID device-get lists.
>> +        id: uint(..15)
>> +        # Where the object is written. One too short for it fails the op with
>> +        # EMSGSIZE, and error-info's required-length says how long it has to
>> +        # be.
>> +        data: blob(out, va)
>
>What will this be like when we add memfd later?

The field lists more backings: blob(out, va memfd dma-buf).
It's on github branch all_2.


>
>> +    reply:
>> +      # One per object, in request order.
>> +      results[16]:
>> +        # The layout it came in, where a standard defines it. Exactly one of
>> +        # format and vendor-format is present.
>> +        format?: evidence-format
>> +        # The layout it came in, where its vendor defines it.
>> +        vendor-format?: evidence-vendor-format
>> +        # The bytes written to its blob.
>> +        length: uint
>> +      # Present when the evidence depends on the MRs.
>> +      mr-generation?: record
>
>Later we will need to add 'tsm controlled challenge' meaning the challenge is
>an output not an input,

That fits later without breaking anything: the request's challenge is
optional already, a result would carry the challenge the TSM chose,
and device-get would say per object which of the two it is.


>
>> +
>> +  # The MRs' IDs and descriptions, which do not change; mr-read returns
>> +  # values, which change with every extension and are read from the hardware.
>> +  mr-get:
>> +    type: query
>> +    fd-access: read
>> +    optional: true
>> +    suggested-reply-length: 4K
>> +    request:
>> +      # Only this MR; every MR without it.
>> +      id?: uint(..u32-max)
>> +    reply:
>> +      # One per MR, ordered by ID.
>> +      items[]:
>> +        # The device's handle for the MR in requests.
>> +        id: uint(..u32-max)
>> +        $include: mr-desc
>> +
>> +  # One MR's values, and the MR generation they belong to.
>> +  mr-read:
>> +    type: query
>> +    fd-access: read
>> +    optional: true
>> +    suggested-reply-length: 4K
>> +    request:
>> +      # The MR to read, by the ID mr-get lists.
>> +      id: uint(..u32-max)
>> +    reply:
>> +      mr-generation: record
>> +      mr-values: record
>
>Can we leave the generation for a followup with more understanding
>what it will be used for and how it is computed?

Okay. Will move that to journal follow-up.


>
>> +
>> +  # Extends banks of the MR by digests, as TPM2_PCR_Extend.
>> +  mr-extend:
>> +    type: action
>> +    fd-access: read-write
>> +    optional: true
>> +    request:
>> +      # The MR to extend, by the ID mr-get lists.
>> +      id: uint(..u32-max)
>> +      # For the banks to extend, each once, in any order.
>> +      mr-values: record
>> +    reply:
>> +      mr-generation: record
>
>The comment should say that mr-values must include exactly every bank
>inside the MR, not more or less.

A subset is meant. v1 wanted every bank, and review of it brought up
DRTM, which may extend only one bank while several are active:

https://lore.kernel.org/all/auOVbGYJjIQTN53z@MjU3Nj/

So a bank that is not named is not extended, as with TPM2_PCR_Extend,
and a bank the MR does not have is refused. The comment says neither,
I'll fix it.


>
>If we want to later add something like a log entry as an option this
>is easy to extend for that, right?

Yes, a request can gain optional fields. The all_2 branch does that:
mr-extend takes the data to hash instead of digests, and what to record
in the journal with it.


>
>This API eventually needs certificates. I expect that Intel is
>including the certificates embedded within the EAT returned here as
>signed evidence. AFAIK ARM does the same
>
>But AMD seems to pass them through 'auxblob' in tsm_report, so there
>should be a certificates API here to get them. SPDM also has them
>detached from the evidence.

I'd not add an op for them. An evidence object has a class, and the
full branch adds cert-chain beside signed and event-log, so certificates
could be listed by device-get and read by evidence-get like the log is.


Thanks for the review!


