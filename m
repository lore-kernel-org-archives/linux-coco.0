Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020812;
	b=PUzXPJZfyYMZaw5nC/LAy3VdMfgWCLXP6I/hc/9mueRLn6Q1Wjmk7aKEjTcUkvEsY9Sp
	 ne0TxsTN7EmAbLDtAfc/IzVTjgFcnfFMJznC5CZmwqGWfecLlxydqkTFBqtI9v0jtBMfL
	 BIp54SQbXvncYVP2zgWB8tx4EpegqZN5dnqsO987LF5jDakYWXor0Hl/Ph7rEvSakuPKC
	 o3iLA+GV2MxJsMGRFgXP8hMeVszUu2lG+OceRSf71pb3bnFNoKJvhpbaoAtj89nD4TdIY
	 3YNrf5U+/SEVOBArIt24nE6XHtVJWUow+Ka+Q/mli0cI8xBVUfqYaSx67NuY8jmeEHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
	b=ELmQdzOQooO815+XofQuv7rtJLm5L2k7p0VhdsA/EkRRC0eXAdk9aQ5g8ycc0wBF5Da8
	 W9wOeR5xgNewTxJeSunqnX0RhAdv+wKmC5JGqAD01/AQzFikFLDxVGe/L/PFM3DN7kcgm
	 nAdtxgHMz0Kjbv+zROXsQ4pUb3/sfx1MFG94gwt+sAVM/5zfRr3kIuHzoqUiyDCP6H/9F
	 FtiO7kVX2uXDC2fcsMEX6Yra2OK17/yKxrVysPMMrV5nRMH9EN05CTyyvmFx746hQu2E6
	 vqMgM86es6hvYo/NxXjUCRDBmrM0/6HYZs23oyX2MItW5hQc/8ksxZ7I2l11WFbaQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="m/mxHDtj";
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D747606A325
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 20:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D747606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=m/mxHDtj
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921df18a675so12721906d6.1
        for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 12:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797020810; x=1797625610; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=m/mxHDtj1q6DhxZybdXyJoS/PVB15ZrmNN3+PyukfmopPis6GP64Wi6+Y5v7ZYZv1Q
         3GOpOsiLfoVTrtnzPkwZqcJtCoFYNFmU+5AZjH8JZpHe9evipUZJc5HolylH7TUw5LHm
         Zbx7Bh+LzG4DRrLM3f6zaUZzhtpGpOqPe0rA+UVtTvmOXFjsI4dcOySd6ozF6Agjvgai
         QvqnxHfgYqsIEOJgoBAl8QCk8aGTZdcshZkVae9aY6zqdR3LDertAoP77VEMpkONvrwv
         UBDtup1HuYt9JFILl6sVfgrLgGy0mE8bF+4raEec6O76hBIpz18Spk1UlMHOXUWtFdLH
         R/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020810; x=1797625610;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=NVYuhNMIg57h1ja8ee34U1303kmLqj9A0pCCvaadRv1lYk1tZFK1hu8povkOUmnda7
         4MnQp6zqoje76vdxO+NfmVNrKO/wQfc69gupzMqF3HkL9BAVE8MGhzPEnuYIHuFTMJNz
         dBgQN/udnSJc7JvQHpRU8783E2KRyXoJWVM3ntH8m8CWFIXT3ibDuWy7EsfHAiSncLPJ
         31/G2VMzIGNXWhpR9bBJbG+j35OIJugFtzDdNpREd3JhD01ObojWjqy41LXy4mYqe8Yu
         2Ah6q8/1JBjLXQKT3Yoteg0+PrLiHkigpU07xOrAWyqx4UHeQuT7vHz3AGNPYNq5Uz/K
         uwRw==
