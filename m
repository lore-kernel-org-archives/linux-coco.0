Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010414;
	b=IHik9jVNhAFiyGo9E+u4fdpkzf8QNCVHKvR78C1q/ruMQqeR7h6wypBtmoW66PQSIWIs
	 uxZL728RHPFMmu/BIqI3fkvI1q9hma9s0NDfq9GwV2x/TqpyEbNvCH4EVs9nrwNpWFugE
	 tRn76lrqN+OMgVW7FJIiQOyBJ45cS5AVMPbIRgqEwE5W59zcWHmtx4q+E+iWlw81epRTG
	 zMkNoIO2QnyzmQh+UmU7jHDmjR26JMJeqFGzIiHgvU7cjqs5BYsU3QzmGUxis762Nw7fc
	 MUh8CMQF+CtzO9VRWy6YFuBaqOmssc79a/FseSgdKKjCTaVlzxiREARDtK2S/UWk7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
	b=Ugpn/ySzDXlRuePbdD5ZBbCBAMqLtJLA0cVjxwInTUOEEfOAqNs9ynOZ2Zwz2CT4VXRA
	 9BNmnon5alrbGC1xBgR95fm1oxMOBXHgGFXz4Ee2NbrR40qd9XuP5fBDQAXTN8wur6yAo
	 Bs/mChOzkYZqQXP6IcpotUCDKDqNZ5dHd82bVQpfGQIMNTW0K4aVHqQzgwRiiSnU9oYFS
	 1K9+QJZQQ2ikaLG642LYHa/eWdrXEvrYY/3UdmM+JSGCkXnMoMmVzxeINfT4lZ2ORxxcH
	 Lg9JNom5eEijfKjYCv2l3M/Gsm/wH7at1HiT5XllXUdZ9LNINZ9C3dsxBFueJKk/Iiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fKR9C/AN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB920606A325
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB920606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKR9C/AN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuIIP787643
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 17:33:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=; b=fqMriXwILKsn5XBH
	yL06duT2MKdBPpkSsRXaj1oEqm7rb9sFFNuNWbe1VUS1U9th02s5Z0tOwIDu43M8
	XXpi4EGXwgJs7P4toobz6i0oODpZGA30fM2xbOQePf3zx7CvqdijvB2th3cGHdbn
	S2rrEQys7WQlbeOW8VhoiJJyArG0x8SS4ip3WfstvpC5MxNz6iEdH64B9C76uw7t
	mjX8KWnYcZikOrzHZ8GQ8U3BdbftUsNff6aTEP0QalfK33XvrciXCV6iT3smAUEV
	IC+becVLrzPY98cIPMiFmH3GdBaB8FpeIQCtKKWo/UUp3rVVHLGIdv/K0tsiL2t7
	RHO8Iw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2kjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 17:33:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so1750439eec.0
        for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797010412; x=1797615212; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=fKR9C/AN4IRW1RD2Ztk2FYwDMfDxnHmOzOuJmADZZDct3wfA70V1mp1D40VB7P+VXv
         m93F+N5N2OnmP8Apn+vRj++oOQeFlZjUEvV2kq3FltjgVl8JxB6jRZ3YK2x2E3fEMgNY
         Sz5l6O5klU1g+MA3+U1e4qJm2/rrDvqQBD1QTXV1Ahlm3UKy3U1jsaVGJCvCu4dOfJaP
         luYc4Jrd/v/qhCeC3DeIPrtT1Bb6umPQhLH5uDlVU4pys9BZXJufkPG67Gj6Bh9l6OAQ
         9vDTX7x/pwh8UI8K852hqMVIrXRG/SpXp94W4Gj/v8WcipEZ7BlxMAIWgTgta1Wi+lel
         VMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010412; x=1797615212;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=Imr2BwbNqrTts4ixiKOj3nqeKP2AjEd6P9gGu5WbrpCy9HodY8I8WOz7ofilxl7Vqs
         IrQjgqSBJN0qwJQU+DC+5lsfo/qIt4+w5GiyMXvkqG8KIP9QTNz2n0iX1k8SP4WqON9N
         tht+J6qq5Iz6FopE1iHiCHSoDKfpG4tILaesU3YoI03WaBsHY2wgiziAR+RfZpfIMAn0
         SX5ViyDzR/H/uEF4PNkdJZiwKlZbSZxat+/7eRt6uyGghnYZGVXNAMW/6ivHBurfrXWM
         434WMAON0i4L4VVGp4bo99F2SykojfCuhLmlNOzZa4XA8dLQaRmdHiC5FK/y61zWbI8V
         fGlA==
