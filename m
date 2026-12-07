Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665438;
	b=XOzKbkBHr7y8AVKfgTsCuhDI2aQNd5gHl6U/MWt6P6fGbkSmT69G6EJ3aZVaJSaQOR6E
	 kjYBNqezX0H8yjfFwseiL/RoENKId7kHlhYpJLyWCEHY292usLXCZA5YruuPuXqiYMCQK
	 NAekgEpz64Y9OE/pJc/uWEOoWHPK0mVW1cSKuW3BT+FutZAXlZMf/JtEsMo5ZHz576PrA
	 BLT6wuqO6BefyVXT1BvVhRpHyNkFMvx+ub47blRQHS4E5FB05L7JYaxrcOGvb8uYQ5AOn
	 E1XqVkjcWh+rfdZ1s/wJL6W+hPognB4uUzK9+fLbNB67pZ0+GCJs3SWTd7bF28Ky2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
	b=2fWZD4LJFAnZ06ny6F7LYO7QyyZYkuMkrSmpDupHtfJ3I3Z7jeLfnzrGs7tfxyYPNypE
	 I47cjOF/jLgB4y3qhGqX9UvNPAY+HzNVHTyBXfbrdHPUcK+8tsTG7P6hhYwEV72NFqprx
	 u2sBaEhbhOIOwEoGidQfq3uuePNDoBNgy5UbjnwEadQc21VcfOlnUUom3tjJPTjKepTvp
	 XRLg1O+SRzYY3javDLx8qH//HmnpSN5aGdlvVjTaSjgiN5vIOu33IXfL7jVHmI5DwNFp1
	 06p9W0uuVxqmb2UkE+5Vn+qf97TO6ga1Po36Ln9GlLs4uKxBvrifVqjNpTtuIjgiZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9l0G82B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C0B606A31D
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 17:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9l0G82B
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVDhq2226540
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 17:43:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=; b=KgUdczsRABA589fm
	UeP2OWr2LQep9aNTuEO/6lkxpOnnYt3d8bCYK2LVTdcxS6MjiVmYyPcXGZ1wlTN4
	/yOeyMukmoUpr1vcQ8REOdGVwG7PLr1y7ltDrOZiePEReHEC6Ut6UkqS3AsGk1Kk
	NLM0uLS1Wl0uPqZrW6grPKGSlNP5kOy7PKXWcYKT5J4VBO0ngjQN4+cqXOpcaOLy
	7FsxVO4Xp2FwgR921+6trNvCRULm6g9wM/NXGrPvvDUqovpIEILh9NZLq0xG9vI/
	NGRAvNCA6mgmo6WiiMf3qTIJqI8qcX48NlG/C6sTAZcwZ/2kXl33HTh5LWwE6kJ1
	DcGqNw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsa56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 17:43:56 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so10368991c88.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 09:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665436; x=1797270236; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=I9l0G82BkhhbDWvYynBiTxr0jufWX6N5yWthhVDafPGVwUti/ZKWfy0jyWWpM9k2z2
         Et8GNEzWaR7YHwINQb8h+EdFpy2sGtP0oU45wlRHzN/fqbaqoFK8pZFxGQDzQto93C8F
         SPztD9kfNh2BxXyD+bG5oIn7Jv38Ql4HFB9AYo3QK4611oN1dsmJy5CghOE6OJ7vssV3
         R9tbeCKLQcB+4HxzYQroxc/UtwhdVSTa9zXF5iTBGL+jVt5XfkH2GBMatthJFU+2vtKY
         rCyMssSXL0qgROcx8QP3CvVTjJe6UXnnV/E4TrB9ATzJBJCHQ4LjBhD3N+N4lTNLWxNC
         4hWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665436; x=1797270236;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=eS0rJsQZMwYbFYO7VayDpCq+Cyuup7NrbeL0Smn+2zRRWGMYkQ+9UsdaddZDpE2fS+
         jgKiTGj9Xxp1+j75jgphifoNHphPEaO/LfT8GQ6ohrkmfUbCl9VVmneucbMPwOCmiIdd
         g2k0U75pisTUODAKp031cDBI925qX/BX0pCPw2Ozs5uS2lVzsgh3utWr0CkBlTJ+i4H7
         zPmjlQUIDu32NXVk/xhmknevHpJtWdveVQRvJuVHzA7Kj4mHQ6xItmz8Wolxx/+7u86g
         4LUeIPCkxh7Y27VWFO2iop+oD++8TKdzhzgjq6OvThlcrbk38QuJ1qZ3r3GP8x1gyp57
         v4yw==
