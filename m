Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691866;
	b=jo0aFMEXNk4O5LMNrgstlRoUJ9TansCIPMJwzl7ozWfrEykO3ZIWWE9gQzDDOvjXXuMp
	 HEJBliHDd00lURTEtrhzCfK5l6zqQwTEQc63K9MNOMJ2lgP/HtS1zWAZqmyT1z4EPTbYP
	 4Jp4Lqzj62YMxQ4srossTzM2UxJ06UAUshZDQd7nDLJV0TezE+cBFc7oyeuNl7zvgRHGe
	 DIQ8iiyh0veDPhzhhHaS14Ji14EQQ/D1X5NqrP9O9ORzkc28GnCrnxiP9Buu9aughrPW7
	 xvFBvhg340wLb33FPBIbrKzS9mmcpU8hFjtDnWYIOLQ24QuahyKVWQ0+h/YUe1/T4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
	b=5YZ6G8VWMj0vSKRdB4E/Wzq+tmtKZCFIqrJ3mTutJyVf2oNiWPmU3JatTEFVLgdQujaY
	 YgHPV97NAHxZdiOOnUg4vtiUeFy+T3ylRx44t2/t/r7RLOhuMcBkaXOJhkXHaxFpqzck5
	 bRnYXyeGprJpDYP9elP/4vKDnd50k2wyPOtWfUht2eovfNdaM3yUzSEQodmgWyLqU//w4
	 dkKD+zXUvHPZu7X5ygzkKeQslC75DxhFFy8kmGTLzom4ABK16GjbCgpjsDBGyWFhSsSDq
	 yo/AuOUdTOeQpoiNcpw3XXMi4IuCMSb34Z6/yVwzrfAoIGANaG0aKJbZ2tpW7aMzOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=SFDVdHFC;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E593606A330
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 01:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E593606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=SFDVdHFC
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-536c8f958d7so31076661cf.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 17:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691865; x=1797296665; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=SFDVdHFCHD6q4coijpfoNvJnDrDxi+lmTggcyKBgSXCmOCgeuOlagmbvG7/Y8U7op+
         gc0y+NZf7YGEnlnHyMnvEHz5suaV41gwfrGRQer+QuB36hw3gIfxMCUSk3GzAR1ykmdd
         1lhSfCBs9sIMf5QoVZaphStYZiwZBgKZ1C4eHFkANNz8RBObte1S/i13y6lB0WMOU2m2
         RhwYW/Cn05hBo/0K33hbOLWp9GE9iBeEVKpw2bYBfwunVsno+wQqx6gJv4qaOyGs0DsA
         tIYbone7CpAPwCigK9d5hE4PazeEEVKAeHS9v3Ycr4PanHbBS6wZ70jPDp3zHMvII8gx
         gEaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691865; x=1797296665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=tkeg8kXJepMvCSAv820KiMSrdmANEvNXFzs3AKfJQpLLXoFtL0wdNM1F9A9E2kAdO1
         BEZ2n1JH6ws7VoeUw7jFMkhl7OJIMcvTMYyFXf2EU3rO669/NRBTjnyVxKcw+drmgJPn
         d6KLw+KIDbfcBFM69/OQGT1OITwYCc4B3EeqyBKwt2L+725FxLStAx8eX4gQaIZTPUFj
         bsVXM/sTIyq5wZ+I7JbKHxgg7oLGcsAdxQf1zX6xBzGj9Mf5jRldD5U+X/KNlCmWB3gS
         49KibvtIKf9sHGFRpylW0PTmN6nlGl9gxGSJTT3kUCM47s7z4zEPFMj8rA3cpt8tknIM
         flNQ==
X-Forwarded-Encrypted: i=1; AL+hErG843okYn5855lrVXaaWUJmioP125Z65j82v0/4CoPUe19SYG/NjHzVDGS+8cl8p7w1Ts6IKnunsv3c@lists.linux.dev
X-Gm-Message-State: APuU4Z+Xuw0gWinS+dUL5qGakSSlitu7uvqW7ZzBowDY4GXB7AEstVbL
	zMPtQXmTZlYZVYZHh2yR3rCYXG4JC3hCHIT5x4Gkq3tPjFCLOMa+Lijg69fGoy4z3Pc=
X-Gm-Gg: AZFdTZeKpyR6Cl0UaKsR1OdAHA1te4PKXC4vNooSuP3TJDPhX0wGfGSwfYVlYayMaWp
	0PwTxPTiVe4wvmp6Olpfsf4RPd6vHfqIyPEtItBlZE8EooLmIO6USdFNvNp4AUOYi35c8ZDmEgU
	RVSD3zmm2e0Ar48KO87Nc0ysHjJHVkcqtHjbSo8+9rkVI9K2sMua3pTRsOqB3dHYQ2SzgZSA2Gi
	FYRlP3s417OzPLuI+oRv5QU+irtYL529L0ayLRcDOKKTEuKwYu/tX7d5IspXUA0uGCfDh9swgQW
	XjpoAHzpQVxbYyov4YjkzuXnNczTi8ywItee1zbm71olPQHaxrHz9mCE73XO4h6i140q7ixD4Xr
	31wM8Y1//0HMqF8QXk4jzl8EC9PtQKOmr33B3sxVZgbwSi01z0a5Ib/MQT/1ep6FV14kbKPS/b1
	ikodCoRXqzJP9Dx43fgCdltvkfLkiuGOboa3g9dR1pC3Zva62juSOQZlCU0xpR+JmFVeaamrLPD
	Rw3qYFWGb/owNhmvjw6+LuwNCasdjgp/0pzQfjpF4pXC06+HQHQVo6iz1zg5OJhh7iC3KQDYGrB
	Txmx454IMdA0x2LQMpEahNnWz71dseni6Ab9LRExsYQI1A0VGJSpxNyoWBlk+VR6445lI5d8FOB
	gduxaYY+/LQ==
