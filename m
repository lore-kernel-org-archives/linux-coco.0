Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787081;
	b=AUIaitVBWyzAd2tJuVhUdpWakYEgI0j6KGlP6JORXguuCx/Mqd9fh6sg/NyMB6pwUD07
	 RFIMGUUgRkqqczmXZaM/8hjF7nxxQqpR5IbE0xtt2U9WqGh5YT8khcqQqXFni+qtyydd3
	 dPPgh9UAI1GQDRF74BJr7QT9NC/2td2Tdo8fLmfAdA55LHw2WRnhv+GpJx09oj203y4za
	 hEZF1WynqzD30sWU0cWAMBrVu6caZMWlZ1acZ0rcjIhG4WSMsBjbC/VrqUykjc2Pb4v6N
	 9ZBi6fv6vBxx6uJYEVVQmw7MMDFkxyHmouo4u52bF/dml2MWlHC22lWiyuE4XERUGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1IUyH0ZHIVlZxziyriw5EUaydJCIF+quXhu87AtMsA=;
	b=uyDgVLIiU4wj9luLm8wMFIkrgQCVbRJ27ZV314JlOduRcrN1vdYll00K6p9oWSKLe/vf
	 ZaDuNlwFnFcr7EtgnuQMpwH/qrtpgQDLy1PDLwP/4XO8AZIbkRfxhxr9DBjvq5M4GY8yQ
	 67b2+U3R5cgI8lI8klsy6AFAXbhjD0s7DzZnhi40rk6cpNhRFc18ODIQJRCPDDfB5zIaY
	 zL4iFTm0ZbrBem/1knTCtp8EJuNN4MeFAIxUo2AgkxI6VeObKf3dYfzUd8UJdjCeRJ/kE
	 Kvrfsc8ceS9mmMOZGCnD40sp8n8wPg0d/rTUm8Dkt2TB+JeTZPlvv2cr96AJCZPknIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoMStUmk;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5110A606A32D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 03:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5110A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoMStUmk
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-170135e43c7so721662c88.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 19:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787080; x=1797391880; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1IUyH0ZHIVlZxziyriw5EUaydJCIF+quXhu87AtMsA=;
        b=eoMStUmk3hCTM44wDcnZQCJhSip5KBNFfBaRnTGaRSjDC0I0wCCMN8zvFTvdfDJYWq
         rLQ2RFx0iyPqmWvvQqAxXf/W2OTX7M/C+8Hj0pgK3ndSoe7z48Eo4l42txmBovGePbo+
         VW+z0WAF/bSgp273x5JWkVNqjpkaZsurlDsMvFVFBVVE+qE4h56yqpW9Xfke2yNMcMBB
         H+r97eeUR3a+dpj/VeaN+Gxdt4SvjN5EIRGInflvBIhSyVxJzDKFxSSwivyX/gtyikNb
         lPkiEi2/Q7lGmjkhleCYFe5GAy2BMY/hRYkmCNt7nmwCdto1uUn2mBK5tRhkg+V8rmZw
         pblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787080; x=1797391880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1IUyH0ZHIVlZxziyriw5EUaydJCIF+quXhu87AtMsA=;
        b=viEs2dOJ0eGuFysvq3Hd7hXueLLeZa1w7CLIpA4TdRcl0e02C3cw3lAYNl7lLS/Jvg
         RTX1OgAZOuyXg69eP+5dpwUgQy8ZEIyVE9Kr5WKQKXsX7z6ajWFQzz4VoIXRXkrAJNmL
         XCwOG8IHRYqYD6ojiYTQJjDqsVl4vMLlrN8w9LSBHhJf4pIfbuaKYQejpPn1ZnPeLGHY
         e+5qx5CEaCnt/J/dnq6GSX8WTg4eFmTgaryfIxQKw5NzQecT++kJpECQ+1ZDjWQVKa9M
         9IZ4+8UojlubkRRvxh4iamK5QNwXE2gkjv7Z+yADuxkyTSgeMRZYhVYYpgzTz6Dc/UZb
         ErZA==
X-Gm-Message-State: APuU4Z++G4m6PK5oy1fP2/MVOH2kR3vYAJBNiZD17KjNA2g7tUcNQC+x
	Y4WDkenAjgHlK/8FI5JNd6j3JJfl0/Ua483foO3/tzqFq0MTOVj/XJW4
X-Gm-Gg: AZFdTZffeNcvKIsn9AdszN6JP1vfOIlhgk/zG61QbC8QFRVhQIzxyUiYIIJ8JaJk3eJ
	Boi18b6RxneKVHLEvQkKGkZGCdABFY7C3Bd7cdx73GSMjLif9cqa9MdaKlkSEkp8W2aL/juhIt7
	YVo7QMfKEF6U71hGPc14hNk0MkfUrJJ1hKBry6G2og+ka8M3bbsdOqbMv3zuajGMrSKHu7gZByh
	0tFu9bBxj8HcalliLvWAjq9wqSF00eHgW65FnvXILBAiH1Lq7Zl2q9JAao/MuZOY/rEF2MUsxz/
	mvETzrUGYUnGV1CO8UEPAlO9H71cDtF/EH6eHv3mO52OCuKHL8X/0F3TxJwW4Qegpm9gIG+rcmw
	JKBEbDzwKyltfddWWQRrw+vCG7S14moN46PPjMDNWka9xDeS7Z/1Jcu2Ftg9oiIJgbsoB3uydmT
	lfQeXnMshK5OzMn+SiOF2XDCmC6Ze+bCfpaEF1IL5mUyufQqfndFRN+7TX5qNSy6nTdVZZAQQxB
	6qbDksTQvErTKZgi9bxGYjaDz9bdfPgq0F/5wJavkGLQVytV1n3F6Tok6zTCO/g4PcGiWd4EI5P
	yOy/Dh7KwdUU35xQahhmy7aS8Xy/SQ==
X-Received: by 2002:a05:7022:3f07:b0:19b:39f4:88c9 with SMTP id a92af1059eb24-1b5fe8209a5mr1084710c88.10.1796787080352;
        Tue, 08 Dec 2026 19:31:20 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm3024744eec.9.2026.12.08.19.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:31:20 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] configfs-tsm: Reset cached report blob lengths on free
Date: Tue,  8 Dec 2026 22:31:16 -0500
Message-ID: <20261209033116.45288-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <93394fc3-f6cb-41ba-9027-246b3be63f1b@amd.com>
References: <93394fc3-f6cb-41ba-9027-246b3be63f1b@amd.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/8/26 17:09, Tom Lendacky wrote:
> Maybe the better fix is to not invoke memory_read_from_buffer() if source
> pointer is NULL and just return 0.

Thanks, Tom. I'll return 0 for a NULL blob before the configfs size query.
That covers both callbacks, so I'll drop the length resets in v3.
