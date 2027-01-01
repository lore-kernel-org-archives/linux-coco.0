Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762453;
	b=ibbmP08uqzZ32UF82nQjCR8coy/bdCqo3TnU+vK2kZhlv/FG/TWpHVhYPgBc99Chopzl
	 yLDnUyXecvYb02qWC0eqvElHCW8R4xYChVhor40mmCrGzfNdftnBNLnQmGrNv3I5SjiuA
	 b82JWzsqdXnxEu1vTgjovFqHZsjdOOS+y9ENN33qn4+K+RmW7T8fXkZ7X5oFi1fwRR3Ah
	 bPdQhjZlEsKMDFvNp/fGYTb1m6J4l32JeEzROp3dUaLhGkftdO9+su2fsekd9g8jKhwVZ
	 Ak1TFCfhfOytpUa/8tn+Dswp6cVRVNpFLzzQt+5KEqZ2c5glqvN+HXuslYurmt4vdow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
	b=aA7aPu23Q/h5KobJt+q95JrhIcvZVDcYaPii6MtOrUg6R0gNYM3Du8khPNrJ58N9iCQy
	 LtD+DCS9WR2DmkVwrNf+7SwNXyJG0pyrHNJwGhGDmzYnArgQ7Ux7pBmP2KCAxNtc25m7Z
	 0wl/gVrQ9AN8kXxBN7RWEy5lPVcVOD3eMvlQT2xVyoVx66sBRoUYgGHbFKHnnlzwX4FjY
	 9vTnSVaBtP3JIIMZ9pr5sxME5sDkZAQLsu01GDR8Hb9GBeuPNhwvcbTKrNbpwisbf90pA
	 NXLgNg7LscMHi1bUS4udF24K9qpSI2/3P2hVdr/n+9ixm45hAX1eAcNqyQbF3znLRoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=CptnE1AY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B2D606A683
	for <linux-coco@lists.linux.dev>; Fri,  1 Jan 2027 00:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B2D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=CptnE1AY
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866c37181a4so2104326a34.2
        for <linux-coco@lists.linux.dev>; Thu, 31 Dec 2026 16:14:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762452; cv=none;
        d=google.com; s=arc-20260327;
        b=ppyyLV6D5ecKx3Dc4UZTg7dk2ZLqXerakhxaZ7HvyVub+J9aS73K3D0exGSHBdA04S
         nmBnAlCSyju0aEg7Nrv6fxKzE7yDimZsDh5Ui25iW8dv0tnwKOnEX3vQfU8a0T0n9GaM
         DVVmkyLOoxb4/V9EEw2Y681MtOnkCUrydTK3WAD7vqCL5M5b7lK+o9+4w2P0wQUzCQc/
         V9voUmJ5JiY4yCkKYEW5HMiF6S7L6CBsweRQsE0I2EXvmJH7iZHlTMCwSUSIK6KZiJdN
         oL6LJ7CCrHNlxek8GkpjTOU0Mtbnd2lZr4zubw/s4uReTwx1tMNg6+m0jGN5ypy/XjFI
         h2XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        fh=3/J/9SuIr3ewerdjUZ0Tek5AEmk2CbbigFEU/rhMELY=;
        b=NzvkuGzglbjV6IoziHlbaFvaO6oc2OpN6j2waT8GLn9Z2X1BwyvHH/Vis5oVsEEVR4
         f+/yykcU8L0tS+UyFK6tWbodklxt4a+Wbcggn7rBYiVPr8CV7GxCY0Clykrj1/NQifeA
         D/apSa58jgBeByIbSllroR3lYxOySNgZXvtH532Z5+vbBIklJTmEo37CCGCMYb+GlK3Y
         CfmVq1oMIDuV6pccKlecnKqc/pRGJE/GiECz0OLhO3EU5tai/H9QWFzUbd8Xq9MF/BGs
         HGB8mq7WHCbM0QwjRz6qam82rE9n0RVFDjC1TH03mOJqAK/nNMJylQhrSS7MEV18RdtD
         H1SQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762452; x=1799367252; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        b=CptnE1AY1GCFv7bDTi6EuFNsMaGDrI1eLDVAFX/agfmAjtAsQkLjC9HHRMIia3dkJH
         v/f+iHqZu9Z6wAtPrfSva+pvXxz/hyfC22Q6lPBK029L35pdL8iRpIoJp3vUbyKWyuvY
         IjESg9nPp0mRM5M+D16oerVIyGK81CFp4L7l+6J+k38vdGSRVU793SWH4Uh/LPpxfKWQ
         n0VDs/CsaFCvB6etqLr7L5mk0fdHp4iZTfHCwciue0jZW5uYBlQ5MmGYy3WvX4ySv2e/
         9WG0xU9d5/TPN2AmmwXWuEYjONT8kOuyiUBhhA+AkCOsFuggaeEOVkkSrF1UXiFiVXXC
         FL0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762452; x=1799367252;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        b=0V9Dwq4bxzX3IzwY84tjM55QV+sb8vtEzj8eaFBsNFkXb+0F3AFvIwGF5sissTb/nW
         LG9X+zRj/4UtQXzIgrmbzVOAu1W2BLpMDimoODD8dLn5rTAFfsx7Kf9kt3QcodgjSRIw
         WHDnL1e1jKLQHHi5S6JRMCyUhg34LqTYQSBldV+dkE/E4PEEOc3BKM6rw5oXaw4Xxi+0
         SmsE+O5qbpvm5+KHMujJM8XoLd/zBVpI/Q/ruxzVwoOvNmIA1Elfe13KS6Bb44tz8OIb
         wVqUPhGqm4I6dym+HD/j7rKztwp5bLisg/Ir9RQ6hCTFmZ5ewR8aJFI5miMycH4JnvVO
         9jcQ==
