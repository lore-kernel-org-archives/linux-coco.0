Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743369;
	b=PL4TKOy4RRjmsNMFteWft+nDicjD5n5uvBnptDFpNKnLOR0kRQ2RsHmqyWxc/r48uN6X
	 dwhAMSQtBqi5vBt8lhDnJwYHAhGC3r2wmOF6rMDfr75RVKOOkVmA6hSldquKM0pXoUpKN
	 vfcSDQZKHruNa+6eyoXSmL2or3ZGFqqXOqYjs1YL0xbIli21lzuw93xaO02LrGNEYg8jB
	 tn+7nLmeuzuTLBdiJuvYntFAfAYiWr0K9aOecDB8x/u/14jkQPMFibHHhKBAYLQY1rcgA
	 hfsSm91wZ533UgzY4HF4GZxVfVZVfbaqa2hXv+qpJMwhhn4K2p517nMy0eShSdLp40A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
	b=FjS43PjDhG+IptvH2x9lquXX+BFaiHoZerPFL9lfO6YTggrSlM5teRBul5sD18JMZL37
	 F1qAn6mUfemOrd7C8kNSWkYJ0BA0LQGY238Ts2dxL+dZgjPrlLP/s2tmkkzykJ6O/evI/
	 LPpu9fmh1i7r9+rpWdCsvVYh28y+o6wubB1tFyocsM6NzyWk5r8dZpVWxa/O83bGHoG7N
	 tp9+QWD+Ti/vv+DSGl9YQrEumSZ3f/Jt7DE+Ip2ctMgcZ70d3UcN40rRrScN21u8cgfO2
	 ZKlV3E0/AiMvJzlH0kLxbQODHmeCuAPdQ1D6fTMTRSxnnS57fMzV6JsnwcdRrfga3iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnLPvt9j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1E4606A68E
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 15:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1E4606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnLPvt9j
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862df509ccbso2810932a34.2
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 07:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743368; cv=none;
        d=google.com; s=arc-20260327;
        b=J/+r99Vg/3FkaQkk5YsH7eWE8hQivkmljo5Yz/W7OC4RmARSuo7lT07y7WjXsbzLWB
         LEDKW8HU3MWHbdCfDo2ucN1urQU2yUSg3fXyQ1Igpuy4DIL/5kc4BpzpazKssD0+Gwui
         1NE12TNqVoC58kF5TXKdVwJ96znec2pOLNnoNhgirw8ALjtLId7iP57VFLNKyUrnDK6F
         t5taTEDbevQdDj41rXKcvKM1USWuQjNMgic+hQQqgORc1/6HNe/1j3fziaT/1o1Z//gF
         mD5MG2hamDv7zZUWmotrmt/jWRxHL7XOeFclIY8W6yShHpWGAuIGb/4KzHj9POjXEY91
         bGNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        fh=tj98HAhdnmca5SV15QxefVoyFBoV8IfzGjPbV3/ru8w=;
        b=qiz5yhL7o38ZlwhBt38R5YNNdPTeWV8iYlbaxFLT5M1OHnZg1Uf1cf7mWXaUevH5hH
         hKvaE+gnJD4+gUH8GogM3etaskBo1+DtvdvDYg0T8QUoY1IrSbNUo4/BITz5myxNBrGe
         RvqqrBZaq/ai2EVA4o6joxBDuAH2ym9mtfD1kDNXyJ77/GhMsE1dkOpnq7axnUm94yWa
         xH/OkK1tjgbRwIWkHz4uBxuP56J1J63mpougBZvIQvXeyBEOvxTSZVTk5UVbClbEljAq
         E5dRPpAdpIwpmqZ3eM0KPJen3TnieeQBXpiMcp3jEw7m5qpR4SAqT26EOBfzk4Zfrrrz
         fb/A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743368; x=1797348168; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        b=PnLPvt9jCxHPryWXhvo5ockGBsgn5ci1PN2jN0dYNo9sdjFQ0bE60hBXcNtX26xJJJ
         uMT55xYwzpkpXJwiu/rEMMGyXaHRcFDcAGSV+YJtjWpicCvaqLuO0iBugz0NZ1OSipzY
         RP1BXSqtuG6FGMG984yjQ4iN8t/1FqB09v+YEoOzcYjFY58naMbIPn3bj+yaaSYnDqpR
         7Isof5Iwz9aWNfSQlqLBpVASk3sVWFuSNw5+xhZ+8aUesf/iIHv4tqobCmN5tb4hnV6o
         qep1KWRm7rVXMgrLOe613JpBST5kBFPipeUU6NjxokV0ldH3Kd5EZ8UEDVQSb2LbAz++
         Vkhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743368; x=1797348168;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        b=OYZw+qx9PqMiFpGCN0WEIhh3Itsd+uJcS1TNDDYqzdI3V6aqt8bTbFz5xoh7uLXYsB
         KyuzepJ1qwI+cMmkilhikfRnuwo2q9xGqzmcI4sNo/alg9q13v99b38o1nCmFMkByXVp
         ncPphPO7oW1heH2rqShAHR8aLz2VCJ+TC1aiWO0h1sE89eDkTztp+2V/8atUxwNaZZL8
         Jlxm2yodEbtVGdUf86c1RMynnUKca93uapxtShMKDZC4AsAxQJCUIj++nXnb27tJo+G8
         E2g34eo48402mM3zsojxx3Vi1kotrtWQ5mdVNVXlqIfxdtwOsZrTGjawSQtnqK1sj/Y1
         FMcw==
