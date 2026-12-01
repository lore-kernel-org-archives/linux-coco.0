Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132056;
	b=lbICuFNRLePLxIHDRRnQo35AiyB3NPGH5z/2gfHtQrgzWO0UVESoZRy9LVboxQ/zQ4/d
	 0wgOJJHbjPcv/JDn2+99AznAS7rvE/A5/nhqneqGODmTS0BXOeXEck+4ZFJlc0nF61KUZ
	 RMSd5Yjp9z3KB9ERnXJXweW7kQeZ1M3GfBUm593vfezsQtGNEuyaaV9ueK4YVS6neb4Kv
	 8JXjH0pPJ7T3JzLjkDGDcdRH9uTSCwppf/uSCRlTaaWC/xEwTxgx7c0sKvHe1u0DB0tHD
	 E2GgRrVpNnWvw+aRERawt25MCI3/diFeKfUlPwW0tlm2iqxbmOgmx/MK16QcZ31P18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
	b=bc8+TY74lNJu32/A8mEHBFyOCzLaDsoIe0DsBPKjXkdYogfvaXQfAjJN5ppv2JuvUwe+
	 +Ey8AndvY6cNeYpsHh8ergZJmn1mxPo01jjSFuzzdckkPfHmHqLVbauonUVoLYmmKXukA
	 MVP4dEvyUSYS7rFrk5zRsRFmXcDcTxoVfOvQ6ECJ2et7PeZNMbNtEaM+TqW+UFgOOrV4c
	 vvvf1qfP8IhG3K4ekz2X7hx1jtyEt99YONNc10BzOiZ0YuP65bvpOByGpMXImEf59/wD/
	 xnZTPKz6qFZjmXoMeLTkOm1VbK/7ynvqtGnZk3pFzSDGQCcW8Y77p1wKdm8+PueOxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HbqPmFBz;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCDB606A330
	for <linux-coco@lists.linux.dev>; Tue,  1 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCDB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HbqPmFBz
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92107df3f13so111037376d6.3
        for <linux-coco@lists.linux.dev>; Tue, 01 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796132054; x=1796736854; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=HbqPmFBzua10vvgQ0lmiq/A8Pz7sNsVh4FnxZfChLMJUCuPtdNwlAXn4JtdXhVqETx
         5WV+kfbLfkXvkYfkO4zg91AT3LfIatqnN1o0gx7IqfuGth4PorW5IdegWMUAqRzxAW42
         0BO0WI0QZ0zXoB8dlfHjK0LrJUPeKEp1fpvzUMMcS0r/DW9OJMK01ws0/boFoCzLjZcX
         2Z3KJKtzhV+yI01KUUZR0ldGsYH6oPhwANRPdnOIubc0fi8D+8mi4rNwllHRDKvELqX7
         O+W0y0K7/aUXASHuc2XpoLhwkAQJNuA0pH82hfAmG67scKFruaBPrHQsQ+kcJzqmuZi8
         wGiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132054; x=1796736854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=kfbEky7mQDWIzvwdl7xcUVHcfNpMD9P3NwxLdc1wjlY8kvfhB51A9TgRpYxbBK8tLt
         rfVUb2588PEYzmUWBe0rDMBGCTpuGZv70e7mYzBnhvx7qAAg0GTpZQpNc0Cq4nvepH1w
         sjDwQbyMJ/ukndZCqcYEeELIYjtVAEYeLdRkgRC0vaNJ2UyJPkWFhZqS/o55QadY12iW
         2EbNg+tQjTa3A1runNTNNP+Cxq0btYE7FRDs8gJxPaIrjMO8aH8dxqE39rhpdl4InCvS
         OQxKrhRrdvHFXT+0jx5C7/SYJaEQ8Qz5lbojG//nt/DmZNRY2bNuJGyrW0O1Slg+dPO4
         2T2A==
X-Forwarded-Encrypted: i=1; AL+hErE3myBhHhgogNeKuytzwTAy8q9oEUvaaf4EL2KOojVWmWiUEQdGHWAUeRpnTubnkCcpf9yB76KZmA+9@lists.linux.dev
X-Gm-Message-State: APuU4Z/aStp/vZCdewIkq4oj8804SDBYZgBCxHODa1pBsREUC2y5Z+4m
	yEiR8DSc9jRMa0/4XTm0I0euSXvawywZ/k7purKQVZBn+G/Z40TVTQNnGJmNts8Jwz8=
X-Gm-Gg: AZFdTZfRn5ckSzjzlbN2YpnJKjoII9E3GEA+ryklSH6ruSaVdQnOwdPWe+LfeHZYgji
	+9ZphGCn0lydbBDx9/emK0DDg2J6i1StKm7zso8olWTpNbzvZ7hmoA8Ou3erTsHvLRw16BYpmL/
	SD9rGDWccLEZnwCbfHhJk1dbB5kBsAdGWRzxDlIyxOIoHScQWXs8HnGQpHEFrxQcgcbXNe3VMbc
	ue63qVIBpIRh2tBzNfsfiUHeRnKKEmAusYA+eKJSVIm8YF9rMfFFLFAwBtpedH467bj/d7CypOj
	wSKwnEt54vbKVkiTcvSpHMs8nDHYJNZX5ss1s0FPj69X0Gx+0r8e+Yh6Uty1sD1dgRiVcp4/owF
	Zn2VXFESzLXhZnr/o8do2IvfA1O5SjIOsgWF29a6/jdZ1G+8H33x5Zg+CMkBph519yEyMWpkirr
	XcprKM505aX/LRF2CKo0XXqKqdIy9WDjQqJNah4/EOXcmBzsbPpUMLeAPzowYvwiIXZ0qFxuLeD
	NOc4Xq4Rnb5op3zf7gtQiRg2m5OPTxC1e9XOIBpw4YH6dkLN/YwY7eh3oQjq3gX30doQJQL2N+y
	pG135A==
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr694628096d6.27.1796132053820;
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm325769616d6.32.2026.12.01.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNzo-00000000ogh-3PxO;
	Tue, 01 Dec 2026 09:34:12 -0400
Date: Tue, 1 Dec 2026 09:34:12 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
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
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev
Subject: Re: [PATCH v1 02/10] coco: tsm: Register the TSM class before device
 drivers
Message-ID: <20261201133412.GF1856591@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-3-aneesh.kumar@kernel.org>
 <20261123152903.GG179082@ziepe.ca>
 <9f92f7ed-5198-45aa-9cef-515ccbf98398@amd.com>
 <20261124170754.GB114530@ziepe.ca>
 <17ee3598-9cc3-45d8-b068-31fafa06268a@amd.com>
 <20261125141722.GB246011@ziepe.ca>
 <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>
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
In-Reply-To: <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>

On Tue, Dec 01, 2026 at 12:45:37PM +1100, Alexey Kardashevskiy wrote:

> PCI_TSM is built in (drivers/pci/tsm.c) and is using the
> drivers/virt/coco/tsm-core.c's exports (in C terms, these are not
> even EXPORT_SYMBOL_GPL) - tsm_get, tsm_trylock_registration.

Yuk. I think this will need a look too :(

Jason
