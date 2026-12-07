Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673184;
	b=3Te+XjIm+lf4kMdKkwm6lckoOBTUjbP6o0muMKv6lK7/lwMBTdOFpHsf7jXuZn/tDGTi
	 952jTXo7yeRow80WxjioRslqsbrQMA9vu6vKzEbj8YKRsSx7cdDcjIcVQCXbbQnppDN3s
	 lGLuIvd3OW4N+ad73RFP7qz9gnudI6h6Vx9O7VTc7HJ8yWZIluVDeSSz4EsI8i4z9Flj2
	 iRPU1j/0J3Z0bTYImSxMPNU95kjRL/4qmGhnwdAHgPOOIqhBwyg2R+LgUEGHQ1Tqqo/BU
	 guxsSezImBXmGvLkcV3yPtUuStm76o1DSWtxkjRQTWTpeU+otwSsw9uozyQO38x6DyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
	b=ivie9lxGWaU0tLdSqWUwTlA0Cx8OjuHtSlTA1a4mDKl3U/AV+W92QVnSSgh31HPWfbwK
	 Erude7ECmdyLh+koAI5OJXUt6otFhwLiTrz1NdQ8RsamR84/zxH0gretv0UAJXXqAWocz
	 J8KIvBliBZJDLwrFPFAJpY1AnBvw02hD4+eG+M1jqp2yuM4yRtc38yBkPF6qJ5ZpW7fEx
	 LluZdCn1oO89M4neuoTxwPZYujGI2s6kfCQfZM+y60bJ4jW6m3gBqqEXm3ZjH8JA41zkb
	 JCQ9wi7wH5ihdp4erGfnaB0bRXJFJS9ukWXg/HYDsYfgdpukQA25xoK/BEujTessMAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bv0Zc9Hb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD16606A32D
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 19:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bv0Zc9Hb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWEKQ472554
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 19:53:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=; b=BIsd4VHLe4YZ7vwy
	fFy13orJ+tjfml3NYGdljI+6WBszX5hiJIa3GSxjZT1JGy5N7yTe2Tu//Yd5VHGq
	eBrcOtQg/LiztXEiDzVohqksonVA0rBIE4vyY/7yakUEepv0k06TLNEOEJbPKCLd
	VNJRTIYK4MZwHn2IQF+nscVPrmFhqH4mt8Fzc99phXXa7KqRX/m6keb2KNTaOR9q
	C8AyxUl5WOwIyy4OaajuXx7ys8t/GeZAtyTkpNAfxcFiAmmbj7Q4XRo/uOWLk3Jg
	K+Gm9KDXPDY8wpaoemX11yAZDAD3bAbKBrjxGhQHZQbX8a22fsD04nfPukM0bUqm
	vR07BQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh2cdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 19:53:02 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so6985015c88.0
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 11:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673182; x=1797277982; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=Bv0Zc9HbK/S4YH1tPHfgU/thpCpiClqWQFwZR0znuX3cGw4dGMBmIIW8Ym4l5WyP9O
         WpMVn6sC3LCBjAZaqnx/EWd60e0z9Nhfukb9MtUcdGSE8Lrqn4ZG06f4O4gflVh9jWEk
         8FyB+ftMwLW0G0odm1AERNJ5Ph4uPRMAfodb9CN6H/pIFAGkk+4+DPxRbwLoenmvSPip
         yKKLyp6xV/EamSyz8kE03ROga2D8emK62tSDq7A2aSUV1DePkFv4fBLSmkvrH05tvam/
         Nu6BJBo5+oUpBOURTceqIbqmyIamq4+slE4EfyxPH9xFhEu16XtZtvacePg7DWxMvqTp
         kwCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673182; x=1797277982;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=snqJKCqmwMhCNB2TmkqOWRF9eVvaNxG/UU+GJdyXre6S1gNaaeT4C0xzHBvzAfkJY8
         1hUaDt4baGu5UHSDNqWJ9Oo080guDWcIcvfrXg+uB8Ik/SXvPoB7RsUY2oRAOwJNgliX
         r0+ZbWQBCcL9JK/uEeUTISIiQgZh013SAv+TGBpIO+/23xL+7q4J0v+rL+SmQOcEdneS
         Tn03+hlHyskw5dpif3U7aVRtU+t35hzc13BnPegqbboJDMfVvMDhrfKiQs3yEVcUVl8c
         DUcp7BIYDBwThph93rVQd6oNGbnjgk480BN/dxIzuOKwkhqZ7fDjRxHG54grIgq1EV0c
         bOrw==
