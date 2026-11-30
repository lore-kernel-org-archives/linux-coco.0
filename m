Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027423;
	b=YEHB8KQAlLSUk/k+u8PWnGXlyG9bluvDA1H+znJ5Wvhe7DeQTGw1BahEgjSRnLP8P6Um
	 PuPATfDvKlZVmpPKKVh7asBb0Mb0cajH2IumhrGxmYixu1Gn/DyTthwCpHfyxqAW2jbMx
	 U6a1kUT1SgzTEtgV1PaQw9RjYyemv/XaJjjNjYL6NUs4W1UBUMPK/XFwtL8g8KRNi2gAn
	 XWd5Ukz1fcTrI9y50S69YEYskOPg3L4n9BlbvlqFgSksq6Ouy8pwYDOTQufpMTuXfAToZ
	 qBDoCx5gQSr20kQ0vQW3forM8e1ni2eV0qtiQRfTwxROpxXUFz2Pf2CnFpf5WkfnBSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
	b=AiOWlaEfTDfDMLZqjMCw2SX5G6gCCedYmo25snAjfsoxGP0D+nixs5SLgPT/+9thuRD2
	 Quw0gK/aprr3UnaK7rRz6OQThY/EVrJodH/Sk03cZiZM6BU/DFas/F4zNUVXzZyMwkGYY
	 ZaHC7dJ0bdC+xKqeXG7hYiV86YnPHIwq9N5MrVW2d1Ho4LYmV0BO+yP1CpjdwuzuXwdV1
	 TlZMwb0DdVL/ozzGSwBgZ884RKMmlbZSHsQ0DmiNv3jdRN4XtCpZWiF2G9QlPs2u1v89M
	 MapL+LXUSV/q5WvWVjGHwvng72FUkzUFqA76rBQFfMcvKrlTIwnvmd6yx1EFCm2cooA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onEtiIcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF21606A32D
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onEtiIcL
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso55801e87.1
        for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 00:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027421; cv=none;
        d=google.com; s=arc-20260327;
        b=S/JxqGOZ1TqlQfRXzptAE1s5tUQ0vL1G6MljPXXpxsQILh46yloDur6aZKs9labYhq
         etg+32s6Pt5Gg9oPRLaF/Qa2OA/NrOgpARgOxOrCNHUEvY6ZPfnk4MxQK5iSE1ujHUtL
         7l2a8PX+VCNBhMcTxhXRhWA4scxh0Dpxf3htmRzD2L2JRKUyMJytMA2xAocL1cSfCZXi
         ZcLUcXgLOV/OGhkG874anFgazKG6NgVtQ3bycH+5BxtQwEZXbo15XPd7QbLH3OimOU59
         SP/LKG6dPMqqPCN6wKPQicF4NXcG+XThNB7g/k+EheTdDYCAbuOzMOyIhicrjfy+8smw
         cNJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        fh=EU/fm06r27VLRYguYtEl/stEyTNLJJszQtxaw/sYR2w=;
        b=IR5fDeSezcREKvdfYqpOx+BMg74XBO710HotSKZg+sd12lbi1AdoyQ4JWTmivh8uAI
         m8MgR/pS1EuHAMLD5hhkgAo9T3ADtiN82ROX5VIy1zePv1HHGaDTDoUPr8pt0QphrRhP
         BMFHqiMLyOyrAxcpfmAGZegIf2u4e0FrwxNTRdENt/BtE33e1BztYl1i9a7/XWGlMIqb
         7sZmiEfmyLfjVHMxG05ZdAlam2oaFgNFngxW4wTAt9jnaUyOESKFM2Wl05/6IvE1y+rk
         JC2HsFd+ln0sDsDXRHEl/bGP61/gnt1NrIz5kAKys0mUr54WgqFEa8wELhoJINwhIfgR
         t7IA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796027421; x=1796632221; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=onEtiIcLsB/fhCq3YPMVQPokBUwKQ9sTM+0EHbh/u06Mz9kBKC00BF57GgMiyZ9vgt
         SA8gyItLiqWRrmcgml/K0bNWrvkr7/0y50ekU9AMB7Q7EO3SEOn6HbuHRByy6QJN7jkK
         9nyGrGo9xz+y6eRB5g7ZLLD4qlPSXQarUHFZ7oCkcjcPAc86+CVyxJxAtkEw6IbXGgIw
         rPQVUq41+F/ZccMosTw/+Z9pwfjHhooPHxaHq70LK+J+jOLYUU+uaAqDpUjZqeCanNkd
         EKmSoLfZh2WDiRnRrmgtkJYJA725cxF5UpmJ4Ge3l779EMu1cLXl0RA5VGkvQAdICypk
         gszA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027421; x=1796632221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=0TnvFlqi/2pDu6YL9KkSqkwOxj8IP27Ys2JKt6TQVyLEZRacg+af6DJ62JZ1PS5/49
         sGEXMzZ+vTUgN6IM5v20rhJLy9C0UwjrLDPuqhLzOsvSDHQSViDIXhadKeT5RrOsO+a6
         4OeWXgqNi01sE0mDvJeZPFg2vX8Q61nXOltv8GRD6L9Ym029PpbMowSBEvKyMSW8ofPC
         0DaLWl4CaDuuu5uO5bbhzexqeElEVtn5gfJgEIdfnj2K/1EypEpRQsv8t3c9QIHIgoBL
         Vl/d1Fh+e/VC2ZulNVDQP1qqqcYYGtg6tLrsbvlBpI8OTuxCblBqLlgNZF2oYAykZCzO
         d6Ew==