X-Forwarded-Encrypted: i=1; AL+hErHg2xPridtHRcvFsXmvkkTg7/S2Y/jkKoTwNvxHA88YqON4eoWk9tvcTNnjPxTZYf2MJLO4wuBGMODP@lists.linux.dev
X-Gm-Message-State: APuU4Z/z+ASquslaT9Hxif/3AlUVe/N6tGuxdlofThODaXJF++XyR56h
	4R4eoJklG7PlAOFZPwXtbfJaMAD5h/h+dSJyBBE0oG2csN+ZdfoiXbYwFV+hDEOhENX6qRIVapJ
	KxOEVPgaNJzTyD+C5CkkKQEIYW/6524c=
X-Gm-Gg: AZFdTZd7EgiAfWWh78TSOUCkzUuoffn6KM3c1hi1hRxWkaYy6ClJvnlkWR+tVQOoHMo
	54+GKcFEcpZ5zssth1PTEeErLzJDLvzYBvd5mw79wIExJvIr8qjMW1C58VD5yFM5CV2+39h6UdW
	E6Vl5kdWgqLp2xZol7F0Pw73CHPJaKY3BsFkHkBdiuyt3yQBfmIZd2nTj6OlrSPysm9cwVCZci+
	VWr5Yx6HPfUDwa8Nk1CW2V4BQPxo8LoAi4CXh6eAS5HhFLc8F3vrHC7mwTACsHTxX/r2xfvF5Ma
	iI5Lmer6D+J6jgZdOIs3cIQhCHeymhma1cJ9WlPPP0ufb+sqKHtWHP1OD2CZGrULAAx/chiwnmM
	kW6uOw79qLS8YlD9jA2C12at9Kj2rnURudNfmqQ==
X-Received: by 2002:a05:6820:f029:b0:71a:e7ba:8aef with SMTP id
 006d021491bc7-71bf1ad5ce7mr11294966eaf.13.1796743368096; Tue, 08 Dec 2026
 07:22:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:22:47 -0800
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:22:47 -0800
X-Gm-Features: Aa3M54oapcuLFP1hkycHgcZ9NrxKlGAQDNoqvyr6slKLtvCLDS7p2r__wDO3OWY
Message-ID: <CAOFUVe4kXDaM7AMXxDjJ7D-iurMm2yz2W3YHaiHJ8nfNgHQWnw@mail.gmail.com>
Subject: [PATCH] x86/kvmclock: Leak pages on set_memory_decrypted() failure
To: Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared
variables")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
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
