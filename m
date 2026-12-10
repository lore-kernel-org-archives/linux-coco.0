Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900758;
	b=Gfyzuo+hDwau3B4MZFs7vWQKg8CyHlEeDgskqo0/wekIDAv/PCsxF8zbzwVACdms0/9k
	 DPxiTOYJvSsEb3wTtrblgn8H0rnz4J7gakGpiW8bmbjXHH4+f4xz/vs0fdZrt9b/tMgMx
	 OKzhCFxlyiUZDCJ3vD70gaFdSBSPK5gf+jHcchV48VZQp1s6/FxNYJAsdbTS9vN0ABCY3
	 B5n/b1jT2vXPdT3vTz9spHrlwhiXf6YTKokXCPQ6vV+b9NJXyfMKFn0aQ932TnyS6/wZN
	 eSkNb/jca5U7oswHuKETeFUy8eqBh+8Myb24M4KA24VWiL1cL6KuiWZGXBst7lGDI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
	b=F9JCrKy8SFyDowhXwpxOpG9jWjksrTuu58Owbx0dUHEdGroTSKWlCPqnPGL2bQIfIH6x
	 CjL6DjFvuNsprT1znnJ5xk29Ru5ofajikmfhRe1XDhe+++liXXGSFPAhqxfEAB0lcHyb9
	 tuynB3O0HQoMYdwt+AYrsk9Y3IKs+wOm931GADQZALaVKeKTKDoOzT9LPWCZLvMnijXHG
	 R9UAHOEChJ/esaa8EmXMmWdlZa6D+qQbqqNWQ7gv1WH+tiszZFyvRsTzvaeTi3TCLxbmk
	 k4Kws3dkK51ZSWnTKF+6VuCYk0t0UkUCHzC1xE5CjDO1mwxaATRuFCrQaBkyYS2FpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDcfHDfW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4267E606A325
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 11:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4267E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDcfHDfW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6nS5k2749072
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 11:05:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=; b=eGCmQmC6Ta3FAbRS
	iuPNMotcepOCZOeO1e6Ct/v/hv9qVx/edLdF05JPzB33DEZzWe7v/n65AAVcisdW
	jcRy2KpjqSBMXtT2AuUQs7t0/RvL2pXeJT84a9f9MUrBMz/YO7ij24kqDOrpJoI4
	WOcPoJ4qtm7m8386VuRVsa36Ib5wSyw0qNnNw6Pi23vHFwFESuPk9CzXICPHNgH3
	L5PLjm/KNFBrEYJC1KhrFUBxkhOazwuqQ3pBvn8LcoYO88nMbiiXuipPp7QdJ8he
	0msqK41mn+O3LSnDVw+ASQNpIZKmi0GHZZ/HWdLY7aP3x8jNNX2RF3X2KGtE29tz
	DgHI3A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbvbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 11:05:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so17511925ad.3
        for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 03:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900756; x=1797505556; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=bDcfHDfWn1yxKeMRmwI0W/njWATIn2jzw+TuDKW4W3F0TwsV0Sluoayzf0zmlLdedp
         Voo3JFAjwyoLmlDvpjnEu6SJZ1faCopBNzOMQnBwBoSnRMX4B04rPBGWnKn5uVkWyyEV
         94M35iHKvjj2QO5EsMaGqenvkcotLLJxMEf9MtuCKzg1hW0lJ18M1CXiV7Kt4Dqwe2q4
         UJ1Tk7Xf5MIVQcQ6REYokxMynU41Y2tkOqHuHClQ0y22X0+iIgNqEXMCL7DrAb4e8L1Z
         dO4ridz03Ht/pEDj8VbDPqwKhMiTQLYsLHQMlQ/LpByU40rEDQ1muuvWt4J8jAMHMYRB
         FIfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900756; x=1797505556;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=jtbPvRfvC1hQkZ2S675uzxF5YTgNeic4R8nTmx78LoC5efjKbm6++OyTb/D+rQLSIV
         CznQs1a97HqCekwO6izatuwi9uJQMdBsIzx2NQzkYnerYhQYtUBr5Bah1ANE0FQBKVVF
         NAQlc+sI+NIlXarOQ7Fomqv7fjGQ0OMd0Yq9SbnUKgEfmXYju4g86TCkrgG0LR1Cl54j
         yycye1BzLu2lZM87W6edOpcm2EMTxwGsIHtQo1CgUw82QB0CbUOMjpa2I9ndFM+VOC7m
         RWH0AnDGE5ZUCfIYDU0dJqUxoqY+XaksqNBek8bEw/aYOoTqmCabmebZPDYKvo1VaTe8
         ZQHQ==
X-Forwarded-Encrypted: i=1; AL+hErFjlVWWhsJQCaY/d8JL6ya0GziKCPapPKDyWDEdkmAgbm+biYa3t8xKeVBPvygrEr+bGnWhutkogwb2@lists.linux.dev
X-Gm-Message-State: AB4q+uHV7REQkgPVFfPAU1V+Zzj1Fk381G2F28jbvCvytLcEwmZswLS0
	m31FhkA3slZ0Jk3WAUJqBhAC5YPfIQwVoMD3l7W79AqaDqPA5tEDoIBPlH1Q9TPw4eR5Bv/p1lq
	U59EyqOwRJ0Ub9dQj+uHT/mLXTYdIh8/IRjUweCsC18B6tYH9yIIFp+eMqe7Ergyj
