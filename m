Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762338;
	b=hnJarDuiVmLfYPR108g6wNAvEAAbX3Wg44aJO4tkvaodBgjWrOkUBQ00ZWUNuUpBd1xt
	 NY57cGjpW2MXAzURJ7pWyxnSpvSqvOBv2vqVKC9VVpk6jOlipgpt+sPZtYIfpv1fZcGO/
	 H04nH6+McIHnL2yvShrZvDhWbGOm6HPzgkhZvYhM5NL1esBzsFFQEaF7EYT5dFX0mSZji
	 SiPFOdt5Ai8rpzcE06z/xqo3oK6MP5R/fr+CiY5+RA0lxZXx/AdiqXrjRgMhOyfS7ff8P
	 f0cwjtLaokSWufDNNWJb18P2GPiXEdU5A4tysdx46sk/62g3UxM1TSgedBkktDrR6Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
	b=H4QqfNaZxy9i8ADevaQPrJlZko/3xRkOZIjxwLEmsSEJshyKiMsBb0gCm/OPFJTnJqYy
	 Ms1fddkEsI2w6jlhP5qyoAi/2t+ObsgxhTr69Ou8pG1ZPCkLjVEZCw532q6Oi30usfdtr
	 Xw1a1qwQWqI3P0zVAAM5aQBLG4SwW7OLRK7h5DGCOtYZ+bnLIbwdz1aujjC3Msumwklav
	 Xndp8uVB60QTK5WNRK+MoGy3dpEyK8bbm5WK0UgaNBHRNDwtjIr0TylOlqp6K4OnC9Z1o
	 TVh89hdeEx/gKZQKYlcNwiDgMN8iHGbVnNigmS7bDCghSLH2EnzUdbrCuyGBe6SLQmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b="JcY8S/92";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EB7606A684
	for <linux-coco@lists.linux.dev>; Fri,  1 Jan 2027 00:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EB7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=JcY8S/92
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-586d85fe10dso5039178b6e.3
        for <linux-coco@lists.linux.dev>; Thu, 31 Dec 2026 16:12:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762337; cv=none;
        d=google.com; s=arc-20260327;
        b=hKeaZttctU3dFVwfY7F03UNfj5DCIvUTIyu21slStoSqT/iUb4SzXjhqL5tsE656ed
         hgUBu2xfGZVXk1D0fLnz8r49HhNcRNlCEE8Hd3y4b+2dix8Bx8gkAyOzJJbDyurojNs8
         AqqefM5EYKsdCkcmOTQCOypuRHixz4xHM/Sk6nr219dFJZK/EW5H6K60Ep8ez4C/8Z7N
         ZCvLRZpawRGgx1a7udh4TCZEKmaWDuSRglqQ+s0lWCsZYMCdKSyiwyEswx0AHi2Sbfxo
         qkw3oyNKjxA1Vc7Shdtf/NfAZ77qZrUIdj2vrqUkp4gfl8Il8NKHFxHmkSpRYiNnHobR
         mGvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        fh=cqg1unBjRbAAUbGuafwjRZwE9sRIOussg8Y9+SfRNpk=;
        b=MtmejfPnDi7Ml996NNwFRBw78O3ndMpT/MzMIcLPV0bd+h5bJHLZ9tvzxxGKyFSIVP
         k6vCQp2Y069zmV8yjQX0Qx2YU5nmkUZS/g9qkj887XHRBzmTugrdX4WOcpOqUt5sSHcr
         Kde3anrJQQXrlCTSreaDSQZlrGHBnFfrSiGbmP6U1c/cxBpISdgpt81uzbQMsZIMWZlr
         IfU9JjpCchqwx1F3tbQAd62M3+jYdLnW2OdFYtOcTrLlPO83cSG1oWd/YUvdP8sqSWus
         VXpLxEeVaF//dmio6031k+W5t9s9a2Sl179wb8iPjYMbI/Dzxtuq2jcJdxuC1j/xaNTC
         YVCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762337; x=1799367137; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=JcY8S/92NG2WKJp0v9KUJn3yVo+vBP1fri6Ic/EsWN/BuhvWWap0Q2XBl26YNw7pXG
         KTg7PmXERIOYVsM5/boIl9DjazY0C3abBSdeNSPbTZJbe+mupxAtb1jVL+KW6pW+gP9l
         V5rBOH3naljRa/ZvjPAjC3Fclu08tNxsTCslEeO4zWAxuWvKgvxBADmsibyONur9WCSz
         DQLWojzw24crLy+PSEK2SdTEwuIEyGy6L2Bbd+YXM24hTorSRiJ3IZpScae+ReMwBklJ
         fXBMBGa2DziPwli1Ac5zW4De3h1S/0ifL2vyk/UsNn2KVEr1gcmAz/4lQpNEyftzWA+D
         pCFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762337; x=1799367137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=bd5AVHWHGm0FIh7I26NgfR3k1IH7d39xzv427Sxmu9loXeyrLJ6AsmBpnwDMs4Gk42
         XCPZEOKIn1CxwwkcK/lGLTIx8OP1MQasmrpEGgoOpucD8xlTmCnkfOjyr2E8OJIjXiwd
         br14FWYGriDVyZwN1x4BuhXj4GAC2/Em9l57jmFABeXyEWBuLfUTVWopqjpi74ra3o7O
         WTO+4xazFuGoa+jlAfqkTeEVyIDRMGyLIffxzVgjfUMj7asyPHAAzIXmS4SQIxQsNTwe
         2cvfdn+I6L+ZNdchK4Vhyo15c5xAzhkXCP50sDcWGRjpNe85EEqzRyyddQa36mV5F6Fd
         W/Zw==