X-Received: by 2002:a05:622a:5c0d:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e3896b2c7mr181468671cf.17.1796691865151;
        Mon, 07 Dec 2026 17:04:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm103669971cf.9.2026.12.07.17.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajd1-00000001lVc-1rh8;
	Mon, 07 Dec 2026 21:04:23 -0400
Date: Mon, 7 Dec 2026 21:04:23 -0400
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
Message-ID: <20261208010423.GS1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 07:03:41AM +0000, Tian, Kevin wrote:
> > From: Jason Gunthorpe <jgg@ziepe.ca>
> > Sent: Saturday, December 5, 2026 2:05 AM
> > 
> > On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
> > 
> > > I didn't follow the attestation part closely, so may need more background
> > > to better understand the open here. I vaguely remember you gave an idea
> > > about returning a ctlv fd in vdev creation, but not sure whether you already
> > > covered all your thoughts there.
> > 
> > Yeah, that's a bit separate
> > 
> > But you can imagine the system as a tunnel,
> >  1) The host gets an attestation FD it reports SPDM information and
> >     the host accepts it
> >  2) The VMM gets an attestation FD and it gives the same SPDM
> >     information and maybe a bit more, scoped to the VDEVICE, not the
> >     physical device. So collection actions on this FD (only) cause
> >     guest visible changes.
> 
> so this is expected to be collected only when the vdevice is unlocked?

I don't think it matters, guest can do collections whenever it likes
after it starts.

> >  3) The guest guest an attestaion FD, and it shows the same
> >     information as #1, in the same way
> 
> I guess the info is closer to #2 instead of #1, as the guest must know
> vdevice-scoped info e.g. the tdi report while #1 is purely spdm...

Yes, the TDI report would also be present.  In theory the host could
see the tdi report too, just nobody will implement that and it seems
useless. The extra things on the #2 FD should not be presented to
guest userspace, which is why I pointed to #1.

> > The attestation FD is reflecting standards based stuff, so it turns
> > out all the vendors have or can align to it, in all three
> > presentations.
> > 
> > Then there are four attestation ops:
> >               Physical                  Guest
> >  prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
> >  start        KEY_EXCHANGE .. FINISH    no change
> 
> 'no change' implies  no-op?

yes
 
> >  get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
> >      	      				TDISP INTERFACE_REPORT
> >  accept       Load IDE Keys             TDISP RUN
> > 
> > and the device trust sequence:
> >  trust=full
> >  bind         pIOMMU to DMA             DMA_ENABLE
> >                                         vIOMMU to DMA
> 
> why is DMA_ENABLE not required on physical when transiting trust
> from none to full?

There is no such thing as DMA_ENABLE on physical. DMA_ENABLE is the
command to the secure monitor to permit T=1 DMA.

physical uses the pIOMMU driver to enforce this.

> btw how does mmio accept fit in above sequence? I can't tell
> whether it's relevant to attestation/trust or free to be done at
> any proper point in tsm driver.

I don't know we had that settled, Ankit had some sketches.. AT some
point along this path we have to validate that the guest understanding
of the device matches the trusted understanding and check the
interface report.

That can be done wherever it is convenient after we do accept.

> > I don't know how the VMM will relay the TDISP locked/run ops right
> > now, but the guest/host side seems to be working out.
> 
> seems relay is all via vendor specific protocol right now, though a new
> discussion just arose on whether to standardize it in another thread.

Yeah, but it seems like AMD has a "forward encrypted RPC" as their
primary protocol, so it is different..

> > This is also convient because the session binding from LOCKED -> RUN,
> > that proves nothing unlocked it, is contained entirely with a single
> > FD under a single cookie, which seems much more robust than what we
> > had with sysfs..
> > 
> 
> btw there is one open (not sure whether it's discussed somewhere). Do you
> expect this LOCKED state recorded in struct pci_dev so other drivers (pci core,
> vfio-pci, etc.) can block certain operations which may change the locked
> device state as defined by tdisp while a device is LOCKED. 

I was not expecting to have to do this? If guest userspace does it
wrong they get to be sad.. The driver trust level is the tool to keep
the device isolated.

I know the host has to do things like revoke the MMIO, but what else?

If the host is buggy and plonks something then falls out of LOCKED/RUN
then host is buggy.. AFAIK nothing happens autonomously so the VMM
would have done it?

Jason
