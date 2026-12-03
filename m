Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291753;
	b=t/EOm7yFEt9azkFVY1GfC4KaiYw8TCo1zG4oT6tUXTVhzf1mM3A9vjVhY65kLlyEBDL7
	 GNJQ+pCoO9HjE8KoHZwe67wEXrcryZS87tlI0ynquYMtMVfz8mvB1OWMRMm4u3qER9Kdp
	 RJcff064jFF2u1bLk8p8oQfmbIWiAFgarEZTbN1LfxEZ+OEq19VJ4Ur07WDes5b6a0cdb
	 cDPp7ZL4kV+X4eK95hp6qj1m82j7ouK4vdWASk4F09dTd+Izt1zi+DEMar9DXxcyYX9v7
	 IdcVrpPlqpFGb3vEH1k3AaTYpQIXZ9A5NlsD/KXk4blB62NOBB0W2JtU+nWF8TOW25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
	b=4TqdXVAA701pCVE6w7Mh4P/+uczCBFz5KiCCND+2V1hUQTMqkTeJMqhT655+ZNgphHvo
	 8BZiG+GPptH36z0rLf7mB9tyr+6kCYoGzOH+GEjyRUl4GDL7yBtpCOvGzc4m72bOEuTsE
	 YkbwgAKCx/cHUs0lTqhhNtb6WoBJX2cNFkY9zOqq3jl1VWYJ6uq0YOSddJUz9h2HHEcRc
	 unmON9ccJ68Prdjb4vY+Zd+uu/pp3VjHgETso7SigKEhslWrjZC5Oos7cX4wldVe8SCSV
	 oECbr9wqFuXabTe+z0FcIoGzW3S/CQt/+ffD4bDZZhnWZuPl2Q5ga3FKs3YcyqHMBAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=jcxC8lKV;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5067606A332
	for <linux-coco@lists.linux.dev>; Thu,  3 Dec 2026 09:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5067606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=jcxC8lKV
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so9274529f8f.3
        for <linux-coco@lists.linux.dev>; Thu, 03 Dec 2026 01:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796291751; x=1796896551; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=jcxC8lKV/+yp5AGmrAS/j/Xddfo9QknHpQL6VYi1tK3SDKOicQ4Cvy1vgIpO98BzSH
         G7O1qWatPMDo5eQWIn35Gwh1zumKWVlCJvWS1Bcx6LtNl5zcod1wYAfOS/O0+7AcbWX/
         cjfDZsrxuu51xmqLw/wQvP5lvLFWteplspbH5GjpSJzcRfcUp9fdIvNnJXTJiQXpHPpR
         0a0zLYw/tiiZwCFMDCcVvFQiPGlgfOaD8A+wzVkGimd3kSTpN4GBfoUyuqHopRDvZtE3
         uCs+SK7qIcMgCGtO/A94vs6NigusW13lQBP0Lh51RvFZQQfxHAREydIGbk210B9/YD3J
         Fl+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291751; x=1796896551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=0aZGAz9h9thVg6paa1E8/4879tQp/hbkvwqz6zaSS2lW28uRFQK8ru6Z22lpZfI3Ln
         B/1zrsyE+aCKeaMs3DtAsiwBrvHDUy3pLWjkUGRZyQlMgi5FcfOJTi2XhMEWs/J7KNsr
         xDsueAYL7HthTbw+7GV8qCQv6ufMpwM/1D0wn3lSskKaGZ4js0Vv3MgrziUpanGRY32g
         04WsIMxXuAe0r2gsBCb2X+zG63hrTHeiuxon6X7sWB5Jxnz+2JyPp+2L6W+EB1GApUN2
         MWsik/iDcWjGxTSdjM1S4/Uw3VK2nBdd61yj1sO08hCCyfkMsgnVfdl1nc5jlLvVfMQk
         5Qgg==
X-Gm-Message-State: APuU4Z/ySkeQvEmKTK5zlb0yf1606NFhejxCmYs1P9P0fG19cAzMGjLI
	ArFHHbVJmg78yXtBDkk63/8gY9ZpX7e9tSeEcz5xgvqBxmQiWiL6uRYCEzgcbVEtE48=
X-Gm-Gg: AZFdTZc9QaTMAIU6GaqDlu3SPNNf4DD9Tyh9gdMWXtxRaPyINseNH2XmXkYDH/6CeFy
	eM8UhZniOAtp0rUkseSPZ6MBa7ulueBBzHnXju+awasfpN3YJTyJ2z8oO6lfXqaaIqNGfAx8J05
	F0aeP6xd7HYGswGpriSPy+7L6rxE6TplcOAq6TjTGSu5V7r4OlnNC4ELnF+G0bcWO9uTGjP97Zh
	4ftRJOtRY767rwSIkYEGJcStvFmVV7cO/TF46altVSCWqCvm5aLnqW8RTNmzefHxQbl2htlEzB0
	w9kCmh5dLF3/gHGO9SPlgSwhO0wqKX2K5X8/SJVZZ0akHHZP27p+mQgJxjvDceaMDJnZXv3OpTr
	9z9XTcsL61iggdaUZzj48pHVWfp+pMhiegKcW6TyU/mrsQOm+S7ISeIc1CLmWX3GNf9MISIl8xk
	57EKRPOJ11TWzqiKK6fOfcJSFfQ56/6ArxSCO+27oavTZS/K05ALpDrLigKsuSHrD7kmbxVeb9v
	PKQ48TUC/blaFrfQWfsj+pbwvs07ReNWHemGT9b3GFS6EgRzBaBtVaIVn4wEU52WG04GxqPxv1k
	SEHQmZz6eUJuNqJ4OX4YQUUNVNSR4nMFeUq/Uqw=
X-Received: by 2002:a05:6000:220a:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4abb4b84c8amr81099475f8f.41.1796291750816;
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm84856908f8f.58.2026.12.03.01.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Date: Thu, 3 Dec 2026 10:55:46 +0100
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
Message-ID: <axE8PdRhtkdYjn4B@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?
>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?
>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

Yeah, I was thinking about marking the "extension" somehow as well. I
just didn't find any need other than making it obvious to the reader,
which may be enough reason at the end :)
Will think about that.
