Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672572;
	b=0sT1RL9Vwu3kmRwnnc79tawITF1Z7gQbDj6yHiCoHN/zmgmOqJV8aXN031Dho0CryB98
	 WemDVI/eqXJ59Zr6oVGPyJ+r7XblJ3wV2u6qy3tDVvd0kreKZW8Q61fBvxzmfild8QDMK
	 0ZJMybHXnCo1S5tHTridD0qSvyC3nc2vT9VKWWYfjnNfWP0w7RkZdngYdV5WobHKUggc0
	 yvswH2wlFOZWtghmUrdkE0pTF5PzASxZCUrY49VNu9fzJdI8PYkus+50kp0JeFTR9cKlN
	 8tB4VDFg5XhNspjc6yfR5bPgswM+mqq5DVYOiDkQiBema/KlugVJVsY0KwNAkhNIWuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GGSgo3OET5x19jjVLmjEy6b3SVeVXeoPSoSE7GkM9FU=;
	b=NicPyzMXh0At/RuwyygTHmsfqfh52TWXbct7hRG8ctULUyM/ITLtg7u/k5OQphowZtjo
	 GrB4hmTOjKfHLBDlKTwZvrCARtidGvVrazf/wQ5c9YlOGJn3WBHhSfU9mFLzisLqI++wd
	 SkLvV4u6Kprj1BK2BjdknXCN//NSvtz5KAihN5ZqUy2YMt7+/n5lDdhod+3vswMC2VlDV
	 6YtIEdaG6AfLkSKIeSU9lub+124tX42XcN1TrdxfA2wYxM5p518rrYOuTiBBwRP6zl8sC
	 nJQX+QbCjtEeXksCQWPGRG7FPoxO6WEU1n6kAB46JD4NPYnYPwVG3lsIKUe6HdmkOiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bWXqrlLg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TN2SPUCl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6962606A32F
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 19:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6962606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bWXqrlLg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TN2SPUCl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVflB1289937
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 19:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GGSgo3OET5x19jjVLmjEy6b3SVeVXeoPSoSE7GkM9FU=; b=bWXqrlLgxkK2/2Wt
	VGwbUAVFYAoylmGVAZxrpHI2DKLvswuyVOzWY0wZz9StlrELR8Kr8/RA/4B/f3Gk
	X+O/NbtZF6mq7H0WUMzMr0rKw6lKN8iKrAkjBUGG+Y4jpXwV1JjUy+N68y86IG0l
	wfS3/f4vxYlqHR6zs3pgZ9lC4xEcOi7HogohH49DzaeJ4lDwbLLgad2h4DGSS12Y
	iYKKIVm4NyA8BxnrT2EXum/f0sO/PfoCyZ0PgS5FZMC+hKoY3izgCfSJPCS7UdtB
	EMUedMPzeh3+ai8j/FX79s1p7ZMPM1NXcPcqETmtuvcvMuB9ec5GXl6hFzTtSndN
	RUKsFA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jpck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 19:42:50 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f48795so12989053c88.0
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 11:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796672570; x=1797277370; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GGSgo3OET5x19jjVLmjEy6b3SVeVXeoPSoSE7GkM9FU=;
        b=TN2SPUClox0IX75hY5VOfd49Mi1QZ4GrZKNReYsz6/z02uD2KrlKxSpHxDvbETLjT+
         T+83lZFyFCgiqp43DVwJajmHKq4zWeZ5tgRCIFq9GX2ZvuNJmjEZ65ulGJCHOprEA+4x
         v/3L4EpjFrXKmLRQQW212Sb5Otv17psgpAXWEopwiR6reRR9C2WscaZWIVGnUBYJchn+
         fb+ai5U4hqst1OX2eiXR5G3DR9pIzLuyeHsZv0zhXkCN9z5mxXY44iDIZ9jTh+H5h4sg
         JQxP/Kt7h3PYKqOZzpb4e1GyMxKAWlw9J6BL9TlU364cAkVJGxSPBDgbgDoqHuWDyvQ2
         KZDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672570; x=1797277370;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGSgo3OET5x19jjVLmjEy6b3SVeVXeoPSoSE7GkM9FU=;
        b=Yi4dsqWULm9XPX4Pn/QoRp4pUcU0jj223vIJWg5L0r3UyEtNGVkv5k06qgCI9eUvnw
         yvh+XJftVfsj/gHuz9s0kZvu/0a/BNy7GncxVJ2Sd9KRaBQWHx6tFcBj2sV/1iv3tVrO
         hlfqqA2RXXx397Mtn72UtuGAmXU/b77FeSht9A13WrWOdG24vyuvnqQS11QPLHOrGzyM
         BAJJ6zVeO7/diXZ6Hy+ChjTdAB63k3yvt+y0exDYVC+hlYw1MoQx4h+x1mkyhI1wd8e1
         tO1uIbjVZH+MRwo+QaPd9rWo7a95DH9+Ryg6zFIw6R6GeVmNnTgbdoJ/zeGM+Nl2UtuN
         UVVQ==
