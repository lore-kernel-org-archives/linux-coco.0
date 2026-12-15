Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331670;
	b=PNQnnNs42Vh99rZQRmg0X75rkNd2LCQl+rH0Ic1rU83K4sxwJsDihAO3/poyhTBQRfn1
	 R6f7dSTfVXZEMYFXbY3tQoGYCj3nzZVJMLi1nnjPIxE/gqLrgJffpMKHIbJp2fVsMZoVH
	 0Rkrj5P8KAcHPpPq9AaRKPfGKqSkDdQ8RHiHSqqj4vvU2QX6t6N1yAl2hx/eSg27GHDuo
	 Gp107P60yL4qVupAObPKK4l2v8WDEd5/via+MCIF3Xi4vYC1PMHBfz/v3gLfhYdlHVKbc
	 9FPumjTilXig5c7uQ71xKDEJ0rNSb0VJ/ibuJqN2pVyRnNvV1E+Fz+jxChKV9XB/66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
	b=n1X28QN8XbMfUSK0B+ORDHlqv7clYjTTPZmWz7yYgr6LwEjBWtOJM+iOBPW5q6US2k8A
	 TL4xrhWaFO0ZUf4UmxJdQYkaSYNGof0liA/Itlz2Dgx9vnWI54RlmhuCdQVFm0dH4VRbx
	 N2iPq66RdtN1nHaogyZdny3Lx41FCvr+lOoBVa3fTaOlsWIPd2PPuFaM+frf5PpeA9r4B
	 Xc0bktQZCzr8cxoJRJg8bh5h4sldQe42clAu9rKF1oa8GgqRItFe1gpAMUFN/6MvEw88I
	 PaKaUECuCukN9lWz05JHcZ/vr3C9GRTx1O/iHfYgFAP0o1vpmyH/zd2rjRCHvmrmGpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=TB59ooaW;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42366606A322
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 10:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42366606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=TB59ooaW
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b02426c82cso6257461fa.3
        for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797331667; x=1797936467; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=TB59ooaWV0kh0GfQ8T7tf4xKK5dpa/CSmkj5zdIB7hcnsaVfBJhuFhAi06UlhbMk3S
         L/aG88IcvJPbqtENP9BHXOAjFTJVY6WLHZGbtgn7qgoIOijN2Ibx/ui9vEXYjVgnIYa1
         0L1E/rpFu6EzeyyRaMaZbUx2wEWpg10Scp2wPXpfBcTRyVX2L5fJh8ekjsDf/7H0eCiG
         51JYL0EqKtj96TgUg1jQdkPXCVCSNLD95yYyQ10c37O5LG6ob2Fl+87ZmR+kFhqolSlZ
         M1z2FZkuLyeaKWexWTkBQ0ixLGGdBQcvr7QuC1lMTCiIUtkAbKiEruo4NVx1c6o5IZmH
         yzqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331667; x=1797936467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=aAvp8oZWKGXwuCxhalSzMjTfOlRFCx3HQsOOiLBIOAFUd/PfYhU8XV1CSlaz4/qL4T
         sidMrQi683DH2WoQMq6xklj/qEWZ1v0e7/DywLQ5jzAP/nKrEEbSMdkKp8Aq7ldRxbdX
         aWZFNnNKXU9dJr4M5WPLv0/OMxoiJWoTyIY4JdikPPbKCMTPHkMTp7TLpvFfRzAezlqF
         nCS6RIMuL4s2CbRbg+6MCdoZDtcrG3g0jhxVmOOr1n+cCWC8DYP52BjiaHIr+HJtW2mJ
         LUer4Gj2kilytoalsuFQZ+q2hchmTZCumboxIH9rWLez0TOIZWgh5cXztOMQiSgL129T
         JezQ==
X-Forwarded-Encrypted: i=1; AL+hErGTaxlMiKGmTAtVZdP35soUqCus7HrgrKlotDo7gcYMJaPiNiSxysOMLcH5gQuS3AJYDnh8r5q8w45z@lists.linux.dev
X-Gm-Message-State: AB4q+uHxjr+oo5lEh8HLxj5InWmB6M/TmCE/0rPw2aB93sqlFt2ZDum7
	pL5qBx1FqboMLu1xzTEQOog73jkORdc0V+WhrTE4c+3Gf3uDN9RK8ByFgwEnXHJa/0A=
