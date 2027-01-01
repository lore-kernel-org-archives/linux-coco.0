Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762286;
	b=2fm8YEjLTy1OX0Zk5gq2vPhV5swABwVTxw7sxJOxl784GAD6rOtrlU+2TGbQsH+un+bV
	 yRL7S3dLA57k+slx5zT2kPLKQaB294AgC3XPFxyyNWrfwxj6INAsfo+LQCN2VviNpjc3h
	 QGYj1prKI3uyTPm3ULG/c7+tdMqervEJDyL70Urs7T1VGqashlRdqFAStNgqsPTe+ehHj
	 CnrYH/De1qphKtelXz5dt1W09euOzsMCK+n1wYKj+17yvryWMcRihj7embnKjUIf9ttpg
	 6TIWty/72ReHLdUWRe6QiCE50TS3OcKZ/DyYDGuHoYmN9ntna6cTVA8eC/My1A9eQ0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
	b=NAAto2F9PnFzJl+zPPVeiZqRT2enNlmt1hKRBpFX9KewoGs3EeuYfxi/qf9/nYhUWJHv
	 KdO+YtL/0jt76G9kMEq2gekXiqDPfu9uSBMe2/bsKaY6cSEBN2hrl2Ic9CUzCpqSvK7mX
	 3vQ8ac8HnzXP8KQAaoTr3MSQD+AHB292jz0opn0glSOFhnst0tUH3skN2JrcH69I8ZYDP
	 qUIXzucN2SsHBSRtpIu5lF0D/2Z5yKCk2SRum6LL1v5xSrdSchQuS0NnSR72nAzLruBEP
	 yJuc7JoKWthPaBDp1hxTSRD7uY3p8Xgplzq/V8T2QdtP9hIoNWK97CI9wZnY9Kw4Z+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=PRIPfIh4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CBE606A69C
	for <linux-coco@lists.linux.dev>; Fri,  1 Jan 2027 00:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CBE606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=PRIPfIh4
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8654be80da9so6435606a34.2
        for <linux-coco@lists.linux.dev>; Thu, 31 Dec 2026 16:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762285; cv=none;
        d=google.com; s=arc-20260327;
        b=MS4XUaGx8Pkj73tAD89YGCiNle9Gyg09nvZ4ARCfX2aWWVWgBTfJ4ml27g/3NLZ4+3
         Wie9T+MJM/z232HcV8X5X5IkCd0F7IPa6JA0I31Pc9D5pBFbZUL6sKLb6o/z6oHXUnbx
         +ssNf8Rj++7qDUWTmYu2vo+gLTlF7tTxwlu2ma7g7D/CiW3tNTZedkT1l6tAIPr0bzzP
         3eseG/aO7ZDj7ae+cwBh3WMUPRH6J0W5BZ30a5HTdu+oKExeT7bLznWnwrIoUiJHIxUO
         /UDzJ11ORyH9bWoylkQ5DZV3huD/xrygKlr97IzE7TvWYt8JW1RQshnLLYcmwdj1BGWE
         LOBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        fh=ljEVosQmN7Uu21csLuWPpAv8agQGhCXHwBxzxN1FS/A=;
        b=P5LEJHQDKr0sSLPF1zn8kMqk2sauW/I7kH+6z28Yk7u9AQqAujuhsLGBgfWGveICYZ
         63ExI7RWR84J+ZzP6AfZe+ELGKNjokZlxJRKSHiGaN/MJV+NlacQ/XSi8pdkR5hKR4tH
         B0NzpQLDyx/zJfgb/eZthFBO3L5vZ5GCZkqoqe2E1REG3quQrSJesSm5RXXrqCY9mqf2
         tQdJ9HiqjlIk/5zTUeGD22QxlhUG3iZXCh3K5Fja0z/JXUnbZYrbo/0YX8xAAIWuTNRd
         VaC0GDr0d3MIlq2Py70XKT17rJHEPcSW5KQRywEWE1nDor4NDukJGwZ+fCfkafcmtuFi
         wthA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762285; x=1799367085; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=PRIPfIh4p/eSVvMwnNZsGuvjauLQreeMcwr3BG/8A7F7GrLYYl3CsvgrG4gWIxu8Ie
         Vaphx9LEEc1AlP7yJS0mmYkofuRj2tSoPgrfl4VrqvJGZMB5TlDToh0VuiytWslQnP4u
         14hhoiN4kFQZwjOuGR524+C50DO9W7kzWGjtKXNRg77peGWiubrf2OT+5O8fkFRlUXHH
         S5/ivmmsYZDrPqSl6vkwLg+BFC3Drg5immUyusg4oWGE1tR4S7k+eWPTugaReFPY6iRj
         L0djDJa8AKtLenZxkJlc5L4/c0ofR3A67+MrG4NAPWiNRXru95qL4SjhTsK1myUBAJbx
         QGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762285; x=1799367085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=LCYr7hD7UbfNXsgUSCDzEvRwX3if76Georr3C61YFsN3Vva25jbKOoEK5+PeSUbYb+
         8+JNitzwPPe1q6rYOYI1ot4zGXYLtvV959/GlF1wzsxA5u5bAhVX0QGV4UDuOpqCqy+1
         14+dYq29aNapzQDT6iggibnxoHTAhSa3ziGHYGNgej7b38Fgp2+ml7X2mn/pEEquzxia
         Df4Yo3JFU1+g6I/58RKmWUk2aAZNARPGqjbABoCyfsOBcyOzVy3XHJv6+3+FrisHFQ4h
         r6s/nMT+ANHo0jUw5XVUjwJm+V6Fn25Fpyc3akC6/tsRQObxPx9crjihzlCWZS+b3N64
         X0xw==
