Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666716;
	b=CllGhUjhJFKbv2hgW1nlLIz2wQ7tGM8Cc2y1F96IOmN1bE2kRjMeIWVU6dKX4Dp1Blg7
	 /T51Xp83oOWC3haROH802Wd0Ktw4MB4t8dVE5MDNgjV2w1yAbZIuBGY6O7TwbMqeBbBMU
	 PQ+aInIy7K5bTXhcwuwVqCIx0mu7uRD+nhHghZ7cxHE7qRJBfCXrYKifTAaQnbIuk2se/
	 H2DEHnNnRuFGdL8pKwShMkjexCpaGWNL8PMlLjPQEPKTJNpImocE9AfvAuOXpLUXNRgNw
	 +uUFkMqO8DWF5DIz5IugX6McGUEKS2r6gjy2JzQNOw5cIdCk4FXyGRcS9aXl0LuOIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
	b=rdF+borA4wuRWJUH9WJ6FP35yDsWAMOYl+2+tJxJ0/TScpBW4TAhYwCpeQBRHbMBvnWa
	 /00JOUxYNujCO8px2slKc6MJyIuW+MKqV/cnjFhsBQaZt2CbnN+aPDkDrLyEeXkJ93B4I
	 dqW4HyY3UTfcznUnxk8FP1er9kUylW4a+S86QY9eX4V7H/w/ciuhGsXGu+vA3kL8UYtxO
	 GGbMlQs63Vj02WU6a16MVhAAA74MKSxp0BdL5IgIXbmKMeL4JWi8Wv51tXECHOeq4D2f6
	 UYtJv3vJCUHr/4qRIcMyUGeNYFktMLDeYDGf/vRmispDIK7hQOuRWDohpC4BoY5CF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfGgg0mV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjFVK0Rp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6210F606A33A
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 18:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6210F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfGgg0mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjFVK0Rp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVbAP062609
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 18:05:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=; b=YfGgg0mVu0AImZKF
	cuYkwmocV9PXGKEzrhoQlcdYUEJd3+lP0vHBl06ZMxNCdvqHZKhNigut7BueZjlo
	O2fdyR7qn/hzerHkxUeIStWVsJzs5nx1hupGQDh2JHG3eSnolpEdVJyGXWU6pxT5
	vBkPWt7N+GJEzvzYdTQf04JCHPRcwIOh14GxNnRON8H4v1M+iF08Vd16Xv8ChW+S
	bMMZOs04gN84nfpZqm8V2hnVYXBMJeqES2mfmWBrwk8u/nT8ohcoUwEUZxrrKnOU
	ru0j4fqNEx7mo7rsPww782asRffWtWXd0/NhL8xdcr17cSJtV7ay+LbFpLZMqVT7
	Q8hfDw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh1wqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 18:05:15 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so10413617c88.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 10:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666714; x=1797271514; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
        b=CjFVK0RpVlRkfinf1iAqvx50dRvWZO7EL/eozBY/D6KDg4NumXqNjE8aNB874ZqAoc
         RjLCYMAVztQbm/404L9DbYbpZMIzJT8Mji8anZcNXPaxMIaX3rsRUVyBOAaweGVQorXI
         EC8uSCyghpXVAsPZM+pLdgbtpT2SgbtPT6IgT4gIgFfJ3QE+n3+BnZ6ClPpdh/SpHFqL
         uYoc6+8fsYF7gAAgebkz6cDL7bPqb/GSdtCteSXCjdMHqdUw92bQuKulQhQp9WIRtb2J
         T+Je0sMAYe6yPEjz4NplZXoNikhX2i8MfMrDrKV/NrxvCQyVDGpDkV0QuCI35OlWNGxe
         pVEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666714; x=1797271514;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
        b=Fm32d/g7mBSkkHnu+kyqdxpXgqqqPpnglwzm0xZF7kIL941my9+6DrCpQs38RIGWW2
         FBCSLTitX1X1xcQPT2neN2sytwQ2DI20Qy7S7u3PDQpQybZVjc1HtroQ+ZaLP/P/v7En
         YCDzOv7UFjr6wS4GfTsz3QUef/7XJBl/AkeJA37uud+AprtPk0TuCmtC0uaDz+/mrS4t
         j0xXkqCJ0BWRvIEEt47DAiT9+95iGC3uRD3GhOWIt8ywGwEjfLnMWuYAEfzMkWxXuU+H
         AQS8MAbVaa5LD5xWtSK3fdyQEaCUsr/9Ha5whrAIt2Z8V6quvX6n4hGQ0rFjn28MZP58
         rhCg==
