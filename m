Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831310;
	b=vcaWQyHZRVV5K0eH8cG7eOckC41ZTSuOhVzDvoecjS0wZMMMao66EKTWYbPUVjYkFUmE
	 4xUZV1rknd3PzPDBrzC+Mr5KtvhexpdO4Hu+s1t4B1TUyPx6FbvKu1UBhg17CyJ+PIpJL
	 Em1IQeRUidAJAqENccL1gtpCSkS3jKk/lMCjlA8S8Pu60FKdIzWnZrSf9IoJGnETI5nLB
	 PSZZWrML5hUAiu2T8LTUW/O3pOqVywwD26pql2Ny5SiNVFF1GLGSOMTkjV5/iRNaBOiKe
	 2hNrT7jUNFL4GfYGXvnu1V7zNk9iG14qR7fJWHkljdIVaFR59Dy4p1mb/BUah2FEzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831310;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type;
	bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
	b=r66zq6flWYhX+KJAjtZ+ZyCc3K4h5qLUDHSmH40q6RxGuNdJ+AO1QHMKpdKkxDH2ua9/
	 rExuq9zVzuPQud1y4Loe3TyAifnoXxd0v00DaQv3MuV1Dn8H/IR1DxsDYMaVIxxct39cW
	 ro8KXhPStRs58k+ZR0xQj4+SOcvE+q9uvLbbsRasXZOW/nEkZyKYGqQUKz6wglnGuCA/z
	 PSo7A0epaKVC3DKQtBBNG+5tha00BXm+4MXWU03H+vXYYkSwoP6ByE25H+5GwNMu125UX
	 54Yc3wEt0CiC1VZJBG2s2ZOXXrQDfLLLilSGYwbj8Ej6qnMDH9vAHoDU7fKNCk+XXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YVDUeAYO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8D1606A32F
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YVDUeAYO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831309;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
	b=YVDUeAYOzZivd9RKwor04xl87n2YItLOekQMdewTAXb4HzDIh8l21R78Iuc7hff9yL4IgW
	qtBm4BYc3+7kmBkeIWWR8sgN4sOu9PL1gC8vXFKNaVfdcIUQdBUN2z/ia2uQFG+ziNKv6M
	0oe/wcp8jfIigI5rh3KenndGTjdqmUo=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-401-7zauBbkJOGa5YUXN9Bprmg-1; Wed, 9 Dec 2026 15:48:27 +0000
X-MC-Unique: 7zauBbkJOGa5YUXN9Bprmg-1
X-Mimecast-MFC-AGG-ID: 7zauBbkJOGa5YUXN9Bprmg_1796831306
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso865904f8f.0
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 07:48:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831306; x=1797436106;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
        b=ii9v5JCnsPtnQ3E49hVmJz0vjk0UcabUFdfbkucBJ6t6hA2UeD2q67U4TZkR3VvoY6
         b4QivztQzyq0H7ZV5UYZIM7tT/knx9f1QzB9su8XOcYjBXJvtGrcje0SioP7xEvMLC4U
         tE9FS3LODVA3sct3MkCcZtTN6ToxeO2w0HNuTi0QmW8oDgcI2mcTmRwi0urDqN+4ZfeQ
         8ExYKnY6Plo0fHeOkeAmlqv+oaQ3EH6wplf8DUGMgZjtcDoDZNB5ZJ/szVxKhl+lJ/Ly
         i6aJISHQUuweLEFdOBJ08oXSyl1w8uo61+Mc1bMDkqkrFd4sd0Lf1oGmMGsVukUvg5TM
         sPnQ==
X-Forwarded-Encrypted: i=1; AL+hErEzsRXhkrHOxFKehVycCzefCJzW8PtObVcWuo8RVMaSIcTtj7QLKBFEtBo9/l+S2Kp3kj97TORmLYOw@lists.linux.dev
X-Gm-Message-State: AB4q+uHZQTVnG2q5HBvtuUGCFoiNlJ77F5Clfs1MHLJHry53qH0NWky9
	k7L75ZrcEK7qB1picRxPtJKmZURkqchdheZAhwL3yiGAyWCzdyLwRAlaWe5d+MuY7EN432whWDC
	j/cWez+IBhVW/dCqHSSK1jo7nH9imHXKwU2d5g+xOgqq7xwx257cvUq+2NWoIkog=
X-Gm-Gg: AZFdTZcjBX2TD994pqM6Z8C/mqBjMvm4qybyyO18mpj4dY61RrbaMiUBSlUU5PycbFd
	+s6zALoOOZg5s3o/wnM435YoGr1oCaSWMdyE31qCfUyl4RHTsEANz2VGftn7fTpoJGF3DA5i5cT
	t+UA8HrhMTc6OOCY5atnr0SqLmleQJj/cbzcxXsZxvjr9PbvizIymrrFiVv7utFopdrxKkeZE8p
	IHsUyA8RPAQ6uNsu80OjAzS9v1GemCzq6dLlMzJv/O+GR0Z+pJsojoEDEH9jPEs4VwV1cBhJRm8
	THR3PrDwYcnlkEB+TWjHPOgD2xZ0kzPUMto7CR27AaXRKyQ3WW1LNmJjE+cLfbTIQcoE8Sp4Nx3
	OdRzlyMZg2o3ScILTycbK/OSNbKFj1ety7YyDsiVbZnnkJg03KteaIC+xq37jylgUIOQIstRNkd
	+fhBlBRgrZHTlMnKQ=
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr5700320f8f.15.1796831305704;
        Wed, 09 Dec 2026 07:48:25 -0800 (PST)
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr5700290f8f.15.1796831305295;
        Wed, 09 Dec 2026 07:48:25 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb (g3.ign.cz. [91.219.240.17])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm6607386f8f.35.2026.12.09.07.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:24 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave
 Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Sean Christopherson <seanjc@google.com>, x86@kernel.org,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
In-Reply-To: <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
 <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
 <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
Date: Wed, 09 Dec 2026 16:48:23 +0100
Message-ID: <kup5wx21mm0.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ctDuPV7rBE_hMhst751L44sUBZD5iDVr8Zx8LYe09sQ_1796831306
X-Mimecast-Originator: redhat.com
Content-Type: text/plain

Yuhan Ren <kh05ifr4nd98@gmail.com> writes:

> From: Yuhan Ren <kh05ifr4nd98@gmail.com>
>
> On Wed, Dec 09, 2026 at 01:09:29PM +0100, Vitaly Kuznetsov wrote:
>> Another idea here is to do the same thing alloc_dma_pages() does: try
>> encrypting pages back and then only leak them if encryption
>> fails. (Maybe we can have an API which does this combo?)
>
> Thanks for the review. I did confirm this live on v7.4-rc6 in a TDX 1.5
> guest (possible_cpus=65, failing the kvmclock MapGPA with EINVAL):
> unpatched hands the still-shared page back to buddy where SLAB picks it
> up, and the patch keeps it out of circulation.
>
> I tried the alloc_dma_pages() retry-encrypt idea on the same TDX boot
> too -- set_memory_encrypted() does flip the PTE back, though tdx.c's
> nr_shared ends up off by one (32767 vs 32768 shared PTEs) because
> tdx_enc_status_change_finish() skips the add on decrypt failure but
> still subtracts on re-encrypt. 

This makes me wonder if the failure path in alloc_dma_pages() was
actually tested on TDX.

> A shared helper would want that sorted
> out first, so keeping the one-shot __init kvmclock path as a plain leak
> seems cleaner, at least for now.

Sure, I don't see why we shouldn't commit this right now and think about
a common way to handle decryption errors later.

-- 
Vitaly
