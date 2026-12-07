Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659357;
	b=wMJngoPck8owPEMa4rf2EDDqFu5+piOoNi9iio+3KpFtZzGOP8zknNt5djyEIFPsYurT
	 XWREd5fbhjx6zRK5kGEFfAj4KN299nDjAUJjOjySEUcX1wv+JMGtsSZSJ7b6HZWFdz6ne
	 8zgGMZb+Hi1S6qqBg25uzQ+BAbMIbAzSzHvkhDWQOueBG3M/ITd97Z3dzPBnFPORctL6x
	 Fhu3FIOJ9z3Kbt3MfEvmvqpKGIbD4kMZYdnSP7AHwn1r2/S8A5jSAgAkuyFjGjtxK4wNd
	 156R3FJrQvEDLDMmMWWC5YmqHSaT+WqasDwRdrccD+o8O4cDuDjM6fBWpsNlk5ISSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
	b=Wu/vM5lkp7t+R4ughsjIk30rotnp4fljCuwUq7MaM2G0OzF27e6vsmHsi6G1Qe99SVNC
	 TSdLnRlkWuENSnZzy5ddL755dj05YCzvC1HUpBY86D+2y9l/7k/HCrczViiRCAILFj0hY
	 Luq8QzDK2qXIuMll28tC4DxiG5lfPGdBC5mDOBhtAUrfxtN3NpZvwsY6DJFpkqdzJdhTn
	 fSIpJSBSxm2Y3U+zbm87lHpoanFolLYA7/fT8fS3nHT6o48UaLJWy2QvKhu7QFqqDzYwl
	 Q0ZSJ3GK/UU0iNWSRKcOFgS++TslNt6A91XMsbpIR0pf76eHAF/50RECmH+0rM2Mxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=zasTgIoV;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC65D606A32D
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 16:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC65D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=zasTgIoV
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso29512161fa.3
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 08:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659355; x=1797264155; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=zasTgIoVhsCUXAVNWDM19WyGS5pb0WHjcHtfv/mi7ZJ77z7YiA6PTmRPf3ZWUvY+C8
         b8w06j3piw2jnS+sHBz5LEMSTG7udglMXsw+IfMs6PzppeFIFn9EriBq8uxG28OBU639
         se4SgZ37lSCLsrFJ1oM4T+M9I9LuPhGUBUAGfiCPwB7UUArehOasx+HFcnSwOZWTqn4U
         zM9/m+oE05YMkCBTi4UX7KBWFOMUr2dPHZ3UOnyzb+HkNsfA1dx6LKE0UwpRbkBH1Zkg
         TeBfOPV3E47Lt4ZuvhaL/XCzQ9Ip4bMlRbphNOoiBZ3/MD/41l3GqRz5Ce/CtGADnFOj
         s/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659355; x=1797264155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=gE7REA6d7L/HD++rSmam7ZeBIxintKAIpx+q0NBJy9+vxCkrVMO2zKYL2PcVKUgxuD
         kans+rz9Idr2Kco33wNAUJA/j4soXFM9Q10PrMQvVAYrqW3JHjUGm4SI9GHdlGbCo2HX
         C4FfOCuTPlk7ymfhPE8e+azMtMzk18rUhvF+OM5I3YwlgOpKVngEDttfbJMZ8SUk8h4o
         2QzF5Sl3PUL9HSTcYazKsVGQbk0DyqS1AOwVgaYpudwdgUcf+RaRe5IrmbzlOfmftR95
         VE6fi2BOEz+9k8/pZC/F1+gAjihq3STPN8q7zo97nrMMEZhe/fvV3NyyohnWbMEh/1h5
         xkIg==
X-Gm-Message-State: AB4q+uHfCfcngCSvQd/qYWnuO4Xlu8VOHjmKCNZynl5OdZikN8EiEn1y
	kR7nV1sk9SwOT6H2Phpzae9mEUYdDUe8PyLOQDomnyd1w1H/xeI20ill9H1caqYOxXo=
X-Gm-Gg: AZFdTZcU+g4eg9GfgZSPKOQMLqnTuh0R6NWfk5VMPKOPpEO26biNikplfQ1Jqo5NsMZ
	q/9QNwtH0qDspz/ITQg7IV26T0AjEiUS/fwu9XwLhu7s0vUztByuJaJAa+rqzMC+w5RA1p+X282
	hN9PvI/fY07krwrc+o6dZH9m3aqsDQL1ZnZTg0T8KeNuYCSAUrfZRAMDyLvRLKUAv2oWzaXByQz
	Lk/qbKjljiyJvvM9o10hHkBGkJN+BZ0O5U63GfKLws1HBqmyIPcICXV9AVJSGzK14k63oEcp9qv
	qck5Jclc+T/DGsKqjck1lrR4IEndg6x/SWL1vz64HbLLN8BVectGPncScG03g3TtTVDoVkdGor6
	DWWle5Xrcr/V8H29izCsUtp0l8nvkACXLwTQVqRuzDVackL+oKhi91bRnbNehGICZMcRv+JZijo
	SsFjkb+MlqOR4pGUWon3TpEYHDGv2aKANefml704Dk14a6/kovjpER/eFOLKQNRPgTi4IVGMiUT
	FaoDHo6b51YAoLe9Q1gXPNhPfs66Rj2+PeixTHZ0WIzRr/SzhU44X2JoA9APZWmuPi3JUIwaqro
	iBEqGfCrUW1buyrwqm8HE/zhJwtJgABDDfC+
X-Received: by 2002:a05:6512:308e:b0:5c3:a100:52f7 with SMTP id 2adb3069b0e04-5c3a100538bmr730786e87.48.1796659354908;
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1757398e87.77.2026.12.07.08.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Date: Mon, 7 Dec 2026 17:02:30 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>

[..]

>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').

I renamed "ccel" format to "tcg-event-log"

[..]

