Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827244;
	b=0G0xsiLxfz18nVB2JIo0sVG4EnusVT9GFDmCawRtSXhFugtbSaLLxqXrbghY/ZoToXI2
	 ra9pzeWT10c7OaB5wulz0t53gMnRwjhlJ+/KF5CZO812RKuonAeg0S4yqzNbHTHTwlYWU
	 XEL9QCNwxvg44Nfwg5MGu9hWRnp+Pwyj10aFUHTPiFBgwSp6JlFabrqRVcK5vtuA3frpb
	 zifxjxVSjHNrgnh0F0o5HJRh+yMp5k+oT1LhBKPXKixa5veZ2Gtq2X4aW/Q0s+u1oI2gT
	 LWW1lF2u9+oshJMSID1wcwLDwwtvb6mj4mOF+CXJ4AfU+hE67xfhU8xA8M718RKHgyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1lJh0du39dVNZjihMNJQndXmfPFSPhY7HE976/7Ie6E=;
	b=g8E2wBfPNn0Vqum7YsJPfqOcF2pD0AHbPVQgukkTHIkyscKmH6LuvfsxlIY4kiBFRKN5
	 hd88glYUfVtm11VaMpDm22vVjxGvIixZ8Lf4b/XooxMldcbG+gXIKWJ9gzFL6P2kmfSIQ
	 WKics+qRsa4jc9vvKXvBTe2AubJYNNQt8MzXaGwIB70Iwz0uEyUzHL3YNPfv94ZT2Z0Y3
	 IuhbqfU/0pFW+KhYWmaeu3UEqglEEvlJiR0Xv2CsDC+wYzHs/RdB5TOT7L5w+mBFQTVxl
	 Zo//HAnLs0KaQjNBDCETC5L4fglYmhlibXQPpb5/M/W2GysF5d8/5c2zUNfl/VbC3RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIpxe8oR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7CA606A68A
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7CA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIpxe8oR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so693790f8f.0
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796827242; x=1797432042; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1lJh0du39dVNZjihMNJQndXmfPFSPhY7HE976/7Ie6E=;
        b=CIpxe8oRrLlrDjTRL9R0Jh1vpmpGph+Q+3zb4MmQo8Qlph3hpf8EO2mthb18AkQW4A
         r79XaDm5FJ93+51vOME0GS24DBuWuK8Rdng2BPu1auNrK7vcRMIzqcvMIYvcG6ANJ16V
         4X3f1MPuMdWvXKY3tVpkKDaF8ZWsYioFGxrUVQk/xIxVLdrmeUrQ95S/25/sdocYlgii
         x0rhYjA7guIEwHNcS2BJW39+MRf5hg5S1Jxx+BBs60ncY19Og2WJ3bctI83dS0/gaXrJ
         nTOoOf9mMLelI5uJE2ROjIYQYWAjJSZxFVx//gD/L5/Gw2rJVySic0y4YKFXARFxQqzx
         SNMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827242; x=1797432042;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1lJh0du39dVNZjihMNJQndXmfPFSPhY7HE976/7Ie6E=;
        b=uye1EmJsK+jqKDDhDldq2MODfNAQ/6vPpM+2tG40mhtWbkHLQbBlt8UWoyEPQp9R69
         58Yxd9pjA8pJ/P+IGlF1jJRBjPNOMpXwugwE2TNey/WZTiYrlHk8p/ImmvHS9mS6Jalz
         Q/BHN9XnVmDj1EiNg1kWns3kXRTr0XW5lF5LQ+fjoFN43s1GQwVOdUGjdM3CfLwC33pE
         WBl2P5jfc/rE1Trx7pv5pQk03yohN8TzUb+GZHlbtLXXLQ3GIUq9PseP5WLTqa771Ubj
         o37nUH44x3A4LnldmnZqXCY4eL6XWy9EEbHyvYaFb/ssGH6+iJ7kX83HTmMJmjbTL+Xk
         HMYw==
