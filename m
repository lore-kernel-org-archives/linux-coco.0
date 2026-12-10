Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906233;
	b=4N8NgqBP8YAwKn+niixvvltN97tuebvTLOp8arAmICaxmMRMLdRHuTNaCsYuYQxFe6S4
	 ma+vS8OqJSLK1PJ8EwZTo48WlP3CjETqiRGo9OzgJ9QHtuiOBql/fSD9xOhKtzECY4VGd
	 B9pmQk2AowPu3x48Nlz7kZw97kU9cVghQoj9zFPNIOcXlJ/u8Yk8odt0v0GOT35kmpTBV
	 T7zFICUZpnfFtbe/lc41ZbXmPyfekZh/cw4+7I7Xufyon1x6N3zv1EFUf+7LhceLXHzi0
	 JfRHiosskpecByMP3RxIb1WA88jgnFz6bjP6TBqjuLHO4ftsbkpokQJO5HIf2+9mDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
	b=S1w5gOJw/cWkCtmOOQfwSgS6/17oQwcEhJOB4s7Unimk/lUQZuMRu9bwkERPtd3kIy65
	 tfF2yl18Z0yUV/xngH691TgJqlzSLdB9erUq8Y6Q7sd+RqHULDHj8UTjh3X9jnDwLiKP+
	 UoLHJQoz6mO89xjnwymxd6IC3N5mTCEcyr9SRZypoHdc1bI1xAd0UdF2yOuGg7tWHGwDn
	 q/mhXOC3Dz9iqHXwr//F2qXvxH9m81r7+QSLAMjd6RGC3Xc9wDo/LN54dNGcTsQ/j30uQ
	 HrVsRXSniwhNri0atZJnFdX03tscfFkQ1qjlHV677bV/esImUgyd6TQtROLnu1FwBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ycddq+TI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0465F606A32D
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 12:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0465F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ycddq+TI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJIOs2667656
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 12:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=b/eCGruRH5suPZS2b1kpCMOF
	bwvorP6v9VbvnD1ZHEI=; b=GLc3OoAcJ5V3p0cOXiuvjQ6VW7z3G3tNXfukaXc0
	y83Z5HmFfxPC3CJ6ZbJGwmRyiJP+RlvlmHGn+FLm58W1GDWw7pdEaOlURu01dEGu
	A+8/NYf/LJhs+VjJMTxXOdfbU5fA0M6nZ3yZIsknGheQ/Wr4BXCdt49GMqlC/04r
	qzlW/qNRqS2Ckc8rO+n3/Q1s5Hy6bNre7uPkgltekQCS/YG6PRW1jGTpnVlrJkqi
	wlBcKi8d/3aKUlJBVYARN3h0/q3ilwUrazXLko6pmD4qy4EGN1J+oHWuUKKq/PTR
	TJq4AEGHbem2+XWAOZJcYncW/UnGWyFfLIq+mv/I4hYWzA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0f0t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 12:37:12 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db14347e15so194829137.2
        for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 04:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906231; x=1797511031; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
        b=Ycddq+TID/z0Ce8V1olSs26eRdxEh/smtYl8NdAGY4GGX+JNuBxiGd8Q3ApP6ds9bl
         wIHvvSwBfI8TMvPBpPxxZdwa5LtseYx9G5pyO0juCxd2teB3TY2ifFM/2T445Qb7Svj5
         lfAMRjKkU3MTTrHE/FzYkSndtAPn7Az1CK/cElEKE7f+5qnj06X7xnmE/Jrx9a9o1031
         fMDBhuKst9IDs92HB8yhTWtld0EBSMR6tGy4ydai34lxjuQi1rhyzEQGkPw7BRLyK0GZ
         LESG3A63Sd6zD6qDb/AiEaETmtQGdqyPQiWQ0718zjr+difETvR/lPKVw+xdsDC46VD9
         ZDtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906231; x=1797511031;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
        b=ep6Z/dkgwRfI/1ni4KWe6WSGEImQQh/GG+iwATteQDvf4ER5cOy0rrfpVK0LeArD7z
         +ddMA/ANOiYlouWoycHBdxntWjFlwJuUgqY+bIoa3dMrz8aHBcRlgz/CnAX+Go/jWRIf
         nVn576/Gy/UgO4A7qVY8wIN4rM+UIcdExGt5povAf8WM0Emriakf4IwSk6EoTOK9roc9
         36kETTBgbUCsAmITNdfRoRWyUG6ba0YLplpVz0gctCy18cMaqMel5ScdhapxyGeds8qn
         vjsCqDXIV5P/0dIR1ncHdYM6bd3yOpIDhBIMovpPh1dXB9dRc5B5M8lfkk3dEpxaE4TF
         qwJw==
X-Gm-Message-State: AB4q+uFjtw2bgf8gmY09fECDA64tZyKR5NYnrmTEmY59nPoh48u0+Agm
	tVpvv58lnuOrwtXJol2OB6ixJReIV9gzUkAb6VGpUQrN1BIwoo+nBP+0W3tUOdyxVBYgakHAv+S
	7J284CtVFu1bxVm2vW3Pdw7BSq4O6lcPEgz8nG7SbIrGoGTGghyV9dMkFBGXDV7bXYeQ0QjFod/
	uV+eFrFLc=
X-Gm-Gg: AZFdTZf6kKrAkYGJmbbR/LC2gBe6i5gtZ7OScjA6l4/78Sxx9wumByjMOzDTbo3YlO5
	6NsNpMc5v0bcvqc8HNPZ2QIfIiD95oVqNWicc7MtYX7lgXLZH5f07QXAjDaHya9PqSvPsq2BMr6
	AlUT7eQIfUaKNh2NgxfVKCW8lpIwKXvXuxzct3/YjT/j+KZZV+D59GkAksn97/cztYRN51g1Zgv
	hdx3Cbox2RhxLNi6inTpkOhqyhsrXiq94qZN+ULw2zUgex4LerNsO96Ds1ooowdgJXQKhvD8jzA
	5YJWE8+bihWOjQK3QLnDYmye98c9gVahreUw7FC7HycBEAOg3e2nBkgLMsYmxrABYY6l4nIsvV1
	X51Z3WDH93MCGEnssbhSIu2j7j1h72lEAjWQ8vego2R7sflhMyrngaHI8vIQ=
X-Received: by 2002:a05:6102:6f09:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7db48ae02c3mr2532393137.3.1796906231075;
        Thu, 10 Dec 2026 04:37:11 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7db48ae02c3mr2532378137.3.1796906230483;
        Thu, 10 Dec 2026 04:37:10 -0800 (PST)
Received: from localhost ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm13343174f8f.58.2026.12.10.04.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:37:09 -0800 (PST)
Date: Thu, 10 Dec 2026 12:37:08 +0000
From: Karim Manaouil <karim.manaouil@oss.qualcomm.com>
To: Ackerley Tng <ackerleytng@google.com>
Cc: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org,
        pavan.kondeti@oss.qualcomm.com
Subject: Re: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10
 (2h earlier!)
Message-ID: <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
References: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX9x9axpl16YKS
 t8cfMY3r7gPEuzxto/mgYWc+jwvMIQSAoXeU1iLzhNlEmFyWX1cZ0zuNQ7WEDC3MnhycEUgK9tu
 HS7poiZM0vnVnqZZy2kehSBAzBCAHKSR7CLaM6zcgHrQFIQBhbf/6s0TWwTA64TlGQWm+InvuO6
 cSGXrw5eLg0p+YUHC0rHPlyzHT4XMbJ6VCOpcVhTlk5YJpP+uNlQj6Qc8EP4etYh6L41SDexjBn
 K2yue8ADPY6Tsx+oxkOgcrVkLLRiYl95+gfW8cOh2Dnm5BhaoJ0RHHKLuc7OVur3UaDDYAQGARa
 MuCC4bmKcIvR3V2ArUChoIpeGs/akZOSZwLQ5N1PECzQrut8T1VFNxjglYfSbLfIDahjYd1oma9
 BMeGjlFNVhC9IeAHuBJksNKCfAATZypC6uwhOXrsgnw9ajZU2BN8Iu2rj5Ci9o+nk7yokB2Meff
 Z/H807LpYKbSGr+VLuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX1MqzVcr4vkcN
 9FjHp4eNxOLR8bKSpAdwXYPLPENJOalf5OvowEsbRPALAqEEywGDGXP/DS2pIPFkLjVBJ9oZQqw
 ucFZH4EoM0uU/e0kUz+7TMKupQIKb8E=
X-Proofpoint-ORIG-GUID: R5Af0QOH832rUzZu-AUZOl-aUAmVP2r6
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a9cf8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=1XWaLZrsAAAA:8 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=KKAkSRfTAAAA:8
 a=VPRbO8Fi7tUjrvps1UwA:9 a=CjuIK1q_8ugA:10 a=gYDTvv6II1OnSo0itH1n:22
 a=TjNXssC_j7lpFel5tvFf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: R5Af0QOH832rUzZu-AUZOl-aUAmVP2r6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100050

On Wed, Dec 09, 2026 at 07:02:15AM -0800, Ackerley Tng wrote:
> Hi,
> 
> Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
> 2026-12-10.
> 
> Please note that tomorrow's call will be *2 hours earlier* than the
> usual slot:
> 
>  - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
>  - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
>  - 10:00 - 11:00 PM CST (China, GMT+08:00)
> 
> On our agenda:
> 
>  - Plan for TDX huge pages (Yan Zhao from Intel)
> 
> We'll be using the following Google Meet:
> https://meet.google.com/wxp-wtju-jzw
> 
> The meeting notes can be found at [1], where we also link recordings and
> collect current guest_memfd upstream proposals. If you want a Google
> calendar invitation that also covers all future meetings, just write me
> or David a mail.
> 
> To put something to discuss onto the agenda, reply to this mail or add
> them to the "Topics/questions for next meeting(s)" section in the
> meeting notes as a comment.

Hello Ackerley,

We are interested in resuming the Gunyah upstreaming efforts [1,2,3,4].
In particular, how can Gunyah become a consumer of guest_memfd. Me and
potentially Pavan (CC'd) will be in the meeting today to discuss the way
forward.

[1] https://lore.kernel.org/all/20240222-gunyah-v17-0-1e9da6763d38@quicinc.com/
[2] https://lore.kernel.org/all/20240829-guest-memfd-lib-v2-0-b9afc1ff3656@quicinc.com/
[3] https://lore.kernel.org/all/20240618-exclusive-gup-v1-0-30472a19c5d1@quicinc.com/
[4] https://lore.kernel.org/all/20250424141341.841734-1-karim.manaouil@linaro.org/

Thanks
Karim
