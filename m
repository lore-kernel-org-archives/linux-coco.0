Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743365;
	b=1aidKHLWupNNYHBevsf1qVvFFgOC6vdvUSISVjSKMrVHBadEUzUP1KMRVpTbMHPXXkin
	 TgsaDwuBpNGZXAyevsqZbVMiAVBn+wiTDtes2MikSTfN/mEswcr/dUkbW1qF1ss0Qp3l8
	 mxhxjXk8uk5sDxhSZllNnvONpMAWrXhlcNFNmqhC3v2s0Yknc6MMCgI9DRSqvP3+18OXU
	 rG9+EpA9uvN/K3c2EVwbaL0Yv0vk5qPxwvsxc7FM0k86+topINzxYo7sBjSYBOhczYffn
	 +C4aHVmcOwlIZLLmi3LcwS+y58gmpIyp0gNnm4rjJGuB4Y94kKjfOucuMApXEGDPs2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
	b=1nQIUyfenWbyMou6JNE48NIf0Z0YM53Haro/OrGJ/Q7+Q9Wu8Gn5k3OytDfw7nCLrcvZ
	 PzSLvibsHUJHwCEdmWmL+ROSJeRZOsKVkHhrOktTWumSKn0JNRhWbXN5X1CNo6Wwxyekp
	 Licvi8PVGPHLOK2yMUnlL64wNLuznCASKF/drARGC2a+jrFZAppK+CvtdXCS390YjMPWq
	 B8x7pNBtO1ZbCi7M1BWx5FBeX79GWiq7wNqt/Is0CmDsf4mT/nnBAFkkKxf/1/BDWJlR1
	 BH0TTKHwzFjFPOSfgBR0v53XzylS7rABxeNEZ5D1w5FYMjFgkKBA6MPq4MNXl+T+ejw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0DEKzU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8807460A2613
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 15:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8807460A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0DEKzU0
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6ddef424972so4024217eaf.3
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 07:22:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743364; cv=none;
        d=google.com; s=arc-20260327;
        b=NEo2nU3dZT/J1xbXRXGTr3RSbBvvdS6rzVWPHrjdZ9gxstnUI/fRb9uEo04zYapz/F
         S7wlUcde3Q1No9t8XxiPKyesD4VX28O4M8wBl8N4aCHvKL3TqAFyoAu+Vz+W1zaziwJ6
         Uneh3GjVGwavIR2flVEB8TKr4G7XDsJRwVaShuyRvg5qIP0fkW4kYsymi8eJ3rsmY7+h
         DCsEUc6sQnTC+eee98Sv6iY2GUhUEJnGTejJ2o4uTj+RPvct7SWmxmUUhorFdx0LA/Pl
         R49HnmDBadQ6LZvycFOIEK+WtPlKSJF2Zm0ppUMsAZNFSlPyCbNzKoFuGIU8hmUWBei4
         Q0Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
        fh=2tlY9hNCHMnDJVQKd+v8rjbBCFzeHv8nfqME+6KwEr0=;
        b=mUy7FjG8HpJluSjMUqioio62BnxUDsKxUJnY0SfCK9m1stC70o9zcAzsf6VNISauCL
         ThwJTvOLOGs54mOLDhQPvce+KZks7+JLHP0gC0Z4hlsAEUCi5uW+TNtzsnrDPxjzC8lD
         7KUTsTLVG8Bd12TglXoTRV0BD27aDPkp8Ya6lI+5ACOuixP6CPuT8JU95cYKZPyxjhdw
         GZ/Cpr3XBTnQTvZrezjMQSCbd4CbUtTP3zD1c+g3ObNC3caFiwT61l8NM+JKvfxMs+vT
         pZoLWtd7jPHB3usNUfaRXPusRscfC1/+0ctfuSEJaTRTttBZ8lZ0ZC6HhJuYw7oLoWSy
         xY0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743364; x=1797348164; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
        b=t0DEKzU0R9VK7gcOB4j5+1Ruhb9ak8P0boySKpM0je56KPkuMV+IxeOjOcNqgMAiKh
         EqfCuDH0+KZJDCRIJwhFXcCTH97NT97UM30UPM7HX0/4cHEEUDEvoxA+D8N7ZdTc34Tc
         71vSeURAo/+3ylrQm7xmzqSxwuD+RPj5ZULNk8KAwatE+lNxKmm2WccfDHeVTkRdgTsS
         uch/iTTS0/xbrHxoqEAfw5KjqQBMjud1mlUtGqI1XdeeD+y6v/1XWhezm8s3GP/hz7YC
         UJAYOoOMFI7wHnY+abukcjcLTXhN1L1x1dobdW/gOeLqDTII17jZjKJdNxtaLdTicBy8
         hdxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743364; x=1797348164;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jXJnG9KQwuQCsqzSnG0HvwHNvWxEj538u0XPJE5ojs8=;
        b=J+nXiZmP5PIhfKeEgVJMNjW6o2sPBMzTPGDlkfZx6mRSS7pCNIz+slaX0ZSgD5lbPW
         tmfxY/OB+Orsp8GBDGIruE2+0XmfaHOUnAqQjYEHSErxJ1H2apNpnLqQExys8zK+MltP
         pS+wryX/ocdeuXruTZ+AAXK+0pa0QmUz6s5ZeiJsYlcnoRYVhC4qgjX9U72SWQjkaAJJ
         mHK5IM7XYjXChWze1By02IWKXQ68icNa3F9bHWJJmE9t3SqcwKv29YI5TyhNe088xOJp
         8G2VLe5pprgAEKVlryuwUgJHbskocAcmpsTo6m23uUqYkOKCTrQBto1mWI484JrNyrS/
         WCIg==
