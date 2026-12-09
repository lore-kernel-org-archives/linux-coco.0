Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828314;
	b=JZasP2nZAdihCKIKmztSVKbwna0jOpuSMpYPpe91yJiouK48uimixv3KK879htue6ycw
	 25+yclbM967ut0Vuf2vn+1N86xxl/uINerNBUyxhtRrva64F+YL4I8xfdujVYmozJiOJ/
	 XxrH5YMuEKWj12xWV+vA9ja/WO9LXGIahBb3mzg/EB3gqMXbGIkGqA6+Mivzb2F4RASAp
	 H9AvuQOYpl7BjfnTObcBZm6j8ojRgDKg2SEza926hXF/t9+/TL1p18k3gK4Q/PYfvNgeA
	 d6c8HLkpde3p0tU+XssbNYE2Y/cOEpUSzcq+tqikJ3guIIqhmmJC4LgTdQF09JTQUOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
	b=eJ4cJddWhMjUSCS7U6JcYjXZ8nfAS39WlS+tzJ9IGfBM5j88aeD09n2/QoFCvIgxS2TW
	 hhjERDE6AlDg1q4eUdIYEYeXAZl3Tf5XkhnHTxO/HxuoK0I2kizX7YsjqSDZL7lFvVnbA
	 xUeziUwtI+ByO8TuH9h1eTja1b/OiubYTx4KJZmSLhdzy6HmHYNTGP/D41eoe3uyJv81V
	 p3Sb1YPOYQRunb6FpRxlQ6mcBw0qpcMQURRiG7+oXdm0foe6dm55DjgIj1gNPRuUSgcNx
	 vf36ISLsh3h+IChZlevDyhwpY3CGaab9VHVTzxMBLCpcMzcuzfwabA8SML/5HOBqmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cDcQs+d4;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D23606A334
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D23606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cDcQs+d4
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94961bfe1a0so75913985a.3
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=cDcQs+d4qFFVVqf0N/hhNaQWxN1+BnodlUtrmenD6C7wgLuyFYgI7DUvRsgTZIQNjk
         ubpQdl/jUJsTAOjI/0CFBu24sCcMVPtRALuZrC12Wif5Ea8/JY+RhJmfjA9n4YqRlhJW
         tF3Gx2WG/3W27OQEqCHa+MVBMqmbJSLXBXkHg7Kmzo5RUmyc/f4uJTTnYd+6VLsltWI0
         VQCLFUuo0+DjZVDqMSI8ughqSFzGD6RNxX+xCquYhQ6oQoUYzx4DSdClR5Q1pvp9lxsW
         hRlBcRvHYnJ7HeaPpBNQocnH8O6wnYEkhKmJmMWXuizxrXhwuZtEM2xLdg2WZSeWUDPb
         MeoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=NTS20g2vTujWqL4dZfJYuIAGASDMjfm1K8H8J8hA6/kyX5pOArq6jflkXQgCGOg66c
         WbNwxVyQphrdDhrO8ZBqHjiykDGNpBGnXg/muwo+hanuj5wbeMORymp9dmVLZEG+/fGF
         4ycvpCh1etU5JNvgctiKl6cLxnjS8Ib1LTowfsPtBom8dcVQP4a1koTTHv2n2x5CprFw
         v/EaqekEtro2U6OpbmDEZMdl6omgo25lYrPOVj8oiVCuwBn7HErsZc7BHsXYJ3AjFVop
         x49hrCGHpYqf1OMj9SyGB7jzwKx4Mo8psotMp9X53KP6Xl5jcDYBCUns1F7C8tDR8UBa
         75sA==
X-Forwarded-Encrypted: i=1; AL+hErHyCvXt1+a0hsEGhkrqZ8uDp4OL3zSG0vgRsEOBUYSqqSWJ6aCB9VqVM8qrhTaqv0cLNW/hrXIGOn3O@lists.linux.dev
X-Gm-Message-State: APuU4Z9WhSZH3EflKJglGlrVARBPUHGksvYBtrhb6BIKb5Q/pl1BhBNX
	lKTKuSU6kH8iKNfChDNjH7wPJXNCmYmqdkayjhuiZlcvNT34PTIxztWsKpl+2jN+gug=
X-Gm-Gg: AZFdTZeq6RjZP6W12XPoPVIE14oYHffzBzV5ut14fIJscYwdFkug0fq+Ekzm5SqmZ1B
	E85LtcGWW5D+Num/abEi1ddkRd8WV29Au93LE1cuGlKaSB8CZKurU/LLd2DpBhGZ/y9vIG2PlMK
	uHZjToWBjybkQF+aFcO/BUivlarmFwXM1Z4AZwlu5xVQajrWIwDryYZjRVoWHZJbZyrcbwRlAIe
	8KSM65XpOcbSNwPJkVAoz/7Ez71Or7PIhAtSQAOfpd4+tYLbjntlQ4EN5Jq14uP7U7MUNEt6Rgw
	4QFlrvvAxgc8LdOGU0qiDkLCVvzD12uWPzzuSQJz7WZO36qJ5QFkqii4Ult49ZuJYUH73pv6Miv
	zIaXF67D3QcmiVVOMHi2TQesfaa6ktpScEF+Bgd6/TWSJidy8h4l1pyagrt75QrEV919dMCZOEj
	lU160MNNaeqaoh/nxg0PNLaZ6dbmfhLQ3jT2YuVvnKws+JEYI3MdpQo3Z7a/5mgIaSs0xlNQ2i1
	G/3egisTidPyBdPSzrHrETMHqUfuq4Hd9B8/FreOwxE/nfg4KI2OkN3gbLF+CI5E/GbKCaZRwmo
	+ZiR+CSCoMTk1zSjBL0zAM/cBlvwnfF2LDuQpHB6noB4uOy/qfYhNeZgo9z1rjjz0SVogG9CNSQ
	h83NaGgcA3Pm4YJ84P0XQ/lq0bTEZog==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason
