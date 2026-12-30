Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595002;
	b=YkU6OfxpJXQEZwgad5QB/GW5VrNx7oThKLbPgq+8eNLnDOI2N6Yktj8bksOl0+sg+mAy
	 Nv9im5zYUnGHX1MRTBraGDzWalWEodl9nd7Hn90O1sNS4W/Nq9cJnCiJ8GcujEvgQNtYn
	 V2AGpH8ZC8YdEs8T72z4badxJb4PwJbR0tPlUXwspizL/R2zGmgBNnP83KMjDW/dvH+r5
	 C+ZxcTiuxztQaQpeq8JrCuzvXSmHM1JAtszVHmtKZJmNr1hba6mCHSu58mCe6uxOhq04p
	 Gbmpcm0+iXC6DeuMIr7mJmZqU9XDJ831fiCYXda6Z/73jtgDXmJFLRZ8mdSyHu1zL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595002;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9p+I0nlbS7QyBhPUPDHGaBrpgUpkXNqthiBSROdxvzI=;
	b=3kasd2OI7rIxKcqKL/lGaYJQcXHtlsDNMg1Z7ubsikJLq03Z6k/87w6dmDgbYtVxoJYc
	 1eEvxo7LVNiaDW5bsleneWTo0hD12eAIBebMOF07Eve/SKgmXFDAOElL1+Kxdhlv7qSHf
	 FI4OzZ1V+xrM1nDJV2fSbJxgHbshWCIqbI6uHPWvfy/MbVGyFxPsauo1YgC6Eapw4EYJJ
	 fXMU5ml+xVIatZyYqD2jWYfz02Wb6lNkTsrqCysceAynw+cULo0lBSMLtEiqv8cF9jLdx
	 iXAVgZPn16PaSyjeHn8Uq3znFCxVN7iYuY0Ybxmq78mkk9Nz+jEi1Gimcze4DNeBdBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=AfmGGo4S;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6FF606A335
	for <linux-coco@lists.linux.dev>; Wed, 30 Dec 2026 01:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=AfmGGo4S
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1F34340E04AB;
	Wed, 30 Dec 2026 01:43:18 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id On3aRryrqny2; Wed, 30 Dec 2026 01:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798594994; bh=9p+I0nlbS7QyBhPUPDHGaBrpgUpkXNqthiBSROdxvzI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AfmGGo4SckE/nHdr/gXOiekYLgJBV4Z1VmtX3Yqx9kP3m8YLm9ozhixDdXlm3yF6O
	 XooW8vX++TQu3ycaJhE1cLK1AFMNZXSX+Fy1Xzi91jroYmnIYzC90AwbpQMSyE3MR2
	 ugZlO4OjRK+zE0YPp93l+jpskR4AeEFIl/Puu44c/wx20aTBtRaWAqPKwdcordb2zU
	 X8sqDzFbNZOzhW8y+Ozc84OV9fvgsson4T/UyGLFGfQd8pV3yX+l7cGDu4xxFGnlU5
	 ZgYGiO9STYyJtmwlb/Clf0YCVOphv3fzNVaqlrrlNHY9cLYXRnZM/iXmjyBZHJkiDI
	 ztLgoKg0GdjdR0nVOmYLrxWkzyBD8sjB5ii+droT+u7COxzVzAu/kd3BuxeGG0EZ2s
	 76Vlj07q0xzxJ8XebvNEgG0OAKSiQ127OevEUVmDmwciR1Zyi9Yvj8MuptRcu6BIRg
	 Z6OINRAqcwISQmU2iczm+fXs+hJGStjiclFOZdm4v/DUCT91loFQVPZQqvDeCq9bqe
	 KW84r2gBYD9/K/55+HO73H5+AegzmbHHlxVda3WtZfKI5tay8SeOt5TxUMI8H3V0st
	 ZjqT83DzvwSUyH2NMtPIsZ8CmqCyOdLSgU6kLH4w4DlAhWcwT1nfqs+B4JlseXIcmY
	 6hn3kCRJD+oqZdbs9JiuViO4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 9F81240E0239;
	Wed, 30 Dec 2026 01:42:23 +0000 (UTC)
Date: Tue, 29 Dec 2026 17:42:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
	Jonathan Cameron <jic23@kernel.org>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jakub Kicinski <kuba@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alex Williamson <alex@shazbot.org>, Vinod Koul <vkoul@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Takashi Iwai <tiwai@suse.de>, Sanyog Kale <sanyog.r.kale@intel.com>,
	Timur Tabi <timur@freescale.com>,
	Rijo Thomas <Rijo-john.Thomas@amd.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Alper Ak <alperyasinak1@gmail.com>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel v2 4/5] crypto/ccp/tio: Let KVM create and destroy
 the SEV-TIO host TSM
Message-ID: <20261230014220.GCazRhfMocNnzYbf13@fat_crate.local>
References: <20261230013037.2314048-1-aik@amd.com>
 <20261230013037.2314048-5-aik@amd.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230013037.2314048-5-aik@amd.com>

On Wed, Dec 30, 2026 at 12:30:36PM +1100, Alexey Kardashevskiy wrote:
> diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
> index c7ea9845351e3..e86a4fba7cff1 100644
> --- a/arch/x86/include/asm/sev.h
> +++ b/arch/x86/include/asm/sev.h
> @@ -687,4 +687,13 @@ static inline void snp_enable_rmpopt(void) {}
>  static inline void snp_shutdown(void) {}
>  #endif
>  
> +#if IS_ENABLED(CONFIG_PCI_TSM) && IS_ENABLED(CONFIG_CRYPTO_DEV_SP_PSP)
> +/* Exported by ccp, called by KVM when SEV-SNP is initialized and before the PSP is shut down */
> +void sev_tio_host_init(void);
> +void sev_tio_host_uninit(void);
> +#else
> +static inline void sev_tio_host_init(void) { }
> +static inline void sev_tio_host_uninit(void) { }
> +#endif
> +
>  #endif

Those need to be in a sev-tio-<something> header which gets included by
whatever needs it.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