X-Forwarded-Encrypted: i=1; AL+hErGL7lA0YqeteUm605phi+mgsplBp+iWKLTj1+/WbM2Q3B2mz4oNXhU3JErnXcDEWsXoVSwR/F+HcGwR@lists.linux.dev
X-Gm-Message-State: APuU4Z8JJiywiaBCzsWlqDeDG/eVYXG/rSp8w8IkbPHA/hncoCNsAi1Z
	csr/HWI2GoLVxEf4HuOitfd2cwHV9i1zSOvlQZ8GIDAVAgh+SaT4Wf89CLQLX8SF89u0YFDhjJo
	qMNPuLl6UjRHmdtm2N4wmYgOAcmvzZ1VERKF1SiprcW6ADcTw8j0k4Owi45wfJG7I
X-Gm-Gg: AZFdTZfYUm04zp3eEMuRNHiR7WYCFq/25qFpAS+0tPjlEHuQef4UBUXJjCXLoU+DGDe
	fbLBTJbtslwlSaUp0JGiBmn4savfZ0L0hPzjKma1FMARIUwh4PeIUt0LzL08bTUQ6xT10p+r3Ot
	0tX3ABGM9Iy643R8Py6mRpgpbYslxqoC3MN2dyK/1atiT94PG4ruUEEJshPX1nwSfnJZgA7SAIH
	AtZXi03N8RYUFNaUHjpz2M52uwiqz7zekLBd+UC5rGjzaMlFEm5Syl9icx0jv3F6gV1Zk8EOWj8
	sMylVOQnDZrf1e6KbU5DHvQ9+5GcjR/YNqTGxvVtMs79hRLwOKe8ryqIenJsvOPFn0H+n1lOKte
	NOQSdb74/qzCnda0Get0fcSCY57k0MhbA7oGl5Md856bEdPPlhYuruPMyy7LYV4NTT+8mIcaM
X-Received: by 2002:a05:701a:cc86:20b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5d70e2b6bmr10628013c88.10.1796672569840;
        Mon, 07 Dec 2026 11:42:49 -0800 (PST)
X-Received: by 2002:a05:701a:cc86:20b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5d70e2b6bmr10627946c88.10.1796672568290;
        Mon, 07 Dec 2026 11:42:48 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm37942794c88.9.2026.12.07.11.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:42:48 -0800 (PST)
