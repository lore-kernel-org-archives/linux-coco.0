Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818178;
	b=ICEjAnvdv6+htVvPKew02VgyeBO5Yiout8ViMRt8OLb3xYFIHBRTw4aVi/DkBnHx52Wu
	 Z98HNZKYYpxRruj5IG6W6cm4NXn/5D9F5+lJlEXY0XeYvWzAyHRRqc/QVebdxHOkv2h9G
	 URrREKy00X18EawfXWUp/nGqSVvPU1HcJ7S50sn3KB0Bu+YgT8WYg0i8Jkh9Eo3ZauGcT
	 qQ/VAfYPFMYV8wWv4Y9Lpv38YXuhoSZQCGzWgBwMGOA9DfQp9jmbxzmjxJ8LlRNFKqQsG
	 6VDo7zAYpvgjOSPv5ZDqVV1OeJEflOpWAvUVIMjaBk3GwqKbWu/et344UUljpiiqDCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818178;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type;
	bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
	b=OpGWMj40ORhOeRynmHPJpVccK7Lgy/80YYPNItrbf64GoteUjkOBIrVuUsz/vowFJtRb
	 Fid7LCHi7I4up1XsW/eyOwW/LqVHkXHyox6H/B5l6V9vqjclKIHwfpiy8nET/GkCNbMwu
	 I4gPpqRBRHdhl1AfoJur/WDY//dF86UCk74LI2q1sAXqIBpowK6KRyD0NYqrx/ooYrD8K
	 7IRJC/T2J7X/IHe++Ztpjrob8/8VJFonXw0ezFsskjdacMEKSKytPAAV6/YZGL1bjzZUg
	 IzZ2KnVI6bFK95Jdg0gDAOwF1eObU/m9pRhuSWDCNoQ+tddh7Qk8DITIh4AlSHxQUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb0d7sH9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB5E606A33A
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 12:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB5E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hb0d7sH9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796818176;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
	b=Hb0d7sH9x3tqNN9oXv7kTP73o+us1MCgUhNAAvB47wAueRSKLoJAgu3olfRIF7ob7J/Kl7
	mzzup8v7IqItlczlRzuYZV/iHTecpcYDfoaUEz4Sk4tASfuGQ9ogDk4/9R+Fttf4QiUL0G
	76BCg7tf/cdpvz4QdQXIbOzJ931YMmk=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-310-lM2mFs69OkK0iPal41e6TQ-1; Wed, 9 Dec 2026 12:09:34 +0000
X-MC-Unique: lM2mFs69OkK0iPal41e6TQ-1
X-Mimecast-MFC-AGG-ID: lM2mFs69OkK0iPal41e6TQ_1796818173
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so480245f8f.0
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 04:09:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818173; x=1797422973;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GIR/Ydb3btO5AhAhmlg8Ks8y03ykQ4OYXKuVpH7ym8=;
        b=Foh9/9D/KJN6BFXtjMaA/Ofhm6J/v6K1fv1JpbFv+VAwTgoaKvZjhhwfX46HSW7rKh
         nIcrNmxytl52V/EkYcC9v17enFicq6POT0vL2OoBOiNeSF8+6hElkcVAykotcG0p7u+x
         sBzdMokQJH4qZ1hD9gFeXuf1CDrHCo0SlpyDJ6XyJXgc/8MW3atNCEQ6gI1UQZ+b2y8U
         A4A6TxrDq8N50oA024zuk81WEmxgrcZdPQhi6AZ9DUenK9ytA2Jj/oOkKLcNn8ua8zej
         9f9R7tk61mUfJnRSVOCIi4Q3G5RJWjlNrZ2u0wMQKut0N8wwYY3cnH9E/QQZ4AQCExWr
         EP4A==
X-Forwarded-Encrypted: i=1; AL+hErHPyaEGsXwcliJBlxxvDgsFuo/twfGDQWYfXuPDlyhpqx3TxVrU4AM2O5rjxA8jIPQ6OqSVZskp6L0p@lists.linux.dev
X-Gm-Message-State: AB4q+uEWBsHwv+NHFlfvRc9vl3sqxJHl9EgBJQD7mgO7VUXIOY3oXVtK
	MY1sMOLZAFNPWpMvj76eaN85HIrQYH6tfIw3fWg+e81AuF0d9OW4I4nrpHLGnNy9SBhv94uhB6Z
	rJh5NMydvzoVyuzcQ4LAHLR8xu38a6mAkUQj2Y0EeODR/pUdtvncqWCwiJ7w0xyQ=
X-Gm-Gg: AZFdTZe62fpnS+cxUSWlfsIkDONWWo/85y0Xb0KRVAFJzAZb6PnNtJjpIi9ofWbaUNU
	lHPz1xlaaRphfA8x628A85q1jjU8tiMo+5KYb+iLib9WvcS//tR+eB0iuaY7+e69a3IUYs7+A6U
	plpnbKIrcBB6mDEIYV+9VNluk8ROQklZ/7XdDYU6WZ0Mgh3EipiIKRTnQRxMj5Ssf7dZAJhL3Rk
	pewjQq0OPZrv03aLssDegt43BLxnq4antUc8qEGTHxGXRXzpkDVZvillys0TcpEENGIkqQqnDU8
	FTJ/r0u2U2Z3FYXZOPlJsajocT3PztCVn+G9ZkVi9SXDgEmT2aHFzz9C9MPTGI1m/b3gGREjp3/
	IsDdMzkjqDrUnuv1hcKVlX7N9YDLAr90jtw5a6kTbQQ4MqX02nlyfBqN8ZiG5XDjekX6osORKrY
	2rHajnm0b3uHDGQRU=
X-Received: by 2002:a5d:5f51:0:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4e048b6f2eemr4844705f8f.11.1796818173221;
        Wed, 09 Dec 2026 04:09:33 -0800 (PST)
X-Received: by 2002:a5d:5f51:0:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4e048b6f2eemr4844661f8f.11.1796818172807;
        Wed, 09 Dec 2026 04:09:32 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb (g3.ign.cz. [91.219.240.17])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm6288792f8f.16.2026.12.09.04.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:09:32 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson
 <seanjc@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
In-Reply-To: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
Date: Wed, 09 Dec 2026 13:09:29 +0100
Message-ID: <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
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
X-Mimecast-MFC-PROC-ID: QGRPgpny9gpHtECF_4NtzlKP1-A5VtTUFl8omEm8Zpw_1796818173
X-Mimecast-Originator: redhat.com
Content-Type: text/plain

Yuhan Ren <kh05ifr4nd98@gmail.com> writes:

> In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
> set_memory_decrypted() fails on the allocated hvclock_mem pages in a
> confidential guest, the error path calls __free_pages(p, order).
>
> When set_memory_decrypted() fails partway through or after modifying
> page attributes (for example, when TDX MapGPA fails in
> enc_status_change_finish() after the direct map has already been
> marked shared, or when SEV-SNP page state conversion fails), the
> pages may be left in an indeterminate, unvalidated, or shared state.
> Returning them to the buddy allocator risks exposing subsequent private
> allocations to the host or causing page-validation faults.
>
> Leak the pages instead of calling __free_pages(), matching other
> set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.
>
> Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared variables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
> ---
> Changes in v2:
> - Resend via git send-email so the Fixes: tag is not line-wrapped.
>
> Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
> error"). Verified by code inspection; not live-reproduced on a >64 vCPU
> confidential guest.
>
> Found during AI-assisted code review; root cause and fix were manually
> verified.
>
>  arch/x86/kernel/kvmclock.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
> index cb3d0ca1fa22..8e68128076a8 100644
> --- a/arch/x86/kernel/kvmclock.c
> +++ b/arch/x86/kernel/kvmclock.c
> @@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
>  		r = set_memory_decrypted((unsigned long) hvclock_mem,
>  					 1UL << order);
>  		if (r) {
> -			__free_pages(p, order);
> +			/*
> +			 * A failed decryption transition can leave the pages
> +			 * in an indeterminate or shared state. Leak them
> +			 * instead of returning them to the buddy allocator.
> +			 */
>  			hvclock_mem = NULL;
>  			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
>  			return;

In principle

Reviewed-by: Vitaly Kuznetsov <vkuznets@redhat.com>

This, however, seems to be a common pattern, see e.g.

commit 27834971f616c5e154423c578fa95e0444444ce1
Author: Li RongQing <lirongqing@baidu.com>
Date:   Wed Jun 19 19:18:01 2024 +0800

    virt: tdx-guest: Just leak decrypted memory on unrecoverable errors
 
I'm wondering if we could use coccinelle or something to find them all
and prevent new ones.

Another idea here is to do the same thing alloc_dma_pages() does: try
encrypting pages back and then only leak them if encryption
fails. (Maybe we can have an API which does this combo?)

-- 
Vitaly
