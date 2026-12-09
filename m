Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856662;
	b=3W4CncMjUTkT8l1snKPfGWSnoIroNbzY7vsObaav2Bu3uVHYdXgYmDAKkQcGAWt6CL+x
	 wnBkSmgM450yEhBMJVIuzKr0R20fdn842QVIhUQOhn5IU9nZ+HYfz7fDTb0F9VcHvBgkD
	 +1A/BKer7WhObc40T0eejr6djNvlzDKLWo4NwtiCKv33QEJVJVZWew3qxCZOOGQmYKWyS
	 UgKF8OQURAbcavBsXLD+E3PA5AQQdPh1xUBMKDDymb0LulKfhG/w2oVeEvZvu/80n0PbS
	 J91B+kHhA3mpkYDqo4n/h1zV+RfADidwysiHAzkS7KFoH6W4XlnpEpZiLhuNf7AQVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
	b=UhvCqpS6bI/4XHUZxn9OtD6tBDUCjzVd+80kfj5JtvLVU6OTtH5aXmZbCoOzz5V9jmOf
	 HrOIHcNbF4FiEYP9IBmUGsAIT1T/Tq0cH8rIAv916+agWJZI5mKcxZevch347lRVqzbQP
	 +4OvIbR/t4WNEwRLZcpC07LlKAXHr5hjE2QqB4DD7Dciy4so2vEVehZeWFNpqURibQTeG
	 E4/RqLG6oYhc0CCwFK6eScBJtsDyZIz1IcpvkBdDMHBvQ95hykFjud2iOUfTI9UeQjL8/
	 U+KFtxQ8R9Hjjf84pbifeew20WXrQwRkK+KjSS2bcq4F+mFACzzwufmo8mt+ydcn+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FhVlPKnV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBWZ7DpG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE284606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 22:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE284606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FhVlPKnV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBWZ7DpG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Gkq4w1062886
	for <linux-coco@lists.linux.dev>; Wed, 9 Dec 2026 22:51:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=; b=FhVlPKnVtgCRNdXZ
	Y/B1V0+SY2PtdrgZrYhNWZCNykxlecTjsxjIeR6+3xhye8JPalmpeA7uAlRQTZ7Y
	VdwjTNtzxgiD0ZiM4/Zcic8VtSPboe52cfpJFx0SJJWBdxrEHZQj3SMoe5kLOqfo
	6kraOnm/2bHO3NVm4i0ZlyN8vhuXMltLdTSvvKcWnxt+RwER16MgqL6VcCa4p5Bi
	nE9hyp2biaY68xODstsduDm7FLPWFfjnrB7oCZZq+YbxarTHi89qqjpZGUEAwBpu
	C5M6nCnHIENtOdQDbJhbOEVZgD5igPVpS9rOnxU5VrT2vgOu1q4aXYaDsgmAgps2
	62KAVw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqu1xd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 22:51:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504b29bfso4353660eec.1
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 14:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796856660; x=1797461460; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
        b=dBWZ7DpG2AQF9WTsblAuDg5DfnTfYnXADqCod8qYm7tiGRvbwC4rdMom7vdKilQbaa
         3LEY7okXiujjBhMP42j9VRHGP2UUztmi6yPgFQrs3I2JpJyGzaZKDLjuILxxRkGl+7Z7
         y/63UU1Gwu99tGZ2fQUfbG1c8jKnjHxZOE/klqSSGyXPAAkZKePGj+X1dopLVGtEtEbv
         8Hvw9a2wD41EsfFXx9niTklZ/FQkJ7pw11Zw+9QGiYZ1YFqfHKbjYdhI8qQnW04GX3rY
         /Nrk5oMne7KWRwzSA9Y+YjxgF5nyfWjW3xmT/OKrj4DWQj5EHPRd6reOaIVMoamtl+Gd
         D00Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856660; x=1797461460;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
        b=sfrU4axcNtebdxRpX165qikjDY6FzIh1kbwxG0NrTC4RbZAgWuBwlRTTcnjs2JDm0P
         4sW8XKepiRS8jgXMJUrDXBW7Ioz1nH0e5mn7Hpp9BPHZusT5VeAPE7KRkxZxM32ZcRXZ
         s8hiqXLqGlTYeFTwr9XJZL/B9AeBMiGn0+OoNFLE5NWCAab1Z8rEajdvk7R64K93XjqP
         rYlPMZP3SXqnW3JZwtaSgwSgEN/vZ+7NWSWEecpvP8rima+jQKRIogbRoTbEeIuheheH
         JuizwRyzezmIKB0RGIZZRUPsuzx1qZeKTImcFiL6xtiV9swq1y0bLhcAEVfdsPdGMKOh
         BDvA==
