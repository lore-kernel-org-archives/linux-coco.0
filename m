Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670341;
	b=ktQRteatjXhLFeJVcoVVA1erL47oh0kQJhq7nitXMbelf6QNLnWB+rEVmrH9DIC3ScSG
	 tWBI9FuIlLOuKLWqvbVrhX4GUexBoRQbyXOAIw2Vx0ixMaRXlec+ngChDUNhFzIgCb0xU
	 pwBoazUBiYhNek7WFGV2FbyN+KRc5I3n9iCOcyP3+YRbU0ydx+E7d0ck5XDfXAhjNRgl5
	 R7I4uU6gX5ASyjTs54aTZopas9F2eFNBlk9r96X2KgH/Fp0mfFWadGQgnaVvt+CTgN+E1
	 blhx/8PpcXtZ1DcIzWD+qlyffJdflZA2onhp1KktZzJnbcjI5QqRvxjLTHGSk1/D6XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
	b=Neptt7tZ74Ug40vYYmsJMumc5A27jG30IobQLyNMqMo0VvBk+XbP2mqmEsbArO8QnIRV
	 GnyvUFcS8lk2XsLYoJ91YieXlKslD8oSX8vg5Zzh7uciAfY7ruY7ZaxHUH4zSR9NrsyEp
	 qZ3jW63Xi+DlmLJ8bn/LFOEIDqj89g04IHajaRT4k1sjRUDtkk1xMUs3S4BWVtod9uydg
	 FTC9eqFN+/Cw3/P64iSzxLY0DFBtrgJ4lE3d8rxkY3YkDPx2a/PnEFRGeI/NMF735nDCD
	 +6AO6lx/6dCY1PZP/K0ug961Rv2DLrOuYZgY6HFkqV3VYIvm1SNKVczgu2DeW6W02SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmJ5l2IR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B442606A32F
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B442606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmJ5l2IR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0Xv31128062
	for <linux-coco@lists.linux.dev>; Mon, 7 Dec 2026 19:05:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=; b=hWkUCphEcvmcvJ5D
	2BX4wh1Okv7fy6Hl7QV0+O1WLgOf/tUU2SlWqwP3PdmCGeHapUwS2NbgD+nfQZcl
	VlpwzydrlMbaJ3X79yWznF/M1c2uEt11ueShBuI10O5RzmzQmJl3g1F8KT1xqff1
	Xg1llCiYKm6mnN1UJ1QFT1eOqJurUVWElSEqI1JayGRsivBG1NxqrBUqQp/mIGRX
	gapA5ThHT0jGppQgcuojpnv0/j/lSreYhVn26q3FhdjxCC5iNuRhLCxbczOPMYLL
	J1KvlSZqknMWCcCGDHxZjkYiC+cBT2Ll5oXz5wv3PknAITakoE/zKJ3x6e7qP5GE
	X7En3w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt2edn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 19:05:39 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso34815485ad.2
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 11:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670337; x=1797275137; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=HmJ5l2IRBz1XsmttGVHgKl2u8+iEOMYR3MR6i5+icdUxVDU8g6Wiu3yIm620doQI6z
         uaI+O8iXwnkR5MemBujuOc15QuvdxFwe+M7duPWPAZ1tMyUVBsSsk/SebEPay3qF+CCr
         tL8vmOnvff6Y9T+7FcJjLSoWq2KAIMIlvHVPeAsnABcWv5LjAkSLgmdnx17Bu6Dqf05K
         A7H1+QncZGVg5ujtVXVIxYVsqMx1S5pHZoMsgd9S6AP6toRtOxgzt5aXEFt3eVz9AJxb
         VFCV/FxTiw5620t0oPXx94Ed5xnJGJFNWmif0lyvYDIZblCxAgYQ0SzFMuKv7xWnQo0C
         mJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670337; x=1797275137;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=Hy0LLeEURZfAXsDHyRMLyJJxkI5ZIKTIRR+nhF/MRaUkWOKKo471CcPvAZaAE2PSep
         xZI4Hu8cCaEmtWmP2rCcr+ZV/AZJfmVRif2HUMaEIges5TJwr7iRLwv2g5CVwFG5ztMj
         xqbwdE0jD8ptOtWLT3h1RNKTt91OvAF+7Tih6jq0HNrz/4BYpzsybkce4KsANCGWTIJP
         CTbUnyp62pvOtNZPWbbTU3XvH6WWKew5tPwgEexeTDz5eEO7xpRObfsf2WmaGj/SZFyH
         x1ISOoEvWudFp5D88Vq+AJFqAXVS7tPjq0kKoNORV0AZJOYGIGrMjFOWAZNEu6cHm4Pi
         8qpw==
