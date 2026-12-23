Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798063912;
	b=Lbu86ShPfzSaDJPegKU0YNyqTV+tOysf42x0SnEZR7YiF1cEw7CauJN++Sk61gLoLB7U
	 fK1whYqHlZFY7WYN5VIR27HHNWwXaAMZcxbH6euWbwWp4ajLcdTHZfh+KtssIL5W/6NCX
	 mDjC6BVfHXkwQw7Iwgdqf2qcQqa+J1y/k8fUVFaOG4Ugu+LdhqGSAu17+EOy/lowG9kAj
	 9F+QE5resptmPEoU+daGsdzV3nmXBUpvjq+3/YbDqo6qPsz4aoxJbD6zLFpkjTeGrssfy
	 gy2E30LPRQuVxtrJxWXeisNS03sfHSqK7Yq7ge/aq4PPnehctYfJPKcXBd7KCvKEMXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
	b=5gx8jbT1JRPb5/P+rnvcpKI9tHJummVuumicbXo392lPw0XKjWmS3Ip6wSB12pt0vvHV
	 GgeYwvPVYYK0+9/fyJU3dsOmFgkIY53NByOfelw6TaR5VY8x4rDGvqcQxiT9dyxQAl8Ut
	 V6mAQgF17NUI3Li2qSK+97M30tCZQm5wblESeiz9GrV3Tdy9PAfSI9dmAwj2ppmgP0tWt
	 eKm1Mh6ycZVgZ8OiJUCvK+iixxyEEKm0EOHN/YCUUVfbmUjX4T5AZxrAGisn2VoR4lqVr
	 F2kgJP/OdRgtNSk9vUO3DUibjFiB3aPu40vzNH34KQP0sZ6TGsC8EMY8k9xYYh6ubbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UyvNhAnM;
	arc=fail smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176E1606A31F
	for <linux-coco@lists.linux.dev>; Wed, 23 Dec 2026 22:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UyvNhAnM
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e66f8555so254433985a.1
        for <linux-coco@lists.linux.dev>; Wed, 23 Dec 2026 14:11:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063911; cv=none;
        d=google.com; s=arc-20260327;
        b=MODadrxn5gVwaGoECaWkBHA62FkJKq1mcj032AmynlDNLBIhL7SRQyRwWiztNx+6dL
         S1ug0g8yHyXgE352oszLNFKIRlLLz7o8LDOLM8s2MU/FxIV0CVC7uLn04KD7zGZUk7FK
         PfdAF5Hz4LvmmpEO+8h3hmFbNp5zV/9u3eQOhlqhjeMeCdn89NWUOLifihtg89sIrCJj
         fRdVJYU+X7yC+HHpWZDeV26OWYAD0zTqOzVFINtsAeqEIeJ0hWD5D76LOUdd2bkq4IMz
         Rj2vya6oJArGXbg9p7NeIrjaNDyuxM9K5f9f7qaHNYvHmq2Wxq2ZZKmx5sybv6PrjuAh
         bxAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
        fh=UlzsPTBDFbZZJRZTF2o+0FIYKMkL4CfRbAHUw+Zwe7c=;
        b=pFQ2rBMCXSeF/JSNCwM/LdgkFnQ8z7mna4gJYv3eQnNkaYl/SpkzWTjc3v8KplhzM6
         Jij8vlVSqsuMnCdqRYyNzsDhU6oEN77iI1OI07NQXmGNvIJjzB/iAH0nXCnvlXTR2pQn
         RMPl8/eOkQwtij1c9YyTRCjBxva3YS9H2Cf7dQfgXJ+eTwTDgvlK0RJ3Q8JZ91otaOPc
         PcBs3MGo7+In2/XfiQ4ohvj4/7Gnao3tTtHdwb64+Qc53zsQ2deguahTai5iO0bBHdeg
         BNp5/ECDFRqw3cxByBAMWvuy6BYNBOHhKzPpTF4qG7EbqDGt8bcxQyTxMmdih0d3htC8
         jOKg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798063911; x=1798668711; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
        b=UyvNhAnMsrB7u31L8l8p6yN6joQ6TLd+UzWwPPMaQ9PoFjSrP1tpKRj4ZDSLTv0tm3
         TB95F6++n/7jv1bWHZSazIu8soCXPy+Mm65o8vZWeiJWtH//AMaBZrbTPkzT/G8ECQvg
         UTb1hkxGDrQTg44MOBYsfO/NC9VjVAAsZo8EUwjNA4oyTiofhGKJ4OSKEwSNDICiWtCx
         JlPahdDGFH5/Dk6b+I+THUI93UFm6vtbd4GlnU3dTxSDwfCdTGydslRTmC9JG8K+2hCk
         GDiJvYHKbrG0dbFHYPspjKoyqdQMX3lsiEi+CNZy/vE+UiMqZbypi/TMCpHgaWcq28ft
         CxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063911; x=1798668711;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ku17TKyk56bdPx3kOqFli7196Hbnyl7VG5Fa+5jX9TM=;
        b=H/P/sz+9AsGjUiPoLB0nVXeVwcyjxCvX7cqEfTXM9h0dhaN3ESxpAHOaog++o3ObSW
         /lED+B+WblIEy4UHHJOOO8+Ja9aoQDD3id2Q0UjP1wmntdehZMeemmPHRTZ1OYqpGyge
         xAPIgxoRo3CSJBGEeiKWxqdnvm4WoNbkC0uBKX04sBPtdng+x+fTcgtwpX6lOXYW6Sn6
         qx148ICH6ld6GWB4/shpOlw8Mrdjin/qklpElgvsCR4IxSDUo9uDFhLU8+EvskUrYyde
         R5t2+rzx6ZMv2U2xidxidhVzjGFhDvFL2Sp21yNbtv41OEsWO/49wxkJQjcePQYXR4Te
         6LXA==
