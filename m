Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736855;
	b=NefRe0cw7Tm6gpNCeTTJ7AlTTmwvhyHZl7uUJXQymKUJqhrb81aEF15PjgR2bDLzcf9x
	 +LyEsE7Rw+G4wPLpnWQSPEQ8TnHo7slabIZa7XhJzKhK+WwgelmMKZRoytuqKAWtKhR9w
	 VBEKKeHCbFw7p+M/Cp5OJ6PvpKYlks0+Mp9nsYocN5GjDHxYKLqXp0kpVs3ux4wlOQfyO
	 hWYpqdJvBcziQxFmdSDRd/Hr3pA/XD1M/7bgGAHUUKDcERPwDu3pRgFw+2MF+MR5MZw4M
	 oXZJhBYcMc2nsZL2QIXP/cQvXHAehC0j+SSjIsYmwxK5mCfJ9GvDvpWPPodsjkyUpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
	b=WCwz40LesgcKK+d1BLPrdI9C1HQ2cY81eEP+hZWQd8scn+Mfrp+DMukbNkCvIS8dPHyQ
	 a4Y6pu/yUIbf/LEdYXaWosiOZ5aG31RGTUqspCsw3+hEVse+Shz12JvG65bqfokTvZZg8
	 9amkRfjShuyavO8E1UmiSxgjOwle6t9GKxgSmm+pgdDk/ucvglHJFmqlz4oIKZTZnyaWr
	 i3rUgko0AWvDGGqAiD9MkLRNoqjLkL9P+EQrqedAsSstmPKcrHFBbP2qfc0PwL6ELpdwz
	 ZQhPBcCdIHbhHvHs1aG6BvW+h9nhXpIAdrkzWXsxfKtS2ZMt/HZ3vyUVYT+/poYTHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAMbhpfY;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80A0606A31D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAMbhpfY
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94961b68685so402398885a.3
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736854; x=1797341654; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=pAMbhpfYmOfRPp6Kz8Ru8DggM5BFuaxK92FJy5QPan4YrigT9F/kqTijGbL2zOQ1L8
         jczLPq9CaDuBjR95dFOZ+ZMgrJY/MBgFcGtBjNeWgTrHEW1J7IHvbhVfkovtRcb68FbQ
         s1oFRFB9CAC1C25mp8Ee9s7nuq6Pv9L2GVfNbCiDVQShVo9IvcSDDr0Pw7z1j5Y5hQcM
         YwD4HfE3oNqjzJQvYyz9anbjD9Mi9d1hIVDgBsXRPCnSSHsIGtAjuXg9aOIgrG6ZeHcL
         O8ayfzyDBrc+SFrwt8sAsi6+QM9jAW9khXxQybWuhVWIgJxXlTUChPtayZ4OVb2y3u9y
         55sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736854; x=1797341654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=EnP4CzyWw8CdB5i4kPIfS/xBW9Dl2p4nT3haNRGuD88JE8Z8VlyaEyhHY+0wSWAWWi
         PIMWRkbsJ+I0OII4npRj28risjBNTSvKzfBRUqqtj/14k0Lgvqg3zQ4p0BDwYdAmY8CA
         EltAHahCuxDtC6nU1cKUEXKtc/Lt+GbWYnDkANxlIxzkghaS9B+07icrX2POGZBdMfic
         PrNn2yLLH59bl/TNBN6FAIAREHgAYTf6my8uWsdmhNkFu4cUlga1e+z4+CmJwTxH9Foe
         t2QHalGdJTKhVVTOj9IwWzRbKw17djHNw65lcx/fTtjLqAEXjjt+wSNuGp8PKiPHCZRJ
         Eubg==
X-Forwarded-Encrypted: i=1; AL+hErEjllN6qnI35NKCDxB3MQlHwHndJYLrTxAUPUInsraO4IztOOS7ZcF7hU5fIUAF95xfxD1vfHOl6HKW@lists.linux.dev
X-Gm-Message-State: APuU4Z/jMBQsXb39dEwlzJ5PAIYidnjJSa7XrutkxHCECxELqLenoRmQ
	lsA8guMFXukY+nZeYcX26fCLlf9CKOX0aJjGnSjjTn3LthclRA/iEkTnYldJ6cVKgvc=
X-Gm-Gg: AZFdTZdss1PmCumuXCAtGN5nXFgbWJgTMmDhL30Qi4YIBxGAe0z6QLrgDADJzMmFCPR
	xoJccVJ5UcNdGHVHvWkJgq2zWrLZtIdre3V8IuaRgJKRK3LaSLqLmAsr9R1hNovMHqYhj47MOLC
	gayo4qi/nKhrMWF7ooP9VbkGymV3ykzwuGtJ++10fkosAjLh87HEA66KkdyY03vEQkO4TQWjL7d
	vM1BPJhZAxg7g121eDOXePONjHX5BT5P3GiDwpKJWifIAqoc/gwvfo6ZheAHTdWHOtMLTYMgcHG
	sM4SzAlLyRqhPQtcsACP3V3WuNtOEK49kF1DhOACLz2WTTGbTnu2Wd9vD80Ht1JP+zhyqa1TxTo
	2vOfr36hCtIaCcktxpb77cN8qWSXfKgzwdRAkgbWtzASMC+DjyQZdZEWuqycNQV3LzVUQeyxmaw
	3kF9NM1AYrf8xXui8ATGjSQQ1WZG7p0eKlvqAEzs85AHBrtff9AeuzZj58ldlSWsdn8Fn9Vkb8O
	yFoV+npfTrvPFefZH0BxrM3D4NesaRO9beWCpkeKyiSs31ZAs1qB7mOycGkvS6giN9O2oIJy7mR
	EoQvMNUkVDOGzwJgbnGPcvMQdJ4snGSPKo6pfCpAflETksJrQ9MjLej8XqKEypzcz8Z6LdbibX+
	N4P5flnFM
X-Received: by 2002:a05:620a:f06:b0:94a:96e:82c with SMTP id af79cd13be357-94a8267ffe7mr2137886385a.6.1796736853656;
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f517550sm1181685585a.39.2026.12.08.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavKe-00000003Pjp-2KVy;
	Tue, 08 Dec 2026 09:34:12 -0400
Date: Tue, 8 Dec 2026 09:34:12 -0400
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
Message-ID: <20261208133412.GV1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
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
In-Reply-To: <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>

On Tue, Dec 08, 2026 at 01:52:02PM +1100, Alexey Kardashevskiy wrote:
> > AMD has two messages to transfer the information.
> > 
> > The decrypted 'guest to host' operation to read the interface report
> > bytes itself.
> 
> Right. Which the host handles by asking the psp for the blob.
> 
> > The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
> > MEAS_DIGEST, INTERFACE_REPORT_DIGEST
> > 
> > You cannot allow any host operation under /dev/attestationX to modify
> > the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
> > has.>
> > Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
> > is no locking way to fix this.
> 
> It is multiple guests talking to the PSP with their own measurements
> nonces => multiple vdevices => the HV will have to do some
> locking. And if it does so, then it can lock itself out of
> get_measurements if a guest request is in flight.

It is not multiple devices, nor is it locking "in flight" it is you
cannot disturb the VM's context from the host.

The host cannot fetch measurements while a VM is running if that fetch
will cause the VM state to be mutated. Very simple statement.

Jason