X-Forwarded-Encrypted: i=1; AL+hErEsC6FJTSRpHNzFav/STQIKJBpKK98Tq/pxz86WIgbnudYnltWC6NAzSA2zXgS3MYjrdNcKEGRxLVtW@lists.linux.dev
X-Gm-Message-State: APuU4Z+ITEd8uZpfXfSqATiWwR3rISGm0Nl7KQPXk3M+TRkrG9faSSwM
	j4MHQoMe2bQ3nGSpgyaMHIUdijCSqLyM+i0xVOuDHtb7blEhnka+9mEPCU51sifLrp266kLwrur
	G1U4HiT3tuNHhD/mqwXwcjfQtATVHMKdo7wuJOlrAPvYMFRKB5iy4hVUl9XJgRzWh
X-Gm-Gg: AZFdTZfag7klhrQw2PYyJq6UDLgaNTR90yVETN937jO0I3kvR1WK58HjWrNvTItKkRD
	kibBxsdYbr3pb28oR1IQdAv6ISOXALR+WJyMxAtL4qvJFe8WicUmSF41gRYzSN/PKXbNi4ChGWz
	kvJkdzDgVf0aWLFpsQkZS7C8hK0/QMrqFB8ebdNImL3gPBBV+0oO7A2NgSuN9YBw/nMPoEJWfgj
	0/NYymgSsH2b1XDOdoB6ZDCgssCNatkPqw43NKdfRPNCXDO/tJ/V1b4qWGAZBRnOCvNT6/PMxj5
	bCOqVAAWvBxtOOs9GVTmUAfvMSm1guAGV5pIQuZYhb+jWnNPXILNrCcDBvGLXmBCqa1KIyGDWYI
	BJhnTg+b+R2wU6aS6OdEK836YFOdAHc2m+ihOQmqLOFBxvl+YRgzPqwABC2uzyeAOlhAqrjAv
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895495c88.34.1796673181639;
        Mon, 07 Dec 2026 11:53:01 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895449c88.34.1796673180896;
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm36981763c88.2.2026.12.07.11.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Date: Mon, 7 Dec 2026 11:52:51 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, WeiLin.Chang@arm.com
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
        Vishal Annapurve <vannapurve@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>, abhishek.gupta@oss.qualcomm.com,
        Venkata Rao
 Kakani <venkata.kakani@oss.qualcomm.com>
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Message-ID: <20261207115251.00007d88@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-12-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-12-steven.price@arm.com>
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
X-Proofpoint-GUID: B7BwrcZu7VXnhin1rpEHR98zDYx7vqMv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXzHdRIKzLXnZI
 1eJMUAMI/NxdLg0FnYTZqMYqmuS8xBIy9Yy2HdMkv8lWiryFWFhjHP1Hde2TJtUn1cOe2VFKxIM
 aCxODZQSkwv5W0r32TVCPy0DJ2ZyQK4=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b170e9e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=aDL7SARVeSkY3_eHlVQA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXyo0+F+xOnR89
 7YHgsQO1XpAebfnE11Qgvf9xCeF1Xhw1BkYh+V1rLrXBCaCdaClyTgfArN+r975XZNjIS4/mVhY
 vrMks1kMKIpShN9E2Zb8cjvDyjS4bPqKAGVfM1Y3NSLkTKBpdqPswR31LypEuQwp7RIe/RLp/Ru
 V4ku08coAvcUXcYDmaos8JZ0Wlzmn57g+BG35btqUYj5/31lVmS59ByfH7F0A57PPd3IXYBqdWt
 1VZ1utTzzJkBhyh78faQ5sPLukQC6np3CjZ6/WHC/yv7TUuEfnXa266UEboMepZCaXUIumsqtvi
 QB7v1AZjO7EsacGiKrg9Pm0MebKmidApitKGCwWgYsHQYbruLnIfXVcbVnTHRJS5eEKxCWEMc/p
 dYS74CvpZw6izQ6Wq9NhpO7xqpre2PLb7WCKp45BvK8McRGDiobv9elxYOz9myihtlZ5i6CwfWt
 iQ2MPfJo824SS9RUHYg==
X-Proofpoint-ORIG-GUID: B7BwrcZu7VXnhin1rpEHR98zDYx7vqMv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

On Fri,  4 Dec 2026 11:57:18 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Register the Realm stage-2 MMU operations now that the RMM mapping
> and unmapping helpers are available. Route unmapping through the
> RMM, and use the Realm-specific fault handler for Realm memory faults.
> 
> The RMM handles TLB invalidation when stage-2 mappings change, so
> the host has no separate TLB flush to perform. Realm stage-2 does
> not support access flags, including for shared IPAs.
> 
> Realm teardown destroys non-root RTTs through RMI, so the Realm
> stage-2 destruction callback frees only the root RTT pages.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


Anyhow, I'd been meaning to find time to look at this set for a while
but am glad to say it looks to be in a pretty good state.

Hopefully others agree and next cycle we can all move on to the next one
patch set.

I checked with my colleagues earlier who confirmed we've been testing several
versions of this series. Hopefully they should confirm with an appropriate
tested-by tag. You can take this as an informal 'looks good' to us in
the meantime!

Jonathan

