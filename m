Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998697;
	b=QzdGD+MTFPi9AEq3OI8vU/YbdjCFM60LOlIhtmr//XnI3jdilFMukNQ+2ALd7zKIpT81
	 S6O2CCf+KLRfPgH+qjtmjg1InZ5Ql9r45Lg6tV1rhuOVX5hXFv5FkgXztpuMvyIBT42JV
	 UCet7yBUC3gyR+dTekxufFj1mpTGkt1tRD+diX9MS8yutCMBp0aeO9Z/mB5DhF92r8edl
	 Dwi4CuPs/DtllyqYXHvVwQNfSFr6A9tC/NwGNysS4JH3QnDDVviKTUAv4vjuCMeAzQhXr
	 3ihaUJxc/scPFylnN53rIEcH2FYq8WXCzZgA23YA76fEXNWergUukt+MHduwZZhhaWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
	b=2Y1cH1HVppQzBSK1V8FXvmedtfub/K0BCTM7aA3D0r3b/s4uCveEZoVEkhplFBQsLDYd
	 M2qQ31RieNtf7BNjsG89e+/DBV0IawdIt5OQF5ksaTMXCOhqulTue6hWgb6Dfc+xMaFyX
	 8BmhbGzybU/N5hkbhVa2FJ4Je3LwHxejOnZaBUfbdhdz+GcvAXYi2zaF6AemsANQZvdeE
	 XZcd1tHca+Y7DsgJpvSo6uqMWo1QQX8Z3waPPnPOf7vQ4QRFkMU5EMyJ+1p5Tqj5Qh2Ks
	 hOXtEa7O5GjEDk3OErD1q1yFTPamWGhCS0IaOHdb/s1V+0R8eWIk+H1s1w34Bd1jNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GnQqMmzE;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D843606A31D
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 14:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D843606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GnQqMmzE
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949589c1495so84864285a.3
        for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 06:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796998696; x=1797603496; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=GnQqMmzE/w3aV/bU8Uk/z0zZWZtlkbNEzd8qvC8Y92jLaTS15kw9e+jWC1s/k/PCkJ
         ClPbzF//eVKywgfICFNNdSNLTXABFahGYK906n34yJNY3dw+rE79B7BKksfIgcXZV2Ve
         1Q39e/v6NWfBhy0LHSva6aeDVjSl2ucGvqQ+LG/aqZUmYRkJhEB0YjlwLoyhl3Olml7p
         a393hXjqZuqdKcdYijZW7bpyHZKRN41DwUYEQljpYhevTUBrtwcEpVgOmSXJQC8u6hJ3
         viIoRmhFLMEEf4EfAbhvkPpI+jNLs8BNsBKaFMUbTrT9/0DWwS/Q5JjnspcIVzuF8h3F
         +iDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998696; x=1797603496;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=reOwBElpzO0ERq/jtqughXFHHJIDkocc8v/clVlRj0MmBEVNz7AIjewKC0XXNtL1uQ
         yuvGTUyuatN6/l7anVP4erEwuuSoc9FSUFHRttxnJA9bLfWBg6UGRT4m1ug81OifiUv7
         vMwx7HEMvi3tCEv4SkS1a2fh+IDVn8tmhKy1e12mxmcGrutnQtRy4IJ812Jx06Gza/G3
         mZpjCJRjaVJe67nFX9V5gBa5rCzErhL7sEkIxV5DqPFGMgzZZUZbVHBI9ALYP8KBnSpw
         UDxEWSHIVXlRE9KAPIHZysEsKEKGimKY6MXdOqO168dtEyYt6+qsN41OB3KTrMoopQni
         P+9Q==
X-Forwarded-Encrypted: i=1; AL+hErH4Ad56o8Vjv6g8SiFN2Ul/HrF2GoJe0SJholnHBFdWGj1VUr7W6E6vo3C1+2QJtNwy92kwMQYYOyPY@lists.linux.dev
X-Gm-Message-State: APuU4Z9qliqCs52FeFptOQoO7JepuXHx1pTldxJAvYsT24XttIkZbfFB
	0e2OBJXNPji9Dtt89roMHrAxk9mWC6YvDwDBhtYUvreBMJpZESx6DlYLBPeEZSVkGbY=