X-Forwarded-Encrypted: i=1; AL+hErGvZxehpi83z73KxlAyiOgwuc6Fua1H3jSaCbd+J64Fb8eWgk1RVKxCJpDvlfaIj50YKI0fZF1M6CmY@lists.linux.dev
X-Gm-Message-State: AB4q+uF0Xd4nSEsTWK/VpLU9Rr8Gy9T32USSqf0wvsX85/Dyg7NxnRIr
	hA/MNVTn2tHxtKZOrkPpEX34X+zT8j1irUTDAdFbwjhS+DTTJsr79Kp+2pWBJiecuGY9G13AKbF
	s4R+g7wP3S0je4RCCutUGYYqPA9sPggMrDVVeVKis
X-Gm-Gg: AZFdTZe4Zn2ARvsOQQy8RKT+vegmprjCIHEOeDhIWNpb4zftC2vKRdpRFwe6Cqhwhp+
	cK8EFyllDbxJ4+8929QaSx7SPh6uHdkax6IVWGNJYf7hBZrwLexAnTlBDUtwGEmKzrpOcrY4Z44
	DxYtNa8z9L/xHIVnT8HkEeIxA6MAkjQUFD/+JzVDjzVmkO0T/6dUdg9nigW6/vBdQWMe4NermYF
	ZsjUFaJc5NohTg42Q5A7g07WbNp7Mrn7wSs6wDnVEDlG9jku7DAuWtn/CJc+CoJd8/Hs214y6ra
	WjgtMVlNtgcm8wBkJo1AE9R1gRMBGDPiWKEwXrh7zIGAWruvTEZq8vFkcR2Zc9joHeDW/tRncdn
	Q9FqOFWuoGLv2JX7UW9ZQUBgngvZ+N7kSBroG+sZC63wx67lvW/NbrbDKpc8MqDyZ3iFDLpDFTH
	gaBs9WHF5oKMN8088yDvbcsRru1gtKBdMT9+Mw92QvqjnZ
X-Received: by 2002:a05:620a:3193:b0:953:a388:7d17 with SMTP id
 af79cd13be357-9559e611e01mr1538689985a.5.1798063910393; Wed, 23 Dec 2026
 14:11:50 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 14:11:49 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <20261216161749.161009-7-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com> <20261216161749.161009-7-steven.price@arm.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:11:49 -0800
X-Gm-Features: Aa3M54oBUjrgom8Q1VOk89i_rFyJdnHSXEFaOZ-6CK5YCWHZaNyTj0BPPYmX_N4
Message-ID: <CAEvNRgE4HaAnNLw6y19O57J-0BeiCAcg6sH8Y7DkLp9KvyuhLQ@mail.gmail.com>
Subject: Re: [PATCH v8 06/12] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Steven Price <steven.price@arm.com> writes:

>
> [...snip...]
>
> +static void undelegate_range_desc(unsigned long desc)
> +{
> +	unsigned long size = rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(desc));
> +	unsigned long count = RMI_ADDR_RANGE_COUNT(desc);
> +	unsigned long addr = RMI_ADDR_RANGE_ADDR(desc);
> +	unsigned long state = RMI_ADDR_RANGE_STATE(desc);
> +	unsigned long phys, top;
> +
> +	if (state == RMI_OP_MEM_UNDELEGATED)
> +		return;
> +
> +	if (size * count == 0)
> +		return;
> +
> +	top = addr + size * count;
> +	if (WARN_ON(rmi_undelegate_range(addr, top - addr))) {
> +		/* Progress is unknown, so pin the whole range. */
> +		for (phys = addr; phys < top; phys += PAGE_SIZE)
> +			get_page(phys_to_page(phys));

Would like to discuss this, coming from the guest_memfd angle.

get_page() here will be bad for conversions, even on an error path. In
the case where this does happen, the pinning here will prevent
guest_memfd from being able to clean up properly.

For now, conversions back to shared will keep failing due to the
elevated refcount, and gmem doesn't have any way to know if this
elevated refcount was due to an unmap failure or if it was just some
other thing in the kernel holding some temporary refcount.

When we have huge pages, the huge pages can't be returned properly to
the system due to the elevated refcount and the rest of the huge page is
wasted.

On TDX, this was discussed in the mega long thread at [1]. Also see [1]
from Sean, that summarizes the stand for TDX. (Please also see below)

[1] https://lore.kernel.org/all/53ea5239f8ef9d8df9af593647243c10435fd219.camel@intel.com/
[2] https://lore.kernel.org/all/20251030200951.3402865-9-seanjc@google.com/

> +	}
> +}
> +
>
> [...snip...]
>
> +static void realm_unmap_shared_range(struct kvm *kvm, unsigned long start,
> +				     unsigned long end, bool may_block,
> +				     struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long next_addr, addr;
> +	unsigned long shared_bit = BIT(realm->ia_bits - 1);
> +
> +	if (start >= end)
> +		return;
> +
> +	/*
> +	 * Callers may pass either an IPA range or its shared alias. Add the
> +	 * shared bit only for the former. Use addition so an exclusive end at
> +	 * shared_bit advances to the end of the IPA space.
> +	 */
> +	if (start < shared_bit) {
> +		start += shared_bit;
> +		end += shared_bit;
> +	}
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		long ret;
> +
> +		ret = rmi_rtt_unprot_unmap(realm->rd_phys, addr, end,
> +					   RMI_ADDR_TYPE_NONE, 0,
> +					   &next_addr, NULL, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip */
> +				next_addr = ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (ret) {
> +				WARN_ON(ret != -ENOMEM);
> +				/* Splitting failed; unmap the entire existing block. */
> +				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +				end = max(end, next_addr + kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			/* Retry with the RTT levels in place. */
> +			next_addr = addr;
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +static void realm_unmap_private_range(struct kvm *kvm, unsigned long start,
> +				      unsigned long end, bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long next_addr, addr;
> +	bool try_topup = may_block;
> +	long ret;
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		unsigned long out_range;
> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
> +
> +		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,
> +					 &next_addr, &out_range, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			undelegate_range_desc(out_range);
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip this RTT entry. */
> +				next_addr = ALIGN(addr + 1, kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			if (try_topup) {
> +				bool lock_dropped;
> +
> +				if (realm_unmap_cache_topup(kvm, mc,
> +							    level - err_level,
> +							    &lock_dropped))
> +					try_topup = false;
> +				if (lock_dropped) {
> +					/* Retry the RTT walk with mmu_lock held. */
> +					next_addr = addr;
> +					break;
> +				}
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (ret) {
> +				/* A failed split cannot leave the backing pages mapped. */
> +				KVM_BUG_ON(1, kvm);
> +				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +				end = max(end, next_addr + kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			next_addr = addr;
> +			break;
> +		}

TDX's approach to this is to trim down the possible ways that unmapping
can fail to KVM or TDX module bugs, and then let unmapping be a pure
unmap process that kills the TDX VM.

I know this might be looking a little ahead since gmem doesn't have huge
page support upstream, but would that work for ARM as well so that the
conversions can align within gmem?

Here's the possible errors from unmapping and what I think we can do to
trim it away:

* RMI_BUSY/RMI_BLOCKED: KVM should take locks or kick the vCPUs to
  prevent this from happening (see tdh_do_no_vcpus()) so this can be
  trimmed away too.

* Range larger than or misaligned with the request or ENOMEM when
  splitting: Have the conversion-to-shared process first split (unfold)
  the mappings in the gmem _prezap() handler see Yan's series at [2]
  then call realm_unmap_private_range(). realm_unmap_private_range()
  shouldn't handle splitting at all, just KVM_BUG_ON() the VM.
    * TDX's _prezap() handler is failable, so fail at an earlier stage.

* RMI_ERROR_INPUT, RMI_ERROR_DPT: is a KVM bug, shouldn't hit these
  cases

[2] https://lore.kernel.org/all/20260928091227.15727-1-yan.y.zhao@intel.com/

I guess since gmem doesn't have huge page support, perhaps all the
fold/unfolding stuff could be dropped from this series and handed to a
later series like Yan's [2] vs TDX base series so that this series is
more focused as the base series.

> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (next_addr > addr)
> +			try_topup = may_block;
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
> +				  unsigned long size, bool may_block,
> +				  enum kvm_gfn_range_filter attr_filter)
> +{
> +	/*
> +	 * MMU notifier callbacks only invalidate shared mappings, which can
> +	 * fall back to unmapping a larger block if an atomic split fails.
> +	 * Private invalidation uses a local cache instead of the eager split
> +	 * cache protected by slots_lock.
> +	 */
> +	struct kvm_mmu_memory_cache cache = { .gfp_zero = __GFP_ZERO };
> +	unsigned long end = start + size;
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	if (!kvm_realm_is_created(kvm))
> +		return;
> +
> +	end = min(BIT(realm->ia_bits - 1), end);
> +
> +	if (attr_filter & KVM_FILTER_SHARED)
> +		realm_unmap_shared_range(kvm, start, end, may_block, NULL);
> +	if (attr_filter & KVM_FILTER_PRIVATE)
> +		realm_unmap_private_range(kvm, start, end, may_block, &cache);

If we go with split granular functions, like splitting (unfolding) being
a different operation before unmapping where unmapping assumes properly
split pages and wrongly split pages just over-zaps or is a KVM bug,
can unmap shared and unmap private be simplified into one common function?

> +
> +	if (cache.objects) {
> +		write_unlock(&kvm->mmu_lock);
> +		kvm_mmu_free_memory_cache(&cache);
> +		write_lock(&kvm->mmu_lock);
> +	}
> +}
> +
>  void kvm_destroy_realm(struct kvm *kvm)
>  {
>  	struct realm *realm = &kvm->arch.realm;
>
> [...snip...]
>