Date: Mon, 7 Dec 2026 11:42:42 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <20261207114242.00001070@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-11-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-11-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OCBTYWx0ZWRfXyvcuAwxVfRN4
 V+xAswmsbcjNSpwXQ39FRyC5cpyeKNYmQFMOGn/TjCcHcGbC1/mq3F1CmzLix5tmQwpP0tZk6X6
 Vpzs/tzrwgU+PawNJPxj8ZmhRlszgV0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OCBTYWx0ZWRfX97X0eAQ1hOYn
 IPGowb+MRfl0QbPsEtV7fY77ZLFdH+ggeP7VFTcYwt3vOtygTsg6DiMAlvhI4PENFApJq0v+udW
 cVws9i1NX0cVvWmJBMj8I5eZ2F3FY+/ett4VD0qRClcR5R7gl+OkKl6GbKaB3VUJHUJRuJC3rVu
 72Pl87R5s7R8dpTP0XsfzsxGYBp98IT+9cl7FNOAZrGLeqPm2de+ih2ojXZ9R5V8sA81EDDGKoN
 8hS6aKeTJtaNLAfwRtF/+bHLIN6p25jHlyVRCBbR2EkdQLcVBsJvZOsHJi27SGefxDgXFkWdBJW
 pUMYj22ICtsSZLKSG3JLHVRKnDhTZbc3xyOgql4V7IHoLFoddjOf0oUYta7TzezN403grbjNRqa
 rFCnimpD2zfPBvV6YEFio3ZGoQ5MSI9TZ/03v8WvKnOp7pJKXqXgxZsYF/SXawN5zDiHc/25fFn
 mQUbzokLYmnsCYn+qxQ==
X-Proofpoint-GUID: OKVOpiupSWvLDEZdr9r1a4UAsUvp98vS
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b170c3a cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=zvinwuGjsHvhJ5zYjXIA:9 a=CjuIK1q_8ugA:10
 a=O8hF6Hzn-FEA:10 a=vBUdepa8ALXHeOFLBtFW:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: OKVOpiupSWvLDEZdr9r1a4UAsUvp98vS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070068

On Fri,  4 Dec 2026 11:57:17 +0000
Steven Price <steven.price@arm.com> wrote:

> At runtime, if the realm guest accesses an IPA without a stage-2
> mapping, then KVM fixes up the stage-2 mapping for the backing memory.
> 
> For memory in the lower (protected) region of IPA, verify that the
> corresponding guest_memfd page is private before delegating to the RMM.
> The RMM then maps the delegated page into the Realm.
> 
> For memory in the upper (shared) IPA region, map the backing page as
> non-secure memory. Check that a guest_memfd page is shared when the
> fault uses guest_memfd; ordinary userspace-backed memslots can only be
> mapped at unprotected IPAs and follow the normal user memory fault path.
> 
> If the fault IPA and guest_memfd attributes disagree then exit to
> userspace with KVM_EXIT_MEMORY_FAULT so the VMM can perform the required
> conversion. If a shared IPA has no memslot, KVM follows the existing
> MMIO or abort-injection path. The latter can result in injecting a SEA
> to the guest.
> 
> Realm faults may need to create RTTs, including when updating a
> mapping after a permission fault. Take the write side of mmu_lock
> and top up the MMU cache for these faults. Do not pre-fault Realm
> memory.
> 
> The lock helpers are in a header compiled by nVHE too. Make
> kvm_vm_hyp_is_distrusting() available there for the lock choice.
> 
> Co-developed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
Given I rarely dip much into KVM, take that into account for my review below.
For the KVM specific stuff I'm assuming others will cover that better than me!

All the comments are pretty much code style and organization things. The only
one I really care that much about is the wording of the comment. + my grumpy
complaints about unrelated changes. With those resolved.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index a1ae89ce3707..ee81d147336c 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

> @@ -1890,6 +1898,64 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
>  	return ret;
>  }
>  
> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
> +{
> +	struct kvm *kvm = s2fd->vcpu->kvm;
> +	bool write_fault = kvm_s2_fault_is_write(s2fd);
> +	bool exec_fault = kvm_s2_fault_is_exec(s2fd);
> +	bool is_private;
> +	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W;
> +	phys_addr_t mapped_top;
> +	kvm_pfn_t pfn;
> +	gfn_t gfn;
> +	u64 mmu_seq;
> +	void *memcache;
> +	int ret;
> +
> +	memcache = get_mmu_memcache(s2fd->vcpu);
> +	ret = topup_mmu_memcache(s2fd->mmu, memcache);
> +	if (ret)
> +		return ret;
> +
> +	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
> +	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
> +						  s2fd->fault_ipa);
> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
> +
> +	mmu_seq = kvm->mmu_invalidate_seq;
> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> +	smp_rmb();
> +
> +	if (is_private != kvm_gmem_is_private_gfn(kvm, gfn)) {
> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> +					      PAGE_SIZE, write_fault, exec_fault,
> +					      is_private);
> +		return -EFAULT;
> +	}
> +
> +	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, gfn, &pfn, NULL);
> +	if (ret) {
> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> +					      PAGE_SIZE, write_fault, exec_fault,
> +					      is_private);
> +		return ret;
> +	}
> +
> +	kvm_fault_lock(kvm);

