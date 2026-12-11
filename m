Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992991;
	b=qkjKOcm0pDEzX91XwGcwmD6ACzMecM1OEkz3To4embLvaVuEQn7xAYkW6gU1GcNQTxU5
	 7VVPC54Vl+x7iOlXXPW8aW9xGfARTyL10gyU7bnjcpzRkCSMjFLI1KGux6ShufU6PrADh
	 IIpQ2Q+j0kIyLlFc7AtOhmcnspkvDgeBhbZqN7UUZuPzqCoYCokf6V9e9DuYFp6Oasfh4
	 qH9Qn0YE6lHDnW0O9f6z/IEW4/BsGEC/J8hRRfm5BAI7MvuuIKsuccGNiBLPJpQbbeBrd
	 S6oC3OoKvSBNiH3XcOgrUmKs/onF3+eKYLnTWpdDbwawQqXYHElHR+RW3QEKJhLLV2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992991;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3qv9bkId8EQcM20wI88s6Zi1yuz1O6SD1CLXbO6uSWw=;
	b=Aajf9fBjAIa2/AGqYKBvyQhJhYnPLT+d+s177Tl6+tZ3Y6oOG+enMsH75TWYDyy2O7TJ
	 lBOoI7unxvjrHM0XE1qfi7iIrjsh9a9COsQ+SgxAAeTuUFCoD/Qv08Ku0pOCMu3IBWkWX
	 DCHQQ/Y1zWHwGWEOrs13aTYFommES5Qk/3spEtd+5vzbUbed5eatYzTtVEHv4g0dvkA1s
	 T8wGdBBYoa7js4M/2xtp+AQAwzaZeEtFXfwKPWi12OCeSL8pVm5PfRajqP/jaQHav+rVm
	 2vDCWyatLYxzbB4cin+S3+hxcbjEDGDYRVpeWy340yOq1zW2eBMtg651GwU6LHZVhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=(null) smtp.mailfrom=hallyn.com;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21AD606A325
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 12:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id AF1E8697; Fri, 11 Dec 2026 06:43:01 -0600 (CST)
Date: Fri, 11 Dec 2026 06:43:01 -0600
From: "Serge E. Hallyn (AMD)" <sergeh@kernel.org>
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
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
	Jiri Pirko <jiri@resnulli.us>,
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
Subject: Re: [PATCH kernel 2/4] crypto/ccp/tio: Do not ask the TIO code for
 the SEV-TIO command lengths
Message-ID: <axvv1XmLo+r+1qZo@hallyn.com>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-3-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-3-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:11PM +1100, Alexey Kardashevskiy wrote:
> sev_cmd_buffer_len() asks sev_tio_cmd_buffer_len() for the size of the
> command buffer of every command it does not know, which makes ccp depend
> on the TSM code and its list of commands.
> 
> SEV-TIO commands start with the length of the command buffer so take it
> from there. This is done only for the SEV-TIO commands, i.e. up to the

Oh, that's scary :) , so