X-Forwarded-Encrypted: i=1; AL+hErGlu5m20Llc4WHJ5JCT9iu2yDT46W+MzmPwWz/QgCHqq+hDV4Pgwpe4Fi7ezH7XwHpm7HkKt97HtsOX@lists.linux.dev
X-Gm-Message-State: AB4q+uGd6yq5VCXGLpCp2kiyy9Uk16Ljb0l9R9rHyA1XW0gQRjbrZfNP
	oSaNo9GA+PU3lC3XPsMfZm1XXdRalwT7C0QSnh8iNW9aX9XdSRIMQstCF4sEukgxAhPtJEOVjo6
	wYMLlXUP2w4TIlTVDo0PKcXui1Y4P8TSbpHYar2p0zg==
X-Gm-Gg: AZFdTZd+GyWUHPpG1YKFRkNweRGG5cFhaDyd0qLTqi3jhs0JBn9geK9bW7Ucmxy1BYx
	Rqw9tEFLKySO+mKS9D10zNRsjm7OD990ifzT+VGsqlAjLqJK5qJsTMNvI1OAypimDZgvkUnE6QW
	yMO8bsLSOsuvbzUOMIqwYDjFQzAI14ODlO6tl40TDIsoQSuCjjkd2uYbmSIm34pASwdm5UmRwXt
	3iIJ5DhA8hUfjCMvv3D0VPP0zZDMSTDL1zVWtvOOaYRdfA5rTvgP0Oz1O6bybQikrFmG7orA3ev
	ctsUQ074VLGfLX/OPC5MvT6Xy0+uKBpF1c0/M8mEPFALXdK5FdmcGsCNQ6J2D4oidyj77dDNcGt
	q7aeBziBdN+4le/ntgKHVY9GawaPEfo2zpoBgni2Syg4lFW+iHS4617BXa/CsfSPiuiHIdInJGr
	F7WTNDbsZzbMhMqAqTWSr1DLzgb3WuAtulsNZRSYEIhVV0NBvfIw35arN+FeoCrtJ21tq9oXoWY
	+PzAiIsCd+xV1u07tfyeztU8DllrylcEo4/DYR9PoOxT0/rMTr9qGm1YZazjLOQZ4VNUBrbVU0x
X-Received: by 2002:a05:6808:5395:b0:588:2177:92aa with SMTP id
 5614622812f47-5899d4b95b0mr21917310b6e.10.1798762452440; Thu, 31 Dec 2026
 16:14:12 -0800 (PST)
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
 <20261125-tdx-guest-quote-poll-v4-2-d89f26854b88@flashbots.net> <ayzPZIXS3fYjISHE@intel.com>
In-Reply-To: <ayzPZIXS3fYjISHE@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:14:00 +0000
X-Gm-Features: Aa3M54pD6D-65NeUCEm3su0MCgoJC14X8FYzhVcU2_qxCWd3JPhfRTO15VJMYbA
Message-ID: <CAKV3HMMQmX-uU3ufp7YzktcvrNP9Es=Qh1Kkr0kMU64Yt8=ARQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_2=2F2=5D_virt=3A_tdx=2Dguest=3A_Po?=
	=?UTF-8?Q?ll_Quote_status_every_10_ms?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 23:53 -0800, Peter Fang wrote:
> "every Quote request takes at least one second" is inaccurate, since
> some requests could be processed before the buffer status is checked. I
> feel that this whole paragraph could be written in plainer language.

Agreed. v5 will say:

  The driver checks the status of a GetQuote request immediately and
  then once per second. If the Quote is not ready at the first check,
  the request takes at least one second, even if the host needs only a
  few milliseconds.

> I don't find this paragraph very useful. Not sure why it is describing
> the behavior of msleep_interruptible(). Plus, the "and adds one" seems
> wrong?

It is wrong. Commit 4381b895f544 ("timers: Remove historical extra
jiffie for timeout in msleep()") removed the extra jiffy from
msleep_interruptible(). The extra tick in my measurements comes from the
timer wheel, which rounds up. I will remove this explanation from the
changelog and from the code comment.

> Please mention why READ_ONCE() is used here when the existing code uses
> a raw read. This is a separate change.

The VMM can write the status while the guest reads it, and READ_ONCE()
marks that read. It does not change the behavior, because the loop
already reads the status again after each sleep. I will add this to the
changelog. I can also drop READ_ONCE() from this patch if you prefer.

The driver moved to drivers/attestation/intel/ in this merge window. I
will rebase and send v5 after 7.5-rc1.