X-Forwarded-Encrypted: i=1; AL+hErHfE/DlVhxKiUYAfGfEbRYCUXqAYzeJyKGRytbmeYTvJrjtasXmvkFcX+9bnfKA8J3DczxxAXuiJkIr@lists.linux.dev
X-Gm-Message-State: APuU4Z/m5ESHZyGcADfVI+VrH8mILBRvjfxed4ne3t/3Yp8r4yTN/pQV
	Rltg7BX9DTXFdkrU1RhD8ypU+GlCVEZiGSwdbHWOF3zwVTbhBK5x5U6EUil7h3yEuG1nBWX6C5r
	1At3A4FQisBSh62EbwpFR+PHzB7D1vSHvw/BWq9ddK0o9N18rnpQ3wLR4MUczVbqP
X-Gm-Gg: AZFdTZeV+UvEeGOlFAt9KBzfQCxFGowVISL8GE8MGQ/mCOerV2V9KXsqzDTvML8O0qm
	h7G77ya/P8z0dJq/lwAhAGiU8nI4tg2weciETr3W0Xz4kjB08pRVebH5+Vkkn3xG8E1RcQ0GVXG
	r7oTWGCiR60pXi4bQYCJoBty0Odx3QXQFVXBLrNhhL+89q9HI7giny6xobbwlZ5ALWHA8B1lkBu
	H8b7ugx2Q5clT7oGJ77E77o9pp52zkRMWZ++vNlz9FiJxyI8DL0/kibP6Udo4zGcKbjF5fjWigv
	NeLSg06rmC9SFs4k5Zj1ENfSTAU5pILikck36zrOmEi8wvqn3vsMPJ90hb/igofXPZht9Kaabh/
	x+oUe/rO+NGPgFMlUWXfEJvEkxL9Y6q8vnu/FO73eYCmNXOPg+jA/YEv9AzcjVHpq/ggoph2q
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647559c88.41.1796665402031;
        Mon, 07 Dec 2026 09:43:22 -0800 (PST)
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647511c88.41.1796665401492;
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm36399474c88.13.2026.12.07.09.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Date: Mon, 7 Dec 2026 09:43:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <20261207094317.0000472c@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-3-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-3-steven.price@arm.com>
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
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16f05c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=EVoZ0LkqcxtRmrcllzEA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXxZXPkdFEVD92
 pbbBdCAfXNLnd7QUxvL/UF7ZA+FxPNjF28wEyu6l9GE0jq2BrDkvvHwsnngjO/T52+tN7/k2YQl
 icc6nEIS97/usPlUU1zs3yg+M1i+CN6isQj1z6/9//r/MmrKFDodmbvFHS5yWKqqG1dK/oeZMSw
 UXo3aMFynq9c+3PDDq4eXuR29n7UDU6P1P6mXGWQXj9udyWr/oxf+FQoCWxZ8NZzeWmr+AlJA2i
 t+PoCExE1vOwiJqbVUxxdhs8RNQec3dtLfcNz0JjqhjHYzgi7ni0T0tQu+c1n1l3jw/hgmsWBEl
 r3LjP63tiL+yKdazsFBnGONM/JWMiOjzAC/v53cjOoaq5Ofw+eSQGSI+rR7hO0Dm/GCfgN6gKmc
 3KjjbFTHarV9ScySBIyiYDBkk8hRP79H+DaQUJP+sfSJK0u8GIP/TOECXcEpD2TyqQ9VoVq68Mx
 RyZgnUY2BOJ9xVkKzHw==
X-Proofpoint-GUID: 11u4wX9xMbLynerBg1wAFRFCwUwrMxiy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXwXtTYyozWOhr
 ovcss2ffXaDfvlnb5Am5wN3BU4spXyi+GpgtpAsWIscitzpzIDlydrI2Z1XWG7j/kG6q0930Rxa
 Ejj3D40nbKw4nIYcMz1i+gFbJs4R4BQ=