Worth a DEFINE_GUARD() to make our lives easier?
Perhaps a follow up though given those patches sometimes attract more attention
and argument than you may want to today.

> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
> +		ret = -EAGAIN;
> +	} else {
> +		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
> +				    prot, memcache, &mapped_top);
> +		if (mapped_top > s2fd->fault_ipa)
> +			ret = 0;
> +	}
> +	kvm_fault_unlock(kvm);
> +
> +	return ret == -EAGAIN ? 0 : ret;
> +}

> @@ -2297,8 +2364,63 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
>  	return ret;
>  }
>  
> +static int realm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
> +			      const struct kvm_s2_fault_vma_info *s2vi,
> +			      enum kvm_pgtable_prot prot,
> +			      void *memcache,
> +			      struct kvm_s2_fault_result *result)
> +{
> +	struct kvm *kvm = s2fd->vcpu->kvm;
> +	bool writable = prot & KVM_PGTABLE_PROT_W;
> +	phys_addr_t mapped_top = 0, map_start = 0;
> +	long mapping_size = s2vi->vma_pagesize;
> +	kvm_pfn_t pfn = s2vi->pfn;
> +	gfn_t gfn = s2vi->gfn;
> +	int ret = -EAGAIN;
> +
> +	kvm_fault_lock(kvm);
> +	if (mmu_invalidate_retry(kvm, s2vi->mmu_seq))
> +		goto out_unlock;
> +
> +	if (mapping_size == PAGE_SIZE && s2vi->max_map_size != PAGE_SIZE) {
> +		mapping_size = transparent_hugepage_adjust(s2fd, &pfn, &gfn);
> +		if (mapping_size < 0) {
> +			ret = mapping_size;
> +			goto out_unlock;
> +		}
> +	}
> +
> +	map_start = ALIGN_DOWN(s2fd->fault_ipa, mapping_size);
> +	ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, mapping_size,
> +			    prot, memcache, &mapped_top);
> +	if (mapped_top > s2fd->fault_ipa)
> +		ret = 0;
> +
> +out_unlock:
> +	/* A partial writable mapping still requires the backing folio to be dirty. */
> +	kvm_release_faultin_page(kvm, s2vi->page, mapped_top <= map_start,
> +				 writable);
> +	kvm_fault_unlock(kvm);
> +
> +	if (ret == -EAGAIN)
> +		return result ? ret : 0;
> +
> +	if (result && !ret)
> +		result->mapping_size = mapped_top == map_start + mapping_size ?
> +				       mapping_size : PAGE_SIZE;

That statement isn't particularly easy to read.  Perhaps just use an if / else and
burn a few more lines for readability.

	if (result && !ret) {
		if (mapped_top == map_start + mapping_size)
			result->mapping_size = mapping_size;
		else
			result->mapping_size = PAGE_SIZE;
	}