X-Gm-Gg: AZFdTZc5/raSiccaLZuQfsr/UhhbVjnuuV9P0s16bOfna/ZIztzaM4oxy70Mx/gplQu
	qpvVUl5MHIEZLyhH+2gfj/vlIvvCti55Yj4auP9c+YfNR4m1tu3ybxk8tP9V8Jr7Q5ByRnkaCAo
	4E0nbmC71cBwPsfb74DTu6Z7r30YauFIs5JEMkS19V9YvWj8uZdPfA2GRxT7X11DK6AmWDjGyU8
	fX+ZUokrQERy3R/+j2uMm2GKNZm60hJpfnpsrzzTl5+3MKYOP7bCishLvlg0KWveTsRHmf4FHxW
	2RgpHp+XbC9PGn53eXnlhhytW5WMVspUSrXQvxpXEiqqbmUzCZ2p5PmMnXqy5UnyR0OXduK8oa1
	tIyzOnhLec53jlbwm3H5igDVxqAffjJuVQexlz1HnBbRhvquKesRTdiMhF/LXB1MROvWHeNXVCi
	/zFQ4mf83Qht6TB5bOMkrI61kTxWatPP49bJExZkyduJLlY/UEfIkSfEM6N8JZJNkTJSHK932nD
	jm0/AeQ9y5uNuSK7sYSWzVF8aU89wW/AOH7bvwS+xutRBqGIldkviRmwJPbDdXQlWXkPDvm50D3
	H/xIUpNTIjKP0nNaLofryWThN8HXPRi8umzIDjM=
X-Received: by 2002:a05:651c:a147:b0:3b0:1749:a49b with SMTP id 38308e7fff4ca-3b87523e587mr6483211fa.8.1797331667196;
        Tue, 15 Dec 2026 02:47:47 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da356b9dsm3069641fa.14.2026.12.15.02.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:47:46 -0800 (PST)
Date: Tue, 15 Dec 2026 11:47:42 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, 
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "drdeeglaze@gmail.com" <drdeeglaze@gmail.com>, 
	"James.Bottomley@hansenpartnership.com" <James.Bottomley@hansenpartnership.com>, "aik@amd.com" <aik@amd.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Xing, Cedric" <cedric.xing@intel.com>, 
	"alistair.francis@wdc.com" <alistair.francis@wdc.com>, "linux-api@vger.kernel.org" <linux-api@vger.kernel.org>, 
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>, 
	"ankita@nvidia.com" <ankita@nvidia.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"Jiang, Dave" <dave.jiang@intel.com>, "Quigley, David" <david.quigley@intel.com>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>, 
	"jpiotrowski@nvidia.com" <jpiotrowski@nvidia.com>, "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, 
	"lukas@wunner.de" <lukas@wunner.de>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"jic23@kernel.org" <jic23@kernel.org>, "ksinyuk@kernel.org" <ksinyuk@kernel.org>, 
	"sameo@meta.com" <sameo@meta.com>, 
	"sathyanarayanan.kuppuswamy@linux.intel.com" <sathyanarayanan.kuppuswamy@linux.intel.com>, "qinkun@google.com" <qinkun@google.com>, 
	"pgonda@google.com" <pgonda@google.com>
Subject: Re: [PATCH RFC 20/20] attestation: Add the TDX family implementation
Message-ID: <ayEawgCqrhJFX_Sr@FV6GYCPJ69>
References: <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
 <ax5DREt0LSqhMPp6@FV6GYCPJ69>
 <ayCDIjHKfWztvA9x@intel.com>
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
In-Reply-To: <ayCDIjHKfWztvA9x@intel.com>

Tue, Dec 15, 2026 at 01:00:34AM +0100, peter.fang@intel.com wrote:
>On Sun, Dec 13, 2026 at 08:16:15AM +0100, Jiri Pirko wrote:
>> Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>> >On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> >> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> >> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> >> > > > So we have this SGX based quote format that is fixed because it already
>> >> > > > exists
>> >> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> >> > > > format.
>> >> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> >> > > > in
>> >> > > > each blob we could check that could deterministically distinguish between
>> >> > > > the
>> >> > > > two? To do this we would need to analyze the quote formats.
>> >
>> >Yes the first few bytes of the quote are a tell. The SGX quotes start
>> >with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>> >CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).
>> 
>> Getting back to this one. The TDX provider tells a DICE quote by these
>> three bytes, and I can't match them with the only public sample I
>> found [1]. That one is a single CBOR item and starts with:
>> 
>>     d8 3d    CBOR tag 61, CWT
>>     d2       CBOR tag 18, COSE_Sign1
>>     84       array of 4: two headers, claims, signature
>> 
>> d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
>> (RFC 8949, section 3.4.6). The sample does not have it, at the start
>> or anywhere else. The parser that comes with the sample [2] detects a
>> DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
>> it would not even take a quote with tag 55799 in front. The quoting
>> extension document [3] only says "EAT encoded as a CWT" in Table 3.8.
>> 
>> So what does a DICE quote returned by GetQuote start with?
>> 
>> 1) tag 55799 and then the CWT, as you wrote
>> 2) tag 61, as in the sample
>> 3) tag 18 directly, without the optional CWT tag
>> 
>> Is the sample perhaps older than what you describe? And is the answer
>> going to stay the same, or does it depend on who produces the quote?
>
>Thanks for letting me know. I wasn't aware of that repo actually.
>Please treat it as a POC thing and not a documentation of the quote
>format. The "d9 d9 f7" (CBOR tag 55799) byte sequence is the current
>plan for Intel's DICE-based quotes. The plan is to publish the official
>format soon. The attestation folks just did a redesign to better align
>with industry standards.

Cool. Thanks!
