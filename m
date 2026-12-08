Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747083;
	b=eSIOLrozbkOlFhnKJp+BZETUWKhOrBpm355tTsZgFPaEYvxEek9b80FRKVKmFQ9XQmqL
	 BjS/+ZFvIu9+NZOCWC1riahM1TPav+fIPANnwcrwSmpUQTEQPn8LZREjvQhdKw3NF0TCy
	 zYy4B4IvFcXqLYRZ8IPY4ibsJLUtC1beQVZSuNXNHamxiKRhIYicXEnBiFRfNa0OQHSFt
	 AX2IaotgWQa40iCjEdkQ7MXqXnt63IIIPzhG7SpaVmXmjIYepV2NfbKWo2QrqkQP3TzRQ
	 UWNVcvZ6D7nnLcUusoPLPuXMCzWWWH/ORJpkwY6AKoN/ku9Sq/idoW8mYGmpqZWCJmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
	b=xHTY4ZQndlj0PqkssJ+BtxCMfgMF+sYm7R2/27t7XKU+EF1Wf4dyf7hDRCo0uorupMQq
	 qfmVmjPWBo9dPI1chH8PTnDnedE0y22z06IVx0D/wYruXgALya+H6Msmb4CsAzFZJdRfW
	 TdOqWdTFr3tvmIe8ZAc0HPrI4PscSmpw2PF14Br3wAh1Jpi1Mr1gqreXNx5TGWbrcdblj
	 MqicbXWYfqGi69ZUT3HqMB3qtanTQIopFiFmaU8y/J1yhVfzNPfmj00XxtkhahePNp6Rc
	 gJDkkzpMjLMF97nRv+116yaaigZiWYUle4lEuWvi1VXFskFyJ/5HcDnGr7shZifKe/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBvSZOqH;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD4C606A330
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 16:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD4C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBvSZOqH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so6173960c88.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 08:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747082; x=1797351882; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
        b=cBvSZOqH1kToXRhtBgjzPszJr963fUbK9+6oWSpsEJtJa6t+zUpajnyWEGgJb0XhGA
         XCNsDLf0dDRgGWOyl1dMOoOBXZ1Ane+nI3B769xYgaD7J217Wap4qT6/nEJEdvoi0V7C
         MnJDWFH293b+PKRR5oSjUQwCPll3JAyskXnnj1frO0e2LCt18OKv6ho8YqrFmwK6SQeT
         fYeRSjrbAQb+zktZngaPXKJiCJZfbjW53OrUryAZm3iBDONCMH2TIAcZKF+FV5CJOHxz
         zGbZg8HbaPpdze/rhTJVAWStSyraAo/nXTQpruEeetwNucnVCRiIDexAFxnCup5y+py9
         MVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747082; x=1797351882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
        b=oCb7w7Y+t+RUN7TSdOof6XLwdSTGWzGm42D+DrwiVeUJ5O20GCK2CYVlQ0Ymh9r1iP
         pSso8W75SR6PJ6InBA06+HFrqtquI30lT8YKc+LXjTciP5k4XZW2tJSKfsDJ4VvCXcXO
         BSm0aYWJe/wmoUJG2oO72VQ1oGR10ThIoN0J9WLgf0nMjA6qjKpvQGOrOM43UjU8YRKU
         +aG1jaI/3AQFh94Bv55njDUkjqiYXMlI0+iwH/IY3AsnPRY3y83IqPCp0NOWJZB9NL8n
         drk21RNbM0WyugiOBNr3N2dwmv2l5cgNUlgY+lzG0bxjsX7zZnDIYtoR+LCQRVYCFqVv
         Kc3Q==
X-Forwarded-Encrypted: i=1; AL+hErEoR4sOJ/F4Tp0Pv1KKN42fnRWVmuCbwDDX7B9DOm03uT1lkexJXkVkhxyFfKdFIxiOnevzoh2LB1tX@lists.linux.dev
X-Gm-Message-State: APuU4Z+Dvdie+zMo7iKjXF6ypeY0/9eLr3KT2FJl89V5FEVW19CytnKy
	yoDXhQVbXdy+cesFHTs2W8UsiDND5bDU/PT0/S6gUnCjKyHejyKsIxV/
X-Gm-Gg: AZFdTZdl/otKT+Kr7e5GlAeHUomL7zYjantv1lvI+4Dg0lNvc2BUXKJPi2BnYTLNVR9
	dnOsMFtwD7AaZFRi6UVWTtuAGB/iWFEF84PDmGGrd/JM3q+080GS/jvnSwCrxTEK/TeYD33okos
	S7CgOeiFdOqJDBbkVfj0OaDqtAIMETM4MCsSY++GP/CPXa1YkPEiDAYvYU9B3piQPdrKOiyYO8x
	KX9HR7RBlDg1u2+X3Kte3w8wMCrJbAmRy291ptgQgI/gllSI7GlPh8UOqF0itN5eKOWPa288kSX
	vOMWuuWurIAO+2tpWtavki+WHfPQHUaq2ZV1+rI+pjbKLXD8LuZpwmdliISWhnr2nUue6YOXf0y
	q7lmWJehCVDyhK8r7N8gFfDYPJ26nEM+lOPjtsnKFGLjd0broMnRW4fODAUWDleFIYNVZpvHnFx
	sx9sio+hZBFSKsURBvJmEWPVIolPmlSJIMM5a0fC5NfeksRY7iJ5EsIUW1IJJitZhlfpE6wBCbj
	6Bf0GifoNOndqOyS04AMXiuSFV109TrXUWf26Mv4lobQ0D519Rl1AK+Tqi8RHUJSVH0EAD4sR+U
	JtzI4WSXbLgf2NtlrwKuZ2lB6+4NjQ==
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id a92af1059eb24-1b5d70c485fmr15852335c88.7.1796747082143;
        Tue, 08 Dec 2026 08:24:42 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm55284674eec.24.2026.12.08.08.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:41 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted() failure
Date: Tue,  8 Dec 2026 11:24:36 -0500
Message-ID: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
set_memory_decrypted() fails on the allocated hvclock_mem pages in a
confidential guest, the error path calls __free_pages(p, order).

When set_memory_decrypted() fails partway through or after modifying
page attributes (for example, when TDX MapGPA fails in
enc_status_change_finish() after the direct map has already been
marked shared, or when SEV-SNP page state conversion fails), the
pages may be left in an indeterminate, unvalidated, or shared state.
Returning them to the buddy allocator risks exposing subsequent private
allocations to the host or causing page-validation faults.

Leak the pages instead of calling __free_pages(), matching other
set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.

Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared variables")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v2:
- Resend via git send-email so the Fixes: tag is not line-wrapped.

Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error"). Verified by code inspection; not live-reproduced on a >64 vCPU
confidential guest.

Found during AI-assisted code review; root cause and fix were manually
verified.

 arch/x86/kernel/kvmclock.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..8e68128076a8 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
 		r = set_memory_decrypted((unsigned long) hvclock_mem,
 					 1UL << order);
 		if (r) {
-			__free_pages(p, order);
+			/*
+			 * A failed decryption transition can leave the pages
+			 * in an indeterminate or shared state. Leak them
+			 * instead of returning them to the buddy allocator.
+			 */
 			hvclock_mem = NULL;
 			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
 			return;
-- 
2.56.1