X-Forwarded-Encrypted: i=1; AL+hErGaCH3LN2oGGmyjvDK4Xla0hlg4jaYJe2+C5UE1FllNfOCZklW2X2YfMUqYkPO9zAr97qp1BbmrN+N9@lists.linux.dev
X-Gm-Message-State: APuU4Z+868MfQuieioh0WHgcb6VzSpPuYiXo8EaUHlES/1vooTPLSIYD
	74dl7hvbaoiZnS0ws/V8VchAMnbBUkS682GtOiPv878M8kgrDjaQWI3tI0rlNLm0O7a+SaD0Od2
	laZbljdkvBvEq7fhSQ6NVPos+WFd2/BI=
X-Gm-Gg: AZFdTZftby/tHY7wX9BALA+VLRtu1O3XdzV0dP6JqUXVTbxhDDkDRHrRlODbpZnd7X1
	Aj4hTnITg8GhDys8kiLsIjTn6OzLqHWrxoYC9PyqDEe+jxpVI6I+UtJ1E7hy2W1rbgxG4BmZJiP
	O91aUIaSa2SUkbbi3SKWOYxAc1SXJXFwIqmL4LaW3weFPgT7Zez5o8d4xuG+Qg5t5W/bTU8p6WC
	hh2apTgdAF5p1C5+UDI9L2HSMeFEaWD/WTGzAxXd2xgX0MPcqOyUF8aQJ05YW4h+69CFKvTy06b
	253PCN7/dO/dJ7+3rHiPSjvJD8r3MFMOpECMQK+pgPDgBCteR7u/55gSAMKnfcwBauCjOG2pB3s
	mQz0BrgQrw8T8FXLNQUGbSNqobbqnrvMFFaZprhWpG22lGVOvGc2l3ol7h94=
X-Received: by 2002:a05:6820:339b:10b0:71b:c1a8:c924 with SMTP id
 006d021491bc7-71bf2072031mr8232510eaf.19.1796743364430; Tue, 08 Dec 2026
 07:22:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:22:43 -0800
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
Date: Tue, 8 Dec 2026 07:22:43 -0800
X-Gm-Features: Aa3M54qVMk1MoPR7mBra5rFeEpnRtI-wiOVu9uO8cwKX9HdqBH9JIyRimwzaxg0
Message-ID: <CAOFUVe7JmbqJ5qspJ=bm3fow=Rw6=ze+eWGDzv+CJHaFQKZn5w@mail.gmail.com>
Subject: [PATCH] configfs-tsm: Reset cached report blob lengths on free
To: Alexey Kardashevskiy <aik@amd.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lukas Wunner <lukas@wunner.de>
Cc: Dan Williams <dan.j.williams@intel.com>, Tom Lendacky <thomas.lendacky@amd.com>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for
attestation reports")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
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
@@ -308,8 +308,11 @@ static ssize_t tsm_report_read(struct tsm_report
*report, void *buf,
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
