Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670247;
	b=gUJmttm9etS4agPL2nun9dV2f2qwrXVXzWJy8iWdpW9vWCJTKpAAaiUb2+NODeC4MR1n
	 pinLookGEXRWuQ4VhSYefT8GqfjMCDqMUvForKjfRgtYprETnQ51Jf7vGb2EvH3U6paZ4
	 Oq/2+l4tqnbJCj0jVAptjTGWELdNz8p0ZhZxovnkKSWvBsdssMopfj2y0fMbiXOW+WG5l
	 zI5HHPjBIhvID2i61c+qZytPXGDJBnfwCNZam3RVbNUqexYnOpxIgRAn3j8GFdsvWgpj4
	 yqwsIbcScSTkxhcgVwwUFA0pt2EcqvxqNkSYxfMFIfqrFJva3g4y/874m4t9pHFRk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
	b=EmbuI189Uldo5FxOw5L7Ra4F2p/W69EfVeB490D9S8j4RHrTvVZYr93RXj9Tc0CBV/8Y
	 aD+w2YX8TTGrfJk3XtsJy9JtxZh+t3dagtnEvSE05l/o9SfPPZQQV5M08JPZluC9ncTNk
	 4v/vdj+zWHQOYuAGDnQoBzKo3okGLtl8PCMDqVWDxax9IA3mY9Q4AFr21KYlaLZ1pPo3C
	 tAIpnOxeBjOL/n1CR0nqgyORx68oiLycwU9GkulZR15NvW3WuYpVx7DKPOm8pnnkXDfp6
	 //idRHFS7k+Aa/x8SY1WONFobQdaJ/tNIKSYQr4OxI64YHbOFW7BE3/3yTXFUlZf6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORbrqkd0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIy3BDUL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4228606A32D
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 19:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4228606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORbrqkd0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIy3BDUL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0r6p3982091
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 19:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=; b=ORbrqkd0GVQbxGXg
	2PMwxxfJOY7/jDPVS06E2Cca26QO6tSS8BD31TsVtT3Av0K85W219VjZ0IMb0D9I
	hiGa/IBOmcF8y6DAROlLQ/123mLk6WdxTYhDQpfK8dtesKOHouwxrtbtWK9fdyKD
	9qoJAdDyNa2XNIs6uwf/ilb2gY5ffonDAhyqzvxvQXoI/4Mqr+4/Q7DY8nNQMwql
	xubIhhhQmjaCeOFgxHZTHR1GpQvIAACd3cI0Ig4Fre1Me4dmEDOGh5D5JqDd2DC4
	7EawjkTUIki7to3URVJLYx4aHV9XmtFJMWsAKC0/su9dDgX0pemMNnhCFDiMEoFU
	Wnl4HA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf423tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 19:04:05 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso35306525ad.3
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 11:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670245; x=1797275045; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
        b=hIy3BDULPlol7hBNvUruSLntV54R5gDmnDCuGcrHSbkD7igp8Xtmm4OwvF6IvdL39n
         LDch588Hj9b1BgaMt63R98/nKISWsuXInKYT4zN5T2tjrVJpC5tBM/7v5QxkYOXTVveJ
         nnk08FaZkp2o4MRGBDMoVxE41OpsRwHpernPY0ZUcRSzATBtiAdXroE49KyBDWbqxzYm
         Wpp+yYtbjFCFvuUxTmZVwKHL7e5/uXraGYnuAdUHD3j6u/xJkicVtHqe5DXTkqxbnx22
         0sXSrNzVUvAznY174PoRWJx4rCn5qmsNFG+IkEtq+gAERk4Mw306fgO9DokpJJoi5hPy
         V6hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670245; x=1797275045;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
        b=NcYhIo2pDCHFXk1Vb6vi4GNX2bOBdgNUWDG8wUL1/NZe0bmGxjwW9hcBvCciMtEAMD
         CEd/OTtoue5tbBpNxgV5bAZmjllZ54PjwFtr06oM2uoO6shAZRwg0vASEl39f+gD7cMF
         ixsOd3PBoqt9e09/A9VAIRn7Il3JUIaOf5723y1i22nJzscJc9vTiVhkSkukR55qVJLT
         rTGHiTSdNS/dEU+2PAUGKE/WH0pJuBAead7yXFsIP6Hf6X2e5nDIIYvr9Kh3mT0ECQHO
         UWupHnNP3SXM/52j/uuW+UeeJtT5+kqCse8bnMjTVY+KvxShvIVS7P8lr1TCtdIbykvH
         CiZQ==
X-Forwarded-Encrypted: i=1; AL+hErELRL51xyPGgBQkHcSIRsftO87jbL8dLt7SDwgOPYB2gnYPgvCdMVordLejJJ5Gi9Mh8iOHKskmz1+D@lists.linux.dev
X-Gm-Message-State: AB4q+uE/+HMxAvXC/FLFt3ErNfxBe+D/db3dL1H0CW4+kzR0woz6Cn1Q
	QCz1R9LC/qiCfF1TKdMQZfJanp+xH5NQB7BAvkDw+gWfj2yHICvt0W5kOzL8IznICFyKiox1Qo3
	wmLaK8QIzRV626s8WoQVALl0+7e70ml8o+KsKryY9uq8+XhST80oNP2sQiWKtQ+iX
X-Gm-Gg: AZFdTZdddLHMCHBGzjZTSenSmGKwlRKOLaCvBkfjX5HOuQE/ppgOMMkvQDyG2BFB6Vp
	fTMN9bZ7LkobmVs4TxXnHFdzBAL26Ral2piCviEoz1rQDnOxwhpzoEL6dwP/MSrnYcVqN4IZPV3
	gZAO/vE6G9T6VQvycLkGrl+53xFEHBtEq7KHnMv46PBLqAx+L1H0/TqfzP9L3PPJwfBmo6v+zwd
	64A793G76YKf9eO73kXTNBCI+VdSYD4Q8HUKoM5xOXcgJsd9ldDmBfdv1Kv62vBxBh+Nvyq6lPO
	lQFE1lNwwXb0+g4u2bkvPfw/zgzXUy6J2xcogwPabzj+Z54Wy5cVDF87FokX9eSOjEibKM/ZzeJ
	kGtZxTzNQ4LtGKGG0fUgpWX1mPRjmxPIH7AIlNq6+lWq/7MaIOAUyBNkCEdmQsGkHep0IEt0f
X-Received: by 2002:a17:902:e541:b0:2f1:9311:2da0 with SMTP id d9443c01a7336-2f1ba1a5ceamr102507145ad.65.1796670245136;
        Mon, 07 Dec 2026 11:04:05 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2f1:9311:2da0 with SMTP id d9443c01a7336-2f1ba1a5ceamr102506575ad.65.1796670244390;
        Mon, 07 Dec 2026 11:04:04 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm54856515ad.34.2026.12.07.11.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:04:03 -0800 (PST)
Date: Mon, 7 Dec 2026 11:03:58 -0800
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
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261207110358.00003dbf@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-7-steven.price@arm.com>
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
X-Proofpoint-ORIG-GUID: f8xwbfmdyJZuxFisvfHpYLSB2N71sEus
X-Proofpoint-GUID: f8xwbfmdyJZuxFisvfHpYLSB2N71sEus
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b170325 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7CQSdrXTAAAA:8 a=N_T-k97jLl5lk9PFsgIA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfXwKg9p4Jb7sm7
 wXsiDZ3iB96qtI0E1BrwtHWH9kTjTGR4GfVAZJVI3uMmWLfzbk68+ZbVKWCybb+tTk8I3WSos9k
 t4624AzjQaOw0vy7bUReiQt16XKwszo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX3Q2KfKfhM9t9
 Lba2lVDR8MEE57/Pfic3CibN5idgfcSSn0xg8ouO/LkrVAJeRo/m2vEYgcznziOGoj+shxWbhEh
 6rgbWAekYngR4I1lp+PQhQ45wYrueKYwSpblAqQ1tynJaxWssg0jaHMzxFj0mAhCz/xtNSkdOCt
 NrPesKkSAPnuk0pY2yRT6Iz68yGfN5eH1h2pmplyFpwh5cUedqu3q3BTPxT5/TSwtkUjYpLDRJu
 hf9hVhdfZVOHGK9fB8l0LhcJ/IKeFGIr42hMvHjBZR1kVV8Yo8euyxPtQKORT7V7RI8sp6gfvfC
 m1Ky/WryTQWVGPWC3ShR1D/UR3KVwv/IiFdds3BIPfqrZNpbdF1+Ydx7diGKJJopA9UhdnzZv+F
 TU9shdJUtxSrh+AKTkyBxGjydbVx35aX9QaoKOlDeQ/i2crw3dzrh4Lca6fjjiAyfJozzTNzosn
 0M3fEnxNhBM/12ATecg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070065

On Fri,  4 Dec 2026 11:57:13 +0000
Steven Price <steven.price@arm.com> wrote:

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

One of the corner cases below took more reasoning out than I think
it needs to.  Maybe for that unaligned last chunk an early exit
would be better than iterating off the end and relying on the final
call being a noop.

More than possible I'm missing something though!

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +
>  static int realm_create_rtt_levels(struct realm *realm,
>  				   unsigned long ipa,
>  				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>  	return ret;
>  }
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

As previous up to you but you could do

	for (unsigned long addr = start;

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

I'm a little confused by this path. If next_addr > end is the reason we entered
here we destroy the next level, then when we continue here we set
addr = next_addr and there for come here again but this time addr is past end
as well which seems odd. Maybe if this is that end (rather than the start of
the loop where align_addr != addr applies) a break is appropriate?

I assume is functionally fine as is because that extra realm_destroy_rtt_level()
call will just be a noop.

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

wrap to 80 chars.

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

wrap to 80 chars.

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

You've used BIT() for this elsewhere. Why a bare shift for this one?


> +}


