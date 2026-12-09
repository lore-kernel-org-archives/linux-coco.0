Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787086;
	b=vIodNUmWjUJBj2jAE4repbxcBVDlCIykk635S6U9sZI0U9tnJFHOr5HmKXtgzmm+JgF1
	 Y4lkmJ/69QVl/zp0+fRHvNdz5TekoThk7C5T7IzwjH/9MYhhqH0tnxox6ineP4xrTOVLF
	 7mIEyvsaWxd4NYIJkCBqadJ4wagKJMqlbSsiaGqUx8Saplevh1kvXYs+g7cwJBgMTo4x0
	 l1WfeIEjFNlTx6WGlt9gY0VLm3eo/EvalUqZ0tyEwS26msfJUGEXKpww7QaYLkhjC5yKP
	 SvFtm+j2RsVHRMDF34Y4uM1SWSbi12oMCTwmrrGmaZX5gWiQ81AbMPe1d5z4VC5KauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
	b=IndR/jM5hGXMAkGfRKsxYpo60wGbyE2ysBmlG8CKqkx4lvRVhwwdIif9DgfDCMU3zU15
	 jAgUHAczpTvvvDJz+AYJH1T+G8oeTnh9P+bqizUf41CihV5NZlDrsSafXeq8aEp8C0B6N
	 ZVktWhDfALzjB7M1K3n4NaDZWSRIhbxtDRS9jNzglyeMWZX9O2GppxDvFfiiNn+XMWXmh
	 rUt+G/kuWexbIeKWl1VfCXOHhVMpsiWqP3tATjcsLHEGdVG9RxmzOF+sGlwrlP9x/zDV3
	 yMlc8E2qi14aVYu2Dv31NncJo/Hw9ZBGnZtehgwCbdR3KhqCxXJIoFBdM22B4Ca2HHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHzKW+Gl;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D66606A32D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 03:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHzKW+Gl
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so763592eec.1
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 19:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787085; x=1797391885; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
        b=vHzKW+GlBgUNJ2mBoAgx1jllCDdHWYF7kU5hbNyppKpcoZreyIxx/qatXNqtkxRR/z
         ZVDJsCBJDhBD0XL0aWBHoPnJ9+I5utJBjMD2Q4Ljo+EhnaISBYWoRpJLmyshNCrllMJL
         YmtA56Kc3rNZYrrd3aFiLo73OZgc2hdICD9MQNemHjUcH2SYy0TmWfSJGXeIWp7JFHcA
         FwnezJko2innlyYOo7VlZjFke/6cu7NQgCaEXwlnM0fkEo7wTYNyguxEfK7zaVz45HKK
         sQnza/dLmrxBnGhmdb0pYbe+ma1Z03bf5IIvdYZeCR1+PVs5HUjzevdyNt+5vklmkRKL
         YU6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787085; x=1797391885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
        b=tIkevk9Cb8+pH9dh3q5KZlMM9M7a1r/ECtQMNSK7A5j018+WRdsgKzpaWSxW5tHBJT
         iL3KLaX6W4Fsvc1H7zr9fRc+3+N5w8AFx0iqh+NvZKMf3jL63hZT3y9GdINwM2k2KD8T
         rRzIDCsAjtXkGLooHPq4VJnZjpOppln2XHjpvfd7ad5JsSuamsiIXXwmNZrfSYJet+Lf
         VPrM0hYh/oXRHd3D1Pu67dmbQyMVrP8vYVfHz0N3CTTUhOUNpKpv51nURjxdXNCdkFUO
         5/YZhE4PgFVmWtrZAVMpndsRlY2jU3nFTOx/GodMG11qAKBCgfwVkjOX2O62i+OEY9AX
         t/7g==
X-Gm-Message-State: AB4q+uGLhpt+1dlGW0SuhM2BMfBgfqgQmL5rObPYEgqAkZ2GEuf+IvoH
	enQJl+MDJKI4BduVbKAa6qVQrjDOLlaRI9hBkNPOnAlRX18xuoz9SItO
X-Gm-Gg: AZFdTZft1bwWZB0MR5BangqGZcSoTBDkiMB6FL50CeuUxcLNpKyEEcgKGmErl5PB/x9
	TW6hL0H0tTLfTDXvnZN8cvaMTw2fkWyxDvK/y738HtMdOKWGCtCFnpwMdnoEVm5FPojaOxFwm9r
	aU8DQoNIAR+xsx/2rFUKczPNL9HEoArDfGcHOQKLJWiQ4IdGZpypis4dws5wV5jesrPBa6AEiMQ
	F40d/5H1iQ+E6g6aGmLIwFZrTqJDoJIXwCXkN06ryeapgeYWX1h0Q0T+hNgb614zDCWi3KXZkBV
	7fQLGmqXkqlQz8W+6jo0BHsokET2E1FBpAP9npMNGFX9wBBQe3IWrD23sGvmN9NszPhYCa0GU2Y
	jJVS9xgufXypUkuovpWkEyK+a4OhXhriZRxxYyw2K33fwUCxC8YWec61dqANNyAarz0R+4alK3S
	DQI/QmPxRr7aOcg7d5WqYzfGz/E1xN9obWygS9Iht+d9JWQScHsdd/fOc7rksoBgBor9eh9iVOO
	NSStk0NHicGqmL747dWlO7TGNW3yjSPnE0uMa+W++kIUSKzi2qE+apvqsGHfbuN4tmo6yA/7UdE
	TaMHCnKkmEMsE7hksCxj9746r9CXrQ==
X-Received: by 2002:a05:693c:310a:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389bc59b3ddmr2185178eec.27.1796787084751;
        Tue, 08 Dec 2026 19:31:24 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2636989eec.19.2026.12.08.19.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:31:24 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] configfs-tsm: Return zero for absent report blobs
Date: Tue,  8 Dec 2026 22:31:20 -0500
Message-ID: <20261209033120.45420-1-kh05ifr4nd98@gmail.com>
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

A regenerated report can omit a previously populated optional blob,
leaving a NULL pointer with a stale nonzero length. Reading the blob
then passes a NULL source to memory_read_from_buffer().

Return zero for a NULL blob before answering the configfs size query.

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
Suggested-by: Tom Lendacky <thomas.lendacky@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v3:
- Check for a NULL blob before the size query and drop the length resets.

 drivers/virt/coco/guest/report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
index ad400fb..83f6532 100644
--- a/drivers/virt/coco/guest/report.c
+++ b/drivers/virt/coco/guest/report.c
@@ -250,6 +250,9 @@ static ssize_t __read_report(struct tsm_report *report, void *buf, size_t count,
 		len = report->auxblob_len;
 	}
 
+	if (!out)
+		return 0;
+
 	/*
 	 * Recall that a NULL @buf is configfs requesting the size of
 	 * the buffer.
-- 
2.56.1

