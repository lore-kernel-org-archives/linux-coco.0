Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727511;
	b=r1CgGjIqoa8Fu+wbNq91tHMQjTNSKE98gosSUCcCUtv4Vzs/1GhLyhi0+qdioTYU2AWc
	 tRoCoblo5MhaffQu+DbNcO8WX4gIPPnSbfJepsIPSzs1KAAAQJfQrqm2n8NqiUY0h+C1u
	 S7o++yjYMtsilRxJE1/a/8mSijwRNMjmuXDZoeczWK0RG+o28STDkIRQwseeMyETuUioY
	 oefwzk2CnbiyADTJGW2PmrUrggoTp9Xs/TZOIk/Lrx0QQuN+o73sjp1JnCdhbWBUJr0xc
	 rqmyz+iq+Sa/XUrq8RDXq4Rhqry7vrxtsihepYm2D/PNh60jzz+cWmJA0YfOKLPRhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
	b=bAf0S/1OBxMCXcc7C7KgpfUJupFpxaoxxnk1vdqDo9RrTDAobHb6HXqfViR6UH4SfjEI
	 jdl/6x0J6sLOFGSivykdG2jzGBvCFKJsIbVE9FcT7WPKiluA0hPZ9CaLJP0B6/FqqKEt8
	 ZsAKIC68Ds5w3nEipCLJ6MSCn809eZ8kCCiKZmjNMZr1a3moyY0nc4WHwltfsSrK00IiX
	 CXo2j9L4eHEFtJovFF3bPtueOLAYlbXQdeEp6vvcKTZaNJYFfsMEdbdAf6N3vbdRVFuaC
	 QewpMBkprk9oDVjWIbrFqR12nMpg/FGl4cinvkuo98V5vDh6xMuIuriJdTuDFAu/Sbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Gi/Omf/P";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCh7h09G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0044F606A339
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0044F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi/Omf/P;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCh7h09G
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AhMn0956179
	for <linux-coco@lists.linux.dev>; Tue, 8 Dec 2026 10:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=; b=Gi/Omf/P/sW++81D
	+L6zv+4RCrnknassgENJMK3S6DbSGV3tbBfPsXr470mpnwiz8nRMNK9R0feXumVQ
	+djWCB47JGjNORshwBG6GN6KnsZyhl2XdkU7f7JYmL1pqilLJ0+ltS+QsrdKxrrv
	s5s2mmWfNpeMG6JdiNB95HRP2D/kLSp6cHYI3P+sp5yGbOFZJoTY1pUKkcwtxmeL
	y4MuKSAu2s8+dpfwSgma8IICo0VEodPnWY34slHBrOgS+PY5p+/780PQh7IC/mFl
	zjuRwAK61FDFQNv6ykoEsgAN3pcOzbvE8shQBSILrHBYtk685Nc5fAFh+JwnyIds
	Y7Ucsw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctrwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so839732a91.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727509; x=1797332309; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=YCh7h09Ga+APQ0dMj9cQiIChIQ5BTY6uxEr5NqWCGuFbqT0wz7qTqYlF+NzPVD5nT9
         CBpq+jZ9Izn8Umca650nxYKLAZySTlk91xEhV/bghcLd0mvvrfijazlJGEhyyiv8b6Km
         1v1UiwjJKdFGZQst/wFdo+M8F4ILhcCMuZeF76lTgrP4gQu1L+OL5Mo+yXrznU6tUIbY
         sjXf7a74wVQc42lIY0z7kfdY0ZeYWxDz+M6gCrFFLC+WBlbfOw+eCHn4216aiSLpiMCW
         xwMsv7BoBbcxOl3skSIjQ878MXQr9heEX02jJThKxh8mBTIxKXu+H9bfihVW5Rqf254O
         +4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727509; x=1797332309;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=E8bPxFDWAdQAfgWORfwv9KAd6r3i7izZcdm/40Doq8JPQLUxUyJu6nhuT8nxQs8lVo
         IEtcG574SY4Qbr8O+H6xuWv2aKrx2eo7mSCmWyldFVq96HA4Y6nFhRwtpRz6VKFJY/Qm
         6uOZ3Nj24+HnG2PJxvuk1/8eoOvuWNGkURPVLE/COpy9BOaMKTYvsdpu/RxRiGnDuo+p
         N+WXIPijcSzeTeD7FP+fbzt4WBQ7jvG02ccaP2cO1OXLAKEdk4VVVI67JCblPagbPDtQ
         fJkOas4lARswOPjkJqifu2tfqdrd9GMsQC64hKZE7B+0IFwDmCLNSexo1/9495+j+P+e
         w8Gg==
X-Forwarded-Encrypted: i=1; AL+hErH4v4QXRXxJ6HHO6oBN462bQxgJH4D064f2kX+5mDDqSB+30KgKfkEC/XfwQXbbWDdcYbds2ShIpBZr@lists.linux.dev
X-Gm-Message-State: AB4q+uEW/Il8r35/sa5voAxaSU4BEpQDjWOBUCpJDSsobyYb+zS/GFze
	GoCacUzILKTQqxi3ZNhDJUdRit+tWawYtcrre6AOdXO4tQSURtqYHHVxBGRfgqbwUajKYupSRUb
	wSpc1iWdJqUtAClLVTGO6Dxu7FlQcHC+p7aTd97j97ytulvJuE541t0riUbZW2c8E
X-Gm-Gg: AZFdTZefcYfon6Z6NbgdqC1qgBfvRP48wUGJq7AWfv1V6+9xxfH5qlN0b0nvO56gMT/
	FiANngCmqSh5Yu7KyGKTEB4kwB23gWA8yrl+3diR+51T07Ad1a92YUp441+57GAchFRVGm18L6w
	AWCwckmKh7J7AZiqetvnA+B8IKQrbk23IF9l8q0GryEjAojAERQQ0+0DMeZVS5UyEP0V4lKeShn
	OHokcAXmh/eOlqI84vnkrcUjta+G2X/VRTqd6vHyRymOk4tSgT3Ww17vlNDqUHAAfOBLiuwkfjy
	p+JNfap0R7Otra5YtKHTgkWsYMwxrvmVg2hY1bn7aHXtMfxuSFpn947Ud0FBjMR2obaKViAMHZS
	DMADKNTccbDerQ2bK2ofgnObDwIaxtvOW5ZLtMcjcabmfESy+IqIF5gFT3/ntDj467RepogB3io
	eIiyEMUrpfzpN7BWw0Af8N9vZ8EdqlOPIM7iVAeZHHa1kx0qRfKKY+F0arDnWm9JmqAKsr
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689156a91.7.1796727508754;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689132a91.7.1796727508258;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
Received: from [10.79.116.171] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm3831768a91.2.2026.12.08.02.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:28:19 +0530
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
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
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
        Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e2d5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: IiS5cprluE9QPwYrgqBzFyWCd91f3zZg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX93NlHROHStVh
 mJrlz4bMW/RJBkbjKWcvmaZZWDuj69Qk7vRdfCoVM9V+9yLsMYh1TLqGwuV/NCWHxHPiVcHZDCZ
 jXiQkohY6cw5383JhZTRaCBENvLiPqHmAHuf19M2wggB48u9p2Kglk72Xyjzmh/PdgjjaHhST8q
 BjjTanOwqVUG92D3OYdn0BNazZw+ti5t4OSS1LSiAUVYlIvOMe45rLvaWMQpmXj6oTF5AJT+0G+
 uck1IO66QH2ynmf8aW1gzLHFqc1kXOQgE5hwuoV5uTZbZxxmfHY4/wNysp3X9pZZIRczHoK2i6r
 T1/sKtHmQcSQCABmE0gPC5sxhSJvGL85SbNpg6jp8l/r5F4kQP4e9oCDwoXgvyuQc4Co4bA+1er
 UzMP6V6I+zam4HdqmGsvdDwbAKDnc1ShjjWsw/L1r4L5E2XngzsLB8Ql9FhGWkskuUQ2p7J1jPH
 Ot2GhotFYumLqHAN4ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX6CdQ0betrMNK
 No7WYbHYd90e4V3A3veqAfnsgpGxEljyU1nDjy7E4HnMiFJPbEt4So3Ym/eT5xozQLYp8nGwygz
 16I5HLFib3lDeE3hx/2G2LvZMtruX1I=
X-Proofpoint-GUID: IiS5cprluE9QPwYrgqBzFyWCd91f3zZg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

Hi Steven,

On 04-12-2026 17:27, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

[snip]

We tested the v6 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.


[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v6/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag:cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
