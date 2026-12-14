Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238692;
	b=lEzKqJYOOYUmMmAqza+PjcfBw34QMS3n4nkQqMwVxWCWi0qVxgB+0Kt0fa9D5dHbqfEN
	 PTve9RWBwgFpmMikiTN5vIHn+xqPkOhJlxF+XUe8WhZtuzsoutDOpQmgzFICEbE4mnWtg
	 k4e07ACl6FH2ep5JDT2o9BRZLs19QyR+6OsdZaZEu9qp3vsKdK0RuxBzXdlWUyejjw69q
	 Cq6cor8yo8Dq+VOaTFI/bjhJCOemKLOM1w6Gv5MxR0BXpDPuFgnTv5LvQ8gO+7Npd97/y
	 M3sWGvDiGdmx+oNVoK7gZmaXEtFIkzyErTDGHMo3+sgjkLBKO2R0O7spXBIeNf1hx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238692;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AnRM+fTM7eIdWnDQ6OpEWZQCJTeWYCHYV9bE4OesmoI=;
	b=RoLkEQvRieZ48z8e9UjtHeXqTS+NyqrCPUX3DC7Okfp4tjdhXN8K40aO3vA4jUL8uR5A
	 4Gccsk2rfj1WAw6CHKVU6rK1nWz9ttHufxfh9eWVhzTg0XufJs7exG6gqT556M/AJsSpb
	 ZAZjKsFioLG+TSUcNWUXLsF4vi4e0O4VpSztkJ7cPYpPHeWo3+E8/tUEUSPNMwiKGMxTt
	 sImWqmmSH+ux81cX99vLuQm2DcoEC+pNdMijkOsr3WVF0UCB450ssE3eBdl1ijrgp+tvx
	 +eiP4xt1SomQtx4z2cQ+KBtbLYQE0Nrxi9JLWMqWID5zCxjygWW6WqEjGseBGk+YaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf;
	arc=none smtp.remote-ip=91.218.175.239
Received: from mta0.migadu.com (out-239.mta0.migadu.com [91.218.175.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A33606A327
	for <linux-coco@lists.linux.dev>; Mon, 14 Dec 2026 08:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A33606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf
X-Envelope-To: linux-coco@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=b319W1syEu7s6DUlYq5iYIJ8GRnDCI6mEIBj/0qr+t8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238689; v=1; x=1797843489;
 b=q90dumUfmjvWOMuH71X/QABAdUh7TJtTzY5gEevg+1zsZVXBuGjnHVmGRm93Fq89FNVX9BSd
 16YGYcQCpK9KgoVam075Qie6Bh7zRG+U58C/8N9cOWZrcBr6yHqEOmwXfBAeIwVIhD6HtrfsoHh
 qOma3W6NMSwZF6nI+tEuoyYo=
X-Envelope-To: linux-coco@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a27c936173ca0750;
	Mon, 14 Dec 2026 08:58:09 +0000
X-Mizu-Trace-ID: a27c936173ca0750
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>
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
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU operations
Date: Mon, 14 Dec 2026 08:58:07 +0000
Message-ID: <20261214085807.3421539-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-12-steven.price@arm.com>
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

Hi Steven, Suzuki,

On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
[...]
> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
> +			ret = -EINVAL;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;

Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
in pKVM don't take stage-2 access-flag faults either, and
pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
still returns 1.

Cheers,
/fuad
