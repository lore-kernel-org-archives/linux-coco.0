Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021034;
	b=HsQExtFaoSXZsWxdHttcTMtezBKSjsWdgm+TypnG/1eSH8QURIytNM5SKbPR7GMfgzF8
	 tHcmjMfh3qzE0b82OtuiK0p1KJjuWzrYsH8UloxF6k4jnq2t38XTsk7zL58iMfuRCm3Nr
	 DeBfS6tCWReZZHB+gJ5FjWCXMS6HGRTAvUlGmDpaUYiqInl79qgALUUPOrKPxvPZcAbt6
	 fFemkORXZc4bH6XovRsKj/2lmYLRLkV09m8+iFPYDPYaf1MVTJEldKomNsBtS6kHVMG+o
	 c6hnc/qfFpj7Z72ooITf5Lq9yXxhjCj1Bj5nih8TCtZY6dwST/SLxgPvZkjv8XoSX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
	b=Eq8g2FHvOP2tfV863ukb01W57Vtjxjz1uJJojJyEI4zZ1RvpzDdbspzOPNILkc8O8w7E
	 uhBCjLoGWOZpjpJCQdSBkBaf/aL4IgnkmfiQiMNXpcVsp8xVx23tUVFooiqoIvGa/NmJu
	 N6riluFaVavNKlGztwMMXpBJaB1j95UpAC4d0sVGrA80jwSBzXsTAQtjosNvgh8ChbcfS
	 tlcJfBxXIjMPmK+7NCLHWzZ0BJOLNWAmdSXOZFvB1m1R70jwHmxj+1hDiOYNWiUWKdi1W
	 FJSrnXnwTexfIr3p0YBtOlLAegqi4R6yKNuoGWbjq7GCJ0fV4CX577hdvVXNKlnS/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=aWQu55fO;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DA3606A334
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DA3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=aWQu55fO
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c5b6584ceso10386411cf.2
        for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021033; x=1797625833; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=aWQu55fORxiHXM1dfFr7NpOOm2Ew9Xzk6fjnnIpZnDd/wqL63Gb1DEaMYioMrt6m6U
         RqaSA3d572bZeYRKANL33ZXSMtCYSyy3KBrfThuf3S+rx1N8zWqPyqLMOFayJl4ct0Gk
         EPKuSLtXsXJBAN5HAjXEU+ECbJWaE0IX5ZRGt6xlbqqhoeAklZhbgUhNGrpWyYktMK0C
         27mgmn32DOyVZ21eo+KavdlJgbklM8JFTUtjFxbIMPOgGJVBC5+s/XbehWC84KdCw4Km
         flofj2zvCNVM+KB7HCjs+WzkkFl1czjfxKab9zLekVdDHve9TfsX/UiL4oVrGXvpeFjG
         g7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021033; x=1797625833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=u/Uowa8h5PZ1pwpRYy46fqsKVBjT9HdYjXptitXTvQvw34dvGxLYWobvCsmU0lfAbZ
         4J3lQ3NZv+NSiMybZ5XdZnJ0GzBxDdkWKX2uKXvAnw7cRphQf2GsFgUTlQjlv0V+tvND
         oyNq151TqX8eYL5IH0uFM4keeE3NiPR8eMaWy6lckEYkzZGeiiCWPNGQolH3Im6et2V9
         C3LTb9sDVZuJsu5jREJb/S0+d5niv6zaKdysGX8dcGxNp9IJ41DncUz2jbgoagqQM3GG
         /PIWUqxiomZ5v5XWkJZ9k4dRzGW8Xmjr+gCY3bwNS4OLmtTzUN+2jM1LfjUomidVc9RC
         uDfQ==
X-Forwarded-Encrypted: i=1; AL+hErG4GUXdxGU59diZJFTr7KC6d/Z2DUoQosZzOSFXezlodVNl4hwN3wP6T9wEVlM77ZQ/sseyXfptKyu0@lists.linux.dev
X-Gm-Message-State: APuU4Z8c1ugptelQp15JW+dLWlH0mgE0Ni8Qx8Cv+X0k0ZQK/21XV/jJ
	vrvwmvk8FDPePCWs5Y/2ineGqO4XWegPm+vCGozcK0ui0wMhWtVZj+a/UkR7rmy+s4I=
X-Gm-Gg: AZFdTZfFlrDv9CdS+wXPLqfLn0Wst0WG6Uv2ryWn20dkLpNpNo4iXOXBa9SkR1MUiBk
	aTCp1sP2AYct2GT1dUMkvXIa+W23mKoEgUdtIPYI6eHbfHJ24ai4cZEvF/EefpZt2f4giQV/oL/
	iAh6kihvbCoUJ/0aNt8sI4GUTP5jqfZhEwZ3TtBabPGc7eQaFPwaUV0509VUhu8ra8kX10pWWcm
	jfh1bPmTt1oIzLvirSPHn5riXUgSsy0GRddQigUmpv0ats19Bbgc1rO3Ba+gK+6Db0jEd/mPqqQ
	tum7XYyqy4SWZJtAMj3Rgkh9WmYM2cYcpqUsPKVOYdDHMpP40mkxWozQffQ+Q+IDzN0DHs+eCah
	SorAc5ZXevSNLxR06tr+R5N3tW5j6a0bpL0PPswTSwkgYhucpDTwm9fz6LP9VhqDTWzwDwPxG9y
	DzOfsBovRJErZL2Z4gdOOnvoVYcI8SDFNfmR2eZlCK73tNUE41BncAtyjQHi1q/xVqUnG6PzzF7
	/sLmNGT376hm2slA0DYt6FrX2YZpOTKA7NrcwRg4uoDrABi7A1OB/DYBPB2i0mkq0uE/+ZJ8ZS1
	jnEfAAv5jAXT9RQn64gCg3Gj81oTFfj2H9SDWmpG2shFEEc1M3gTUtA6/tcMyEK7FOWR128TkL1
	hMjYonUE3KnrSLTUcDlPM5qLthNZmUeE=
X-Received: by 2002:ac8:5d01:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55e990b415amr68258491cf.15.1797021032490;
        Fri, 11 Dec 2026 12:30:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm29376256d6.42.2026.12.11.12.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:30:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7GB-0000000DbLX-1ZNw;
	Fri, 11 Dec 2026 16:30:31 -0400
Date: Fri, 11 Dec 2026 16:30:31 -0400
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
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261211203031.GJ2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-5-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> as a separate module, sev-tio-host, instead of linking the objects into
> ccp. ccp does not know about the TSM anymore.
> 
> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> snp_free_firmware_page() and sev_get_device() which is exported now.
> SEV-TIO commands start with the length of the command buffer, ccp uses it
> so it does not have to know the structure of every command.
> 
> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> KVM calls them as before. The module also tries to create the TSM device
> when it is loaded, and destroys it when it is unloaded. The state of the
> host TSM is the driver data of the TSM device, the module finds it there,
> it does not keep it in a global.

The module init/exit functions seem really weird, can this exist
independently of KVM or not? If we have to wait for kvm then kvm
should be the only one to init. If we don't then kvm shouldn't be
involved..

I think this series is a decent step forward toward establishing some
modularity here.

Jason