X-Forwarded-Encrypted: i=1; AL+hErGHg5508/NKumYy1FRDVKhTYjUjRKf5kEQukZdTOuhOTf9gjg+X5uN2oTQyMkEf61w8z2O+Y1W7BYye@lists.linux.dev
X-Gm-Message-State: AB4q+uH3DsrlpNJFh2wgyv+YSbRnAoYTcoXUNkmo6M5Dm4mwzrEFNIPf
	1RaGau6RMUa+CSdX/qUfBAdyRdxG220UaYB5X1hDQklseIzJEKK4OjaiV4TXg9OSSi6MIVaV2z0
	EmcPXpOE3X3wBavQe+3yDYCBMp5lppdCduqg0DBDPeA==
X-Gm-Gg: AZFdTZf4IQIkqJpCe5yF2J5sM0O+W1AYUO/UKT14WGyY4BzEnVwEHHViq3ZzgQNZs78
	EUxsDRRn9xf/di+oqCao7OJ8VeIIHEDfb14Li9YuS5mUQREEN80jZbGP7zPvpfotXjEy6U7F771
	+mmkSf9RZySAah8F9Ss5w3Z2UkHAFwa7/V45FJ8T/EOIm+BgMstIFRPyBIbZ6lI/XnPndXubaXY
	JUcATU6Sxc+Py40yofN6dRSE43gubYZTv0nARn1m2gvQkM8dcEcSeKhUxmZNQNOaJWL1f54tT1h
	iIjwDdKdw/9MNxTAIV8Y5/YBv8lhPbrCeVjCnbD7T8+fZYyFr/T050+xHZC+PsSeNY7sSuIlAzH
	tAkv29IJq+9Wp2ui2AQJnCeey0GpZqfdaFcqYgoy8lkoj5yDSey5eI4la8e6/l1Qj2/9YuBm4ND
	py0mCs1LCdpH5Gw9eaV6zkzUKOrEti6OiUoF61rkGkwitMlLex0m4+sEcCDzgPeNC/0ZDR1kKom
	bGCWupWGHHP9odG8JTakxkV4FzL1vaRrHHGvIPV3tOMQnnNk3Vw3fW4CcKkmYXyaBJKiM71hSXX
X-Received: by 2002:a05:6808:c1a6:b0:598:566e:36bc with SMTP id
 5614622812f47-598566e393fmr5356740b6e.9.1798762284801; Thu, 31 Dec 2026
 16:11:24 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net> <ayyZYWl65tBm0lht@intel.com>
In-Reply-To: <ayyZYWl65tBm0lht@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:11:13 +0000
X-Gm-Features: Aa3M54oaweYH9FqdGZu1XnvAD-vK8rDKPaDHGyPLmuwAQRxkY7y1Gqk_Q1EDwwg
Message-ID: <CAKV3HMO+LCZQCRash+HY9R6c9fKFDRdmjeRr02h79bwPq9LqoQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_0=2F2=5D_virt=3A_tdx=2Dguest=3A_Fi?=
	=?UTF-8?Q?x_and_speed_up_the_wait_for_a_Quote?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:02 -0800, Peter Fang wrote:
> This sentence is imprecise, as previously pointed out by Xiaoyao [1].

You are right. I told Xiaoyao I would fix this in v4 and I did not do it
properly. v5 will say:

  The driver checks if a TDX Quote is ready immediately after the
  request, and then once per second. If the Quote is not ready at the
  first check, the request takes at least one second.

> This talks about a different series but does not mention what this
> series does (the fixed 10ms approach). It is only mentioned in the
> changelog. And IMO it'd be great to see a comparison of these two
> series and reasons why this one is preferred.

I will add this comparison to the v5 cover letter:

  Jun Miao's patch [1] fixes the same delay. It polls every 2 ms and
  lowers the timeout from 30 s to 1 s. This series polls every 10 ms
  and keeps the 30 s timeout.

  - Polling every 2 ms returns a fast Quote sooner. Polling every 10 ms
    wakes the guest less often. Rick agreed to 10 ms in the v3
    discussion.
  - With a 1 s timeout, every Quote that takes longer than 1 s fails.
    Rick expects Quote times to change, so this series keeps 30 s.
  - Patch 1 fixes the timeout check separately, so that it can be
    backported to stable.

Thanks for the review.
