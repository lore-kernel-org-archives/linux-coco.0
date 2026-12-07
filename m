Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665739;
	b=dkvxg+HGEu6HegH79OOd4Ba2iPVrR85Fos+cRBfKyd5kuGzl1wijxT6HKqAXdGo4O7Em
	 KCMlzi0lAQK/BdkklfkHHH9MaWmkzCYJWWM8LEdmnBTwxOumLZU8MjPxwAKovV+l9IxBb
	 pkYm8+vLXxQ67dbziI2BeoDAqeZl09QQ/ElefkFYA9Rbu6kNB0rEu0yvbir0fCwzVPfIY
	 WwT3031QHwp38xbwwSBXxAUvhs1MyYpsCWoHJjtDP09PQ2+yfrajjzCTsBWTumO0JThfU
	 psdNTUR+G01u780IIyeqck2npEGssbcuO7K1GamNs1S6hT49SqiyEnpHdOl3b5YF5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
	b=wyHSF3Dhx0nY0Zud9UTkwk+zF5zqxdp8O3XwcQ5KYfB2I2fokC1b0s9YSVDJ92t3g1vQ
	 0vUbqM63TcU5kwv+YhS0DmXN1rdOcLAdzthPW7OlO6thPkURJR/BpuZwkX9w/OShW0GZa
	 oWPQLYRXyZa+Cz+ifPwwZgqJVQapofWymn59gjqJUo/PuPPXc0ljQY1Rw/nW7sc5JssBS
	 KfdRIAkdun5e/zGDQCrva+eTKH1WVz5BljeKi6ryZS4OHqrCSwuR7PkcPu9jTPsnMmLie
	 mWHl8jEWZ34e7k9T8Pu6d8KqdQGCg0BadTz0pouLG9PvFumnnDdNyJ9yLe74hJeb2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhqXqBZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718FC606A333
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 17:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhqXqBZy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVbXE1656295
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 17:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=; b=E3zHSQPw7R27L1VG
	x+++mTvNuONo012TCIMsH0OvTkh+MjSTQmFjn9qbYKcNRmDNkiSBMIHPv+qfZn6n
	dyl+krukd7yHCaXGguWyULCzVhrOqhqKH2J6nBZM3HX7p2YjU4ocfIgIAHUBeqbu
	0/gvAKaXgQj50Y9wpiwa2GpmiZ4O9kZO7qAaN3Gk0Jn3yMJJfD979EOwEZ8bpdV7
	W1gbbo89FltX0OOdnqE0JChBZoG2WZqO9ICcELiQVzm/z7/SZZTJSZyv308HkxIG
	hzBxM3NNW3TldX2bfdgB37vfRgv2wuJ8Aj57r4GwBynDwn/De5Vz9tZbInfgy0sv
	0unScg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9k0tm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 17:48:58 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8633b750a18so3589a34.1
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 09:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665737; x=1797270537; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=hhqXqBZyismud0tAf70f3YREShdrgglVWgGgSKvvUP5Oc3CmC/38KnAQkXK+IV0raz
         hFEPYCRRGEZ++DJ5EUMzMjsVPhTk+YJMpVy8OvgjCRGl7NEHwrGp2qWYI7ShOIn8QAkl
         6rcyeUh6iI6A+nc2QvX223nBP43xecQZycbaiwrAE45bqNI/q/21Z6mJd0UUudxbdd0y
         0J/VLzNuCJbyRHsM926z7qc/TCrjG4mjx5U78k82cJ7Vn9a9Z4lMv03NH6egPPPiId1N
         OJRkXciT/25mlWbuY6irNm7KgcXCaQkYGYNSAwsjkzPFRhZZlv1ZGOeaFHV3laGsvF83
         cl9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665737; x=1797270537;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=GDx3UFy5Lg3HPiYwvtoiR/j4p8FXB7lg0X/lNdER7PmJc61BqRJXJfk2SBTlEHg/Qg
         CC/ASeeZ17aeNGkKBRIrdwaT+YEz4fqGaew0tfUbMg2aWBITzsbUj/5rR5OHCQOvKIfX
         t3uCzry5sT6N6/Ka6NOZo5deUn3/nlfpGPO5UfuW5BjkUYvG2LTTlEBBLCmlYRlMciDK
         RpLqPf8lywx+Lwmk3jnmQUXDMq0zhouwwfxG/2NsJNZyS8JFAZ4WUtzqDGS4JPCGTYlv
         RiXWtcQdB+6v6nXxj2RgC8muvKYWin0EOaWOUCS0HzIynKwk6qQ2hlWqQcFcuaXDDq+q
         I1OQ==