X-Forwarded-Encrypted: i=1; AL+hErExnVq8OyQbjaXuoP0BjWE0S7U2HTJXmK7o9IImrpoJEMnBlkEYYszicKeh7Qs9ttldZ42sSXuPh3gc@lists.linux.dev
X-Gm-Message-State: APuU4Z/QTBmzoIDZzLgogf8q3fif2dLxPoMeJ/P8k4QGoNVUoolcwYk6
	QmP4rQAGyBgzHnrz+rmiEkU12V9zeLEfJBV/74HYkvnv9kWdk5x/eu0CXJU6w4j2H88Ss2aWrke
	NP0NOm75Hf6E7H4LKpIPT6fA4eivFp2n7WQH/QIdi
X-Gm-Gg: AZFdTZdaT4YuvxDOtt+Iz4SPqaAQt2FDv2vv2NZplT6bGuIFgpQPJ0xyltX2+M38wAT
	O8J0yg3Bl5IM7pqjEpo8uiA9qAf+LS7dxK4bZZXoRmR/T/d8XW25FsuqgxrgbyiwfCeA+rt7WPy
	RPf4bXFQ0JuRT3EHRI63wt1c76LMkP7/0M/huOkYMC3BGdsXpXNuh4o/CeZ7IYr2oqB8DdKlXeS
	4jC0QZArBQq+Fc9pmVqIJwOGD4f/zTZASm45A7eV7AonqdpFeBB4/Md5c2cYMl/bTNxBoSXMh6h
	S9pb9r+pr61oOD+QPLgbK6tZ4+orgZX51sU3SWlYKKlpATPfmaz3J7SkLVQdLiv6yGn6BgNK9vh
	++cxKp0tY4r7bAm2YomVPiTavaaC8qDOWIOJPt5rGa3kqVfLZF8YnBBrKGGcgKO4ZuBSgFoRiMn
	ektJAhSynBS7NxAL+gmgppRgPM/Q==
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1039039e87.5.1796027420241; Mon, 30 Nov 2026
 00:30:20 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-5-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-5-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:30:00 +0000
X-Gm-Features: Aa3M54qgi2JEjUd2nc1TLASUUWrcoAoW35U7grNbPn_a1ZlMi5eEGPGFwwZACFk
Message-ID: <CA+EHjTzuPrBL496buei0gNaKgX7AYsLpbQnxGUwR+c_08U8uBw@mail.gmail.com>
Subject: Re: [PATCH v4 04/11] KVM: arm64: Dispatch stage-2 destruction by VM flavor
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

On Mon, 23 Nov 2026 10:42:24 +0000, Steven Price <steven.price@arm.com> wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
>
> The Realm callback will only free the root RTT pages, because RMI
> teardown destroys the non-root RTTs separately.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
