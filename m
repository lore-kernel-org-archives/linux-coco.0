Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935208;
	b=krJTfRCmMz4fiScmbCHV2W0Pk62B0luAeMOzKEVyDGbWZ6sPjALSBReT6MOg9iZhxOTe
	 JcEc+gs7yCCdW3gU/oPPA3xvM+vg+AF7/Bf7Nnjn2DMkeZhaT9yhNVHlAEbe62y2I9pXn
	 KchLD9404XRxFVPfbl74eD+G0ZSl0OUjHI07373up8towZWCHw6CxO/zd/PfeI3e8qx/v
	 lwH5l9WgSVS7Xn6VGyxcKpH48jZLLcBIIJK7U/TVHFI+y39RCgRKw+209GWw1tpybRePB
	 grxdS6qyoO527k6eG5r2Om1kMTVZ3218G0Gyhm1osTADF99WzxIRBgWI6M9vmBsiPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
	b=GvhDhoj/7fprILsKJXpTDSf9E7BBdd53mdkhGxzNxVGAEFRTp0etyH2/w61NgCaiKzdq
	 UUZNF2l+3rhFg2+EaKwsou6BWqQvPwW8acKWKBZWDU7Y5fm5+5jNQEje1Ye1Z6UF5kwoV
	 97uvBB+oRx9aJp96K3VVFzdrWbNy70awLJt5q0LDo14yX7yX+sIuthLgLXGwB0rRT2iok
	 Soe9NCtHcIFG+AHsUzHoD0LddySIirNyRfCrlsBFmTdiwNTQABqDmC0kI2OHa+JH6Up3H
	 4DLlmV4+zTVc75r/8DSBg+7q7HxsTv2qRDlMoUKRGsiwVo77wMU0JrNPZmQSQqCP+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTwGxZNu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5790606A33A
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 10:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5790606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTwGxZNu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BnjA2187653
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 10:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=; b=Jz2Qx31NlmXuz1Ho
	OoSmVJFRJskmXKghERJZ54wEVGq0ugIW0tshCU2rgBVsdd+wFuXE+EPZeRSsT0wh
	VSp/mU7Sf18wvK+a8ri6h7WkjqtyyuHNVGflgAF1+aKwDvOYIwdVQ5a+vlxa/buQ
	bA4zeEzzsevjxhJvqRSeBnjnxzyQm+K2hbPkdXv7WxxiwevuXjjx7NGQswwdOU1e
	yz53ADMQMiO8tp9uG1mA8sEZ1frd5Dk0wdWbJt16ZeK7cY3LjBK3ktwh1t8TLmuS
	hxKZFvk5mCABZkHp/pRypUuxQOawwnTQR4C4NqNTLJrdprw2p3WPoSRPawie1C3G
	4R8okg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc408hb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 10:26:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f596583959so6633665ad.2
        for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 02:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797935205; x=1798540005; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=UTwGxZNuPmRfX56IFqTwyBI/3xkDfN52+t+iOncu52Dsf5m/KJPpjB7X9EkPdPzUft
         qx/gwtFyFaJyHX/fb7zMPmA5rjftQfFvrlpgX0Fg64GDi68YyAnidcBBll8JydrHla18
         O8rYGW+e/1PcI5RaOEaxX/cPKj8jXvjeZlYPg+wr33DPFTGC7Z2tIJzFxwTnkZioJU/4
         jO/NUeSkp9+8lWaaKKG8a2V/VkQ1S6oMhvbhXDNDxXeDCbrFZfH1FqpQHGOTs4u2N9Q8
         cTMzDMI5QHrX3O2tLCCG1KlqgQclUIPaDRyPDF3EfvdbsKdpcu/lq07y7v/c+Potjw4S
         TWXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935205; x=1798540005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=nztGVSgCdM+lQHWe5zsTmRau/1+SbDhwOD3ZZJp798FghQ0tsSKREPbg0g92djdNlf
         bJ7ZKfZHb0x6ET5KxIKXstAL5N3TRhLJyO0l0ujgwCcAmPDDIAsnD/iVx9HFEiC7KACZ
         zEqqyE7fXLUaud8KObLjzwxeRER8ov6+rrYioMZa67N06XnohuHan2C9lzvOdEoS+EXb
         9YRUg0BuHngcfW3ucQHmmD63v2Er1mt149oWKYhySXCv6OytvFjzXF8AB+r/icJcLOwi
         EWGYstRgIcUYoUiY7Bom5buXkOGd4YVCcDT4ObWZhY7CPEG6tE0hd8qQu4nodpinNsXL
         l3BA==
X-Forwarded-Encrypted: i=1; AL+hErEZDUV/hn2tt6UIdIbQ1gfPPEUGtBbn9A/ENVvXhcKqGFweqaoCjptc9lm6amUn2R/Gm/n0K8D4UO/y@lists.linux.dev
X-Gm-Message-State: AB4q+uHMQvXHQJaoYIdExeXVq6hk+X/I5UQ3BnhGfAU1eDVtFsLBQK0H
	P1CePFxrnniPxK73vStH5YrdHZ1jV3LW6w8bJSazp5p13gs/lQKq5hQDKcXG10egrn3aU/qAgsq
	kR4DXbBLsk33BlN2vawg3tSb1HOMo5noEmyLRDzZEsQCZCuVuEk65ylNvI9vxRa7t
X-Gm-Gg: AZFdTZcPHjykMF3L3yQxWRdbXDRZePFY9/tAmEMqfSd0sNi7DBd4ZY9NO4UJ+/fGlsJ
	9mBJGkFQrI/7nlfbzD9fUUe9aFMD4T8XjCNjiRztcwoR5mj1IU8cmdHj7e5KbWjy9Ak1Clc+es9
	5Lt6DJU8S9A0DdgGxxfDVmzuUkjXZMQMaFlppmqPleDv+D88D2ysk2BqFkWKtwwwgZ5+SpVCYi3
	7GLARdKZjZlSKqci6DU1fcyNdrOC2mtZTc9AvrXghikOgsA6w1tuP8VkGSCdoJamgvU/DJ47XMM
	qWJYWyHUjZvpLVUqSJI0XU5vLETioK3ABOCgfLVLRlS73fNyuF+ha+8WKvc/AOMsEa0+flwnq1e
	ZnS3SLNB9/tWD0wVEDrTioLOB6T9fSG4dHsd+a43Td34tQsf7mu5EzdYSCZKyo3NZ+t+GUuq4bv
	e3Rm0LcoAr/DDsCX+W7wc=
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728975ad.57.1797935205294;
        Tue, 22 Dec 2026 02:26:45 -0800 (PST)
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728625ad.57.1797935204776;
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Received: from [192.168.29.252] ([49.37.100.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm66654615ad.55.2026.12.22.02.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Message-ID: <b13e28a9-5b10-484e-8dbc-826dae7cd09e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:56:32 +0530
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
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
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
        Kohei Enju <enju.kohei@fujitsu.com>,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
        lokanadha.r@oss.qualcomm.com
References: <20261216161749.161009-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZtZZi-ONQUQzKD4hnZa9jwQrdvXcfVcb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX+XTW2hPxZ0Rh
 03EL263lnI22c7Ct2v8kq1brjCSffodoYD9yM7CC0yqi7sg5WZIM6Dxl9A+nhZHWY/xNEIDH/eP
 0WdQ529xxOrwQEEdzoCzQwHDU+v3fxqsyOr+CIiqWwRRX2P0q3ec7S3iDtqON1y6gNpODmLPUje
 fZX9aOxb9hOI/2jMwm+myhoU3sMkGtLx48YkD48FWN8pHaseYvD8GMRhoEeLdU/Ey0Qhcy5RHJe
 e8wM5GbeutEhQ5sIhsUrNiCriArggT8FloS9bOWaUJ5pENCs8YS5yWlHW8w5uGSuM3SVe6t3AU/
 /fCUtFK/hJzQupPRoXEfQR3Zwtu6H2ngNJDOscMDVpUmzSYiQTuiS/LfEfakkjlwzD2OfiL68lx
 X4Aakygw/P7v1JL+QDt3+iG1mz4O8fCh0zgisDq6mg5Cc2n7Kw8HE5R48D2KhNTAiRrSFWB5Z83
 8wSXH9YLE3EybGSNw1A==
X-Proofpoint-ORIG-GUID: ZtZZi-ONQUQzKD4hnZa9jwQrdvXcfVcb
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a5066 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Cmwc0JzzMSWl/HcFgLb0WQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=MBirfsQ9oNs_yyUvCO0A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfXxaV+d4O2dytF
 yBPVQ3Rg82vRtXRNfq3z5j3RRT0d1u7c5oefiF2KbtZ72qeWvZaz+mX1EU5HkovBqx9L0c61HW5
 eSMiwp2bKz1Ok4ZfaoTIeBux7tj2jBg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220025


Hi Steven,

On 16-12-2026 21:47, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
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

We tested the v8 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v8/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