> +
> +	return ret;
> +}
> +
> +typedef int (*kvm_s2_fault_map_fn)(const struct kvm_s2_fault_desc *s2fd,
> +				   const struct kvm_s2_fault_vma_info *s2vi,
> +				   enum kvm_pgtable_prot prot,
> +				   void *memcache,
> +				   struct kvm_s2_fault_result *result);
> +
>  static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
> -			  struct kvm_s2_fault_result *result)
> +			  struct kvm_s2_fault_result *result,
> +			  kvm_s2_fault_map_fn fault_map)
>  {
>  	bool perm_fault = kvm_s2_fault_is_perm(s2fd);
>  	struct kvm_s2_fault_vma_info s2vi = {};
> @@ -2309,8 +2431,9 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>  	/*
>  	 * Permission faults just need to update the existing leaf entry,
>  	 * and so normally don't require allocations from the memcache. The
> -	 * only exception to this is when dirty logging is enabled at runtime
> +	 * exceptions are when dirty logging is enabled at runtime

This doesn't work as a change. Plural exceptions, singular thing (the and
seems to be about the two parts of the condition).   You are adding a second
one but in a different sentence. Use some formatting to avoid this confusion.

	The exceptions to this are:
	- Dirty logging is enabled at runtime and a fault needs to collapse a block
	  entry into a table.
	- Realms can require new RTT levels when replacing a mapping.

>  	 * and a fault needs to collapse a block entry into a table.
> +	 * Realms can also require new RTT levels when replacing a mapping.
>  	 * Under pKVM a permission fault can also collapse pages into a block,
>  	 * which needs a fresh mapping object, and the hypervisor requires the
>  	 * min-pages memcache even when the install allocates nothing.
> @@ -2340,7 +2463,7 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>  		return ret;
>  	}
>  
> -	return kvm_s2_fault_map(s2fd, &s2vi, prot, memcache, result);
> +	return fault_map(s2fd, &s2vi, prot, memcache, result);
>  }

>  
>  /* Resolve the access fault by making the page young again. */
> @@ -2461,10 +2602,10 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
>   */
>  int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  {
> +	struct kvm *kvm = vcpu->kvm;
>  	struct kvm_s2_trans nested_trans, *nested = NULL;
>  	unsigned long esr = kvm_vcpu_get_esr(vcpu);
>  	struct kvm_s2_mmu *mmu = vcpu->arch.hw_mmu;
> -	struct kvm *kvm = vcpu->kvm;

Why this move?  Feels unrelated.

>  	phys_addr_t fault_ipa; /* The address we faulted on */
>  	phys_addr_t ipa; /* Always the IPA in the L1 guest phys space */
>  	struct kvm_memory_slot *memslot;
> @@ -2557,8 +2698,9 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  		nested = &nested_trans;
>  	}
>  
> -	gfn = ipa >> PAGE_SHIFT;
> +	gfn = kvm_gfn_from_fault(kvm, ipa);
>  	memslot = gfn_to_memslot(kvm, gfn);
> +
Grumpy hat on.  Unrelated change. Good to avoid this sort
of change in a patch doing anything else.

>  	hva = gfn_to_hva_memslot_prot(memslot, gfn, &writable);
>  	write_fault = esr_abt_is_write_fault(esr);
>  	if (kvm_is_error_hva(hva) || (write_fault && !writable)) {

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index f176ea9184d7..d48481a33f8f 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +static int realm_map_protected(struct kvm *kvm,
> +			       unsigned long ipa,
> +			       kvm_pfn_t pfn,
> +			       unsigned long map_size,
> +			       struct kvm_mmu_memory_cache *memcache,
> +			       phys_addr_t *mapped_top)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	phys_addr_t phys = __pfn_to_phys(pfn);
> +	phys_addr_t rd = realm->rd_phys;
> +	phys_addr_t delegated_phys;
> +	unsigned long ipa_top;
> +	unsigned int retries = 0;
> +	long ret = 0;
> +
> +	if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
> +		    !IS_ALIGNED(ipa, map_size)))
> +		return -EINVAL;
> +
> +	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
> +		if (delegated_phys == phys) {
> +			/*
> +			 * It's likely we raced with another VCPU on the same
> +			 * fault. Assume the other VCPU has handled the fault
> +			 * and return to the guest.
> +			 */
> +			return 0;
> +		}
> +		/* Partial delegation - map as much as we can */
> +		map_size = delegated_phys - phys;
> +	}
> +
> +	ipa_top = ipa + map_size;
> +
> +	while (ipa < ipa_top) {
> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
> +		unsigned long range_desc = addr_range_desc(realm, ipa, phys,
> +							   ipa_top - ipa,
> +							   RMI_OP_MEM_DELEGATED);
> +		unsigned long call_top = ipa + RMI_ADDR_RANGE_COUNT(range_desc) *
> +			rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(range_desc));