> new SEV_CMD_TIO_MAX, as the commands which may be added later are not
> necessarily SEV-TIO ones and may have no parameters or length. The rest is
> treated as having no parameters, as before.
> 
> Since the length now comes from the caller, make sure it fits the command
> buffer page. Remove sev_tio_cmd_buffer_len().
> 
> SEV_CMD_TIO_MAX is added before SEV_CMD_MAX which stays the last one.
> 
> Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
> ---
>  drivers/crypto/ccp/sev-dev.h     |  1 -
>  include/linux/psp-sev.h          |  1 +
>  drivers/crypto/ccp/sev-dev-tio.c | 13 -------------
>  drivers/crypto/ccp/sev-dev.c     | 15 +++++++++++----
>  4 files changed, 12 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
> index affeacb154537..7e288c499a270 100644
> --- a/drivers/crypto/ccp/sev-dev.h
> +++ b/drivers/crypto/ccp/sev-dev.h
> @@ -79,6 +79,5 @@ void snp_free_hv_fixed_pages(struct page *page);
>  
>  void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page);
>  void sev_tsm_uninit(struct sev_device *sev);
> -int sev_tio_cmd_buffer_len(int cmd);
>  
>  #endif /* __SEV_DEV_H */
> diff --git a/include/linux/psp-sev.h b/include/linux/psp-sev.h
> index fab62228f9817..4f8060931517c 100644
> --- a/include/linux/psp-sev.h
> +++ b/include/linux/psp-sev.h
> @@ -150,6 +150,7 @@ enum sev_cmd {
>  	SEV_CMD_TIO_DEV_RECLAIM		= 0x0D3,
>  	SEV_CMD_TIO_DEV_CONNECT		= 0x0D4,
>  	SEV_CMD_TIO_DEV_DISCONNECT	= 0x0D5,
> +	SEV_CMD_TIO_MAX = SEV_CMD_TIO_DEV_DISCONNECT,
>  	SEV_CMD_MAX,
>  };
>  
> diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
> index a424fc4a9e9e7..c8c00e4acc1a0 100644
> --- a/drivers/crypto/ccp/sev-dev-tio.c
> +++ b/drivers/crypto/ccp/sev-dev-tio.c
> @@ -847,16 +847,3 @@ int sev_tio_dev_disconnect(struct tsm_dsm_tio *dev_data, bool force)
>  	return sev_tio_do_cmd(SEV_CMD_TIO_DEV_DISCONNECT, &dc, sizeof(dc),
>  			      &dev_data->psp_ret, dev_data);
>  }
> -
> -int sev_tio_cmd_buffer_len(int cmd)
> -{
> -	switch (cmd) {
> -	case SEV_CMD_TIO_STATUS:		return sizeof(struct sev_data_tio_status);
> -	case SEV_CMD_TIO_INIT:			return sizeof(struct sev_data_tio_init);
> -	case SEV_CMD_TIO_DEV_CREATE:		return sizeof(struct sev_data_tio_dev_create);
> -	case SEV_CMD_TIO_DEV_RECLAIM:		return sizeof(struct sev_data_tio_dev_reclaim);
> -	case SEV_CMD_TIO_DEV_CONNECT:		return sizeof(struct sev_data_tio_dev_connect);
> -	case SEV_CMD_TIO_DEV_DISCONNECT:	return sizeof(struct sev_data_tio_dev_disconnect);
> -	default:				return 0;
> -	}
> -}
> diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
> index 06f09d4dfe21a..07dc237bcdabc 100644
> --- a/drivers/crypto/ccp/sev-dev.c
> +++ b/drivers/crypto/ccp/sev-dev.c
> @@ -200,7 +200,7 @@ static int sev_wait_cmd_ioc(struct sev_device *sev,
>  	return 0;
>  }
>  
> -static int sev_cmd_buffer_len(int cmd)
> +static int sev_cmd_buffer_len(int cmd, void *data)
>  {
>  	switch (cmd) {
>  	case SEV_CMD_INIT:			return sizeof(struct sev_data_init);
> @@ -253,7 +253,14 @@ static int sev_cmd_buffer_len(int cmd)
>  	case SEV_CMD_SNP_COMMIT:		return sizeof(struct sev_data_snp_commit);
>  	case SEV_CMD_SNP_FEATURE_INFO:		return sizeof(struct sev_data_snp_feature_info);
>  	case SEV_CMD_SNP_VLEK_LOAD:		return sizeof(struct sev_user_data_snp_vlek_load);
> -	default:				return sev_tio_cmd_buffer_len(cmd);
> +	default:
> +		/*
> +		 * SEV-TIO commands start with the length of the command buffer,
> +		 * other commands which are not listed above have no parameters.
> +		 */
> +		if (cmd >= SEV_CMD_TIO_STATUS && cmd <= SEV_CMD_TIO_MAX)
> +			return data ? *(u32 *)data : 0;

I could be missing it, but you don't seem to be checking it here, and,

> +		return 0;
>  	}
>  
>  	return 0;
> @@ -863,8 +870,8 @@ int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
>  
>  	sev = psp->sev_data;
>  
> -	buf_len = sev_cmd_buffer_len(cmd);
> -	if (WARN_ON_ONCE(!data != !buf_len))
> +	buf_len = sev_cmd_buffer_len(cmd, data);
> +	if (WARN_ON_ONCE(!data != !buf_len || buf_len > PAGE_SIZE))

here you don't look for buf_len, which is a signed int, < 0.  So caller could
pass -1?  Is the caller trusted?

>  		return -EINVAL;
>  
>  	/*
> -- 
> 2.55.0
> 