X-Forwarded-Encrypted: i=1; AL+hErFYx45fxNJOeWLhZwUtbLpiIqiE4VbWy6LAI1aM3QRtYaQfwXS2qpvXoLLMD3ZNMIyBdFFbx0MvSj+B@lists.linux.dev
X-Gm-Message-State: APuU4Z9TeuBYr/zPsKp1q8KH/TOeYPM48pmG3AixiPYwHzoNjN55ktva
	rdhjzk5HRecp4FB8WY0EAEH1QQYYcewC5Jevl7Z3R/I5WIawqk98f6RszXZUGxcohPsUIBw8DB6
	PwHs4zZLuUbFbboxHN8BW3naJ+9pHef8bk8F5IcxYaVUF6d5ZVuPO5L7ql+klv7OG
X-Gm-Gg: AZFdTZdlyP/NOhbH1WxAuHC3FpRju2BiYwJF3PqlkWonbbXnO5nMazptBZkuXCvXDaC
	/EcbBATVfWUXEsKdCkQZVcMxb7lehfxJs7jkwH1eawL9EQlsKUyiafqlCysffFJvX3nzG0H0jj6
	qIoQ71jTs9qswL0smPbQHdMG5afUyC0RKWODe9xeVxtbgMfy21EJxx+nyU0iwUjSxpy5y8TSoZc
	+0uwHvmV54zdQ8zDPOSnip+7tiCfARpubaPS9E7AJGlYy+gBAdSAI94fc8h+fr5LGSmN4l+yUQc
	N6o2pcdpRUJGay/7+0PMofu87yQRxC8OeH+Uv32jU3SCLFHkFSDi2Xt0gp31cbBVjaeo/3wVSJS
	5SnT8pHb7LwL8vQeFaOU5VVlUqHzslaX3U1LG2PobHE3isMleziW7fZtQVtc9svlo4hH8x8k8
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661960eaf.88.1796665737389;
        Mon, 07 Dec 2026 09:48:57 -0800 (PST)
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661926eaf.88.1796665736869;
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm10580814eaf.5.2026.12.07.09.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:48:52 -0800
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <20261207094852.00004788@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-4-steven.price@arm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX3tjcMlgzAkJv
 CyfdOItwVYP45BAmuhvBaNX08iNsTXtYpOhIJe4CbqsX41cIjreq8t/vEGcvc9NkP6m2tWhJtGU
 DfE+YlF8DcyHXFZRcUPwwy/Ax7KexyO6raSV1rNtFMLaIaRGzINjgws/jsgmkU3GfhohdSJmGVv
 j3dehj8VxBxx5oufqRTkgiYozrPNXXEzV1Z+RKrlrVxj1To8Rb21E/oqqt1JQLUqdhJSHNl9RQt
 MO4bMn9J4J9CwIjYkiXqInOuM2aQ7oLkJr+xa/DC641oIKkR37xbLDCGtylJK2cJs/lYaqrh/N/
 IOcJD7EwSvmG6mJQJJgArMPSd4qUCXovYMEm2WqzJFzkI1yxPwzy/UaPheYXMEgjWhfFEFdFF9a
 tUvIxbBPNmw/t26JRVPjoMDsokzcmEnSKPhcmepxPd0SeJTj0jI5ZmTNMvnvKgbMADUCSJFBf8o
 +2yr2xppmIWMfqvlJMA==
X-Proofpoint-ORIG-GUID: EMxQ3AgFtNrE9rl4PUT8QvD0T9iHGYKg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX82pb/tYLBCol
 T0GDygE5d0NuR7BroV52UwxQ8HZ6MFoDp+MW2MF4sY2rytSuN9sBV0I8jNtRU/U6xWp3kTDpNeJ
 P+tFP7Bj54E8UDeY4bhU/kMyW5JwlAc=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16f18a cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=6sauSU7HKS4tPATi3bIA:9 a=CjuIK1q_8ugA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: EMxQ3AgFtNrE9rl4PUT8QvD0T9iHGYKg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:10 +0000
Steven Price <steven.price@arm.com> wrote:

> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
Seems like a reasonable refactor to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
