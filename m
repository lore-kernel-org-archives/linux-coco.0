Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744413;
	b=B/Qa3QppTcrP4O2vlJs2FQdVMVkCSjbnpMfhIZ1mrNifFpMHokbBBGhwnbS4XbCuItcU
	 7GWf7x2alXZvkPtJwiLawmPtBFIT7XXSBEnbLIWziSFyeRc1pYNq1ixdF+Hl4Yvp4KJH0
	 kvyFDE7qIjKpbvCCRkI9HO8Sx6BAxp4TaRBS6pk+f2pU/WL9oaZR68nYe2nlEDT7RK369
	 kYSmJhgfG/jW6Pui/OYl+E+wfW24qK+YAd0qivbmEq5pKIrakF1WARQ3e1m+pwftTq2IA
	 yaj1rNJgBcnPFg1nTmWuwzj13VfUCUlybjXagmflQPlT5dGopLC6Ncm11Gzg8W2zxxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
	b=K3lZOMZbXpjPXCmQETxrxe7P9DakLBFBvv4XD/RvUfmXMkP6pddWuih9vGykpChmS+Hv
	 uQ9eXAw3vVUJIPgS5lSPnekFV9cEUauDn+magjFHJfD5LCpsmYQ4eG0m16RpBQlLOvLKJ
	 nwAo/opOoYBvljcMqgLxPw+lFUH6gubNY0EOottPhgVaSgzn9nNxPHXUEVYP/ZmXFT7k1
	 WJb3dopqVmNhYYcxLHMNSvnWOq7l3AVfh1iplDZKMu4JxnzreTSqPI41Qd2H0jwOuBD3B
	 FsYRU/tcIsH3iIdiPLGUWIOHzKhLLIvEVLIqZRFXqYLUDvcQ6IHlYxbDUmQyYbH1nog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CqkiWjto;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4354F606A330
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4354F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CqkiWjto
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55d360ca878so35478631cf.2
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796744412; x=1797349212; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=CqkiWjtorH2T7LKGcgoG5c+LKmNS0hjRTZtmJFXMoRvBlBCAVZ/Y3g/X9vaMZ4Dy9S
         YYx+UUrNKrTTRt9mreiweGW0fN3ldoIvJfTJWk0gDBXVwZkh2fYHSY110tSa6Sadpy+/
         3TPTy7qWpYDCfBh6xyaXDdQMaVzyQ56xIHdtwBFwq3BipkEDvj+wBfTJVBMA/CYGP1cC
         9UXeO4bxP6OplQg3CUMZZYUNh+4e1wmgmO9qIc2zm0HtkQIpOpYnnNDQlA2v10NJdauS
         tmUoyja5PFt2Gz7Ei7sNwNQuQsW4rPTbYlp4ZpDc0TpOwkb6hsRTMBNvqpXT/jGvXktM
         ZP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744412; x=1797349212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=TZVs+Oa79qC4RVticd4sYc8yffvaAHWeBPb+k3pVTkpV5HdnVIMLGZDJMm4WsJ/X0A
         nfrwHxiOOzBcJ9V+npIAJrBTHbGUBoogZjve1Gye4G08uxR+b1jHIJxwkACOt72yAFC3
         qj3BWXXZFkG+Hf9PfAx0K9rDjaCSRUZjqL/ndqJNbFe1qj6yImXjg6YjB7x2kQclEfVu
         /COV9crEwnXTTx1Juj9MkGCoC+mO5qBP1dN1QuD7BnqjgOQl/zrW7cIejReoUrINcRfX
         wIKIrtQvSA0OkEOSz5oK3sjYUSnssGTwAsO1bZes5/KCmXCumT1gt1z75bW0m83fkREb
         OXcQ==
X-Forwarded-Encrypted: i=1; AL+hErFRzG3Rul9o033STDoBc1f93dJatFHh6nRBzq8pRlXLhTg4K76ph/NhYfuMAbUqAXyXpZTCOr308K5b@lists.linux.dev
X-Gm-Message-State: APuU4Z/e1NVe0Cb63cFx5WbHdP7lpInqpQCf+Wak4/4bT+UoATzWl/zK
	L/O/tVR0A/J0XRXA9+UwxV2XcPD51dgpooQqz9Lj6e5ge/3E7IRNeTuqoou82kyjHYI=
X-Gm-Gg: AZFdTZdUMWZ8giKLdNZY7SKSaHNzTYLp5aRT1CZ/WnMUWj2xh2wi33ORHWpX4HOR5mw
	5PsUx3LdP0LR7paLND9pFahmWcBwX7kXUxgjlFBpJYDiXCcYzkSeqMvVN0WiYQOXBg8qxxEDzwy
	MItYRrPj9n/Le/6KDBAnxrW0+4Elm/GG8FkiqMj932LRXcDmPgRzcEfBgJQC8kZA+o4G1eyMhbt
	08DoSH1af+Pq4D39wecPJ28kg1xUWfiqlYwpCT6yrBW8NENEsQillcqiQJ0EbnnFP2ZpT093k1w
	wEgesP7ke6HI/+JH6ZkZE7lHfr0B4OwSs2TvfqCRtqVeoaLuu4HXCsNKB5tTjTGyXsdbBRcZj8D
	edXKy/q04Bwc4OIFTXsVP68EPb57VgPYN38yxIJH740Osly/+qmRJqPFSCuA3BKiuFYN90PMi1a
	45pnrTmqQcqX99ySprw58BjORqOFKZr6ejgpT6UZj++/h0SNub0p+FQ6eXEeSD3hNxNOtGKOOmA
	Nkuf20gcpwMFRcx5B6L6AF8/TJYZwxPba2Qp31lhSc8Xa+42NSY19AK9AuEjM0Nj/SZv6AbuBYw
	2H4CfXFM10SkAOhpyaeDj8hvT/DCdj1FG6GdNZpJKuV2B5YWtngCU8ErjACKm5UzbqfEPostYSO
	VCoyJkvKR
X-Received: by 2002:a05:622a:2506:b0:536:65fb:fff5 with SMTP id d75a77b69052e-55e38da0144mr191589291cf.60.1796744412284;
        Tue, 08 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm117285241cf.14.2026.12.08.07.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaxIY-00000003wrN-2PzF;
	Tue, 08 Dec 2026 11:40:10 -0400
Date: Tue, 8 Dec 2026 11:40:10 -0400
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
Message-ID: <20261208154010.GY1074888@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:

> Guest can indicate to TSM directly when it requests a measurement
> collection, i.e. for example by inputting a nonce per TDI, aka
> TDG.TDI.WR.
> 
> Again, I think we are in agreement on what should happen and what
> properties it should have. I just dont want to rely on host/KVM to
> orchestrate this and complicate that part of code.

I'm not really understanding this flow.

At the end of the day the host needs *two* different ways to trigger
collection.

The nonce isn't really the important part, the nonce is fine to flow
through the host.

Jason
