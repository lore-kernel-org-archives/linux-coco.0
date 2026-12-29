Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502666;
	b=PfLY9e5Q5NubJZKUnI3uvHAdNkDkCv/44F8qMZE/l3xaFlHkFUDcpr7W5YX//LNpMJB3
	 ddT2tXiCD6WHDvUCvwu3+A6fMMF8MK7avdmgAYVYFKSKjLVZza4MoqufcEbzDnKb6nsmY
	 tf9+7hJXLPz2O02/WikAZV4Sj0wXlYqVPFM5ypKqOdk/AouwTfgFu5kwJ2sSee0nXETC7
	 dqeCr+Ayef9IQffaAPcaiR5ImiHFsmoTjyHwKNLDJtVUU4RRlJKCqGT/HvzRYSb2BwhEn
	 0vA36Sd2hyHL14XY9iTEW89VzvXa/FunkozD2TCNN66l838dkfJ/dt3h3vrFJXgK+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502666;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DuGOFWV8jSgSOWqWLUVr1FeefJL/yA0cJTXEgPnZkoc=;
	b=lffwD7AP9RA1ZKghBAkKra/bkoaSJDTPmpLHio1IKzI7vF+Z4BvBlU661sfpJy20LM8z
	 VjrWtZv5LQzilnzkFmTG3P9Y5/MpJXPBpvADAQXx2ICrtym2I0FR8KNwhbEOiWr5JBMeB
	 LY150u7vuH8d31inEd7Xpqmn9j2Joe1dbw80avLrRrEAnQA1y7+0MDKqYQBj0WbgbOdPR
	 5GL0bwI48v6CTbbjEZ9V9ymTOURAVYqnpD/CHruQsiRyYtweDFqQnbT4vGUCxRrW46Ahn
	 9F5d6iLfd2JJOvp5JcYPjKwB7GbliT8HQphg4OOPQ/RtuoAHxrRWquuW8A7DHtNP2nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvE0NZ5q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30779606A31F
	for <linux-coco@lists.linux.dev>; Tue, 29 Dec 2026 00:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvE0NZ5q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89E31F000D9;
	Tue, 29 Dec 2026 00:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502665;
	bh=DuGOFWV8jSgSOWqWLUVr1FeefJL/yA0cJTXEgPnZkoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FvE0NZ5qbvWq2gjWzm3VKKi5r7UzaQA79TkIEkPnAUUuKUU/HQBJfwChBIEkt5X+u
	 ZzPYBm88SgXHWYapbbSrxo9S2D9NNVdubt4cUxf6zJvxCtjzWlsA2lw5/tKyRsl58J
	 z51MX2LqYmV/HptNrq3Kik96dXIWncUnH77Bfug9BV9XDe4CClLGjhzPmXXGPmhdrJ
	 AG0mUX2VuxaOTN3NCQMiKlUYlKOQnTBDpnmj1akSUdeqeu10YZUrGnUTluNgjIz4CN
	 xoBlWX8zCgVhz+4J8X96FXSur7FKRKbkx95yFUPn1VVu6yMEM/HHaWjwGe96Vp6OPp
	 c/lwBNZ1k3zgg==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id E0146198003A;
	Mon, 28 Dec 2026 19:04:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 28 Dec 2026 19:04:23 -0500
X-ME-Sender: <xms:A_kya7GMIkU9dvqVZvQoo7hTozV2n4ZTbububFtbiwnyBWO5uO0apA>
    <xme:A_kya0iZ7Y0487djPxXyoSZw0F-C2P84dyPmPF66Qpl5dKIrHiP6p7IyvHehx3VEJ
    cB3dRPSYAjNGZIHyhAvOu7cYBdGQq2oddGQaEH6-8dOFv1IVlLUBx8>
X-ME-Received: <xmr:A_kya0RaEamWVcmehPlWqZrP4eJHmlmtlPTBHNVstIA9Uy8Ugp0s5fhLOQ>
X-ME-Proxy-Cause: dmFkZTEeC3UXaod0ESClbasEOJAhV16cMNIDPool3vgtn8Cd8Cxoz8/Q7p02QVqP1jt7Sq
    tqQzEgu+33K3TO3l0OYHLILElqx+yKcqZC7rtpNW+HjFir6c1urhMIm0Xs8tOR2IWTRjeX
    r0yklBpKUetJ40qEWpV8CKSyt8oe3UG0nobSapAZLCINfUrVjmF6dda/c0wt5otzhVEDYr
    MLEr3xQheHp+lH9mW8BBwR5G+at5gOJCatd67Rw45DpjI1yIvratCQazQAg15hHVoCEpm5
    tzUvcsXQSMm5mV9tac3Rv2tjCijXpLA956puM0/RS+iD0kTeWFd2UGvTAQvD7tVXzX1zB8
    XSvl7tz4i+moqGqY3VVwcI21DEagUWFFZUjvMwrJFZaE/UvRifshGZKo9PjrDWZLfrExWb
    UfWlnrCpc7cZnv7q64eOjg9WoSlbjYKrjqupANz5ui0t+E8hpb9Dt6+ns/j7MTzHgy2SBi
    nT0ET06zBnaqfDewWwDDsXpHjmZf3ps/vXpkW7M4UguOgy7NYLchq0WhxCqxSt8HCnbaN6
    LuoYyy/lYTeRvFk+QnWCnbchCpGJs/ndMS+rEmgplkmJfl7UPA7nGZ2O0BaQhoQzMYOadk
    n3FG5MBOkAbfN6DaRF5uS7DwdQX1kn4Skmj/ygO7lxriboi3WYXnnhwOKoTQ
X-ME-Proxy: <xmx:A_kya0rpt7DuPuhWB846kfkXYZn6kMva3gPYM1lfQnrV-yLOY6m3qA>
    <xmx:A_kyaypwkpdcZowpXjTZf2SOtHtxysF9RKEQ1vhqnbufg0CAV4Er1g>
    <xmx:A_kya51TlB7hGtwwrMfmLtiaIXth4cINQ1CG4QF52anJjRCJ11eVJg>
    <xmx:A_kya7fa7x_1Zpydp0eijJ7hkaGzYZFerBc22LaR7g7RPPvoDqJJ7A>
    <xmx:A_kya3qMvHnBUmKENik1EDDJgKQvyF8jdNtDkdT5470LBltt9JNvF2w7>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:04:18 -0500 (EST)
Date: Mon, 28 Dec 2026 16:04:17 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com, 
	xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com, 
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com, peter.fang@intel.com, 
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com, 
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v7 1/7] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Message-ID: <azL42wbXLdD63GVx@shutemov.name>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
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
In-Reply-To: <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>

On Tue, Dec 22, 2026 at 12:26:11AM +0800, Xu Yilun wrote:
> TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
> is not exposed to external callers (such as KVM), and also because the
> level of TDX ABI details needed to perform the call is low enough to
> flow well with the calling code.
> 
> But as more configurations are being added to this SEAMCALL leaf, more
> ABI details are leaked into the surrounding caller code, which decreases
> the readability of the caller logic. The first case is that the Dynamic
> PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
> supported by the loaded TDX module.
> 
> A follow-up case comes as the TDX architecture has introduced a new
> variant of TDH.SYS.CONFIG by adding a new leaf version for it. Selecting
> the version will add another branch, similar to how DPAMT is handled.
> 
> Before the version selection makes the caller logic even messier, move
> the register ABI operations into a wrapper.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> Reviewed-by: Chao Gao <chao.gao@intel.com>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