X-Forwarded-Encrypted: i=1; AL+hErEEaYP+k3jOXFU+kvCGH8sw2VzdM/STETX24EknQP3hly7HKdwwnB9WQOWnmXBYWI34jKdpCvKQsGGB@lists.linux.dev
X-Gm-Message-State: AB4q+uHNAvG5jAWvuYOa8bSfqbHGE9+IEXDdMmApFdnSQymhnMuonxNX
	Fq69p4jOgbs7fFBsRkUE8Iwp4MPsr/BXOyB3JGnkgxFkqnSc1XudXcT6+BI05X4fKZrkzfvRNp2
	Era4ygtR0rusSR3KCWyaC4NzFF0q1lrxYTjinI5Ut+LrqXAt4UlGmYCe8neRO1ads
X-Gm-Gg: AZFdTZeiPzwiMLPwAGSo+5VdIQ+Vs9Ef0t9l5CUOBT7u5G30+9jK80lai2B7zh59l68
	6Fklzl0Y1odC5pZ0To4W9vpC7hcgxTDwdVGqkq/3EjD6CJm8zdGzaTYlbwuo04a46XuLi7bc0rp
	I9TixVFFPu7OUw3WBy1kB9ktuMPe/dO47e/5bwtG3SF5HJhZe6QStKdLY/oh/5UFRtiQS9KeO5o
	HaJwzIIKmLu3qIaz7AULc2qJOkJo1ZjyGL5Snlh3eXHjd0pWOGiV1zX0tnEJBOhMYl/UQ81p4JE
	uImDlF8ErpaxTEu+GiVhwFjO2kh5bllF2qT0+n8AUTvDml25+fItWbGWpxOUCv5tKcJgEFqZe1p
	gzkxg26BguA34/qoI4wRAju//YowAsC0R7pNggMq9nDMcnaR13DVUTr7Qb3rSTlVKt104l4yM
X-Received: by 2002:a05:693c:41db:20b0:387:4a97:57a7 with SMTP id 5a478bee46e88-389bc36af5fmr4118501eec.22.1796856659446;
        Wed, 09 Dec 2026 14:50:59 -0800 (PST)
