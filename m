Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747078;
	b=MwMz6TSFoFtZ96VY3XTcgn7XLrMf/YDAioijQwcZwqDCrJ8qNGMUBwUYhgbW5j3p2n+S
	 C3Barkq/jACUcr4Lb75YUnIQeteLR86HNlv1yQIyBZi9jhY1t3MPFJorQrhvePybhksBs
	 j6CuprPjaRIMzEIRtxASzy7afpO/j68sgECZHFhKLCWFd3kIiVeEsudHdvpwCA5sjeyKH
	 t4juZM1FdukC8rgJH4wWa40YZQXhZUS6tVFRY7bnVXZoV1PsVb3C1KZwS66lslymLpwpS
	 8NUblRhZeRjV7W3kvA1aRzbH3JhwEIg5UtyirOPRvyzO8gOG2QbZ5YANBA3ZCB4/slg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F2BQ9YS7ocDe1aftZb40UFIvwXidxzIZoQbZA4MIaE8=;
	b=x02JGBK6WnpdqB0pg2/ga77wV3us5tF5T8vOxVlXTobms6sJM3H1cmVLvPEw2FZh+00E
	 G5HtS6YN6nGuU/8b1/7e5lU8W3zxePsfap6R5UVC0dGjvtluoLfur4pfaRnt76zF5WyW8
	 yDGEcdApVtw7pxPdCwAHrHkGRliRb7S0UG4W5iCnmc6595hYCqdQFbKCAcAxsDXvklRtj
	 wR0rRseHtaT00S9XOpQ73xy51zCNXdDF8GxmcRsQdBUbJknkwjer9iVBW4gUbZyCEAy10
	 QRhi60hEKFoEoAj8tEmfxs8cloEeJKM147FLrEn5SvUGB4i/AT17Rvt0elQ2dkDOU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Asg3/dH5";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9793C606A334
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 16:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9793C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Asg3/dH5
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so7003749c88.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 08:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747077; x=1797351877; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F2BQ9YS7ocDe1aftZb40UFIvwXidxzIZoQbZA4MIaE8=;
        b=Asg3/dH55Mucng97VRz6FkREMt3fyVFbN7FiZ179Nn9Oi9EbCTSg9+9KQUsqiRsq3s
         5lvGO9hcAZXuS7/TXYaOPcYf4O3PCgj/NFVKDgsaEC/MLKPhJqsBxwetLW169yj5f7gC
         6tRtUqcjLzbfcZ9LnQ1pzZ/5isyEJJKHjDIHZbjEIz5lqwqrMi3v7aV4X6XJQUpHL8ir
         Ijj5dWU2eLrHXGqpu2RZuNlcYtaL9c4kpcoC+EiAIXhmIlJ5Jap15SlRTXX9DxWIcL0o
         wWPWE+9nsN8ecoPbnG3m8s9WwNBYhK9jr925DYfw+cjVxXx7JOOW7RA/AgtTZzWnjorB
         +/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747077; x=1797351877;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F2BQ9YS7ocDe1aftZb40UFIvwXidxzIZoQbZA4MIaE8=;
        b=cqNknzN8xdf+kVFbKYMB5fPU8Y1JG4M6QVV28mIlugqgd4LjlI8eDj/r+rb6UJONlH
         aLj3lzzBAeSSo4liDu0l7MNnnGKRZ8qpJP5F0lJMM29I20E+xgBRvmZv2DLPILwjXyX+
         072vlVe/X8wpWQ8VbLpWCpceLOj8aslpEMMx3PMGPysDP/fR9YdFww50qKKW85FkgUOl
         PsAjamznQgBW0yS8JhcFrLxvj6kxqBhZQhQGtHezsK2QxoahsHNud7bFCrnjj/nOlfvw
         q3S0gByesNYYlq53KbbzBhHemAsE+MnRDYfyOkISHD18/hoLIRQqYGmOQiIWQnK3pvOJ
         pa+A==
X-Forwarded-Encrypted: i=1; AL+hErF8k0yhtorWu+fmJ/7MtvGtp82X72AzEeZGT2MTBvPTtyjlX0ekueWhlNimk4AzU/610zihV/oxWm4e@lists.linux.dev
X-Gm-Message-State: APuU4Z9VDlzgAcxM/wSt6Q+kmXtLS24ef+9OCbOG/S8US8sDJBN0HeO+
	gxhLlI0DBoLtKyMNIRJq3Lj3I6YHbsKNO8yAmUXSe4WxmsjaIg7vaQzg