X-Gm-Gg: AZFdTZdBp0JR6AtGt3pm4FfNMeiOyLTRAOCc5idU8xjZnd8BEsQ2+cyFcOKL+z8YW3P
	CfbYJ/OpV7w+KHY/cHX0KmiKd2c4t1kJNlqsu73aPlREhrB8VNLwkto3t0+NIVRRGoBxE7H3Pp/
	wq//VU90ybIj3woH7cer5jF4k3rPwzZRioQOp1Z8jqZ05r196uN5nSN+OiKl3+IRWYPTdkS8Lf6
	QMuW3tgHuUMpuzY2GJbMIiHA75DNySWH81Pwfv2dC9a9fqRdUOZNNUgqtB650KoVXn1QlLmt5Lc
	vXCI6Y1WoPFo31GTRhb49YZ2VsAarOhVNVGN58Q13wECqaahAI5zGcDUND4QmxxvKwbXCHoS8jD
	G9qGbLoupGvorATs13kktNbmHnv6rWmbzK7/O3JPoh65Um1yKd5Vgau2yIUAmUBrQu1/8wIRGzy
	T/Jwm1YZ4L3uPR3rZtcLg9mS8zYa1DY56Lvr/JI6IpsWk7GZrrMLNtxXetRjLjKjnlkA==
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60847075ad.35.1796900755484;
        Thu, 10 Dec 2026 03:05:55 -0800 (PST)
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60846625ad.35.1796900754866;
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Received: from [10.149.103.243] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59eesm37780975ad.24.2026.12.10.03.05.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Message-ID: <dcf9220e-5893-4e15-bee2-74a5bfac63eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:35:42 +0530
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
Content-Language: en-US
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX1culOK4IoSeo
 4PhGn2H/ZSC8VDfT6pc/Kh8zxliWm6fBA2X4MfWp3DSpCxPGEqaiO72XjuIQxxiYU+LLtQNDVOm
 SbmKBZm8s52Bp+qkv1F6SNAnWW5UIGA=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a8794 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=cHH7yiFQxKbe7uhbWCgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: EWKCIKj4q_JJECyNKfSFmKtrILRVNYMu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX6JaBtp2QCCQ3
 plJuxH8temkX3VPD3fM8a/n+mZuBghXU4YwM6z1pfZLI4faDwPU1PnWrSJEF6C3qD8S7Ga6flh6
 M/j7P+wKm6zLE73vYI3rMralXpmL9OQ3IxjI7RMKY4hx/zorPj/HnsWtm8f/Ey4fBlFjJUhbjtR
 D6wu5dSerV5MZKjaL1ZvaHFp9yxkSrbmUmFtawzVuw+c3365ZA2hhtpsPyazG2YaNsqXu9/LRIB
 q6ZVDd14fF/JcDr/WXEr0wzLvBFXsZX/IpvKR7+agTNggWTWneNhv3e9Qv3F0dQGkGSrCs5UlVH
 nAruJKNiHYCsTJuI22Y37RIqQ6VgGSdtFe3VCYHlxywhAcKqka8t/NbnO9ttrDc9b5e6k5CeqCN
 5URwJmfRrKe86WJwNJW+7WNKQAfY6az8ghoTYdro/w2wMCR+HXvQTabajgmAz83qbjUFnwdL4Jt
 uoT/yPXYotV8F9NFOhA==
X-Proofpoint-ORIG-GUID: EWKCIKj4q_JJECyNKfSFmKtrILRVNYMu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100044



