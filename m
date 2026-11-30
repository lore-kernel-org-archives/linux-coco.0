Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796029567;
	b=GncncUwAF0bCcJT51s/tzXpyH3QA2R7ziYGGOMxZCgj1Y4jtUrQ8NfXcBNuSb7713Ugo
	 NkYTt4fPqQ27apHOFYSTl6e1k56df1T8SdHUjWGEvqPFJSqHcR1d1jJcWn3JzMwz6yw9X
	 yVHjSaIup31p6PXnWQYR1qZvQR1PVIFGV1yytZkLXYwaqbprfdFQjD38CeoWoFGUtqFQR
	 rWDC/4kCSkaTTsMKjPGYi38sOw9uiNxgkxkK8ThdtMItUDRr3AlFx5fdzkuOItRolxwdJ
	 7hoTVZDSSk8/o/It7hgSA5WthwrXWERCh1MTnqgPiy+Tz+blVW9vU6enolicRIIEACA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
	b=2TvRibxm2bzgh457YWiIeuaUz8+vaPfXgQo3Y7o89ZRgOL3qFJmgthRKSEOhuJuNVmCy
	 PDC8tZYA4ASKlFT4A4j3VV6miE8SOCFexbGgpkY2IvACElILFAzB/8J1qO+9KYn6ysYt8
	 /DQI9QInlpCq88Xm+MefB7xSY24nJxbHNXmynD+VFeTsiNW+Tyq02drsGhYHeLIWYbtcV
	 8SJa7kvhNKyPYMt/VZS6yfLu3IQOl2QDVEKC6dpwQZJJ8dLTRy6Sv6abVs3oTtIBx+38C
	 KIsejlN5HEFBjhrAQx9M7oxYZ2q7QtZrg3a7+W57m+oevR/Jt+sc12Oq5ENGmHjETrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPQw4KQt;
	arc=fail smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04878606A327
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04878606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPQw4KQt
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so53877e87.1
        for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029565; cv=none;
        d=google.com; s=arc-20260327;
        b=Nsj5tOZOmpFVf1IDwJ/ZGv+6LFqdpt3uURF/CqFlU9PFQVJs83feWpU03n9mbEs7bS
         V1JrwLEkpiJWbmAX1bbR5ufiCPUpK/mh75vwuT3XSblLLdp07j0HPhgW5MfBSkbfAu3n
         rHiO1oqdsSqRqfTklgJuEOutPLAIoD2BK1z+ziDA3o/xOod7RZRQ1aVZpZvuEW+D+VQN
         llO3aTPXAGFrUJzXaTkjD/lKiS6axfcwqBu4NATnDGutMlCZYoPWe0FSb1D6ifbwyWYh
         o6geOz0THqhzcQEDGvIcHCyGVrFfeYK0dVcmBWi4pc23p5fcc+FKjUviMiM3iRSxLF9n
         wZGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        fh=0+g9hyYcuqnsCiC7QGU4BeCMYvV1YF1La+FZcaTcHIA=;
        b=KYeGsE/Xzco5MGsXCaUefY4s1BTpTxyfu4fiRqiql5IH/yoMYPuU4X2oSsutp2mAPl
         io6VlQSTrHNAyrT6s6O/SJSkGVpYG3SEHKSixMaCqA0zfd2tKy/cxC80bZD3rQEh1yQ9
         tzw6vx1M1L2rje1yp87lk35gPzvUcdkhdU3U+k8lWtsmhEMjb9afKiRmyO2N+9e9iRpe
         XVF4JXYBEc++r9b7RZqJf/WhbB+AVpDfVxhGbEO/tjPLER/6/AFatc74Bj48QLPjFg2s
         No5JVm17mfCt2MO9Q/ePQ8M2Er9SAYTfuQiSc2ydjtpg2tGmJ6tdTBrhpqzYeMBSsaAK
         oi6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029565; x=1796634365; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=SPQw4KQt8j6MXhXk+0YhSx3G6ymfRAdSZHf+6/58wIbLzy7HxdHMeKPuFCrG5Nrvii
         UVhNW0RTarXa9m4/Roou5VkAIqGZqvPraIu3yfXAJxAmw6l8kd2LVLEkJ0LZnDA/WopA
         hBbpxwGS7WVKbrM2mI8o30RVK77Cjz3qQQ9am/Z3rHBSvnuEQQMVu8VSHOXhB6uzdPDe
         EdL0a+0d2JTc4iMtEd4MdlPOS1229N/+PUpGk2v6IYwlWwgpXWEe+WgjCbDHW5aHyy4A
         vTvzsO8Z9dMyxLynMiNCS+WxZ/D4vOnEHuH0uwSYyWytgvmDzd9y/zuEdOv3Yd0Y+lHX
         jKUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029565; x=1796634365;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=eGgDyufD9ckSgyQA4w+rpAVHvoL2pcj82vMkL5dfaHfbFrDuSJWSiMjvXzJaLjKptP
         yXPoUmMVeL8zAI/8kOrSjrv3JRPapA4iCcUMWOa5gF9brJzxnAsf359IzHzYaCyIPIMX
         P8cbJSCgrHqB2CUNGzPGMgGP9RdPO8MZNeQWbhvE6iLOIiYRTU9oP1M1Zj3Gd8mkhs7q
         zpxbrhKwZ2ASpsaJQove9uLn/BikYkVMFEfUGG3Yk0eVCA1MtHyTCYuSh4/wKer1MoS0
         x3O7jdGyhMR8X49Q5gp27OJMAqJUEmwwGZiKtmE6lhiBQ+cpr4QKNYsLf4jXfLYHLR7c
         9THw==
X-Forwarded-Encrypted: i=1; AL+hErFCLk6uct+nkCVxPSn/ULze9T6cK9C3XHEWj92xTeGx9hFSWeLHjR/hESpZtydPDcPKstjWFXMeVpla@lists.linux.dev
X-Gm-Message-State: APuU4Z/AH87iirZQDBoO3DEfilC6VwliS+BO9mpuj/mIH9PqIi9YLJ1W
	BVPkZT2i3Q/oKU2aBxkoicI1jZVSz5kocTi1iKd76HGOauIuVWmEN4MakgCkZqI2MA7sZd216Ac
	f3Mt8nx/Mqc1mYLzjI0W0Qh9BZE+ovcGOpVvBvgZM/7xoKFNADQf3H/fJo1s=
X-Gm-Gg: AZFdTZcMPxB5Gz7WEvH5qh8/dZlxgzJu5IglIbHFCzqqDDRATZSINpNuXM8zlkxdxSd
	S1SX9ku1HwVReFstvBA5vR0ddPaBfot3wiK3qUAqu2B2UNn7t9smyrpsQwvs5hsNMMwfk7NMpY8
	fmVi5qwQw5f4aSjSxoLFAFPNoE/f9d1mmUgLKCjHyezJ8ZpgntqcHyIqZpScnU1AWQkhsJg7mnQ
	efGdAN6O3K8jfX+qQHw44D4WvlzIGZrsGEmGlgAguwDnrLWBaKCb/G55OB03GsmKy0ecls1I+56
	BcS4hbVMvAamKcDBJ5gPYIU7szgL6hbdK1zpX5nW2gnKHdLr1Bf9SAPCYqhZb2+3AFe9InwZGsC
	YHTzp7ks1Iwl+LbQWTNy+fyC3Ad6LqF081iqpnU9cu4gRpIObGyiLneKHOzxcZbgp84K7lmPJpz
	vkxAeFiRgGzQrv4BuLzR+GlmFQWQ==
X-Received: by 2002:a05:6512:3ca7:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c21a26fab2mr922211e87.12.1796029564703; Mon, 30 Nov 2026
 01:06:04 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-9-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-9-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 09:05:00 +0000
X-Gm-Features: Aa3M54qUB40ZHe_xbI62ZChc_Uagnw9CCD0nyRdW-bTVp1qSTG-2TNI8cKgQNfU
Message-ID: <CA+EHjTz54b-0pNe6qQ_=BCiRLmPEVpcjN4SNSfy3xPK_M6JsMw@mail.gmail.com>
Subject: Re: [PATCH v4 08/11] KVM: Allow architectures to reject memslot
 changes before invalidation
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:28 +0000, Steven Price <steven.price@arm.com> wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The next patch needs to reject changes to a realm guest_memfd memslot
> before invalidation. KVM currently invalidates the slot and calls
[...]
> Move arm64's existing pVM checks into the new hook as part of early
> validation. pVM invalidation uses no_stage2_unmap_range(), so the realm
> case motivates this hook. Keep resource preparation after invalidation,

With the Realm memslot restrictions in patch 9 being dropped in the
next version, is this hook still needed? pVM invalidation doesn't
touch stage-2, so the pVM checks could stay in
kvm_arch_prepare_memory_region().

Cheers,
/fuad