X-Gm-Message-State: APuU4Z/4X1SEDegfAObLYXx6b810mcnaELqIw+cZoBcXxdVDodBoQcB1
	QUgwlDSwDGUJzkfwpBOR03AP8PRi0fZbPgqxu5qJAwAUAWOx4QjyBl/ZTZN3eWNFIrLv2ofQ9mg
	gZWxSoTZbsO+EC4RqTa34zBeJ5/qwlvq5javuoQLTa5rL5WSLwEmMej+DuiPhGZsv
X-Gm-Gg: AZFdTZfvgqtDlBZlNpf8tUhGToxg5U3zJVIPv63y23SRV7m7R5rN7VM10Ct9gsjYETD
	Gf5SbYoCLsohHZrLGLz4esQ7Hd0+NRrAfmfeUvo2UtO0p02hrOanBBY1WxxTS0TkPWyXCkJP++C
	bG3LjH1E94T0qXEYbiQ1ZTGnEacO1h7gw1ptr4DKg4sT9a8qZgFnwkUoii7se2j84uNXBNaz2Z8
	ZaGy6BWVqZopVP2CiBLaE/R0fu/t7C7liJI7OCfwQVou9Fnb3HiclfPXsEgc2LxYWrf5VgNpXmj
	x6PicI631e0+GguSoNTOc8H6b5ETbE97iXFoD/i6UeHEFcO+xvagWWBmhXegIPldjANdV7MMgFv
	+MIAS+U9+lO1Jakr+eIoHJyfm/xUFVKz60nkm4e2oD215RY3HDNxxRhABhqmJyr1zoBAzdcfF+A
	==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737191c88.27.1797010412082;
        Fri, 11 Dec 2026 09:33:32 -0800 (PST)
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737164c88.27.1797010411565;
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm6839356c88.14.2026.12.11.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:27 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Message-ID: <20261211093327.0000346f@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-11-aneesh.kumar@kernel.org>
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
X-Proofpoint-GUID: lwg4JkAAKyxq2zhB6jeDXewqGgzf8uXb
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c33ec cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=FjBJzdB_s8kSv88HrT0A:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX/KWL3o046wtQ
 XnZUh8/btLwYXlW4RMvz4TqDSNSvPqxFLYv4GIk3r3m6ffW7+em41xSYEoir5hbU218i+NLLRmG
 WgHRGh0YUVl5t7+Hz6FMfmf+roUrYvyTtHw5EQmgpgD30+an8ff4Dggd4/99umlcBJqwEuzaL8G
 C2M6CpH/cacpPgqWe0jD92SStvnr9FN4v4HLtukPtlEK23sx7SCvriSsvwngPYUa4CJuE2CoVOs
 hnb4f7YI6JagCylWRiOvjsRaEBn7BFsAewSmpxZ2meKsfxz+bvepiI2H/366S9NDsGeBkCHk/C2
 acbXqh8+oSXHWSU04yrCPdtUSwRUMSXZ9JSN+hTNkbTaDzEgOZWs+jyMMeX6jm3D5msdM+PRXTq
 M9Lzu7Y4y7IIK2ge20V/j47D/O1aTYv4m7kjhtYc1aTe6OkkqAeOWoDpubOgxzfx4nfm0t85erq
 efdab+bDjP99IuwdRJg==
X-Proofpoint-ORIG-GUID: lwg4JkAAKyxq2zhB6jeDXewqGgzf8uXb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX8eSRTXMhlatS
 RzSJ1KoFpUSwAKJu3GWNecV9hsiwJpGVE5BxU2lcGinnpZsXErlP1xO4Zr+MMMwm4ZE9r6ft20U
 M48EC0Xc7I5j19AWZO/+hmr+iOZDTkg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110069


> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>  	return 0;
>  }
>  
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);

Trivial: Perhaps use guards in here.  Limited gain but at least
consistent with the get().

> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
