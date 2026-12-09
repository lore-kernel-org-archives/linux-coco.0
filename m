Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829899;
	b=uFdC1BLRGXKo3FiZY3B3IdRC4IXljI/Ed4K9GJIKQyZ7JjIEl2MRw5oC+bxFDTmOwG63
	 hFFlZBHykSP/4+w+edi8w1xoYHIxZCGa7qPgJBRZK8RyHhISB5VH1cJlRMQ7KxUS4AQ83
	 8JB5pCyMCTjWnG/vXRHA+H93IsPtdubl4aOspcHB/m9L014G+ZKEwpcskxDRgGv6HYNl7
	 HytAOBqDeJWzAXDRzOytC8woQQ0eX8uQwT9+Io7htbtjOdx7DWdTlYhVj1UbRFTRCdR0b
	 HN4jdSkDHSgwEUi3o/WfhldsrtDi0aaaeYtiJ25uTQly2R+AQIh5/RtUpADsgA0CMxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
	b=xhmrMaxSaZb6qBp9YQsF8UDkR8FQFP7yhFxdIeVZRsYaRFEDnMp7SfN88Imgd9G87jqi
	 7z0w8OUtcQb3/k0cl3EtrHlEYN/pAgZi1CHcVr9yBZtAgv/wYhumvyO0YO3pCnT2XuG34
	 QOv7rUayJXztUsoJLaTlJ4ISkT6Y/23+/mlngotQFTccBJsk27pktgL9GICVEvsuQPHi4
	 7RzMH64/jIyO8rQvR8Ja6Ms9tOSGbh5G9TztCADuWv6zD4rFhUj6WChpn5d0XyK5K3d6A
	 QAFsrNOG3kETwN9vKTsjjcpR+/gBDqpy7yMFLndxJcpfHuLKFPRisUEnFxVE2aQVJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLkBSuBL;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3393C606A688
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3393C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLkBSuBL
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961ed97bcso130454785a.1
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 07:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=pLkBSuBLyNclzeyhQ37ydUn4UR0rPYuVsxr3ejSSilhA8NEMlwbRUZmelEMeHiNaFQ
         hrINd5iPbVQXsplvuIcQxCoLg/EFF0hDttc+v6xyzj6vPVv9c27DSsZDXGryT3RlxVkD
         zBWx00pgMMeq7zReeF9Ak4n4iZDkj9QiYuP7i76vCK8N2K5l+S62Oekzx9qe+hK0PMHJ
         tZTI/PWmtJ04zrRfg47yLKMDprNn2jVATCr7pzLzibA9Dlol7mbSMaTuXwWCvHEqEYqv
         v8eLOMTahtNHkdmaXKOcgETVVIZJBTFZj1exysUPjDdJqkhrQwJGmsZlR41HIar9P6zL
         3nFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=qX2r6HnOCNBJfRM5raAl6hs4247+pLBNGaNOwms+spwYrO+beE8OzilxbTP2Rvw2Mi
         XhO6YQ3PazwjVAXRMz6kbGsgwD6f4O5wBvGsEuktxFhFtYWvbIrhEA3zB+QWnupV6pg7
         IV2K0De67ba9pKkYlgxL4+HaiIv1go71ZPx4SXRBQdoG2j2uIDc92kTVSMFi5xkOMQK/
         K9rlLzIyGhhmXuxwFhZFn+EJDhQzax9VKGpu3zvoJWkj2O8uNWTygmy2wHAFMx+tQirK
         A1D+Epz8WaxuYmIxVUUVxoMJbdBZA3jVmxXvvcmhWVD+b8ZKs7wDFlAOWUdP8hbm3SxH
         X43Q==
X-Forwarded-Encrypted: i=1; AL+hErHz2gEeZZsJc9p9foiE9fSp6O5SEdcLSpYo99SQQVgYwBbQkmZfPuou1QRLQ+MG5Nqy8q16gn3Utpwq@lists.linux.dev
X-Gm-Message-State: APuU4Z883AzYSmjjuwWuJ+TRgFLmMlPlEIV0SazeIT5R3ZM38PwTMdCm
	JbyOdW0p0RDUsENqk92ZfkqmlEgb204hwQop/+O9/0xGxT9/7DqVY2+sfMSwDgCrlyg=
X-Gm-Gg: AZFdTZduAN3gPWKRxqZntZq58moK+E1PCPAjkWOP1WlKhr1zC00mne0sg6JEkN0SRYm
	cLeMQ3HoI2z6Dqd+TPyDG2coWSzTQ30RuMkl2iBk6NTGc7rgBXA86mCwmpN7aldoKZg++hOKai8
	pSyRhAOUtfjjY9yAQknsvdankr3lYRlN3zF41LQ8yNrMGQq6Vqj0DS85JUUfbE3Y6/ZdFCVvfhr
	LGQ1Z4P85iH/DdkqPhnkivVbbK+6kL5QM1wQLd7RiBoocAE1PGnXlEgsDZzUYk9mCs9Ob918tCC
	/2gHnNsGBBnDivPcYYYZUL7xrI+NBLg7IOUXVucxf8z3+fNhBwMEOeYJiikJUEJy3vbHdI3kMnq
	LExtkFcbPTnSGXspWhc99O80ScuJXI7xASHDVeCSi+whHvx6kBbiZRcOAolUnUm0fmC+lKrx1eh
	m2QLYQYShti9jcBigarBZYlo6SRokosuLc0LJW0L374LRGSKUXe+2paKFhyTefMr1oiE/hAa8Kh
	8/tFPxSbAKwU6Ad8+XA7EoUtH/CM6Q8bWP9bEb726PRklgOvzdJ/GVKuJb0eQzxP59zgJZt+dEH
	GuvzaEr7gfyEN7Z9XqCDgsWeUGq+ze/rGpTvl0y+ok0bR/ke2VGvjtyzQGnHN4nfFQSSgKObk07
	qIN8ZbAp9
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason
