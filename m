Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313676;
	b=aGYXA14g4+sL5s7o93LSYDrjMSQL+swGuIjOr6CGf4hJYmFLmhvuTfyTlHb7HV2G5n3v
	 pghXTVDZjINZ45NKoNycGJPXqXMJp0y0ToSCNzN3m1+HRWP45GOFK9T2Tc3cKVGAY2aUt
	 /k9FlDMfgHGoZgQcfvL0tgxorwKXkoX4dAyQQ/fyItUEGECcNRNZ36u+ZFLWWECSVBl6O
	 alhydVj4xqNGEjWpiRO/O0VdlZzv6GwPPwA82CX959nD7GMe8uZyUrA2x0/yxVT0UTcCF
	 WXW1TPbrC+k+E8KB7v1/xYrs3MyoyX3E7ENrzBCM/YS2kwXh01D8ijjRMqdcIi6dqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
	b=qMXK7aSrjr8sEZM3llZkzYdufPYyFNb7n9446VhNozy78LXKXInGV+ORFTZd+Z2s79KH
	 S6KfP6S0XYJCHuaTjTDGGR11ks1ae8MlSlft1lHqPNL7N1bVilyCtb54ZeyvytZVY3ELt
	 mjQdcwPaCuNs8n+lGqu1m5FtyKpQ64PutRaDT2wgbVWTsQSMtjsVv+707THpQj3P8UnEL
	 inIbqjBgTp4eyTtAZCkutVE3v1NH4zKeliYtVsb0nHIQh95y/c/RkKud9FMnmdk+Oom3p
	 VSBK0isDxZXelCoWQ4LmR8AExrRjSwqnRwR39hGfNOa1+t24T3JciZF3/bZlE8DM0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BQJFpF3q;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D27606A32D
	for <linux-coco@lists.linux.dev>; Thu,  3 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BQJFpF3q
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-844a8bf7e25so10243a34.1
        for <linux-coco@lists.linux.dev>; Thu, 03 Dec 2026 08:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313675; x=1796918475; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
        b=BQJFpF3q1h2LESOeqtQRz3yBssA8T24v3uJOp1hOe3+cVjURzDi3QP2nyf7rhU//jC
         LFaU7pu2+mJzZHqMnF5rRJyHTDXGmWZ+s5VloAOhDsgtfo/CwUG5CfPV6tCYkRfLh1tg
         SegC3WRap4QKIYkvlFHTfMxY3IG/gzMfS3rsApfgLNW6y9JHlsDlD8Uta+9wPof09xQm
         y0gk5H1qSWA2c3OgdZmnjswnme55H9zo2sy6o2aO/7ca5qx6vlN2RQpc5EC3pxpm0PgF
         cYbngGcMqZj05+JmckKjdRUs27N3kGK/MQkWJ0EjdR1k5kWugN8cIAC62qBzrbmRau8a
         6gag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313675; x=1796918475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
        b=VuJvH/BB4P4kHGSS9gu2Fpl2jfxw7DWGqG7uln0o9Gd2986keBszGLnfVYBb9ypyM5
         9TulFZRl90OL66SzNUMu8vHLyXRcC5uryo2y/FOooGMnBi66OzY4ckeahdT/PNwhdr5X
         2dhA9D0WWHBTehOepZs88Ikj1HE9dUu5AAO2h8QX866PVtrdq8N/ByN3IyOOxJa4Xj81
         YpBWX0JUOAYThx7JY1mIIpK8BZNMVBHep/xgo+GUinpTivEjPsI3ZWBLOnVhWwRUwZcq
         y0Y+9DxRW4kziUt+wxcyNfhCUvzAYJ1iK5dfbBQEtMIn8A4hloyWojO5uGfjzKWWWv3H
         q/tg==
X-Forwarded-Encrypted: i=1; AL+hErH8RolKF+mBlNriPjq/EfPtlR154ax4RKjjv0cveDBy+ZmDwF07Dp3+AhfO4snM/Z1xLBpun8aI6VfE@lists.linux.dev
X-Gm-Message-State: APuU4Z/ZmjNtdofiHwu9JUyUX2LSpAvP0tV4xgRsEnqeSXwmjSR+mlao
	7sBDJDsblZvyF+1dn3PCGYR0OohY3b3hXUwSW94eUxioaSPYqHcSKa+ksfH/zVv6yEk=
