Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226942;
	b=OHr9NkBGqJDfeJKQ/RXJvDhq9MNCtvS3e6kiBwUwltlukni8TTkggGkibXhJvTYpbGDs
	 UoQexl/gh2ix6f7kVA7gqnvR0UOXxAwrPAVSn6EZ+zQsKH3tv/E4wlFaaZERsoDeOcoTY
	 FOO7c8R1/F2xo0iGP/Zb1pb98eXJjMC7ZEjye5gOJ1Z64dYjygwrP6MIOZw0q8Iu+5KaI
	 gB6KUdHfVY1R+PSLo229Gu5dtpNDnZFO0NmbYc0rCg2SZPXJvZ8symZaVoht1+vGZQgN/
	 hufbrIw15H8mXKhmTkjpBFrkMW3NCEnUKSTV0mqG1V6V8TDSProPfNzy5Hdh7KJXwrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
	b=JvFO5s/ArOsvjyGd/Ei19Da/XAhtMJjfX8UDRl/VxQE56W48jQe/OXUf2sjZTC3O7K4y
	 6RRqx3Su1QyuR+ZuC98s6HEXXbhrrUx34StcWLImQ27Hs/+aNYP4ga7KGA8RS3I/PdnCO
	 liD6e17bmRvRtKJEAeklkNMpQqrEhkXg20cGUCIWOzQgQy7HmDtDmbP0Fikx/f33AZ5uO
	 jW7/fI7LwCgiVSyWDurfBALq/ZSZEKUiQbltfPthMjNbWuwkpx019QJUSHOQ3kKdw/lyE
	 TtTn2Kf0XnKfJ+RHaefy0C360Euw/1tPAikMeCe976MxdKguVEz8RXxxW5FPDFxAxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=IZYZ4jvK;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0DE606A329
	for <linux-coco@lists.linux.dev>; Wed,  2 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=IZYZ4jvK
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9215934a14cso112878216d6.0
        for <linux-coco@lists.linux.dev>; Wed, 02 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796226940; x=1796831740; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=IZYZ4jvKlsnGr3KGwBJzfl/IEv2IA7TxzwC76MOsH/Hwoys7i/pmxC6zkOtIeQuCnA
         NW9x8aOlR0OTqY6sH+s6+z7WjrE2c7QSkOGGobCcloJkhWn9mNdAO3fZSDNXzMRWwPIL
         mT9sPixvrQGa/M4q+Jw8ELjQMgVgUnNPSQSnmsgjjjp9zQmHB9csqk5YauLyCiBK8wBh
         OGHi26DKpl0GBdbdLXKM0u4hTEGdK/1tC6/W2sMNj7E6ClCIxlvJNXLcwp5WOW/U4epi
         7lGnh5BSNHqk9JCpNaDX9Fcn23kpKOo+z0KCC3IRcAhJAb2EaT8hYqI2waWmdLfP1Svr
         DAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226940; x=1796831740;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=c66OqKHMCal1AmbNJvwOB8tyze6sb5CvambeiqxD5YFA0y/3kUceEk8mp1UZXoqJbM
         WDXokJk9eVtYoIYMcMSuAzOaagebenkHgDAkmUpYYU1GVYLpwqT/+7axJT7Jp2I6C/b3
         ThhfpWubP55MmFabyxAppzL4OmzgBx2+9zpKOx0QY/xFy+oaFUwigV90bUDGifmtXKuR
         mnPp0ylPcZMUGFzvm8CKJFWoDukQPN7xGZOZQyRJYQx4uRYS2k4RNS20jZOqbrcAhpGK
         oGWn+EcF7lAeRAzTp7TKn96c5YgJa793DBrA358llNMzSCg7gA6fkLYWEEsiEGJu3IH2
         GjiA==
X-Forwarded-Encrypted: i=1; AL+hErE2nmwjdIqG0TfPQXw239hp1oaM54YENpWpXM6cbU0dewgipj+EBmamZum3N71yemh+i7UOGTSSAcuW@lists.linux.dev
X-Gm-Message-State: APuU4Z+29OpFuot079sydVmkMySEw03jos2mvFQg1WmN7C8Ys8II3Xth
	3SRZ7vHojJdKaMDXZaT+/Ol1WANAMAGRXT9/JeY8+41G+ptv+ldMTj/9dvj80CQ8G+c=
X-Gm-Gg: AZFdTZfZmTiAoyoOVXPhZrRB0wSPwweErhAHY/6AO6/Lr61IlN8ePasZI1YTnHKzgzy
	1fwftYEBE4hY2D1GKGCrqhal9Mu1Fj/KZfJni40Nq2Q5/qTAWQicLTqNMINRZuwVh8kQnw0N78K
	K8KNs/hbxSeVGeKOOujHhKA9KpeFY7ib/3DyO6QmlevCHLQOa/6LFLklPojBiJCOK6Vk9EkM6Ac
	BXvkC5OROAtR71w0CxaIqvo7inFjiV8tKLrb/FO9lvIooBinnOyuDnBHrwWK2K6He1+diZl2iVz
	1pH9IdIZQZQPlQ5HqDnQjjtzkGg4+kXq9qQ8+ngDZgrhCKaiGXa1ksjtMqwaOg3Uo8YUhJAsAq6
	fcmYFB91Ao3gRD1HMMqbVy85C+zT0ljWCN5a+FpDAOb2ubvNzeprphN0hX7LFL/zuG6WlcwNs4Q
	y4QhGzDEsa/WFzn/xKN3znDbyaE9VBfNB58M9+TprOZ6pmoLao8Uc71l4ItP0esVwFsYFbMPeam
	SQgdJvi80BV9IJCX9YPFUTg+V910uEhmTtnXJ7LW1eU9+wPz7KdGWVrlghk0Nzvvsy83zRaAUsj
	r+4U
X-Received: by 2002:a05:6214:3216:b0:921:1042:c47b with SMTP id 6a1803df08f44-9213496c230mr827666736d6.1.1796226939986;
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b456csm358415596d6.13.2026.12.02.07.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYmgE-00000003wPA-4BIW;
	Wed, 02 Dec 2026 11:55:39 -0400
Date: Wed, 2 Dec 2026 11:55:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
	kvm@vger.kernel.org, patches@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>
Subject: Re: [PATCH v1 01/10] PCI/TSM: Report active IDE streams per host
 bridge
Message-ID: <20261202155538.GB919023@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-2-aneesh.kumar@kernel.org>
 <f377271d-353f-4c8e-94d5-98159a66ab28@amd.com>
 <20261124024842.GB9566@ziepe.ca>
 <yq5azeux9xxm.fsf@kernel.org>
 <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>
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
In-Reply-To: <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>

On Wed, Dec 02, 2026 at 04:39:54PM +1100, Alexey Kardashevskiy wrote:
> should be enough to get the picture of streams. I have a silly script for that:
> 
> https://github.com/AMDESE/linux-kvm/commit/d2f2e4780b427222003c9b6d4ec2772a53bef87e
> 
> So the sysfs is cure but not necessary and I'd think ctlv will
> report some of that at some point later on. Thanks,

Streams are a complicated thing overall, I don't know exactly what we
will do eventually.

A chardev thing to manage them is a possibility I guess, but I don't
have a good idea what it would look like right now.

Lets get through the basic spdm flows before we tackle more :(

Jason