On 04-12-2026 17:27, Steven Price wrote:
> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
> the protected IPA half, then use REALM_TERMINATE to move the Realm to
> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
> entries are not live and need no explicit unmap. Undelegate the root
> RTTs only after the RD has gone away.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> ---
> Changes since v5:
> - Place RTT teardown after the mapping helpers it calls. Use the
>    Realm unmap helper directly during destruction.
> 
> Changes since v4:
> - Clarify Realm liveness and drop the stale start-level explanation.
> - Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
>    only private mappings during teardown.
> 
> Changes since v3:
> - Match VTCR's minimum of two stage-2 levels for Realm RTTs.
> - Use explicit config_lock cleanup in Realm destruction.
> 
> Changes since v2:
> - Use the actual stage-2 start level and correct the RTT skip
>    granularity. Free SRO state on final teardown errors.
> 
> Changes since v1:
> - Tear down created Realms in both NEW and ACTIVE states. Fix the
>    RTT start level, page accounting on failed undelegation, and
>    handling of RTT granules returned by RMI.
> ---
>   arch/arm64/include/asm/kvm_rmi.h |   3 +
>   arch/arm64/kvm/mmu.c             |  17 +++-
>   arch/arm64/kvm/rmi.c             | 164 +++++++++++++++++++++++++++++++
>   3 files changed, 183 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 8d23d542bdd0..d23ec620195b 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -58,6 +58,7 @@ enum realm_state {
>    * @state: The lifetime state machine for the realm
>    * @ia_bits: Number of valid Input Address bits in the IPA
>    * @start_level: Starting level of the Realm Translation Table
> + * @stage2_unmapped: The Realm's protected stage-2 mappings have been removed
>    */
>   struct realm {
>   	phys_addr_t rd_phys;
> @@ -72,12 +73,14 @@ struct realm {
>   	enum realm_state state;
>   	unsigned int ia_bits;
>   	int start_level;
> +	bool stage2_unmapped;
>   };
>   
>   u32 kvm_rmm_ipa_limit(void);
>   
>   int kvm_init_realm(struct kvm *kvm);
>   void kvm_destroy_realm(struct kvm *kvm);
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm);
>   
>   enum kvm_gfn_range_filter;
>   
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 5e34555d4fa6..37adc20f0042 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1149,9 +1149,24 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>   	return err;
>   }
>   
> +static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
> +{
> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
> +
> +	guard(mutex)(&kvm->arch.config_lock);
> +	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
> +	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE) {
> +		kvm_set_realm_state(kvm, REALM_STATE_DYING);
> +		kvm_realm_unmap_stage2_all(kvm);
> +	}
> +}
> +

A question about the teardown flow here.

Could REALM_STATE_DEAD be handled in kvm_realm_uninit_stage2()?
If so, could the kvm_realm_unmap_stage2_all() call then be removed
from kvm_destroy_realm()?

Since kvm_destroy_realm() currently runs after kvm_uninit_stage2_mmu(),
I was wondering whether the additional unmap is needed for a specific
state.

>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>   {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);
>   	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>   }
>   
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
>   	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
>   }
>   
> +/*
> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
> + *
> + * Returns - Result of the RMI_RTT_DESTROY call, and:
> + * @rtt_granule:	RTT granule, if the RTT was destroyed.
> + * @next_addr:		IPA corresponding to the next possible valid entry we
> + *			can target
> + */
> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
> +			      int level, phys_addr_t *rtt_granule,
> +			      unsigned long *next_addr)
> +{
> +	unsigned long out_rtt;
> +	long ret;
> +
> +	ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
> +			      &out_rtt, next_addr);
> +
> +	if (ret == RMI_SUCCESS)
> +		*rtt_granule = out_rtt;
> +
> +	return ret;
> +}
> +
>   static int realm_create_rtt_levels(struct realm *realm,
>   				   unsigned long ipa,
>   				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>   	return ret;
>   }
>   
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long addr, next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {
> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA
> +			 * space, after everything is unmapped. Also we
> +			 * descend down only if we cannot destroy a
> +			 * top level RTT. Thus RMM must be able to walk
> +			 * to the requested level. e.g., a block mapping
> +			 * exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;
> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed,
> +			 * retry at this level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int realm_destroy_rtts(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned int ia_bits = realm->ia_bits;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
> +		return -EINVAL;
> +
> +	/* Root RTTs remain until after the RD has been destroyed. */
> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
> +				       0, 1UL << ia_bits);
> +}
> +
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +
> +	if (realm->stage2_unmapped)
> +		return;
> +
> +	write_lock(&kvm->mmu_lock);
> +	kvm_realm_unmap_range_filter(kvm, 0,
> +				     BIT(realm->ia_bits - 1), true,
> +				     KVM_FILTER_PRIVATE);
> +	write_unlock(&kvm->mmu_lock);
> +
> +	realm->stage2_unmapped = true;
> +}
> +
>   static int realm_unmap_cache_topup(struct kvm *kvm,
>   				   struct kvm_mmu_memory_cache *mc,
>   				   unsigned int needed, bool *lock_dropped)
> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
>   	struct realm *realm = &kvm->arch.realm;
>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>   
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,
> +	 * which also access Realm state under config_lock.
> +	 */
> +	guard(mutex)(&kvm->arch.config_lock);
> +
>   	if (!kvm_realm_is_created(kvm))
>   		goto out_free_sro;
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DYING);
>   
> +	/*
> +	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
> +	 * been destroyed and the root RTTs must be empty. Unmap protected IPAs
> +	 * and destroy any non-root RTTs before tearing down the RD. The root
> +	 * RTT pages are still owned by the RMM at this point, so keep the KVM
> +	 * pgtable alive until after REALM_DESTROY and undelegation.
> +	 */
> +	kvm_realm_unmap_stage2_all(kvm);
> +
>   	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   
> +	if (WARN_ON(realm_destroy_rtts(kvm)))
> +		goto out_free_sro;
> +
>   	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   	rmi_free_delegated_page(realm->rd_phys);
> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
>   
> +	/* Now that the realm is destroyed, free the entry-level RTTs. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +
>   out_free_sro:
>   	kfree(realm->sro);
>   	realm->sro = NULL;


Best Regards,
Lokanadha M R
