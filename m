Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830096;
	b=KNpsyA3BWd2lIYdJPzzS2CjzmLqQ01wWQsgyE88Pkws5uMWZ3ItKebinc093GMDTvyR8
	 MOSzNZf5ZqPl1MjwhUCdQEfSvHujRVFyIBbXJQVU5ydtY+HT3AaIuJG5lQv5WyfhLOzHl
	 aaN/eiFm8KOrePUySwnoF0Kwq4ABMVLeDrcWL2b1MQv0uaJyFa5JHy3rEDCoXuGoDGl1T
	 Q5xJFIDRiGb+or20gJC16R+wTjuzWMO3yBARHloXPH/6GiBCw7Q8hjn8I+XiLyZKTuv0V
	 5HPghlUS9Kfk42A2hQlzjyjqhTS4bI74P8fE4Qeuad7pHRor/orvxyVrAqhup+hjdBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
	b=aKC03c99R7Ec2gw7CqiqAjKuWOoJKz6ymHUbA8quMcKhEvZPQl0vqtPlxhdMBPO4StU7
	 IVzwjrm03amSqMsB0wgyTRqbaypKmiR5Ulhjwf51MMYMJuPnibgj3gN2X+OAo5OQX16sf
	 Wl+4R5nslLWisvv0cziLsdBWHfr/wmENquma9GBt8V+1SQnzGftVul2GPRxWKKbODEOrv
	 w6r0ltw0+FZQ/jVjN1eYQ/BDE3bQd23LScWwjbQPqdfAwVkRgLIekJDEp9mFBcPGIwLHh
	 vg6oNVxhQr6xWsaOcwrBdxNwt/Hr3YmBZCgKb1BUX1ESu1rdOnF6tSOMEjgpIRbn5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PhoiqWnb;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5F6606A689
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5F6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PhoiqWnb
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94961d90b79so87663385a.3
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=PhoiqWnbWVlXNO4XQzLqTFvXegMjhe0lwjnJoIlzjCMH/hw2dHbZ9v0qINfMhcRx0k
         27ABPlWFQJd40fedCQE08XKQLh54PIBVijkBxs4tlKqgNTuG1zTshlJBRI3C3NgRm7GD
         AOTZa/DE2x1yMerWfwTrboaspm+t2IpcjZ6fA1S9C1LH//z8dNxQUnaYTfGtfqmJZryJ
         M0SdCblNJLsFqIDUEeEJAwu4DUEh0CZbqL7s8HcPZmx+2PzQ0ACavKoaSE82eryzX6AY
         ALj9usW9P2pDXN9z6OQGmWLNyH7dI6Zl0lwKwF/2N3X+Yl/VhBzltvhiKULmntUFmwrS
         9SUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=GHVTD0lfxsaxEm2GA2ZywVGPGDqHXHWsBWnsJzbH6F5FqBPLYV8W5u/2WpkvR2CR+P
         hSCzQDXg56ogWPGQdWmtSP/FF8fzs8EOTvh6MUSDUsKY/dASEOJFJsrSCvJm2wE7zJKC
         Nh2KL7rI/XuXq/4IB2gBVX9qDupAnAcYepk7csfPrk4GH/bTz0JSTpkJOW1nWauqxLko
         TgfvZ/flDKe6E0gSSl4sGVSJb7gmehHHzOFEQ9Y0hnVU/3G6UI2Fo1izkk+wsQcVKRCZ
         FZXUvyjT8fl3HhR/xkNUvy4jTauOx2wLL5GJHkxCiMcBMswjI8PRo6xIc9F25uncziVO
         WgWw==
X-Forwarded-Encrypted: i=1; AL+hErE8TF4QBvNtNVUO3Z35EAXDh1zYKUVOrtVE0d/w9SxZ6gGr5Ov1DJofhLlIf5CqfYuDj4LJXqm/u9kV@lists.linux.dev
X-Gm-Message-State: APuU4Z9tiWQBXAyucS9biyd5JPYboYhbCi62Bb8HJdSJV1YQjoe4LeD1
	vwszxZFaHN9NbjSWGT86FbzYpuEvUY1a/avU/dqwTkSdJ77W+cmbj/tQc8miyiUm4Q0=
X-Gm-Gg: AZFdTZfbPB/sUNBgFe8+bbB9uQRH8k+uZJiVjP0lfeL9+W1iQS70tpRuXnQTF7lC1Ut
	CgFqe1yMSCZlXOt3NsFjI6LuzGyH4gvmqVFHuMPDfU3FW9YSmsRLmXZ3vewcOekAMnpZXdGGWTn
	iCH1R+EilW5XfXF8Lf0ebLI9Ow+lPPOkUWO7OtE8hGa8R2S2aH6M0hG+EDEBlY+HpsmUUxMcr5D
	kqQEzXmsdiUf2cEoJX/wk5j9TIo81HRhsrK5eK6acZxBJIFHtTRVfD27QiWKkup5vc07muUS0VD
	hM8K3dVLhyJdja4Ja0QLxgMc6Gb0jSHoQbXoH5RZ4Zyq/PbW12rKYsolJA8141TunrXW5JlBNKz
	SaDvSGb2T+5qjC3s6JwdLTuTDqpMOStt5tiOodQokY7bSud/H2Aqw7wpfzHpzU/xHkI0HRhrNqP
	zW+pg80drlhg2RcrrnQn6ireSiXnaR0lIcHoRAX42O37BImAVyjPNOEu/LPF6deh8ORzTV51NRa
	q7HTaD7oGNCN4RXMoK+LmuKVE7sXtDZLuCRbwjPyNslop6SQW2P6YRUWEvqIoAo8XpEP4lGnx0E
	RrZuHpSYVF/P/UOjOUWSszYv/Sbb183ykxCAaQ7hUaVJCSc2+g5yugSpd//uapCzWK0U1U+7UaX
	pIWJYyMGx
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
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
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason
