Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691301;
	b=3SYpwSuGRrk1RFTYgUdbevI7ijt8XKgSAhjoX1/E/idDLpqnCLvTmaccdR0nZUUwsjyt
	 kLIkMto0RF1pK6eYl9CTctTG9n7M7Wv5hU8Q5WnBe8/xZdYF6gMA5guxaMf7jJ/qFUL4T
	 D5s1fvXjwWpI6XXu9pe7vX4ZkYeN4O38jUeI1TIMd9Fb29Sh04wUuBTwGaUSQxSGdrdkG
	 4Gq3H3OSKd8xYSpnr+9JkZoflfLtS/er4Z8yCZ+/EXdmYdeTv8bcF9pa/nwRtyXocjVZe
	 tKDQMOY1YpjXMHdarIixme3eBXEhynoKMgbttp+HgsoxwHiD7KcHw1ybYtDGf5tJSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
	b=0/ucL1X3EKKxiTGbuqm3bb8LFnBzVjbL1X8lUJju7/vcPu/pMo5bm71pnwXIFyja5yQA
	 WxPjJDoFQRF5VXysuzB2In4+WsH9DWb0ivgYrS0G9Qan7glI+fOLhq0h3d8ghn9WV269q
	 asdWJr7NBJ3RJZIcxJVm9W6Ssw5oUTGiItnrDLiDnG/8Qv4liR3SVwKeNmzCBw1ZmBtRK
	 yaJ+8rfIlmQ75WJ8aigsmLzYsCjRB97kibfsIBT901BcqifJQb7ilgj+17sw+V09EUp8D
	 8P9r6y3JzDIUtnhsEISp00OwAFEpPVDOHbKXPEF/N+X6swms/7sH6OY1DncxEtsidZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=EeuK5kwT;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87850606A31D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 00:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=EeuK5kwT
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9495d543b91so249148685a.0
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 16:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691299; x=1797296099; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=EeuK5kwTdTcm6FVlg+MNpOgtrYEPGvuUsTKMXJQYJPiR6aA+eFVKF0fxPECtQntCUN
         ItcLtmnGTsVp8mfUxyRvcptgi8bXA0znuOPIhTcFGeLW3truXyJJNAP+cym22McRQwPM
         YqeAfvu5tlzMaD6DxUurFyAKxPUmiHynIWHI0xg/Tnmjcj/j8dfGu+af/YhY3n406IS3
         Pye+dCBa5us36nysejslq/uwRTApciltvvD157o5tAyQc1KGn78Rxbo9FC3dbXfAJsNg
         nqyFVZ4WoBI/HuDjF1/SgVivHFzuG7PNwYrUH+2DsoMJplQecWH5vKNSETmcX+5cEK+a
         A34w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691299; x=1797296099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=0haXgGpCI1zRhPpjPfON0ZGdkLYBPW1dPZ5lz+0yA7w88fx2xzO7I+LVnQfv7h7FU2
         PAv4WzNQvhJ12StX5mJy1MMVXwXecMqXgxz6DSUMKxVjy4D1Oqb8hlbMY8Lb4j3TbWOn
         2YvkU/c7rFNGTWkZDJKX5ga8IWok1wWVEYQkmt3Itsl9ebuV7EJ7kg13TBmj28tMovqQ
         0YI4D0VzuOHGcCLZdF9g/fuy3TGvSE8APuQaPCmBXY8MlUduqWA6h2MNPPGkXYLci6v2
         h3d8g2v9Jy2EEEp4hk17znu74hu+dFBrV+Kn/FOLJ/u9kIJ/zqjaAUVWAksGUSEUe09a
         k8nQ==
X-Forwarded-Encrypted: i=1; AL+hErFVv7yyjguqxcD6Ahkq0LuK5uVYHxlHuVy8apilYiJmuZEHCOXinSbZVN9lYrPNLyYn84iX2y5wueNe@lists.linux.dev
X-Gm-Message-State: APuU4Z/NuHhxB8IM5hUTzo/6iO4QT0Ku5U3vLUkrZKKHSNP8A7c38lSI
	TsF9nJGxgsw9mCSWbyr6MGk7kzE+KBmbjKg7rQRddH3HKx9tW0AmBnzVrupDgq7yW8U=
X-Gm-Gg: AZFdTZeOcYuFshNLEbPzSmUSZaeq/igz/jJVecKgRtZJZlgywV5jaJt3lJkc/tDWUZE
	w/cVAe+DrK2uF6ujnXChMMXoDtDCAq7rux/l1TDx76FMbZY0tnRivYY16Sl5AVsfLG1qCS0YoLU
	C5glPRTRpgeFzq3P/0iHq89gYHsZyBPrh1KwBTNmJVrcD6/mSDQk06JFUGqzGMqmTA3daKB271y
	ou5U2BdxmIvFjhdvfGqIOLGWApBgynS7861t1ZlJBg1fTezd3/aak3xHjoQympm6EeX4Zxramal
	Pc7xY9coaurJ/s0efI+Vd46FFWriG7EEPwE3wbV87C5pj/+bknfcZNfo6xOonHTYDolIcpgRlmH
	oA3Cwn/eS9GTlDbWSauPNuF4BdTK8Q31pjShiCNREklDBPG/4v7/Jv2neLg0rd7Kt7L7Hbsxokp
	TbFKZ5MjweV5ve62kFhQe84OVsR7JLaHf7pJeA30Nqd0rIiwPRDY0rcnGYwya3GYRmszNHkyche
	Gfa4jpHanRrRZJGEfKc+Sq4zrYuWKCU5tzy3AaRdib+3T7+9+53BXArVuU64mzLyy1v9/+CU0B+
	wEGX5ZY63cl7ZgjOyI0xgYt+9DINx90odTgNVdK1+4cjQjFrGpZMtvLykFMHTM6NOjurD6jIH9f
	+iIbfyxu9iVBBKboyyu64i1DptoYOTA==
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1883846685a.20.1796691299324;
        Mon, 07 Dec 2026 16:54:59 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm1048143485a.31.2026.12.07.16.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:54:58 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajTu-00000001k64-0Baw;
	Mon, 07 Dec 2026 20:54:58 -0400
Date: Mon, 7 Dec 2026 20:54:58 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261208005458.GR1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
 <20261204172102.GJ1074888@ziepe.ca>
 <yq5aqzfuzjn6.fsf@kernel.org>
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
In-Reply-To: <yq5aqzfuzjn6.fsf@kernel.org>

On Sun, Dec 06, 2026 at 05:49:25PM +0530, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@ziepe.ca> writes:
> 
> > On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> >> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> >> and ctlv_publish()? TSM drivers may call attestation_register() while
> >> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> >> taking registration_lock here introduces this dependency:
> >> 
> >>     pci_tsm_rwsem -> ctlv->registration_lock
> >> 
> >> CTLV operations hold registration_lock while invoking callbacks, and
> >> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> >> dependency.
> >> 
> >> I think we should preserve this lock ordering:
> >> 
> >>     ctlv->registration_lock -> pci_tsm_rwsem
> >> 
> >> and avoid taking registration_lock during ctlv_publish() and
> >> ctlv_device_add().
> >
> > That doesn't seem like tsm is using its locks right. Lets not create
> > another rtnl_lock :\
> >
> 
> 
> I have been reworking the TSM locking. The simplified scheme removes
> pci_tsm_rwsem and separates association lookup from operation state:
> 
>   - pci_dev::tsm_lock protects lookup/replacement of pci_dev::tsm and
>     taking an association reference.
> 
>   - pci_tsm::lock is a per-association mutex protecting connection and
>     session state, including disconnecting and the usage counts.
> 
>   - arm_rmm_pdev::lock protects the firmware PDEV state and shared
>     communication buffers.
> 
> Connect still holds pci_tsm::lock while running the backend connect
> callback and registering attestation. This serializes connect against
> disconnect and operations on the newly installed association.
> Attestation registration calls attestation_register(), which in turn
> calls ctlv_device_add() and ctlv_publish().
> 
> Later, SPDM start, evidence acceptance, and end run with
> ctlv::registration_lock held for read. For the CCA host, these take:
> 
>     ctlv::registration_lock (read)
>       -> attestation_dev::lock
>         -> pci_tsm::lock
>           -> arm_rmm_pdev::lock
> 
> pci_tsm::lock is needed here to serialize session transitions against
> disconnect. In particular, start must check the connection state and
> take a connection_users reference under that mutex.

This seems like it is duplicating the attestation_dev lock? Why do you
need another lock?

The SPDM session is owned by attestation, not by tsm.

If you disconnect, eg remove the tsm then you remove attestation and
its locks will ensure it is done right.

If you want to defer creating, or destroy the RMM's pdev then that
should be alock inside armm_rmm_pdev's memory which is only allocated
once when creating the attestation driver.

Jason
