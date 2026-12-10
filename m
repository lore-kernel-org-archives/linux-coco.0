Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927692;
	b=w4RHCI39ymvC5NSu3UGfdQLxs6dvwyyjnWR/1S52Zlj1p6UgiOs7o0KiMVSHUjvylrb6
	 QpYdnuDoTE2QcMnEbCkW1eyGlnfVkGauoLhbZ/UlZ9hfIGv5nW3Mjf0icL/YDCZY+l40j
	 Mgzq3qMOn8IOdXukP/94sCpb/rj+QAfCAW2n0uNCrNtnwQQFyAlGBsuppUz2yC4DqChd9
	 UcATuWbSkbeeX0YQuJoR7r+dSGKOiH9QosYtU2wWtAjqCTmC0kSk+EYoaw//oGT3a0SWb
	 +E/ngNGUenIy9h3mIFC+Fo8m5ZAMmdg3Aiq5n3P/5HPqBXWvCWH0l6fX2w9vbo/bxLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
	b=dqBn5+vCZz4PEj09Ouz8oSQkXctzA4OvnNkYwlyaTw0qdiU5m13PGUQtEB2nIhkPx3wn
	 BiB8NULa0BXwIm5AKH+hNIp+dwy09QECTKn1mdocx+gQYehDm8jIJRUkXyPrCKu/804hu
	 vkmjdIPJT5EfehgjngAOPWuofSL1vrle4DzZyJGrnVAh2lr3VR/i79FmONwYcXMCixgjm
	 JZrumZcSp+Be5LQuR0hCNxLEsKl0BYJFp+piiD6Xf5/YPHDJFIBH4o5SsTwpppA4nkQrc
	 mT6spdpZnBsFNz6stiLyBFoNEDu4JlNW8gnaJVZF4kJ01Gwm875DoSedtVVmqA5vYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+StfJcF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D98606A31A
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 18:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+StfJcF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHcuRf3900732
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 18:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=; b=gLz4atTbrZQafqU7
	PZZsEGYNRq+d0JdX54tZjJNtdWu5OrRvY34HS7f3D87ftb2Lin3lLy9s84fSrNFI
	N5WKO4hkdhClvbWs/ang4Sjolq1TP4B7JuySspYRe4e/rw3ypJtbBQqnYrdp8XEX
	jryZkeB9cPHwn0raVGiY/Rov9jatiTBFfebIBsrkyYRv2+dOCAiYVhWuA8yGRxLX
	UQlVuxjzfbBmWRLKeK6W/oI15VY03lgXPcwCWKjuEWKalyQpGDvwpwtFLAxWcXxv
	C2kRm125RjXHqWr9NEzOuWMUdWnD+4NUww3USeQVSOKggknd0TYMrVDsHJdvgEU3
	WNlB3A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjk13x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 18:34:50 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so361349c88.1
        for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 10:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796927690; x=1797532490; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=A+StfJcFkp1/BmtVaAlNddAvJdGlEL8AKJ/Goy2KIIviTfggwkzxHtmGTw0GlBdGBo
         gv/4mfXBEDvL/Mczde08MW2/03deV3QqFM8UiLYlaFeECWBoQBgg7Mw47uj57B7t1FBw
         1mzFAMnRiCzb+fZcIKg9VPMThR7N75QxzNc2jd5rlJ49ITGbd8u1xsNCvFZnRsqfeF2R
         er2JUHjxjpmJm67udaTqm8IcGDNASbAXEZu9gMpX3HkzbUJId7NjSpZW7IwsGkeBG/k6
         Wv7d4bRiBp7eAl0jiTT+rDtyc7BqP0CWksM2BT4AIvSzYrgfNDz6JlHRBmO98j6JsKNm
         /dSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927690; x=1797532490;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=1sikrx6FpBKg9Eu59IU3QfntgyzWNqs0ZZvZYElfH8pTnRk30MQkjoM+kxy3A5BiDW
         EYi9K5OhUDQ+nhzJHRozk4ooQp0tI9MbsIAsjMAqA85/mNIlLq4uYxXWL2wKmUNt+d48
         535poQAm/Pg4p+WLkA1hnCjv5vcMPes7zzRLIWSm6MbvjxJg3bWjXpoLqT4P/vQPn0xH
         lvLPncNHKLGpr4J/wweM9/uBdrS0ZFnmuuKmjLhdq2+BL+K4UXhd4XZ5yaS5KzHeynlc
         gIkKp8qVZHaCUbEznW0mJQG97doY0yo3tm9H5eqji8nHJvvEkAHefq+lpshx0smWvLGj
         MWIg==
X-Forwarded-Encrypted: i=1; AL+hErHMTgl7TApG85AiAMFyJQcZk9DULVs+zWWiiAJAGWFl7jufQkfqsYZzbZ1yE03tLek6alO5fB1/cOr2@lists.linux.dev
X-Gm-Message-State: APuU4Z9pS86+Juvnfkm4aGBxxO8cNFsL/85ovAAhK9kBfMJQnWS3DBUf
	Nc4NKsjp+S+wjxY3OBAUcjsev9F6r4U1bXQD+Mp8yF2tXDDfqevS/UckLJUwHEPZM6VEcS79g8i
	7qioqud9TjaQ7SBO/TH6D2zIe//kHWKuHF0G/ym9EdY4C0lRJMn6aWzB4gPj3MUyG
X-Gm-Gg: AZFdTZdDgsV12vXUGFyOYiHY0h070HaqUd1vOL44c8WN1nN/uzOg/6B4li3iDHZgjcd
	rmx37Nu7UpaJCgfLo19/wKGdlGssmuNtd+6DV8+1guBxemZtociq56gzOk1stZo7NuKKL1Lhq1X
	NmxNFeZx/Sl//hDYBFHfGGi0pLsnnmhnimnB9uSMl04+LQfZ8flqA8M36PcqoMPPlLKtTondu5l
	sjuAN8uda6wI8he+yZGJJEwCPsj2JWWP3Ymlq+H0mCq0vciKcEEPppy2f92s009EMS++pMv5hOC
	7ll0Tgl4DFJ/cc2/79QUwdFYavv6M4WI1EAjlf76nma7xJBrQduEeamtrUwp9WZ1+sVDTPbsPmN
	KJFGAwm1KJPR7w8oBne/tgxf3f1byvPt2vUzfr8YLLUVhGire/u5hdUPIInG40aciCZIwlXlWVQ
	==
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307228c88.27.1796927689556;
        Thu, 10 Dec 2026 10:34:49 -0800 (PST)
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307192c88.27.1796927688938;
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6156ee636sm321101c88.5.2026.12.10.10.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:34:44 -0800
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
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261210103444.00001634@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
	<20261210110722.31693-7-steven.price@arm.com>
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
X-Proofpoint-GUID: bdnCzlbiCGZm4dD0OusAludMuLZDXaCB
X-Proofpoint-ORIG-GUID: bdnCzlbiCGZm4dD0OusAludMuLZDXaCB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfX/Zk+K/3f8zGB
 VSXGIuPgZJrk1g6sw8Fnny+Ck7lzAS05Svo4G3RYeENy9eQvsviEw0tBtIFvdc/Esg8vhF9XqKP
 20nNIqdj9GgvqNaG6RsVlTpnbWm23EI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfX9uD7LpklMc94
 Rt9ne2l4Fsdpdl0W/ScS7GkTEQUWwR7ZA30DR8NiHoFVfB0WjZ0Sk29eK3GfOVWF5yttCciDov4
 vOeUjrEwg6kUNp6DYD+m8IBLgPhpSqguSSmC/4KjHSgDZR7R91ri4LZcw32jw/DT5ApuBlufU42
 95sLuxsQ7m/fvwcmXuu2nDSf2xBQd6zZS6HfYhSdos4ws+YepDOq/bUm/iXn9wB4fBEgZVUCTYd
 uP090XeU1+7iyi4WSd+pAAZOYJv4Xvg0WgS0XDjnGUDz6xt9kiNCIazVtTcvD5L0QcTrBgS5yKn
 0XNQhKq0lB6NrGRh0OUQ2XpxXkif4bIyaAX+yjXXLqFqdMQHSxcPcQEV+yqSircf6cTsn8OMDWO
 zxegdlwjQlDZbfY7JXW/qOkxZF+5b03zpmZH7f6DIfObgt2/TLnVxxelpCSavDurmCEhx1qXUFT
 vR1/3aHl2D29TtkM87g==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1af0ca cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ErGfUNjkPwPtru9cnNkA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100073

On Thu, 10 Dec 2026 11:07:16 +0000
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

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 1f83b8390b28..94ecdef07509 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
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
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			if (next_addr >= end)
> +				break;

Now I see the change I asked for (particularly the = part that hadn't occured
to me and only applies in an even more subtle corner case) I'm more convinced
by your point on v6 that it isn't necessary.  So if you are doing another
version and prefer to drop it then that is fine with me.

Either way
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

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

