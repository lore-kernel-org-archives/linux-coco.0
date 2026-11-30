Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025742;
	b=ENF8rEGFBmIAplCmxecM1htG8NMNyLAe7CdXeVBp5HmjyD4nbmgFyX+4usrFYSWbJVlY
	 kus0iv3aXp/GhFjTV7MWOrKSEixLlTNdx54tdiCWd37vYuL4oN0TD+i4WaYv7oXdXCqQd
	 ATSwNG4AVPOx3vmXV0SIIp/I2J5Bfy10DXK09ZHMK45VsTNeyMCLuWUD8n8Hn3jwzxHIS
	 vKnpoMEs5B8kEYOySGEnFyoZWZl5m2KPsWpI6VxQlRuBgdGVh3NiO03mb4I1cWYAogjYd
	 YDYJaf3RGY31mV5EVlSuzHdDBxpeecwI/bC3uKKgfeeF0aJ3mP5qhRKfBRCrlO9+eIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
	b=gIfLzQsGv70iefRcL7nm7Dw5BWO+WjuuDJro8b+W/tlHEWwH9dJVETp9HmwyQBQoXP3p
	 CrW7UWUwnILHNGHO+biaJEca8aZgEa2MoJoukv/mMsqGuQqTdOLLpWORUi8S1Xs54Wi1f
	 +SsQOiwFFAHbpKFQTZEFGe3dLPJqPBsemWUxIb5BgFJYiqwBn9VyI2TQQVeWDDSmCDfzk
	 xNK6KgjdMcC+ICMBpk+8cHtOpnQHMKe7DifZnJ98RI04OK1xAIihBRTGRhTZIa+mCHsh9
	 D1kCZMkt0aDzNibwBnFd+/NK3imds6RcIwjKUWLYxXO3+A/UyPtaTbCB7obRCIcIjQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IsQQ93LA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813FE606A68D
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 08:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813FE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IsQQ93LA
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7719e87.0
        for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 00:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025740; cv=none;
        d=google.com; s=arc-20260327;
        b=caR2Tg5ZfUjNm1v7q6PRNdRt/X2zxH+0wTLStRkc+dQjAeKzXKu2rOyyzTxQRfhmAf
         W14+gp14e5CFDVQTzkCrpIxKf8xOpZRtsniPo50BFEtEKw1boD6mDF5IoVQpuRjtU8DY
         0yLitK81kEj6Ymvsg6Pr8tOEK3YnP62Jqzy57qJ8EKGOX2bcbmDy20N70JNLC8QngtBf
         e00Wzxua2zYKapM52lQPxVIDZitVlinYCbS+kGAjLURZaII9kSQKhYaRA3nflaynFK0V
         bx1XU2X9xRedEqJ4//nUoKoeY02/BU9IS0Y85F82u1axRXKdep7TVnk1Qz6z6neTfJTz
         i/RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        fh=JDim/3Sv13IiCrcfuOrzIPJXU+lbOcNP8y1PWiICS8c=;
        b=l9T4jdUat+NtCFJYfrtynBdwWBxf3GI5f/iShPs9pvHiz3/NfBqaOXq43pyLbAyfEL
         Jx2TemYklNcvgZNHaP91oRVwVTuLgZSLxybW4WMNfaoMtsuA0OxtvHmfqFoN2YI1QGLq
         hIwU2JRiFTLP4FPTNB1YUqEK6wB/Uzwqmv3x1BaJFSTCw4Ruf0DrvU78gjd5LNHy/utl
         doPTwsEIu8mz4fVtt/AOqNGy0fnc4q7ZK5UQCpfd8VGB7VvclzORufyeOpR1aCtm2eD0
         x7qGo22lT0etqlN2XHhsxTx1RMHv0fPMWNY3hqHvHuRydvV/dADxcKrcQzTeD7WsN7KF
         jwbg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796025740; x=1796630540; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=IsQQ93LAZuICPBNc6JjtwxacAfDfSe0GtjeHK1yHLB7Oqw1bVYDZp4Asmkd0DB1U7C
         gjw3+goQRe6zUYiUNjkawsKagkRSNle2D14W3fxHW5aXAgKioDBiqlBFgUalAd4WYe3R
         XHXJo4S/B2c7gk6/KH+5N4BowMW2AAjm7787140tt+dYD6pJncBphwZUxRtmDC5ZirB4
         dS1JbqUvW4lJxbzy5xlgRUjJ4JGzFt1CD58cvU5KTgN+loHt4CJuvklovlEPLrtmPmex
         MfTmhTmo/fgbxBqL+XHDnyqn2z17JsNOiqDyjss3aPzMCr8hFZW1bU7VcbSyXWDjI4mj
         sGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025740; x=1796630540;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=NygRrvmZ/EfMrP52QCj8VNXilzeO/XC/ASgAsZydJXhsB/cTQlqX4lDP+SmQB06hSH
         0AJyBhmK/VnmLnjGj8KlBMCYfuVNFg2XrbLYCveeRN10GANXTvcnwZ+A2p6iFPkZ6Yw3
         lzvxATkbptHPI4lafiD9mvd3OInL7gsAPhd1EpqNc3d+pxHIMLu8oLeh7fjLslVmwqNp
         TEAWl7qn+gwYyCeYx6WgSMFuzIJFdRbRSz/vtFvUsLdN0IvQ97YCqoG/e0jiHZZKClDb
         Q16IBWZEOjd6wfy5SB4ge3npcvKgxX3iUfmmvlSFb/+j4YA8xbCvvFGHUDEYxkKxRSXW
         mHEA==
X-Forwarded-Encrypted: i=1; AL+hErHDR/+PIaMRFSnVEF6Ye+A4WQQ0D+XzZFeun+5lVeCrQryjZW6Trru2RyXNVGJTMc6JYN+Fq5++/NUJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9eRNSI8r+dVJYGx7SS/ngBVvBY7OB809wR5vhIV5tL2ZAeEoqM
	zMO3InufaHjxqTnh0JD9InYmbzqinK8T66juCnUZJwC16z0h5adFQITCE8FBwItS2eoB3x31M7B
	fb4q4zP1EhbcaQnq7zJ0JeUJVwuHI2quxaesqhHI8
X-Gm-Gg: AZFdTZenC+Rkl/7xHnTSYSO/AAaomenlpEZMhoND3d6Ec/pm6x7q6imJv1z1aDwO3gy
	GcVfkwjPEjs/yaIM8uwfKzgY2t0qnxyZwXCb3KZuFAMcUZFJmb4BusocyX1kcFjwFQ9C164LaFi
	4X7LitigSuecZZaoFbrXy4PoOrRnYY6lVYlKXk5sy1kNOzxxdphjUXypLQWY5Jwap5e/O0dbLm/
	eWFPy+Pu8weN/eGQ6Nu8CP9UtnRO/EBlj2mol+OV1lPMPE7KLreFFAstv7GWckxR9xcgsW757h2
	BS0kOmRdyRP5t749etJYMIdarkiRXZHJszqiAwbPVfoCeCgZlgGyaL+U3NZ28b5FcoM0/SXUFQJ
	1C3iQtsfcnzLczi3lwozeaLtmVdr2DAOST8ZQfZXIhvu+E0Agsj7fOfbd96tWz2/axyjOFgWJV6
	jQwCD4ck5sxRIWIAC8UvF1ZGgcWqm11nTmGrtBZ1YXiQ8cNK0=
X-Received: by 2002:a05:6512:1250:b0:5c1:4cd1:131e with SMTP id
 2adb3069b0e04-5c21a261fbamr990505e87.11.1796025738504; Mon, 30 Nov 2026
 00:02:18 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-3-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-3-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:01:42 +0000
X-Gm-Features: Aa3M54p6RROCOeZwhFYjmbz84v47I-Ua8_3-ZFyMvRi_divT3TUxV6AhRjLMNsE
Message-ID: <CA+EHjTyUYSbzXu2bZKyWxgkrLwh+Pq+wL0MVgQvoSPcHSTRLFQ@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] KVM: arm64: CCA: Introduce Realms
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

On Mon, 23 Nov 2026 10:42:22 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Adjust the protected VM helpers for the new flavor.

nit: this patch no longer changes the helpers, only their pKVM callers
in arm.c, etc...

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
