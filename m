Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821233;
	b=V2IZ7oxZaT4M3VMFe84Jw6MqsdNf7uOtfERuo5Rxyv80WEwEZJsX+xKb0dsL8vVo7ivc
	 IhQZaLL9tJlxtGAjFOJe7cB/ruH/934Vyu1kkrTslEcGsGMk2i1Z4UXaLSTaE/Y3u4gdB
	 gIEKV0kqvYAYQNjvnr2YJSn/AMmEZ0MLVM7PvuotlSviq4sgxlUZaVOlghNF8uVzV79dZ
	 y6EIwlpN8Sx3093GJ7GlWNyRWKUUxvI9p3wxl6bKMEf9o+Bxzs5tUQYMw/VUOToCWkCFd
	 bGBfcbJ0TmuJ8hDEUos5lou2k6sVnIEW66a80zBzq9hzGX2/WhAsAUcYob/eeKieDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
	b=LfGMcVF+NIP3F4Vgx8qMoOrfcoUg0a1JaAkXL3HgJLYyet41svX1wAMaYQo9dGXOLZmE
	 wfQLpIZe1my/r0bN1XAo/GKkcg1MBLk3tJapkFIGYhUM+PZ26Ewk7UUNhqadIbSct+xhR
	 qmaRaSeQroVFbh7DYmw72V8RgO7e8J8l6AFVdArNV4yajA+giRUzvs7lNPo4h3s+o5mPQ
	 QI7cbtIsk2/ECO+ifJ2IWcd4fw/aA2RgkLaLwubnUTjYII+vsfENgZG9qp6Y87bJMGgaJ
	 Q6UzcSD263wOZmhAld/10uYl3UpCD+K4us4H8TBFEfUB0UMEJkEtaDNZeJEWAst2nGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CJuIPh5A;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6391606A33E
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6391606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CJuIPh5A
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e297d7a51so4960191cf.0
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796821226; x=1797426026; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=CJuIPh5AcYOGEKbFDFfEyer9WyrkPTLtBSbyKcwPAxNwuIhabAW7ycKh4xG8b4yeqF
         fxR8quzI7s7qfDtJ1s1zX+v4OYE09suwYLxbswofA8FXa0jxFhmtkMhayKWNXMmgXHmb
         CYXKxyrK1dVQ050WVD+W5GHb7EYWjGSqmW3rTv44qDtxCsXQDjHEnOf/S3ugNhlmtzk2
         v2Z6tF6aaAxuKozHNhJk8OxtvSL9tOJOj6HaYeuiLrtLVIOmNFGtGIDGvfV9UJq9DeAX
         FEPui8agoioIj+s1YnyweQLTJDYhLcRfUVSzbH0EDYccDlDVQqNx5YHk58XkrUFyQKjT
         L8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821226; x=1797426026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=sKxbqAzAv41I8xucPgB/8UX0FIMTlZSEIVXlRyFSd7NyPqNG3QkHXC+amwjxQaGvcz
         0fvY6hQsz57WB3Z3HYP+NNXqdURLuqWHzTjYmwm7FEianE2N2dIdeOmziDSRLd6XOr7a
         wi82diNQhJHimo5dWMcg0JGUSZfxnYhN67SMS6WGelpe/7zN4kPws8QfUuWX4z9iygsG
         pkcZo7eMx2i0L5fffDBeSaevtTCjwKKuUXKHC4V+XktEyQo8qdp8bSw66j+eDeRfuA2N
         sAFZJXsLbWEnitpYDuO842f4yS5yTK5pjHMN4Qrx/eLuyfnJIEQ5AS20t6I2jyOnxQh0
         V/8g==
X-Forwarded-Encrypted: i=1; AL+hErHRXnIqCbjVHthG1+uz9TErpzHwy1TSsQF5MbR4Runo4ZFaCGRsW+lQzXAyRI5ntkZ/iBMxfe2PmBiY@lists.linux.dev
X-Gm-Message-State: AB4q+uFWjHeNjuFsbKrpYlbPMMUIVab5gGoaeZh3okgH37VXsN5dEACQ
	DHLKcVYebb65nJh8V8Q4vwbTjx8AemnQE83wVv44SzrSKGANrebrH8M3w3TyW4F/Xzg=
X-Gm-Gg: AZFdTZdQ9wr8CSc3mvVTJLacm2AT0HlS9vAa8n2P5T57pKYxnJCKPTv965C3p1JGtwV
	6nujjQJp7o7W7ikKO4uPpEJPIEgyevWGaf2xZHzCbQfnNM5me8D8FvfkrS5wjq4FdZUk6t2PVFG
	tgIOmjKVh23aCjM9AMITqJjpnW8o06Dm0SYUHVGFzB4z3QLX/y1LrMrdN5YIvvN14pkcblBvd8r
	kfOXIJGNWT5SmtJRGFflQu404Zq/AsqAhfLwBXmQEVyF7+UbEbv3szRobFdhISY+5Yl6T1R9SDi
	P1C01DAyGt/utdz2W+4lSiDdyjytuoe6L+gwErAnMHzLqAPrpMG4s6DItEzdmeKuetdMLrxcMK5
	UC2JgEP2LBVZ60JCaiyTl5TJqwIul2RF2C7Qh4UdeJZ6Z+vSoJN/7zSDxVcZLeI/BzDxidBrF44
	iMnlXrr8rfbpeOVFyOjlpwDWdaQlohGK5gjQECN8qASQa1Wqqk2hTP2479KBvSmLhKcZWQA99yg
	UfC2G2sfLChqrMVWKV8ZyiotzOWZsWrwLs6eeivlQsJyDQLXtEXdktUn2LSWs5sfy+9NjuXsGD0
	dOG0/8T4+gedcg/4L1tLQ8B5dIy5nWjJ9gBZ7zUDmcmG/Ve9B49zUihbNbfvf7o8UUqrag==
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id d75a77b69052e-55e7d8cac11mr41223371cf.5.1796821226447;
        Wed, 09 Dec 2026 05:00:26 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c469b40sm20824201cf.18.2026.12.09.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHHV-00000006qeA-0A7J;
	Wed, 09 Dec 2026 09:00:25 -0400
Date: Wed, 9 Dec 2026 09:00:25 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261209130025.GB1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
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
In-Reply-To: <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>

On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > It is not multiple devices, nor is it locking "in flight" it is you
> > cannot disturb the VM's context from the host.
> > 
> > The host cannot fetch measurements while a VM is running if that fetch
> > will cause the VM state to be mutated. Very simple statement.
> 
> I get the statement. And the state is "digests". What I miss is how
> the host can mutate the state to corrupt the guest. I am missing
> some assumptions here or I badly misunderstand the specs.

Guest triggers a collection
Host triggers a collection
Guest read digests

Guest finds digest == host collection, fails. Guest is now corrupted
and may panic because it looks like the hypervisor is attacking it.

> The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees
> the guest's nonce. The host sees the nonce from the guest and
> figures out that it is not the nonce which it used for the last
> measurements fetch (for another guest or for itself) from the PF via
> the PSP. So the host fetches the measurements again, with the guest
> nonce, this operation updates the digests in the PSP and the
> TIO_MSG_TDI_INFO response.

No way, the device is free to change its measurements on every fetch,
you can't guarentee the digests will match like this.

You must block host measurements once the guest can view the digests,
or provide an API for the host to do a collection without updating the
digests.

Jason
