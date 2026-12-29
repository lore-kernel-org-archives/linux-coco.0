Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502873;
	b=3Fbn+wI3VUwxRy01/Xk/w3CGAViKRVdNX2JGmxULkecM0052qqMQKB69O0CwNDMM/8aC
	 N3tFas54nK6hdSByeJyEaBEWbAw1dBVr6E1MmAxom3+FUFaLy+eSgLpLgdSajYPXOiQjp
	 6jbLhHLMZT3Ca7STTuXptd1bCerR9EDsOMCsI97Gxw0CFIuolGw1toyDaK2NGqHRwF/fY
	 f4h6uL/L+dwRZMtizAjSMRrhcCx1BKtODrMOnJuJt26lHoB9WKMQnqyP7G2jNnp/L8A2s
	 yr5xSZzf6Z4Ogq+bLztOZz/6Y5W16KOtBLxQfVYSdDMwLnWgBoQrFhPWOEjTzTNzlXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502873;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HMjK8k/p3a13NLw2WXbzQ8mAOXDOTGRQZ5xiOxo6aqI=;
	b=es5tD4/jiKXMGdxh9fG+JeJxW7us3p977z41FKn6i8HSSJJay2htkiMeId8Dk1VzRHdy
	 1Evpz3i2X3hzFNMw6TFo4QzJGTGheQfPM+4SMbnoGTdkgl6j4P3kn6Wd1PS9hwZAxTBOY
	 fh9wt+OCYp8ohJqQBlG3jzNGERRInHyMNcPC17sqTE/kJ2qPK8ohanmTFvc3LjW9k+QNk
	 m9uLPSAw20iDnNHYzvb2IIpfjjr1AGQzrZ3iVYEWq/Pb6ft7zGZ38CecTFemOioFywIJv
	 KS8f+NH9jq1hIV7xThkhHE0uUQ6pSdb5gzAavA88J7rfhM/ElxvEtyw9UxBko/7T/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGiECngC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1B8606A685;
	Tue, 29 Dec 2026 00:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGiECngC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0A31F000DD;
	Tue, 29 Dec 2026 00:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502873;
	bh=HMjK8k/p3a13NLw2WXbzQ8mAOXDOTGRQZ5xiOxo6aqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bGiECngCgMHGzV6Oz0Xkxtuwkngw19zrZ20VtzKQiv+0moFXK/JyANL4K4dA3u8lc
	 Sj/TVJGpz1qbNUMglAhgidHryuTaAW5ndwdQ8I27Zsw0FI8MLTK5Yl9dnAk1WSxqoQ
	 VzanfPLawitALVNH5z9KViPUlkLsz4dvkofuqgQSll2+MF2JhsjlQBo/bpFPEI/xFv
	 rrrHzoqUCAAfKUavJy1G7d2jdYb1qkn5t4HLycH5hC08yzMat/Hbv/TVwcQ56NZz4m
	 7Wq6o04S6TEPezAFZ90uD7Aeoy7MZqqFl7jBl4z5JjeAMxmMpnkcZ+1DUsAndUCWRh
	 XiMy67FVvqwuw==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 05C6C198003A;
	Mon, 28 Dec 2026 19:07:46 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 19:07:50 -0500
X-ME-Sender: <xms:0vkya12maKaUcMRnMpZyjVvFYGiB04KDYpz1bbeoNHt8sg6MLAUjLg>
    <xme:0vkyazXKkuhb9CFUCPipFYygUs0yQB3oY2c-6Tta6hS7rBax7zHFoliVDgcJjIlXr
    BgW1oBkSlJVfIticaI1RffU2mcI88_34LyDRVHAOGYnUtrBJ0SA7Mk>
X-ME-Received: <xmr:0vkya-cYkzUDqL99npxsGzzMDvNEBOWgheKavMhxuUnWhUVJPNWBJnOn2A>
X-ME-Proxy-Cause: dmFkZTEd97SGspsNHbxkS69vr5n4HHGTu3NqAirMhbm5mwE/sltJdXQnuxhXUijmFH3cnk
    ue2uDqvGCdOmE4J6Vi0a2Rq7DLPXBeYi5xQ+Oppkcc8zsxPwAd7sKVjeeP90Dx3l5aQHi3
    LblLzCPaGKhlj4mAKGqMKOYcPsSZ5Dg2Lo23rsjjpH7nkbEPlMSAgMoGgQW4CMXF20LCDc
    sfQFzTs6LveVNhxaUBvOKtk+8jEjG0Y3I8ESbvW/YlZGJ2jbr7MPUZ64F6FHVaXqCVLGSO
    2FZum0nFw8SHt9qsAVe1OVRVhuP54OOtLD3k5Ihe61i7jn7c34QBZuHUim870wJu2zTugT
    35zYGZrWzRzk6e/28BgdY3hiy01BYQftm3KwbUbEQr05o60I+DNJi0a+UoDEcrK+53RlkW
    ZPwuRagG0+mxwxY7J+fIwlMuXD9XMFhrFOXT/PAlZg/DiU3a0YGR1Sr5g+SUgwFQ/t0cmU
    O5l6OsB141HNkXtvsaEYCTEfY3MtQZ1Muu0U0AeC+SiBPNDAtAMBn+337aXrwPzxCZRLT+
    DY1q2A95YCD8UJ0xjHS9j2lImO1W9EaUH1Xj/vFSMgw3IYNDfcES1IItAo25mlJJFug3A1
    i7Yi+GEGQMlEBki+rcqcIM8wASC4Rg6xBBwdxcW6fTn4QyrVGCYMpTG/i4Dw
X-ME-Proxy: <xmx:0vkyawPEaCB7uHDkPuEhwKNF8ZNxg8r6aT7RjzwjD-VP3knFyLNT6A>
    <xmx:0vkyawL9NmuZKLLiKkWGKx26puVe1YDFwepx2ExaJqS36v4UB8K2Jw>
    <xmx:0vkya7i4fqSpI31Y55ieTnc8UiHSMKmrgL4rMT2zSZxDvip1S14oDA>
    <xmx:0vkya-f48czoT_6ypxibOLCAT6CFMjWUBEmxNS4FLJYNk3uxpKTZzg>
    <xmx:0vkyaz67yT1AmCeKYK9DwHFGaYXij8vVUL3AxOjifAIFmW0oGhRELhEl>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:07:45 -0500 (EST)
Date: Mon, 28 Dec 2026 16:07:45 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com, 
	xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com, 
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com, peter.fang@intel.com, 
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com, 
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v7 7/7] Documentation/x86: Align DPAMT docs with TDX
 module extensions
Message-ID: <azL5trFNm9NNKZ9Q@shutemov.name>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-7-712075981c3c@linux.intel.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-tdx-module-ext-v7-7-712075981c3c@linux.intel.com>

On Tue, Dec 22, 2026 at 12:26:17AM +0800, Xu Yilun wrote:
> The changes for TDX module extensions indicate more "add-on features" to
> come. This makes some DPAMT docs no longer accurate:
> 
> - The docs currently identify DPAMT as an add-on feature, but it is
>   configured differently from other new add-ons. To easily refer to
>   both, exclude DPAMT from the "add-on" terminology.
> 
> - Some add-on features consume extension memory or metadata pages that
>   require PAMT backing. DPAMT also saves memory when these features are
>   not in use. Since add-ons can't be configured by users yet, don't list
>   them in docs, just make the current description more accurate.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