X-Gm-Gg: AZFdTZdKmfcfhtEGLtj4fVWH1I6T6t2YKWvEpVMPgAr7+Gl8SnmaWMo/J+h7nLbiGFr
	nt3Ny1gogqeKRxrepfv5s3aVCtjmxlgTN8OpbdR2zeIDw5oYw5inrL2J+82hGonxgJxEMtkQv7L
	JMKfFREeIOQUkbpkFSsMtrebdtfnz4JN8IBRVxDfkP4rLpHu91lU1tgU3eNrBQ9NuKicxNF+7E5
	EwFCmy+0lOgUdRvL33L4Lf8TaVm7pZmer2xxyV4/mcC+31NR3XjayGOwV6nLkAcic5UKRkdIVKl
	0b+gVH3z8+uk7lccyovPC9KycaI4Jcs3bunR/V8WtbATOoslDtYhtjQgInR2QLmFaoyJYlQE0aN
	YYzODNJlIxzTWLKzdODzMw4QRSIDinF3WmfmHZaYuXtr8aBj+QIwMLpn9YbK2j3Xy3o7Jjg+PZQ
	skHNQPAlxaehC+DFh8H/ascRAbd7qPilO9fIi3AQ+NGeTb8omJD5/gYDdGOF1UoL/43Gp1IoWWu
	l1OKokhcpba+7RJnImoyhPBPh5d3d933TeHqkUSgqbBG5+BBdxPaPeQquP2nTvgeGUxRqXX1pFP
	9qd+54b+2uVzigGjlnZhHTcTDgnsoXY=
X-Received: by 2002:a05:7022:b162:10b0:1a2:2da2:b278 with SMTP id a92af1059eb24-1b5d70f6af1mr14392560c88.14.1796747076442;
        Tue, 08 Dec 2026 08:24:36 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm46527699c88.6.2026.12.08.08.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:36 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: Dan Williams <djbw@kernel.org>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] configfs-tsm: Reset cached report blob lengths on free
Date: Tue,  8 Dec 2026 11:24:32 -0500
Message-ID: <20261208162432.76497-1-kh05ifr4nd98@gmail.com>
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

When regenerating a TSM report in tsm_report_read(), the cached
outblob, auxblob, and manifestblob buffers are freed and cleared to
NULL, but their corresponding *_len fields retain the previous
generation's lengths.

If a provider succeeds without populating an optional blob (for example,
sev_report_new() or sev_svsm_report_new() returning 0 when a subsequent
request receives an empty certificate table), report->auxblob remains
NULL while report->auxblob_len stays non-zero. A subsequent read of
auxblob then passes a NULL source pointer with a non-zero length to
memory_read_from_buffer() in __read_report(), triggering a kernel NULL
pointer dereference.

Zero outblob_len, auxblob_len, and manifestblob_len when clearing the
cached pointers in tsm_report_read().

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v2:
- Resend via git send-email without line wrapping (v1 diff/hunk headers
  were line-wrapped by the mail client) and update recipient addresses.

Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error").

Reproduced the NULL pointer dereference live on an AMD EPYC 9474F SEV-SNP
guest (6.8 kernel, unmodified tsm/sev-guest) by populating a 4096-byte
certificate table on generation 1 and returning an empty certificate table
on generation 2, then reading auxblob (Oops in memcpy+0x8/0x10 <-
memory_read_from_buffer <- read_cached_report <- tsm_report_auxblob_read,
RSI=0, RDX=0x1000, CR2=0).

Found during AI-assisted code review; root cause, bare-metal Oops
reproduction, and fix were manually verified.

 drivers/virt/coco/guest/report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
index ad400fbe53f0..ff3dd6065b5a 100644
--- a/drivers/virt/coco/guest/report.c
+++ b/drivers/virt/coco/guest/report.c
@@ -308,8 +308,11 @@ static ssize_t tsm_report_read(struct tsm_report *report, void *buf,
 	kvfree(report->auxblob);
 	kvfree(report->manifestblob);
 	report->outblob = NULL;
+	report->outblob_len = 0;
 	report->auxblob = NULL;
+	report->auxblob_len = 0;
 	report->manifestblob = NULL;
+	report->manifestblob_len = 0;
 	rc = ops->report_new(report, provider.data);
 	if (rc < 0)
 		return rc;
-- 
2.56.1