X-Gm-Gg: AZFdTZdnoPMNTg/84nlqNCh3glu5R5NZzu7gZvrUTBKLcGOM2UL39+1bF7YAfGUtARB
	O4JH5xWN5NeESHPGETg9EtSQoqXP+29AEKkxN98GQW73VpoP8UMsszIU8OBXAUXG19gABsjmrFt
	ietN1BnmiebVsLX4xPLHs9ozaI8z6Xw8MqEer1z7wxy0rz0bEnfDnSuYjAnNS1xACAWYWoiJbGi
	/4uRFbij7zOM+4sIT+Z/xNV2q+RJxma5Q1QFCWCqv/u2lG8eui2NCRZynBEQR3CuiuaNjPa6uQP
	drnjP0qRaoZpvvmR/8qwL4dZgI05e9jy96G5g9JKK0H70xLZYa6WcVJOpzwBV2Ozwt+c6kZwjHI
	gg5H+CnHWaZ18Mx6r77XzXEMLt58AsmzTJl1K7NyNL1PHQShZtWQQJB9gK0e3C6+rQuswmz4yA7
	Ml3yM16d/7qGkIvgBqZLJvhpWssNE0T5K+rDPPVDk62hsKJEMxRuPgo7BUTLVGNMEJvr2oo+XQc
	m3kCNhIdqBG+Yt/FeqvtrxIiqgfezuDHpPhQM4T3TyTR9ivLDD26KW9BdRrV056xortDtxo8JtE
	SJtl
X-Received: by 2002:a05:6830:6814:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86315985934mr50025478a34.18.1796313675042;
        Thu, 03 Dec 2026 08:01:15 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm32223863a34.11.2026.12.03.08.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:01:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ9FB-00000006o79-0NqF;
	Thu, 03 Dec 2026 12:01:13 -0400
Date: Thu, 3 Dec 2026 12:01:13 -0400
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
Message-ID: <20261203160113.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 08:25:43AM +0000, Tian, Kevin wrote:
> > From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> > Sent: Thursday, December 3, 2026 4:17 PM
> > 
> > "Tian, Kevin" <kevin.tian@intel.com> writes:
> > 
> > >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > >> Sent: Wednesday, November 25, 2026 4:11 PM
> > >>
> > >> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> > >> separate
> > >> request and response buffers. Each operation defines its request and
> > >> response formats, with response capacity checked before changing device
> > >> state.
> > >>
> > >> Look up the vDEVICE and check its supported_ops mask before
> > dispatching
> > >> an operation. Reject out-of-range operation numbers before testing the
> > >> corresponding bit. Backends set the mask during vdevice_init().
> > >>
> > >> This patch defines no operations. The default dispatch returns
> > >> -EOPNOTSUPP; later patches can add operations independently.
> > >>
> > >
> > > Given this is a tsm series, it'd be clearer to include related ops definition
> > > (e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
> > > leaving it to be dig out from your cca repo.
> > 
> > 
> > The conclusion was that the required set of operations is still unclear.
> > We initially had multiple operations to read or regenerate different
> > SPDM objects. After switching to an attestation-based interface, the CCA
> > series now has:
> > 
> > enum iommu_vdevice_ops {
> > 	IOMMU_VDEVICE_OP_SET_TDISP_STATE = 0,
> > 	IOMMU_VDEVICE_OP_GET_ATTESTATION_FD = 1,
> > };
> > 
> > This was not included in the series to keep the interface open until the
> > TDX and TIO implementations help finalize the operations list.
> > 
> 
> this series is in-progress so nothing can be considered ready. IMHO
> including it helps understand the overall picture. You can add a note
> that the actual definition is not finalized. 

We need to make a choice if SET_TDISP_STATE is an attestation op or a
viommu op.

Anyone have thoughts on that?

From a guest perspective I am thinking it will be an attestaion op
integrated into the standard SPDM workflow so guest and host have an
identical SPDM uAPI flow to accept a device.

Jason
