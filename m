Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826933;
	b=gKAAL9ipjhnTbnjaKVdKNBpnOViKmZV57SzL62YwNDveszEqqguquSvHjLzETrqAM7b3
	 GqmYuV0Kxsq9McmZZIuMyDWY/VtJCg5hiN7iNv8mk3eB5hjGPm4AZWshc+y7c3ft+kLgR
	 3mFfN5k8UdOGApUmJ+KNQk068YrU+HuvKjaxsHVAZabwOLajiltlwatbs1Br9rPNcFaTi
	 hBPeqF9jgKh4MoSgrOKomOKCjC3o0KpWuyP4yw/p98js30UeW9pOHfz4qf2yyN3w95kNs
	 j8fknpHO5EYhZgab+c2sVyg+AkRGGFQXl00weEVud/I1VlJ52PAalXPwtFJb+vufgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UFmObGychn1l0AFZjhOmgPQ/Aw46m8MUotzL2m7fSjI=;
	b=ov8pSYc1FvC2eZqhTYxoLPGud7e3O8T0B8AiLl7w8T/bAgquWLd6AdzElLtoy0bYsgiC
	 0AKeWjLLg0X9Ck03q47pcUDCmcA/nx+9qIcpMm8Mqn1LqJA58Cp1+XS7xRiFEA0NTvpsU
	 rg3+oiaWV8wnpv0RIKCHfPwK2QkHoQie078A1/pXd6k3xTL9ga+qKIwbR3mMGs83fJ4LD
	 f1cR2MNEzt1MVR5BZpASxJmPXOvBUT4INScrzIArzLLc2wnPHRs7iwJu+81ktP9c82rxM
	 z/pE7OF/sSO3P/OsAi9w3CHV0YD+jgrtPximktmfKS9GkZoPXReaHEdxFkOAxuEwFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XgEj8CsQ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98974606A32F
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98974606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XgEj8CsQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so840156f8f.1
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 06:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796826931; x=1797431731; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UFmObGychn1l0AFZjhOmgPQ/Aw46m8MUotzL2m7fSjI=;
        b=XgEj8CsQK9RNyZdwxTpcYRJaEvC8eYaF8ml4HkeH1FbVCNnT5S7NkAYUPXsBUQqSxg
         TNHsDlvt0MSPwGfjvKx5LjoUylWMZ3mUFqcGVAFFXWvaPMpMW7ILVN0g7neOtHUokSIy
         dhDZ7SBdnpuck9izLJv9/rbeTS4VdSROXsgt2jgvdqH0qTWvPpCWlQ30L20JIdZenLd+
         QoFkGrOg57LWMh6FgzoAdvuoHY59xecZKTY33j5AKJs3FbQYlNysN+3wijzAbO53IRi7
         aFrwGV5bJqiaGlxVFMonGgi5tlmrIRTXKF+MjMI97T/ssyMvC6eLAo2M5uvuZjMf3QUI
         aHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826931; x=1797431731;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UFmObGychn1l0AFZjhOmgPQ/Aw46m8MUotzL2m7fSjI=;
        b=C0vm53cEPSovpcNiRdOxuxbM0kKdt+OFY/ZoRtID3VrS9GU1SNO3L5kTmqbNSK9M3N
         +OivKpNqS3nb510PAvESpuIlO2FavbPMf6JdszoVRqFwhXw4Z2uiHYJcKPu8QAw03a9e
         uQ5Dg9N3QQp4HPbYa2/mo5+3jOrB97XMjphJuxo+4YBRojyxBPw8nZ2W5zYn/T9MXUA0
         WeO2zLZbTdxv+Poqd8hTBVNdGyGRMCmzsV/9gRcBeAcBARicf4x127s8i/R8qETWXUKW
         UNOUIilL7aAf7SkLipxpxPw+d1fg1QGaG1E7RwRC8XLCY3/dnAifQC0PrguEs9MSEfoh
         BGbQ==
X-Forwarded-Encrypted: i=1; AL+hErGHd61k/sQ064IIlEUHz2wFIUg2TY13+rImoIxfQtE7Yn00KW7tFSkIZXggSBl3ZMAVX7PnDha/kXh3@lists.linux.dev
X-Gm-Message-State: AB4q+uEaxaSnNq5mQ9RzayCA6p9UUiJuqNDH3yJ83K3JmdrerjiKFVa5
	x2GcWn9o0/v969eZbIe3YcfzMZEiPla+I9AtJzmQ8cC2a6G5lXESrpgoXaK64EAuBAE=
X-Gm-Gg: AZFdTZfWJEPzdPBjvcXGGO5YSmng+04hOJAwuzD3sKnQbUS/0QYPHGzm82GAE2FKkhv
	7gIQYx+Q5y6rGDRvIMdomIIN7ysOYBntNRPoa9NbR3+AbXg1bQn9PILS9fdpGMoeLRj4xdL3HvS
	zeIWWwA/5O/NKyrz1n3qmvPNzq2/GsH9hJCYkbHrA6pVR7M81zSejjGSpUEsMr+/YXpY03h99PC
	lYCtEGBsi6mnXS+l4H+933LSOWeVw/TgNnveCe5/7g2d5dGJM51cXUs0iuAdusClbBxzv2ycyKY
	60QCvrWgUXVlTOQvdtnyxadjrc7evjGp7oIcM72buM4qeW9J9xY5ZlBcLxAhl6qRCJdRZfq+wdM
	GFSJC8xbkklLMEZjXuCkd9VCyNfQfA1sBeIxYLnxwPWTGVVU19Peo+BOgiMWFDlRWH1uQMam2/g
	IMDpRoKBVzA6sedks8gmTO4esQyjS9d7KkmFq6q+roTlnMZPmUeh+KaeApj030jCEDnjq2E1Dw9
	Nmo2LoVZmMOLx/tMYAJWiUNReJZ43oCQgLg7En3zoEEuXjp4lID1sVh4xVlgK54EnkQfkKIt7Tr
	KmGLW6l48dWWC5SZcqp+LJe5ceDhOFNKHkVvNMC3nY13RaXzXB6n
X-Received: by 2002:a5d:584d:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4e047fecdb6mr5405768f8f.21.1796826930883;
        Wed, 09 Dec 2026 06:35:30 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm6329526f8f.25.2026.12.09.06.35.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:35:30 -0800 (PST)
Message-ID: <4278bd1e-53b5-4acb-8c49-b6788f7696ea@suse.com>
Date: Wed, 9 Dec 2026 16:35:28 +0200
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
> +
> +		node_entry[i] = page_to_phys(quote_pages[pages]);
> +		pages++;
> +	}

How about this:

     14         for (int i = 0, slot = 0; i < num_quote_pages; i++, slot++) {
     13                 if (slot == HPAS_PER_NODE - 1) {
     12                         // current node is finished, init a new one
     11                         u64 *new_node = kmalloc(size: PAGE_SIZE, flags: GFP_KERNEL);
     10
      9                         if (!new_node) {
      8                                 ret = -ENOMEM;
      7                                 goto out_free_nodes;
      6                         }
      5
      4                         /* Write the 'next' pointer. */
      3                         node_entry[slot] = __pa(new_node);
      2                         node_entry = new_node;
      1                         num_nodes++;
   2627                         slot = 0;
      1                 }
      2
      3                 node_entry[slot] = page_to_phys(quote_pages[i]);
      4         }


<snip>