X-Forwarded-Encrypted: i=1; AL+hErGvklLxx56tkefBteZ8V+KxwcVlEIsVy95aIqzR9ObdyA3hYYUDzkYa2pp9n4iE2tNug61hEgzy1P4G@lists.linux.dev
X-Gm-Message-State: AB4q+uHcuPJ6vBAxjdQMpgUWzSUsEwvb5WFpIDQc6lJ2xz10ROROAr93
	Lw7LdCEwwGugSUzFNO93SdVKTi+lf++qnNV8WRNTH8LCLwbPkKfVR0Z6tZz6wRKe1aL3dTJZvR8
	Lvd16F5fxIh1dIp1fEQS0bhOYDilYjOjx5wK90Gw0BdmwstcrRAjmMCsYJanTjxsc
X-Gm-Gg: AZFdTZfV3FWbsdNJdLeub8ZYt1eCy1JHUSr8QmwyEb6InR8QtB4rq2t6qe6AwU2k8LS
	jMx6eVn6NKMdg75GrXgbsXi6VHnRP0/q4R9/2x/h6ulYhW42qTGtoO/gXvPIyypx837+ZEW03fV
	ikIBB+JMn2hlXWECrnYa+KbgF86SSiPMF2xnGTYa9zGt3/h1MduhcimOeQSdJtHoc3tiMvDXcj8
	CbsNyB++G0DaF61MUF3BvbVZom5eKY3nKSX97uOxTqv2TyCUfNLBmI1sn9E3P0HRq9XX1hXJvvW
	3oPTuFCIblRTx4+0BheGmQW/TfAqVBTdIISo+a2wqE+Mz2fctZj9q0UZ0v/lQg6sU5hw4wtYKOE
	kodjocbV7ZkoPyuhfafMWadaUhfTwlxFPWgPS+e5Bg9a9cy99JUV6I/V3ryAs5vXss+aeoxL8
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311875ad.35.1796670337411;
        Mon, 07 Dec 2026 11:05:37 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311415ad.35.1796670336960;
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm16837865ad.59.2026.12.07.11.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Date: Mon, 7 Dec 2026 11:05:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver
 Upton <oliver.upton@linux.dev>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey
 Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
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
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to
 the lower IPA half
Message-ID: <20261207110517.00001ceb@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-8-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-8-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX6poS4aQ08AbC
 Zc0Ry/xszuVY65SID0V7mIivrr4TmGVRfFXbKlLGexvFcYpcoxrSP6Qv+7OfK5XDqIFxL4fiWzI
 IFsUb6SN3Ld9WYWslrlX9pcLRlJfMNY=
X-Proofpoint-GUID: 4cW2uoKgFp2KgyGz4YfYM9LzseC2R95J
X-Proofpoint-ORIG-GUID: 4cW2uoKgFp2KgyGz4YfYM9LzseC2R95J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX/K7Zpph650fT
 V5LwsIYY3LzYw5eb7fU3mZaTw+Wjck3B9pOCz5PHxsgfyfnf9Oyv851t/d7wH09CZxHTq02mkmi
 dFun/0BvpWndneWqpBgdF2qk/FrikJfOnrkMr7k0aYNo7VDyPtNjWCOscLG+fJiy2fAswl+GNSo
 1YNNluq8m5N/oUgpCP+xq6FtzRAWtSRCiuksLSsdWLtzs5Tl/wDT+phJCAomy1gXsYQ3/F0u3lx
 8Gz8m8i7q6bkWCs1l420q2WNShojdqagUItwyvqlCva/d4vIkByo5XOlW/RqnDUxP2BhyzVotId
 GdrE/T7p5NSlThiofYRt0LFY4bOpfSCZblSto0MCN6NtPmljCUQU85Ar9DH6XcCxRZEVME8og0L
 A4lXYfJfrIHRlorP4bGfB5X7SnxPk6I3nzzMQpBCZK+aaLjBF2H+EnYyNLoIjArAXkR9erhTP3i
 SF/1YiqW2Z1Z4Vp6i1A==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b170383 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=d8koIlE_4gfH5wxemY0A:9 a=CjuIK1q_8ugA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070066

On Fri,  4 Dec 2026 11:57:14 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
With the change you've already agreed to + ideally wrap a bit
longer in the commit message.  

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


