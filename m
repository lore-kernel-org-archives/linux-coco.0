Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670418;
	b=Ks5XaiGwdURVI8qKH+tc1q2uXd/1jjntyDgemxO4gzGA0J/U0gyAl1PTtMgJMRxlVsP1
	 tlGDo5au+0qVojIZSvZ74ud2xjPGBtOEKnkrn0LNBfMp9wQTJ0wlFnepcQ5KuS8oHqvnb
	 9xY+VaqnoDDdmUokCiqV7FPnPXk0DBIeIx4/auQyZqRpz0x4EDxMvI3D7kRKK/5Dh0+v1
	 yodhS8yrM6n87chSFLfV0I3xeFWUSL0+cbn4psAVfDC821rMzKj7BBQfRvRANuRVSMPlP
	 4VlFWE7Rth1PM/HJU3jYOlwtBtn7WjWvT98J6CyEn3md5eFLatsEF40MpdlXy9nKW3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
	b=lOUc+ScC459KGJ2B6KVYkcPcRkPJe0dHLL/yFQ7Epr4ijeKkuf/6NBx4fwVy2O8fwMYy
	 MrIT3j/lW89xyXaI2AEBHTO4JLX1nc6ZjEsUHtg95+ptUuIYYC6kvvAafVJdRBRMjQG7k
	 fAIYRKB/UhEK9giV5MLYbMElOybswbNoXAhown+qxj5+Dx4Pg9cpsQH3FPQCfq/iTVnyt
	 e3JlHWo3UoS8Skkyan9ZjbC+2Ph3U+5aUNlIogCSQGj4da9pVXswnLj1m7yfBRVo4pujJ
	 NfmFcUf1dFVe7CmoVqbcyzAzd6BdWWNdG4sVcF/LOE5GEkPsQx3K0S5zIeEc4TV/lew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRmQ1GX3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57467606A32F
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 19:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57467606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRmQ1GX3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0o1O1221679
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 19:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=; b=FK8HIKot/nmLFqLJ
	uGScMIT/aRGd9/xCK3C3Ex0MWH73dyCI5Gt/Eyc/kRUX8Aa+zw1EuVP/Jyx+U4P2
	CtaCIOOxmRBBNGSRgMb4KxOj2N1Cn285VZW7J1EEQOhYP7IxbsXUaujtbTP09nvW
	cthoCKnM7/nHPT1p+mE5KmP68f1SvRoGYARBmXcY3Um/AsfrhPSVxq/uLK6fB0zj
	1PujyQoARRN8jyrIsmCHExeZrqbxQK4vGXZyuG/x1xl79CAYnDjPIJebeA1YLYaW
	MlFgsOsVRxEcYppjrPQpIbcccNC0/W3qwalqzs7Zi5FfM/guZTT6bw9KdePrhXsr
	mM5D1g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jhyf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 19:06:57 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2273d58baso901512b3a.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 11:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670417; x=1797275217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=PRmQ1GX3mQ+Mh0e725fFatzLbBFNTYVM96XEqSOS7NWBQ96ctp0lNqgJ3uUk4P/6jp
         dw79jBm43aTiPRhkfxiD51o+sBwj+K7hR6Tka9Ove6yKLFH03OJtVOXxaIcvHKS7GZIM
         nLs0y1ST/eRjEtC3WfbswovROmsX9amS95sxNqs49s/mNDOLHEDSomGPjM1V0Wpm9UBZ
         T+hxdF8y69o9t0yMr/OhTa/Bc2G2wDxpxQqOBsv8lTON9N7ltw+H4DGOABuSnOSEvTqj
         QD5RW/pWNXlV4DxygpvbA+ZBpFxXeDQmb5pFGyNrQAH3iqea4BWW96W3zl1L9ZZxfquM
         a4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670417; x=1797275217;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=tUBwmka7+PzXYw7iV9LYoeKnj/98KDFQ2qlul9gxxQLS+ptPI42lrjZHH3UZhq+9GI
         7Y/0BvlmKx87z/tWppluh/wJAjWboLjG0zhertuP537xWxTxZC57c1zxmuklrXs5T7s8
         5EdZO0vV90GxtC8YIH7oxdlPhbIXkQajr7aaEFitRT19ALtEJ3WTJZI494ds61QVbAVz
         WkkQGqSCa/ZJKWUpDxnLx+zSf15Ja60rFJ34AkVvzaHyoFXXtWOaNnYQjjV1+fI2fjEy
         giQxhfe0Pn2wkWsUVJf0H3LqPBPQkEuqb5RnMThp3GA0tEw+z1M9HqIZ3sg++CEWMGV7
         q7zA==