X-Forwarded-Encrypted: i=1; AL+hErHunm8pXhT4GKFp7OJJzs01VrtstTo76esdOk/qpIHP/r7fehpO8NHBENw66XeOxR1Or61Rb2FbUiJj@lists.linux.dev
X-Gm-Message-State: AB4q+uFDf35Ke2+TxzNhO0fK4Nzr/cRzsj51KNrsPPFoNIEQx9qtm5IN
	lmJbf2ekUGbIzEx/tb9L2q+51ObmdtCRs+vDsugbM02ZArwIYOsajqfiM34qWBuf1+g=
X-Gm-Gg: AZFdTZdQo6X5EKCuHSNjuvALecKp+SfPyz8Xn31PbhS2E+KmEh0skEgxWnKL9QRMRTh
	+DNh7onO7JK5Xu+x0BukRzRBhUfgW0zfJd8mOATBJ986YqYALo3hrriz21S8Jq4CIbZq0R1519x
	7JLXOz+pyQPmZO2CMA9iWtLi68vDpVhuQrrB3ondMJuRIjNpiU4lUusrYlxyeOlmKntbOGi/dm6
	M2nUkd/2SadoCaN9xcrmJfLVF49zC8QzQhRzxIBAmgHOWJWiaGlE+ba+gJzV8D2EWEBQDMFtgyW
	ishld5mUthyrDtOt9KhGWY8Ummas6cOjF6DzcGONPid4s8oHFPWmygY7XZqFjhptHPl5IXlznMF
	6mD11WLAI5ArP4Lrt4yAMMW0vNbOsWq8U+jCDeG0W+Xp9EVE9obKLfqL1KDOPJTOAyHHVw8xdtC
	MlrVB3gf3Zf5apI2XbAjv1mGvMYSKyd/6ljyKD94R/dVju67BuHCGuXMfrLsZ5s6HhKNuG9wBuu
	rUyDf5mOO37o/ASdDkAujRzsp0MaVad0oAeMRd+Y2tYnlWc90A+QgXl06wLtA3Z6Byd23thLjpm
	YXssHODUoVPxz+gm4QeiU2meyOGGT2qUk89+LHUH82W4eDN36jCI
X-Received: by 2002:a05:6000:290a:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4e04c9b4a28mr5967183f8f.36.1796827241779;
        Wed, 09 Dec 2026 06:40:41 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm7203446f8f.54.2026.12.09.06.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:40:41 -0800 (PST)
Message-ID: <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
Date: Wed, 9 Dec 2026 16:40:39 +0200
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
To: Peter Fang <peter.fang@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-2-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 4.12.26 г. 20:18 ч., Peter Fang wrote:
> During TDX attestation, the TDX guest asks the host for a signed,
> verifiable report (a "Quote"). With the quoting extension, the TDX
> module generates the Quote and returns it in host pages.
> 
> Provide an interface for it. The SEAMCALL (TDH.QUOTE.GET) takes the host
> pages in a custom linked list format. Each node is a page-sized array
> holding the physical addresses of these pages. The last entry in a node
> is the 'next' pointer. See [1] for details.
> 
> Each Quote request needs its own session in the TDX module. Only a
> limited number of sessions are available. Let KVM manage the sessions by
> assigning a session ID and a Quote buffer to each request. This avoids
> resource sharing between these requests.
> 
> [1] Intel TDX Module ABI specification, Section "Physical Memory
>      Management Types"
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - Redesign the interface. Drop the global Quote buffer and its mutex,
>     and let KVM pass in the Quote buffer pages. [Sean, Dave, Rick, Tony]
>   - Use kmalloc() for the linked list nodes, plus cleanups. [Nikolay]
>   - Take a session ID so KVM can generate Quotes concurrently.
>   - Drop DEFAULT_QUOTE_ID and use [63:32] = 0 for the default quote type.
> ---
>   arch/x86/include/asm/tdx.h  |  4 ++
>   arch/x86/virt/vmx/tdx/tdx.c | 96 +++++++++++++++++++++++++++++++++++++
>   arch/x86/virt/vmx/tdx/tdx.h |  1 +
>   3 files changed, 101 insertions(+)
> 
> diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
> index 89e7628796b00..22946d910a6f2 100644
> --- a/arch/x86/include/asm/tdx.h
> +++ b/arch/x86/include/asm/tdx.h
> @@ -202,6 +202,10 @@ u64 tdh_mem_page_remove(struct tdx_td *td, u64 gpa, enum pg_level level, u64 *ex
>   u64 tdh_phymem_cache_wb(bool resume);
>   u64 tdh_phymem_page_wbinvd_tdr(struct tdx_td *td);
>   u64 tdh_phymem_page_wbinvd_hkid(u64 hkid, kvm_pfn_t pfn);
> +int tdx_quote_generate(struct tdx_td *td, u16 session_id,
> +		       struct page *report_page, u64 report_size,
> +		       struct page **quote_pages, u64 quote_buf_size,
> +		       u64 *quote_size, u64 *seamcall_err);
>   #else
>   static inline void tdx_init(void) { }
>   static inline u32 tdx_get_nr_guest_keyids(void) { return 0; }
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index dbe17a136dced..39f280190b73d 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -2529,6 +2529,102 @@ void tdx_free_control_page(struct page *page)
>   }
>   EXPORT_SYMBOL_FOR_KVM(tdx_free_control_page);
>   
> +static u64 tdx_quote_get(struct tdx_td *td, u16 session_id,
> +			 struct page *report_page, u64 report_size,
> +			 u64 *quote_hpa_list, u64 quote_buf_size,
> +			 u64 *quote_size)
> +{
> +	struct tdx_module_args args = {
> +		.rcx = tdx_tdr_pa(td),
> +		/* RDX[63:32] == 0 means the TDX module picks the quote type. */
> +		.rdx = session_id,
> +		.r8 = page_to_phys(report_page),
> +		.r9 = report_size,
> +		.r10 = __pa(quote_hpa_list),
> +		.r11 = quote_buf_size,
> +	};
> +	u64 r;
> +
> +	do {
> +		r = seamcall_ret(TDH_QUOTE_GET, &args);
> +	} while (r == TDX_INTERRUPTED_RESUMABLE);
> +
> +	*quote_size = args.rcx;
> +
> +	return r;
> +}
> +
> +#define HPAS_PER_NODE			(PAGE_SIZE / sizeof(u64))
> +
> +/*
> + * Convert a local report to a remotely verifiable quote. The caller
> + * allocates a free session ID.
> + *
> + * Returns 0 on success, -ENOMEM on allocation failure, or -EIO if the
> + * SEAMCALL fails, with the TDX module's error code in seamcall_err.
> + */
> +int tdx_quote_generate(struct tdx_td *td, u16 session_id,
> +		       struct page *report_page, u64 report_size,
> +		       struct page **quote_pages, u64 quote_buf_size,
> +		       u64 *quote_size, u64 *seamcall_err)
> +{
> +	int num_quote_pages, num_nodes, ret = 0;
> +	u64 *node_head, *node_entry;
> +	u64 r;
> +
> +	/*
> +	 * Pass the quote buffer to the TDX module as an HPA linked list. Each
> +	 * node holds 4KB page HPAs and the last entry points to the next node.
> +	 */
> +	node_head = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +	if (!node_head)
> +		return -ENOMEM;
> +
> +	node_entry = node_head;
> +	num_quote_pages = PFN_UP(quote_buf_size);
> +	num_nodes = 1;
> +
> +	/* Populate the linked list. Allocate new nodes as needed. */
> +	for (int i = 0, pages = 0; pages < num_quote_pages;
> +	     i = (i + 1) % HPAS_PER_NODE) {
> +		if (i == HPAS_PER_NODE - 1) {
> +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +
> +			if (!new_node) {
> +				ret = -ENOMEM;
> +				goto out_free_nodes;
> +			}
> +
> +			/* Write the 'next' pointer. */
> +			node_entry[i] = __pa(new_node);
> +			node_entry = new_node;
> +			num_nodes++;
> +			continue;
> +		}


According to the spec if there are no more linked entries then the last 
entry must contain NULL_PA(-1) this is currently misssing from this 
code. So even if you make the LLM fix it or use the version I provided 
the NULL_PA handling must be added, because otherwise the TDX module 
might go off the rails.

<snip>
