Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154983;
	b=O9aRolGbFb6nIY3vUmgjQNK0ljA9gTOPmmoz0z8QO/vwAwzZ8oJ/v3TJ7hK2OUXVyWeY
	 oC9N9ZdJQW5y8IR2tdbFU4IR6lHAEAyRBCtmQJvZMZHO5Vr3Vp+ZaSOQFD1EFkJG4NXnx
	 aMXxX05Mg4dmD75aMKVSTAL7PVFNqhKMI6xcEspKenUl9NN68GDZ0UBiNayUrSlVIZ81C
	 OB/99CCF3h3/6UhAebzWEagU/Ok0sCojcoq3tFDdi8P1V7SOlzl2FgPlAEiWdX9wyPjzw
	 lvqGpSHnJ9E9GmctNu2gDynCsOBA06FdgbJ1swHcT0wnsrcDoQek+vwielAROcg7pUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
	b=itv2BNRLyAQwGEDPfTYZSP2JcOIDw+upDHyCt7lI3wC52eQDegBIn/LuweJJwb2csX+P
	 kgSVXMctCfoP2T1glOnQQb3KdX1MhA9RyrL7QXCa0d+klZblRr4XgnMnYmuXQ8TWC8jJM
	 Ly5eNF28xKgl3wc6EzU+tL88F3trpkhAoSpeRfTcs+WRj8JDriHBX9o1Fp+Hf5cIctiFh
	 OEIz4oEu1t9h0dQFJei4N4gP6dQQ3Ndh1omDsFwlGN25UnLl8QaQERTXJW99OaVYcqbpG
	 2/Q41GSWdeUB5HxS7YYruoMP90eRTLUP2cRNcnbO94wTa9DHgDQNiMuoDxisDAmb6rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=batYiHE0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286E4606A31A
	for <linux-coco@lists.linux.dev>; Tue,  1 Dec 2026 19:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=batYiHE0
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso1185e87.0
        for <linux-coco@lists.linux.dev>; Tue, 01 Dec 2026 11:56:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796154981; cv=none;
        d=google.com; s=arc-20260327;
        b=AGSHDaxpD143JMxz94XwktN29foOZqqRc9DGXb7a+vpWbaCAYgjjPPChx6kePwojFC
         1RhoNU2eI/2Vq8UAH1OD1I0szSJXBEew9Who8Sh8syJo/9UKItN6/Wi9Q2YnQ8M57o6t
         OR7uz3bUWhop7Ff/IjVSPDDNrhw/T5OcPPo9F9Ggz9aRIlv7iYUBaETZzqlTqF2DNZhv
         IZJvwjbhdw0dBe3KSxGpvnB0PjRYSchUfM6D4o3qC/7iglO6FFTkTd1ikwKvfVVqAXgC
         9tv3Bcs8llg4SU6T9MfgRac4RqbCxwVyV7aKmISX4szMjJg/1O6eK7lFQ487KZZy4Jut
         QEUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        fh=yCOAVIcLqMfq2EjUi6qqE00OrnIWmz7SOJqKXnrmMqg=;
        b=b2o70LafjTFwn5R0msLKveLu80ut+aN93XRrgJ5HDAQ/U2HA16hnbS4z8NN8dWmTUn
         jGqT61dmx49TtB1hEL5OEq3ovm/WWB7CQPy6HupI0Sf5CRF/oVOc2qAFmfYLHwJ64+by
         mScLT/30NT44OUOlu5nOw+qOFv6dtuO2KMqul+PdTyG9BIs9mbuszVwjilClJsKT1lFh
         j8NVZcMYBHXHghu0OHr90euqcJRe1HjKo33NReEQt3xSNMBpbvDiNr0ypthK56LFH8ov
         NDcXmW7/e1QDhfk0NqcjQnIhYnNbjMW8x1KVOftyT4qEJZz+dpq4pQbPfmqJNC4gAUSt
         fwQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796154981; x=1796759781; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=batYiHE0DW7C8nHKw2a2mcZFBHWl8HzSLUptbYeyOibZv2g7zurwaNX5T+YeaGZdZk
         5J72ooE007zMdW8VMVWkwQuQqVhJjC7uBKtbEYokvsuECCXh+yqx+j5sEN1PoddaGeca
         iII1ANNz8maVtQ79MNHpnifr1LYxXBonZnDhmfK3mxdqh4YwFRekfaQVNndD2Kx9xU7r
         umoUww97I3nqxoSO0BQyZMs6BeiXnVNwf0V7+Ki/JV1MnJUgXAnq5EX/rx404uVKkUsx
         OJtbU/F2QIZDn9WW79s5M6rTw6PsxDxncbvoUTXIfx6rMRFnfCDGgkiK6qd7otXcWpLo
         g2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154981; x=1796759781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=Sl++yt9HZxPhiBCqtyN/Gxr7l9bU3AIefTRSILa8uIiBoNpWdlgRqX8sb7QiD4v/oa
         1D9ktfv7bSCbu7yfNjRHRj5KL1JZjNY5Ccx0ZPUSuj2lknCGX7I7OGVXJTbP+n8Z6p9/
         77DIEighLUkyXTjELEu4Zb84psXkq9as30dh3YF0yfLgGH9SxUZwsOKyHqRONOZVl/Yp
         +jbywwghRsI9nEtO4TgQ8ELkBlEB2VBwOkYjG+KsluGqYHMTY9syNAaf4p1R5rwjY8jr
         4zvB75d3lEwHqfQLCgaQSBn9wCPrrCQq1KHNMQZlmqNECIUPlBQesSa3/ecikT0tDuoa
         khHw==
X-Forwarded-Encrypted: i=1; AL+hErEPz98RbbkL3vEM2JHUfvXyF5ELkrKlvnRjAmznK165/oUW59MgrOTm4risyUeihzrzEZxVeQZ5PJCZ@lists.linux.dev
X-Gm-Message-State: APuU4Z9YuqJ5HrppzjKnENRZRL9rqMd4nF2HPVnO59gpTR/a2+hPOBDv
	ozgIvC2LzuSlL53JmMrenLXXHwhGVe0NxP66d66nfhOlfJs4PR8plDUuJ1JWnMTqyvFIxuS8/8L
	84eeeKDgbAT5UJB8y3tOV8LYH7WBf6ZUlGSdtgLx5
X-Gm-Gg: AZFdTZdtFpqNmT/IptCFZ4iKJ+Obee8xre1ixbPFfezNN3vBMj7HvD/7f0udwQXha0u
	wxbM+J/z78PIf8VA6JcYe1vPb96+ajvWPdZc1whsSljJBPrly/nhEwfU+fMgzW2+YDeCA6ygi/N
	pUIwCSw6hbBPkMMx0qguG88NewrDaC0mKB3KwkFLSGf87r8IT0IOqIdGbrpio/zelnuH0+U+Wzn
	qrkt2mNZq1GI7MUsvZUoM4IX2gtJQp7IdoxuRd5TyZE7658J8KL4QaUiiyU6YHfZM/fd2C2JjXD
	SvAEfldYtmiZ64A7jIXv6+Ezc4IuPWeQlQ0L8qSLY6EM5sFZcoeCUqLWLPpk6l65yhMtZ6xpye0
	sOxaBN5qb9MhBBwDJR6QNl2evPHipffZ9Z3wMxNjMM91h8aPoGds0Uz1VXBCcl7Guamhw/9psEY
	xpX5FltE8ODVNTtF4z1XLjFjHWlOg=
X-Received: by 2002:a05:6512:10c7:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c21a27810amr1335124e87.13.1796154980853; Tue, 01 Dec 2026
 11:56:20 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-11-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-11-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Tue, 1 Dec 2026 19:55:44 +0000
X-Gm-Features: Aa3M54rxhl-wAfCekz3Eod4KAow-WGOhx1tmND5NBx7E1Se78A3ggeHjqVhX2QI
Message-ID: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of memory
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
[...]
>  static inline void kvm_fault_lock(struct kvm *kvm)
>  {
> -        if (is_protected_kvm_enabled())
> +        if (kvm_vm_hyp_is_distrusting(kvm))

Could you move the conversions from is_protected_kvm_enabled() to
kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
from patch 11? That would make it easier to see that they don't change
anything for pKVM VMs.

Cheers,
/fuad