X-Forwarded-Encrypted: i=1; AL+hErEAi9OE07wlIhIaoFAKGA+rkj5vW93J5rKWJ8oasMe2UyMcaYXiUeVIOIXUiafLUprKsqcaDOkXptuP@lists.linux.dev
X-Gm-Message-State: APuU4Z9Sa0s7e/66/oWksIWINnljiF83vfA5SILn3TE+ruhGnTuHvkHJ
	KMPx7lKoqNTffWxrs/+AiugjjiuJm8RuNhKJNUYwMJ7hwug14lNwJ+9Pcgj9F1gyGWIo+I93u5c
	N5IEECEqybytLOjY1mYY5oEWjuQAcy7Yy5NLuAOwmA1N7fc6KHTUi47hEr5uyiGML
X-Gm-Gg: AZFdTZdG7sYHBaUdGGDUEjXR7YXt1X6PkLDTGipIuA33eO3V6xkdSE7XWDVSwpJG2UJ
	Aj8/ozMp+sBhaK1AGEAJdGkwaWO7lrhgxugWzvBBQNC/I62Zo1RMwCKgLnJgG/qMKMnaoWTY7z1
	hG1PGJrUoDiTGcI9njmL2/aQ5e48TTnKwUy7a44LF9cLTCY/M94n3wwI71Vj8o7auQv5XSGeze1
	IK4exI661LbkTtoI4GYC5x57nOzzt85s3jzSn0nU00srT46v7ADszrbUHeZgeYoH7XACU6wEhEz
	kz7OlCuLqBGFSwnM4G9iVOVSFlfRBC5NQU/PvXMNUCHrBVKPwEuq9qJdgb6vHQqEeG/6Z2epubM
	uTfELwBJZrhAjkEU5/d5I+jeoo/mRpriUxNHIU5Qujh5hTH5lYwtUUUv+hYCjGilxniJRg0WL
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094074b3a.21.1796670416788;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094030b3a.21.1796670416325;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6655589b3a.34.2026.12.07.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 11:06:43 -0800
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
Subject: Re: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Message-ID: <20261207110643.000058e7@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-9-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-9-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX2FI+eMBhvAR6
 QqnNl+Sj4J7n4j+AIHR0lKqoOswvUhRnVfymWj47wkb4A6n2g9eDx3WAHTwHBa/KstDNyEn6zkT
 Fk8OYcTUyFw6CcCVonoZAcxIAXZk0Rg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX450bri7oqH7X
 2LVUQ2QUY2kbNS2qvpkDB2ydgSq755lesL10nEKLWMyZx+k1lt0YYzwkH7SEdOXUpazBvWAY459
 T7KT1Yal9w9CGl6TNR3Rhjptn2Ol8MvvV2avwGUlM+WHuHsj5CqRmjzFAjl4CuA1JfvDvR9YRkc
 Rc3SZ2huSs+b2JPe6SuQfTbsCBaEZlZ0I2pIQII2PGIwEkYvjH3AN0jYMTQKtW3ztw+Kcw6ck5k
 GyfcOoNg70d1U0IJcqqjEEOrN4aTUE3vpzAGwHQLZ+xPWr7647kd4D6K5Z+QqO37ELqIiV0K/vS
 EThGA4EGlAJNnBc8ooe8pO3U2gges48ccpAJRv5oC9Pt98cgN/mFuN2Wt/AqLX2HDJ0/lLGqnS0
 5ECP/Kx5JMwlCw/m1Q7B1W9k8M4hUZFflBgpbcBo0MtyeSATXWono2wpPAqf17nzT35duFBoTIs
 T93GnvjqSv/61VLbiLA==
X-Proofpoint-GUID: dxXqQ-TrzUOwvSgTakCh7K1dFCIU2CAp
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b1703d1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2Y22e6xi06-A1RESWDQA:9 a=CjuIK1q_8ugA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: dxXqQ-TrzUOwvSgTakCh7K1dFCIU2CAp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070066

On Fri,  4 Dec 2026 11:57:15 +0000
Steven Price <steven.price@arm.com> wrote:

> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
FWIW given it is so trivial!
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