X-Received: by 2002:a05:693c:41db:20b0:387:4a97:57a7 with SMTP id 5a478bee46e88-389bc36af5fmr4118480eec.22.1796856658893;
        Wed, 09 Dec 2026 14:50:58 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm12149887eec.6.2026.12.09.14.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:50:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:50:53 -0800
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
Message-ID: <20261209145053.00004e24@oss.qualcomm.com>
In-Reply-To: <035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-11-steven.price@arm.com>
	<20261207114242.00001070@oss.qualcomm.com>
	<035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19db54 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Pwi7KILTxPg82jhz0mAA:9 a=CjuIK1q_8ugA:10 a=O8hF6Hzn-FEA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX82WO3cmPKrPS
 MsZHKfKSEa+XuWKj+ukriJ07X+Mq6Ig1cPanS0uGatUIiDboD75fWsuQqPEZcYuGpJPTHctfzhw
 +q67FWnvt/Zz5PjZIbE9aWacw0jhmcA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX7AnxYMOfAW2c
 7fj7NPKF/kH9QSyCvH0A2PVBbLZidKxF6TXncFU3SZ3NUSRa4gIpo+7UIzhZtg7ZmAooLH4gZZT
 y1uhoSGY9YzzUMBQYae56MoxAP9DAmSUbw+A63h2gwvK47yM77Das/jhBDxI6P2suifSl2IYiOe
 GToEDYP7ov6Osi7bXSg9BYGqeOnyZZEQGk60XyCy8MdCFLIac+a7aJlJpWZhq8Dy3mHkL+lUphs
 Xts44ZG6Kp63MaVsmBbqBqYO2O9/uom9GWGcOhwXcvUilBUCnZNOgv5WTlrkSs8gEGr6hR1u+Lw
 hVfhOJPjX2dfhbgNOjaSAX4Lsuq+CmU38OCKNxik5Lht8P0Jo7pW1w44yhY7KM7KBzfuOJzrpnu
 Nf4uovNc6LP9sCzGrbf9GibQUJ6CHkCEiW5rKKj8FpskPi/959d1VF1oRomSiv++/hMcauLqs+o
 gGl2e4E5ESEFYrF5/Pw==
X-Proofpoint-ORIG-GUID: Uw-ZDcYcxlUz_90KNnHUbtWOPNIVyfj-
X-Proofpoint-GUID: Uw-ZDcYcxlUz_90KNnHUbtWOPNIVyfj-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090087


> >> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
> >> +{
> >> +	struct kvm *kvm = s2fd->vcpu->kvm;
> >> +	bool write_fault = kvm_s2_fault_is_write(s2fd);
> >> +	bool exec_fault = kvm_s2_fault_is_exec(s2fd);
> >> +	bool is_private;
> >> +	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W;
> >> +	phys_addr_t mapped_top;
> >> +	kvm_pfn_t pfn;
> >> +	gfn_t gfn;
> >> +	u64 mmu_seq;
> >> +	void *memcache;
> >> +	int ret;
> >> +
> >> +	memcache = get_mmu_memcache(s2fd->vcpu);
> >> +	ret = topup_mmu_memcache(s2fd->mmu, memcache);
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
> >> +	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
> >> +						  s2fd->fault_ipa);
> >> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
> >> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
> >> +
> >> +	mmu_seq = kvm->mmu_invalidate_seq;
> >> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> >> +	smp_rmb();
> >> +
> >> +	if (is_private != kvm_gmem_is_private_gfn(kvm, gfn)) {
> >> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> >> +					      PAGE_SIZE, write_fault, exec_fault,
> >> +					      is_private);
> >> +		return -EFAULT;
> >> +	}
> >> +
> >> +	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, gfn, &pfn, NULL);
> >> +	if (ret) {
> >> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> >> +					      PAGE_SIZE, write_fault, exec_fault,
> >> +					      is_private);
> >> +		return ret;
> >> +	}
> >> +
> >> +	kvm_fault_lock(kvm);  
> > 
> > Worth a DEFINE_GUARD() to make our lives easier?
> > Perhaps a follow up though given those patches sometimes attract more attention
> > and argument than you may want to today.  
> 
> I'd prefer to handle it as a follow up - and get this series progressed.
> I can imagine arguments since there's an if() in the lock/unlock functions.

Sure follow up is fine.  The guard would be on the outer object so we
shouldn't care what lock type is taken under the hood. But indeed
a question for another day!

> 
> >> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
> >> +		ret = -EAGAIN;
> >> +	} else {
> >> +		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
> >> +				    prot, memcache, &mapped_top);
> >> +		if (mapped_top > s2fd->fault_ipa)
> >> +			ret = 0;
> >> +	}
> >> +	kvm_fault_unlock(kvm);
> >> +
> >> +	return ret == -EAGAIN ? 0 : ret;
> >> +}  

> 