This isn't great to read an occurs a couple of times.  Maybe a helper to get
the length that the last cnt * block_size is doing.

> +		unsigned long out_top;
> +
> +		ret = rmi_rtt_data_map(rd, ipa, call_top, flags, range_desc,
> +				       &out_top);
> +		if (ret < 0)
> +			goto err_undelegate;
> +
> +		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT) {
> +			/* Create missing RTTs and retry */
> +			int level = RMI_RESULT_DATA_LEVEL(ret);
> +			int req_level = KVM_PGTABLE_LAST_LEVEL -
> +				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
> +
> +			if (++retries > KVM_PGTABLE_LAST_LEVEL + 2 ||
> +			    level < realm->start_level || level >= req_level) {
> +				ret = -ENXIO;
> +				goto err_undelegate;
> +			}
> +			ret = realm_create_rtt_levels(realm, ipa, level,
> +						      req_level,
> +						      memcache);
> +			if (ret)
> +				goto err_undelegate;
> +
> +			continue;
> +		}
> +
> +		if (ret) {
> +			ret = RMI_RESULT_STATUS(ret) == RMI_BLOCKED ? -EAGAIN : -ENXIO;
> +			goto err_undelegate;
> +		}
> +
> +		/* An IRQ can stop the RMM before it maps the first entry. */
> +		if (out_top == ipa) {
> +			ret = -EAGAIN;
> +			goto err_undelegate;
> +		}
> +		if (WARN_ON_ONCE(out_top < ipa || out_top > call_top)) {
> +			ret = -ENXIO;
> +			goto err_undelegate;
> +		}
> +
> +		phys += out_top - ipa;
> +		ipa = out_top;
> +		*mapped_top = ipa;
> +		retries = 0;
> +	}
> +
> +	return 0;
> +
> +err_undelegate:
> +	/*
> +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
> +	 * A range which cannot be undelegated remains owned by the RMM.
> +	 */
> +	WARN_ON(rmi_undelegate_range(phys, ipa_top - ipa));
> +	return ret < 0 ? ret : -ENXIO;
> +}
> +
> +static int realm_map_unprotected(struct kvm *kvm,
> +				 unsigned long ipa,
> +				 kvm_pfn_t pfn,
> +				 unsigned long size,
> +				 enum kvm_pgtable_prot prot,
> +				 struct kvm_mmu_memory_cache *memcache,
> +				 phys_addr_t *mapped_top)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long attr, flags = 0;
> +	phys_addr_t rd = realm->rd_phys;
> +	phys_addr_t phys = __pfn_to_phys(pfn);
> +	unsigned long ipa_top = ipa + size;
> +	unsigned int retries = 0;
> +	long ret;
> +
> +	if (WARN_ON(!IS_ALIGNED(size, PAGE_SIZE)))
> +		return -EINVAL;
> +
> +	switch (prot & (KVM_PGTABLE_PROT_DEVICE | KVM_PGTABLE_PROT_NORMAL_NC)) {
> +	case KVM_PGTABLE_PROT_DEVICE | KVM_PGTABLE_PROT_NORMAL_NC:
> +		return -EINVAL;
> +	case KVM_PGTABLE_PROT_DEVICE:
> +		attr = MT_S2_FWB_DEVICE_nGnRE;
> +		break;
> +	case KVM_PGTABLE_PROT_NORMAL_NC:
> +		attr = MT_S2_FWB_NORMAL_NC;
> +		break;
> +	default:
> +		attr = MT_S2_FWB_NORMAL;
> +	}
> +
> +	flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_MEMATTR_MASK, attr);
> +
> +	/*
> +	 * An instruction fetch from an unprotected IPA takes a Synchronous
> +	 * External Abort in the Realm. KVM never handles an execute permission
> +	 * fault for an unprotected mapping.
> +	 */
> +	if (prot & KVM_PGTABLE_PROT_R)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
> +	if (prot & KVM_PGTABLE_PROT_W)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
> +
> +	/* TODO: Batch mappings with RMI_ADDR_TYPE_LIST. */
> +	flags |= RMI_ADDR_TYPE_SINGLE;
> +
> +	while (ipa < ipa_top) {
> +		unsigned long range_desc = addr_range_desc(realm, ipa, phys,
> +							   ipa_top - ipa,
> +							   RMI_OP_MEM_UNDELEGATED);
> +		unsigned long call_top = ipa + RMI_ADDR_RANGE_COUNT(range_desc) *
> +			rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(range_desc));
> +		unsigned long out_top;
> +
> +		ret = rmi_rtt_unprot_map(rd, ipa, call_top, flags, range_desc,
> +					 &out_top);
> +		if (ret < 0)
> +			return ret;
> +
> +		if (ret) {
> +			/* Create missing RTTs and retry */
> +			int level = RMI_RESULT_DATA_LEVEL(ret);
> +			int req_level = KVM_PGTABLE_LAST_LEVEL -
> +				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
> +
> +			if (RMI_RESULT_STATUS(ret) == RMI_BLOCKED)
> +				return -EAGAIN;
> +			if (RMI_RESULT_STATUS(ret) != RMI_ERROR_RTT ||
> +			    ++retries > KVM_PGTABLE_LAST_LEVEL + 2 ||

Perhaps a comment on why that number of retries? Seems very specific!

> +			    level < realm->start_level)
> +				return -ENXIO;
> +
> +			/* Replace an existing mapping to update its permissions. */
> +			if (level >= req_level) {
> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
> +							 memcache);
> +				continue;
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, ipa, level,
> +						      req_level,
> +						      memcache);
> +			if (ret)
> +				return ret;
> +
> +			continue;
> +		}
> +
> +		/* Retry the fault after releasing mmu_lock to service the IRQ. */
> +		if (out_top == ipa)
> +			return -EAGAIN;
> +		if (WARN_ON_ONCE(out_top < ipa || out_top > call_top))
> +			return -ENXIO;
> +
> +		phys += out_top - ipa;
> +		ipa = out_top;
> +		*mapped_top = ipa;
> +		retries = 0;
> +	}
> +
> +	return 0;
> +}
> +
> +int realm_map_ipa(struct kvm *kvm, phys_addr_t ipa,
> +		  kvm_pfn_t pfn, unsigned long map_size,
> +		  enum kvm_pgtable_prot prot,
> +		  struct kvm_mmu_memory_cache *memcache,
> +		  phys_addr_t *mapped_top)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	*mapped_top = 0;

My gut instinct would say put that in the if block rather than
having the ugly, set then set it to something else in the good path.
I'd hope the caller never uses it anyway if we return an error and this
is just defensive API stuff.

> +	if (kvm_realm_state(kvm) != REALM_STATE_ACTIVE)
> +		return -EBUSY;
> +
> +	ipa = ALIGN_DOWN(ipa, map_size);
> +	*mapped_top = ipa;
> +	if (!kvm_realm_is_private_address(realm, ipa)) {
> +		return realm_map_unprotected(kvm, ipa, pfn, map_size, prot,
> +					    memcache, mapped_top);
> +	}
> +
> +	/* It's impossible to map protected pages read-only. */
> +	if (WARN_ON(!(prot & KVM_PGTABLE_PROT_W)))
> +		return -EFAULT;
> +	return realm_map_protected(kvm, ipa, pfn, map_size, memcache,
> +				   mapped_top);
> +}
> +
>  void kvm_destroy_realm(struct kvm *kvm)
>  {
>  	struct realm *realm = &kvm->arch.realm;