X-Proofpoint-ORIG-GUID: 11u4wX9xMbLynerBg1wAFRFCwUwrMxiy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:09 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to
> handle invalidation requests with filters for a given type.
> Pass the range filter down to the stage-2 unmap operation.

Very short commit message wrap. Convention is somewhere near 75 chars
(some go for 72, but not 60!)

Personally I always find the boolean operations on enum values passed
as parameters ugly but it is valid C and used a bit in the kernel so
I guess one more case isn't too bad.

Meh, not my code to maintain, so I'm not that fussed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_host.h |  4 +++-
>  arch/arm64/kvm/mmu.c              | 31 +++++++++++++++++++++++--------
>  2 files changed, 26 insertions(+), 9 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 8438251e1d1b..9d6258b213d1 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -233,6 +233,7 @@ struct kvm_vcpu_ops {
>  };
>  
>  struct kvm_gfn_range;
> +enum kvm_gfn_range_filter;
>  struct kvm_s2_fault_desc;
>  
>  struct kvm_vm_s2_ops {
> @@ -243,7 +244,8 @@ struct kvm_vm_s2_ops {
>  					  u64 nr_pages);
>  	void (*vm_stage2_unmap_range)(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start, u64 size,
> -				      bool may_block);
> +				      bool may_block,
> +				      enum kvm_gfn_range_filter filter);
>  	int (*vm_mem_abort)(const struct kvm_s2_fault_desc *s2fd);
>  };
>  
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 7ebc8959d6fd..1c72c7a622b3 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -324,7 +324,8 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt,
>  
>  static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start,
> -				      u64 size, bool may_block)
> +				      u64 size, bool may_block,
> +				      enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  	int (*fn)(struct kvm_pgtable *, u64, u64);
> @@ -339,14 +340,16 @@ static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  
>  static void pkvm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				    phys_addr_t start,
> -				    u64 size, bool may_block)
> +				    u64 size, bool may_block,
> +				    enum kvm_gfn_range_filter filter)
>  {
>  	WARN_ON(stage2_apply_range(mmu, start, start + size,
>  				   pkvm_pgtable_stage2_unmap, may_block));
>  }
>  
>  static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
> -				  phys_addr_t start, u64 size, bool may_block)
> +				  phys_addr_t start, u64 size, bool may_block,
> +				  enum kvm_gfn_range_filter filter)
>  {
>  }
>  
> @@ -388,25 +391,36 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt, u64 addr, u
>  }
>  
>  /**
> - * kvm_stage2_unmap_range -- Clear stage2 page table entries to unmap a range
> + * kvm_stage2_unmap_range_filter -- Clear stage2 page table entries to unmap a
> + * range
>   * @mmu:   The KVM stage-2 MMU pointer
>   * @start: The intermediate physical base address of the range to unmap
>   * @size:  The size of the area to unmap
>   * @may_block: Whether or not we are permitted to block
> + * @filter: Filter for the ipa range (private and/or shared)
>   *
>   * Clear a range of stage-2 mappings, lowering the various ref-counts.  Must
>   * be called while holding mmu_lock otherwise another faulting VCPU may
>   * come in and mess with things behind our backs.
>   */
> -void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> -			    u64 size, bool may_block)
> +static void kvm_stage2_unmap_range_filter(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +					  u64 size, bool may_block,
> +					  enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	WARN_ON(size & ~PAGE_MASK);
>  
> -	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
> +	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size,
> +						   may_block, filter);
> +}
> +
> +void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +			    u64 size, bool may_block)
> +{
> +	kvm_stage2_unmap_range_filter(mmu, start, size, may_block,
> +				      KVM_FILTER_PRIVATE | KVM_FILTER_SHARED);
>  }
>  
>  void kvm_stage2_flush_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t end)
> @@ -2597,7 +2611,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  	if (!kvm->arch.mmu.pgt)
>  		return false;
>  
> -	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
> +	kvm_stage2_unmap_range_filter(&kvm->arch.mmu, gpa, size, may_block,
> +				      range->attr_filter);
>  	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
>  
>  	return false;