X-Forwarded-Encrypted: i=1; AL+hErEYQR7JIhRycJ1bpOzkIn10LHy5hGnz/AtM5iIhdvznT53b3bJmRavycYm3OmUotTVD5KU9Il5U+ER/@lists.linux.dev
X-Gm-Message-State: APuU4Z/GACDS7pa31svlH2VRLeszLjdxgP68YYQl9W7Z6NPLHKIAHO68
	RU8zcxeeqFxwQ5tV5wUDyha2HMQmL+xr4bPQQIfWrMnIEd7v+qh+TpWtxNiA3Z5IobE=
X-Gm-Gg: AZFdTZdwPfquDIgypmjhvFMwB/L68nHV7Z95DtibfMl8opi1ADcPMDSJEtPAWXit/3s
	iAN6dO48fiCvGt/LXBJxnr6VlWBHoJ8cHhhD9w0qfQWWqzzXxlO3dTcGjczpDPoqGIvPatGYZNE
	ffibxiJdv67xzqALEtM96w+eMwQqoxOFVg5IRNrQT5zZ/RBnN8WNnYIEYKnxpU0ZWmoQaQOrmln
	UU1knlnbkwHYuTR7RT8RhsBmF4ODHbdbjdKlJJGqunfGu4TWemEUkqQ0nhG807zjZe+oVYaHMsk
	KSpOA6JoYVr/KKUtO3jiohUJK+kXGJ7ED1AJoM4lsHTduBBdfFXSxIUpzNQ4qEFe1RW7Db0ARHr
	2T3nZosJSMyCGu4zhnuIOupG1AsKhZ+e/i9gxCLzTgmQBt056W7nTO6nb3HHhedWQQax1cJAbU3
	lGPsh7VedxLXPvtsKZ6WjafugFcNXtMxCvs6LCOqiBMRwaxYVW9QaZdPP29YUwZhZabcUhXz/pq
	34sF6OF6+NNYT2HA50HmK0ZvDbm/s7dOjFvZfQI22FGLhjOamjjPEN10Zz/GGO0TDS5UiEvC1lI
	gutQBCznFA04nB1BQUZOZ8fvv7i30GLlzh3/TQa38DJwNf9p2vBZI9h480YVkQceZ5ZSpPrNwfk
	ZDwVJ5mil5ZQIN3HCuiGBGAdYyLDa9GE=
X-Received: by 2002:a05:620a:3728:b0:93f:3e45:a419 with SMTP id af79cd13be357-94ae6df8774mr581946085a.38.1797020810428;
        Fri, 11 Dec 2026 12:26:50 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm312803185a.14.2026.12.11.12.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:26:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7Cb-0000000Dasc-0yk1;
	Fri, 11 Dec 2026 16:26:49 -0400
Date: Fri, 11 Dec 2026 16:26:49 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy
 the SEV-TIO host TSM
Message-ID: <20261211202649.GI2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-4-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-4-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:12PM +1100, Alexey Kardashevskiy wrote:
> ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
> held, so the TIO commands have to use __sev_do_cmd_locked() and the status
> page has to be allocated by a special path to avoid a deadlock in
> snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().
> 
> Make the creation and destruction an interface of the TSM code instead:
> sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
> sev_hardware_setup() once SEV-SNP is initialized and from
> sev_hardware_unsetup() before the PSP is shut down. They are called without
> sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
> comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
> from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
> already, and sev_tio_init() does not fail if TIO_INIT has been done already
> (it survives kvm_amd reloads).

We really should not be directly linking drivers together like this
with direct function calls cutting across all kinds of subsystems. It
is especially strange that arch kvm code is direct calling into the
tsm driver.

If PSP is offering a multi-functional command interface then it needs
to instantiate devices for its subfunctions, not just cross link
everything together with direct calls.

With some AI help, if we start from the Secure Processor driver, it
looks like it gets split up into about 14 different subsystems. That
seems a bit extreme, I'm surprised this has not been brought up before??

So, can you think about in moving toward that direction? Look at what
ARM did in drivers/firmware/smccc/, that might inspire something?

This seems to be gently moving in that direction as we get a cleaner
compartmentalization at least, so OK for now?

Jason