X-Gm-Gg: AZFdTZdLcPM2qhXNqzEGQ6G2AthKv7fr5fJB69IaudBDv3WlOHlKcKMraybw9ZsqTua
	X1Ei4TSKUtixujxzTi+RThk4gKAm/0UCtbXpU5mwz+cmlqFPpx29B02hg4F3+jSeW7/gTKItrFN
	KFalAIaSQ6qduYX2xsMuxQ3AdWXmyAjfbKyeeUnsUedCzZnLbU83/OrRn203Zr3iG6OtgJqHXTx
	ZSq0cX2YB6gNF/HgD22FT2cGklt2TvUnATKBzV5HcBuO8tPJ+6e5i2TfdWnb/j/pXlph9L7/32e
	jv/PdMrPWsGinLbMYOJVcwJBUy4bQojKDZg+lCkhh7otoElF7yMv4kc7mtZrZkkj9Ox1d3PBGPa
	VEkMH9K+bVy1KvxCQVvJLg/FRfJr+xN5W00SPCZ2fVxcYnQ62mRstpso0pth3pJxK/p901wFMM5
	PM/9gVoZ0i2cwrLlfPrD2Re/AR1egUYP1geb2AuAUj+MI1dFdi+fibqHUq3iFsVnqs9DhFtVaA/
	BmJd91xzJeVSlzkzhZT/MQ+pa51BiG/h5a2JIsEmAfvJCS1kCTKy1g+3sOt4LcTlAoFizjR2sf5
	4yVozJF/qtPZQnC1Lv7PiYiTY9WCZ1Q/b06Ki31zgkbdGDSQrH7sYP4Mxl7H38e8CSYv5nWEHHR
	r9s2Q0TYWDGiLUzmKHyzZIMmt4RBzfYc=
X-Received: by 2002:a05:620a:29c2:b0:949:8d02:38aa with SMTP id af79cd13be357-94ae6dd86b4mr387265985a.51.1796998695960;
        Fri, 11 Dec 2026 06:18:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm240284685a.8.2026.12.11.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc1Rt-0000000CqfH-2t2s;
	Fri, 11 Dec 2026 10:18:13 -0400
Date: Fri, 11 Dec 2026 10:18:13 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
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
Message-ID: <20261211141813.GD2497031@ziepe.ca>
References: <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261210132108.GB1855835@ziepe.ca>
 <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>

On Fri, Dec 11, 2026 at 09:08:45AM +0000, Reshetova, Elena wrote:
> > On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> > > Next, when host invokes TDX module to do measurement fetch
> > > on behalf of guest (and passes the guest nonce also), TDX Module
> > > based on earlier recorded information can determine who asked
> > > for this measurement request (given that nonce should be random
> > > and bit enough collisions are improbable) and would know that
> > > this this guest above and update digest respectively
> > > once it gets measurements.  Having host indicating his own measurement
> > > with some input bit helps here also just to save time for TDX
> > > module search, but it is no longer required.
> > 
> > Please don't rely on comparing nonces, nothing should rely on matching
> > random numbers when we have definitive knowledge available. Just use a
> > bit.
> 
> But where is the definite knowledge?

The host knows definitively if it is collecting for itself or for a
specific vdevice. The host can always tell TDX module.

There is no integrity or confidentiality issue here, a hostile host
can only cause DOS by causing guest evidence collection to fail.

> Host bit will only indicate whenever
> this collection is for the host itself or for one of the guests. 
> Or are you saying that *in addition* to this bit, the host request for
> measurement collection should contain TDI identifier?

Yes, that's what ARM is doing. Host knows exactly what it is
collecting for.

> (you dont need the bit in this case actually, you can just provide
> NULL TDI identifier when host collects for itself which is always
> from host pov scoped to device SPDM session).

Yep
 
> I know ARM's RMI host measurement request is VDEV scoped, but

Yep

> for us this request from the host side is scoped to the device spdm
> connection (and since only one SPDM session is done per device,
> this equals to be device scope). 

This is wrong design for all the reasons we have recently discussed..

I'm not sure it can even work for all the SRIOV cases?? You can't have
one digest per PF shared between VF guests. That is completely broken.

> If I understand AMD spec correctly (Alexey please correct me), AMD
> is the same as Intel with regards to the host facing interface,
> i.e. device/connection scoped.

It sounded like it, and has the same problems.

> > With TSM provided nonce, I think the idea is the host triggers a
> > collection, the TSM stores the digests, a vdevice is created, VM
> > started, guest observes the digests from the original host collection.
> 
> Yes, in this case there is an additional requirement for the guest to
> securely access the digests from the host initial collections.

Yes, I think/suspect so.

I think probably end up storing a 'VM current' and 'freshest' digest,
and you need a specific operation to make 'VM current' match
'freshest'.

When the VM requests collection it will trigger the above
operation. This ensures the VM visible digests change in sync with the
VM's expectations and don't just randomly change while it is running.

The host decides when it issues a new physical collection request to
update 'freshest'

'freshest' would be stored on the physical device and 'vm current'
would be stored on the vdevice

> Btw, is this model smth Linux ready to support in foreseeable future?
> i.e. do we want to design the flows now with this usecase in mind in the
> way that even if we dont enable it now, the overall flows/structs/etc
> are ready for plugging it in later?

Everyone seems to be reacting to the one customer that is asking for
this weird flow, so I'd like to have some notion about how it should
work, especially on the guest if running on a hypervisor using it.

And from a guest perspecitve we can't have the digests changing
unpredictably out of sync with the host provided evidence.

Jason