X-Forwarded-Encrypted: i=1; AL+hErGkHYHQvV4ZZTAokl4CIDNb2x6n7s9emCDqFC5xdsCrd3TBX1vajMDgNsRYQvhxcS9CpRNZRk1IfCQv@lists.linux.dev
X-Gm-Message-State: AB4q+uGvXz3LkMys3x6j9kY8XNs/VxPfTfvS4sOnY0MHpxldaedc7iAL
	NiZY2V6H7tWBpl1btvxYE+8wByRoVi0T0OL3R/2VLyB+tB7oNlCxsndrK7zlsJvjQrPCBVf+ZOn
	ONnSdk7XeFZO2g5zRZAy/TWATG574wP/O8dTqlLEbZAaQTTFEGUL9UdRN2MpdxS17
X-Gm-Gg: AZFdTZfnlQdE7hfyCS0tmfX23RhsOEwZq9CxSpxXPP8+Or+Oc2Qh4vGfH+Rtq565cBT
	mQJh0mAViXH6HCN9YXCAsSFOfT2TtFqSyxJxvnwR1uInyY8vm/snHYgdzmsNXJ9CgjK3wmwFEQm
	nxpCCkAvgKeIV7N6pPScAwLOdeuBCeUqWi17uUjDwDc5TMnx+jLNeheYzJQzQston9F0EOYP2JZ
	FEumD9V6XsTnf1KEwBijWhT2XQNCt8a69Yhqny+wlJK1WDH9NDBJD8nJYAkedjUQDaDbN+E0fXX
	39LwqzTWcoa4yABzpD/igOuWWUWek66GZ4FaiICl97cn7xR7K1DxsYUndxWqbvVuu3pg5NeLgNN
	ahhNHoj1NlE4hlwjHY1mYg/oJ/AO/H2tF4YWtfYEFREIxgTa4uKjjqv9+tmPOqu9AroSntBig
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr10900285eec.16.1796666713872;
        Mon, 07 Dec 2026 10:05:13 -0800 (PST)
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr10900246eec.16.1796666713037;
        Mon, 07 Dec 2026 10:05:13 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm45060307eec.5.2026.12.07.10.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:05:12 -0800 (PST)
Date: Mon, 7 Dec 2026 10:05:09 -0800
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <20261207100509.00005286@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-5-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-5-steven.price@arm.com>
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
X-Proofpoint-GUID: ZClWqPUN65GD158DVIyQzkzU0TI9-6D4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX0a0MPmyFOZ1r
 QgV1MD+Z8io1LxLG98Rn19TeDnhE3D/ZqbMm1otF10T+jVudqWOUcm6ZeySavTsfXuIOCfXtQQb
 FJFyzlWrMKt8mFi/rxiUqjEVSlLsChw=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16f55b cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=UJGvvl4IgURAWtrpaGgA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX/pzCan9SE7n6
 PGvxQWOo5Rd8Se1+JL5JmbicI/m/m0deoiE2yqo0ML9/87wQHhmQvwoZVcCFrQqzEEnHim8PwOI
 UYTatzhLfsuyN8RzsRReWKyR6Lwwt7KmCfF+A8n+/VVA27W32zc0bFzDapdTyZTv4mcrW3wf/Dt
 4zdE3L5OwNRiwR4cZwgAQ8SsrezMNazDuShVBLQgS2ygbupqewFTL72suv30fecYpNRl2cvi6tE
 MKw2End807NVfqKxo6Nr30FBspeBYqpBfHyO50h2yDv1zTvDVYGODrOiEhv++xoECKlWEGdhEJ9
 ZXcvpCR9hzBnPJ4lOAWgTximdGyu83H0Ho9V5eGkTVj8bjHcCAkbUy6hjZPeXba1Y++p9Mbmlfj
 VGHhBYL3fxkZ/9vywB/F/BXlzlOgAx3CZN/YgW1Yz9hMKsuhnNS2LLaf7LdVlHpnwmkxexvLDwG
 kqRxc39wdf4CyPqnzSA==
X-Proofpoint-ORIG-GUID: ZClWqPUN65GD158DVIyQzkzU0TI9-6D4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

On Fri,  4 Dec 2026 11:57:11 +0000
Steven Price <steven.price@arm.com> wrote:

> Introduce the skeleton functions for creating and destroying a realm.
> The requested IPA size is checked against both the KVM and RMM limits.
> 
> The actual work of constructing the realm will be added in future
> patches.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

I wondered a bit on whether it would be cleaner to move this
is_realm checks inside the calls and then call the create and destroy
unconditionally.  However I see that pkvm is done how you have it here
so for local consistency fair enough.


Another little wrapping comment to tidy up if you are doing another
spin.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> ---
> Changes since v4:
> - Simplify RD teardown now that a created Realm always has an RD.
> 
> Changes since v3:
> - Use the preceding destruction dispatch instead of a temporary
>   Realm-specific check in kvm_stage2_destroy().
> 
> Changes since v2:
> - Move ARM_RMM_RMI selection and rmi.o build registration here.
>   Store the RD physical address from the outset and free SRO state
>   on Realm teardown errors.
> 
> Changes since v1:
> - Cap the Realm IPA size at the smaller KVM and RMM limit, and record
>   the selected IPA size when initializing Realm state.
> ---
>  arch/arm64/include/asm/kvm_rmi.h | 23 +++++++++++++
>  arch/arm64/kvm/Kconfig           |  1 +
>  arch/arm64/kvm/Makefile          |  2 +-
>  arch/arm64/kvm/arm.c             |  9 +++++
>  arch/arm64/kvm/mmu.c             |  7 +++-
>  arch/arm64/kvm/rmi.c             | 58 ++++++++++++++++++++++++++++++++
>  6 files changed, 98 insertions(+), 2 deletions(-)
>  create mode 100644 arch/arm64/kvm/rmi.c
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 67f16793b4d0..4ac1af622872 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -6,6 +6,9 @@
>  #ifndef __ASM_KVM_RMI_H
>  #define __ASM_KVM_RMI_H
>  
> +#include <linux/arm-smccc-rmi.h>
> +#include <linux/kvm.h>
> +
>  /**
>   * enum realm_state - State of a Realm
>   *
> @@ -50,10 +53,30 @@ enum realm_state {
>  /**
>   * struct realm - Additional per VM data for a Realm
>   *
> + * @rd_phys: Physical address of the RMM-managed Realm Descriptor (RD) granule
> + * @sro: Preallocated SRO state context for Realm MMU operations
>   * @state: The lifetime state machine for the realm
> + * @ia_bits: Number of valid Input Address bits in the IPA
> + * @start_level: Starting level of the Realm Translation Table
>   */
>  struct realm {
> +	phys_addr_t rd_phys;
> +	/*
> +	 * Reused by RTT map/unmap SRO commands. Those commands are only
> +	 * issued from Realm stage-2 map/unmap paths while kvm->mmu_lock is
> +	 * held for write, including Realm fault handling where
> +	 * kvm_fault_lock() takes the write side, so concurrent use is
> +	 * serialized.

Wrap comments all the way up to 80 chars.
	 * Reused by RTT map/unmap SRO commands. Those commands are only issued
	 * from Realm stage-2 map/unmap paths while kvm->mmu_lock is held for 
	 * write, including Realm fault handling where kvm_fault_lock() takes
	 * the write side, so concurrent use is serialized.

Unless you are doing something clever wrt to later changes in this patch set to
the same comments and churn reduction in which case this is fine.

> +	 */
> +	struct rmi_sro_state *sro;
>  	enum realm_state state;
> +	unsigned int ia_bits;
> +	int start_level;
>  };


> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index d79e5451923d..7c22d9474a38 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -300,6 +300,13 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  
>  	bitmap_zero(kvm->arch.vcpu_features, KVM_VCPU_MAX_FEATURES);
>  
> +	/* Initialise the realm bits after the generic bits are enabled */
> +	if (kvm_vm_is_realm(kvm)) {

Comment at top. Almost feels like it would be nicer to push the
check into init_realm, but that would be inconsistent with how
pkvm is done so fine as is.

> +		ret = kvm_init_realm(kvm);
> +		if (ret)
> +			goto err_uninit_mmu;
> +	}
> +
>  	return 0;
>  
>  err_uninit_mmu:
> @@ -364,6 +371,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  
>  	kvm_destroy_nested(kvm);
>  	kvm_arm_teardown_hypercalls(kvm);
> +	if (kvm_vm_is_realm(kvm))
> +		kvm_destroy_realm(kvm);
>  }