X-Forwarded-Encrypted: i=1; AL+hErEdEHJVm61VPI15RfCyx2wW3VAoSwLLrHHAjo48xL/BzrTBuL9dKLKywZ9eMVta9peVB/u9gIIAXJTR@lists.linux.dev
X-Gm-Message-State: AB4q+uEwC/wWpdOqz5W7Xhd2XjHFTI/hUz6oe8hffK6s/m3Kcf8hjsI3
	Oq4VaytQkmMthX6CyIwJtWBlfhhrl1e5v5byNLr5VgKDr+k4UYznBb0Mi3au04T6ESTJ3WMRmcm
	XqoRypBezJoF7WE7CBh2+obqVcM/8XWHtXDTW7NmFgg==
X-Gm-Gg: AZFdTZc5PxfQyxdFwVGQC0GTG8yGR21m732QPW0IfOyVftf7ebElCiZlgrWClDDi1U1
	NocLi8Wr66zObVIYwA35DtC3RrOQYFU0SHwxZfNP6M0Z9Ut/YyVNwtMG9ptXp1oUUotb7yzrSu1
	8/pUikuQk4O5eXphhzQ4nJoowpwaNXSYCuh/JxlKcGg50q9Shp9jwR7YKOIz25HPqzwCFmduCjK
	KjBjXCPWsbYmVHUgYUL0PAJK7P+EJ4b75uqs1w0EMUVVpltA8GgMXmcbz8rC3r02Af+gfPKi19J
	zrZyr25/ZXwXMfG09TU6PMGV2gkl/zGPCDPzAVA3vivvMqRqm6QcQE6ysVVaGnxTByuoNa1sf+E
	r+0H4EP975a6DGXzB4LvVfXwQQIDzt8CIOWqbOxGgHBADLW4IigriNBFLBWIYs25JJ7uhcoQcF3
	l/RpubqUflKtLNdEUlN/vh91F0QVml0F71ksxzKSpziFFdKFsPJZvToY7n7LwVSRIZ2LwX8Ez0F
	/sGHR2mU2YI+VCuhyZFZ5mkOkt1+4BN9a2jlnK71HYOEO6QyRuA8mAsHTZZBfHz2/LQ1SRzOE6Y
	miLGQDi31CnRhoORh7hMwo4=
X-Received: by 2002:a05:6808:178b:b0:4d6:9283:1dec with SMTP id
 5614622812f47-589a3972706mr27358758b6e.58.1798762337107; Thu, 31 Dec 2026
 16:12:17 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-1-d89f26854b88@flashbots.net> <ayybDtiCCcc2OATv@intel.com>
In-Reply-To: <ayybDtiCCcc2OATv@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:12:06 +0000
X-Gm-Features: Aa3M54rQQaTVePcCKqQSvNb1xfu1bg4OI1Xvl5WKKtCfTWCa3duwOUjG-pOfOK8
Message-ID: <CAKV3HMO0E=svZLoL7PTVHNzMkmyna6nXG_RTNNNLh5XjBhOeOQ@mail.gmail.com>
Subject: =?UTF-8?B?UmU6IFvwn5qoZXh0XSBSZTogW1BBVENIIHY0IDEvMl0gdmlydDogdGR4LWd1ZXN0OiBGaQ==?=
	=?UTF-8?B?eCB0aW1lb3V0IGRldGVjdGlvbiBpbiB3YWl0X2Zvcl9xdW90ZV9jb21wbGV0aW9uKCk=?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:09 -0800, Peter Fang wrote:
> This describes the problem by literally walking through the code and
> requires the reader to dive right into the source code. I wonder if this
> could be described more on a high level?

Yes. Is this better?

  The driver waits up to 30 seconds for a Quote. It returns the wrong
  result in two cases at the end of that wait:

  - The Quote is not ready after 30 seconds. The driver returns -EIO
    instead of -ETIMEDOUT. Before commit 0f409eaea53e ("virt: tdx-guest:
    Return error for GetQuote failures") it returned success with an
    empty Quote.

  - The Quote becomes ready during the last second. The driver returns
    -ETIMEDOUT and discards the Quote.

  The driver uses its loop counter to decide if the request timed out.
  Use the status of the request instead. If the request is still in
  flight when the wait ends, it timed out.
