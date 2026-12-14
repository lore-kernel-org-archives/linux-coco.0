Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237485;
	b=hfMc7IAphUTv9u3pqLIkuKzSRf814tYh+U0PLVHD1n4e4OoNaPrdZKH50ts+OMHM/9AB
	 2eMC4pUYC+hO25+eNLLsNc2JzSTdReW0v79pTQmCN+B/W+JKu42ihNiSCZ1cYFgbT2fpF
	 G9o+k4mIthGHPHaXRHJL3gyktL/Eu0DC12x3xxvHQK43FmE6VWIQaZuflEWIa19lUM7Sm
	 ljEPczRIapUgjOoM0vHFzE6CQmv8BFSYCpsCu2eaI09oYBXxE8GQvOOKwdcSjzhWmYUqY
	 ZwTiT0ApC4EbuoVNiiuS0GenYwCB23vYT9vIWdsgXGAScCjTTKkcHsv8K31Hs5r9bmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237485;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUvYDFmGHedkN4jOQ2K+aG8nH7RrALi2n4gn10HtjwE=;
	b=1280ft7gHp0VgGKRjUe36BCt0i0Qq47UkBISx7Un71aJKJJo8qbbf4ESIXwvvzkwH6xk
	 jH3EB0OlIWbztMbGAwfAWc/b7wFew5wrEmsGeYETo9vQCOZSgMjo3VHBiL0RRbx8OSv6j
	 mWsXbQr854rhxWRBTCjcSoexL22wGlepz0vBPTG+oOpOpr2Tx/i+n74vRwwa1iF0jG+NB
	 YwR7vxcCE9Ty/0cpx/GqNxBJqkPpyFkVuV7erxPt1fx2ASTrEC84H1sltL01kTy60iSad
	 RMvn0O6dqo0kJr4aiEkud47llZmfk2DC0BBuPU09MaPFFhdkDVSBThF6my3Tsbo9S3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M0RUOLv8;
	arc=none smtp.remote-ip=95.215.58.107
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1608F606A327
	for <linux-coco@lists.linux.dev>; Mon, 14 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1608F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M0RUOLv8
X-Envelope-To: linux-coco@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=0Dq8J4FuGZ/ldLBT6a7ZvjFi7GT/IZ8CmDjN2xQwo3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237482; v=1; x=1797842282;
 b=M0RUOLv8l5WRih7B8qqqWIyP+abYKQFmuM+KQofaYzWU5Z6Qqf276zm+qOriUS5qsV+IXNe9
 esqNgo8Hs704X2Mcov53oADG2uj0z2DdZfhYldoGjByU8DaO8SNJf1x75STz/lfP+ZyRSlRxkpV
 YUlk9bF9iUGXefQ36cYuQXkc=
X-Envelope-To: linux-coco@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 162609bb1dfcbb20;
	Mon, 14 Dec 2026 08:38:02 +0000
X-Mizu-Trace-ID: 162609bb1dfcbb20
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	Oliver Upton <oliver.upton@linux.dev>,
	James Morse <james.morse@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of memory
Date: Mon, 14 Dec 2026 08:37:57 +0000
Message-ID: <20261214083757.3352502-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-11-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-11-steven.price@arm.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Steven,

On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
[...]
> +static int realm_map_unprotected(struct kvm *kvm,
> +				 unsigned long ipa,
> +				 kvm_pfn_t pfn,
> +				 unsigned long size,
> +				 enum kvm_pgtable_prot prot,
> +				 struct kvm_mmu_memory_cache *memcache,
> +				 phys_addr_t *mapped_top)
[...]
> +	if (prot & KVM_PGTABLE_PROT_R)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
> +	if (prot & KVM_PGTABLE_PROT_W)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);

RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
that memory write-only. Swap those definitions in arm-smccc-rmi.h.

Cheers,
/fuad
