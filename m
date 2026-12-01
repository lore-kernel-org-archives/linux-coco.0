Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150396;
	b=3CG5P8/AyteKFguCz9F5x6ytbYsKC1huEpMu5cXIe2+YMmP629Sn9blU4aj2mAvbUJPP
	 3AtPvMIEZQLk4P5SuTO/3z9R9PWr5JgZniCRfM6+OlQiMkZUXWGAqh4/iOq0zg/02hdmD
	 epKsGErxolZ34OMUeH0bhY0r+lZy/dF633k1cO9JNRxLsx0KhX24xZn14t7Xb6d//I6+G
	 hcH81vZu2MoF4m4WUkp9hSxlKAB9hgZ7YjiDyLeJdfsS2AThSxsrda4owweFS4i6No/zc
	 Wj5dyh9IXzBwwJAxd/cYIP6BUjQ8QPNnuxu8RaMBEyD3ILvcMdiXL9qTdhcIr+dKKKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
	b=lbAugK625TwTcgKbZ6To3Hi2xUXQODNTBEgz5drifunbMpjLnPW56jScuTUds6zVyhO2
	 g69QgKcGm9RMG4ngNsE/PcJO8a7e0sXTm1LU37tXrZnflCTgI2Ud8/shc0LSCgjBWdMw6
	 OXEoNgRkD+RZDV8pD0vuJIzuW0Nr4WFWRhByVM6tS8cX64W1Jh45rQVDBquHTIkof37jq
	 /py6vTIKNAJmPztyWotfhdqhw12/vjVGt13PK5476A6pq4R8DsuvAUu0ci7QcfCdZ9aB2
	 7H+R70VXY3uRCBq0bCrYBBVmRphrfugXjQTqSdlWQf47bqziAfy35ALTLV3nPiKu0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kUdRJfnt;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B03A606A325
	for <linux-coco@lists.linux.dev>; Tue,  1 Dec 2026 18:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B03A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kUdRJfnt
X-Envelope-To: linux-coco@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796150393; v=1; x=1796755193;
 b=kUdRJfntbCWKeqyDJZHyHWHrAiTsrFk8JPNeWPFIoA3IbmZFrYp8iWSRyBnCAZmgEly1jCy5
 j0nM4kKgEJlNLA5ekVgk++r5gm6PIShRmqlOMP85f3GjBXWh2zbdkb2hmGYZH25nwwuxcIVa9ew
 6xhXcabEhxMkq5yu3N7xaqJE=
X-Envelope-To: linux-coco@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b524bdd306539af4;
	Tue, 01 Dec 2026 18:39:53 +0000
X-Mizu-Trace-ID: b524bdd306539af4
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c35549daeaso348e87.0
        for <linux-coco@lists.linux.dev>; Tue, 01 Dec 2026 10:39:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGBS7jFD529pcFaAaduWO1xQRzYm/3CGWvqMTZpnAT0Q6dDKXe4o3O88Gw9c7qlgrCslywx53fdUMe1@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZxNLgwdREQB0CIG5dwFv2YFjkBmc1HQaRQJe2biOi1+k0lzcj
	m7ElRpil0V8DatDD8Uqq9SfGqqQ0vJkbXa5z13nN4wRVJLZDiLAnGu9TZsC9YT7BEU0y8pfuS6d
	xyEW5aM3XlrCLtNY0X1vlYxkisJ5Ae0Zrn/Inn2SZ
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1353275e87.5.1796150389585; Tue, 01 Dec 2026
 10:39:49 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-9-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-9-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 18:39:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
X-Gm-Features: Aa3M54re0fhl46CHOrOPVvDfgEa2OEcUR4gLQBQfgYNywCGxgB2Q_ODgskSF9wk
Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 14:26, Steven Price <steven.price@arm.com> wrote:
>
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
>
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
