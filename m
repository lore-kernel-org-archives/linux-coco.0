Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880637;
	b=UJv53OLRSdFbEF5P2bAIPN7ICZPN8HjeLIe4eEizijdKkINMSqKAdcCm9S5Xt6SgXOiN
	 aID7f7fMOq2nskaKFIhqVM6FmQRPm5YduVg35Fw2wAS0WonLnB0KIC69UJVVtWFdd2YMy
	 r3QHbrnGSIBiZmxS06swVpIkaIDlrv6IuVbsPFnSYxBHlmIBveJmRYMb/Gn9bqV/3aamF
	 eSOPtguQR7GVptN02Dn1smlIG4Za6M5+EGeB/f0spXIL/8DQnDFXhbozRmjVHlmlX8O8a
	 7IfAqZd6PvmWQ99x8r8C0Eo8T9aJlrYpUhPe0wjrxd8gUkrwfgZWzLD5k0zhSyJQZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yQwxJhnAWVITFAWQjBpm9frHBJi1uOIMy4Xx01a8quM=;
	b=zZqOhzEgjbPuojPD5XZ864xsgB4VCYLKlLo6lpYnAhYfgXLVa+VdFbQBpt1AazxevQB1
	 7z+0qAPG+W9hBGo2Fr94xJZqRD0ngn88Jt/XrrsHwxFwAT/m60e1c9K/vSchuLcYIm38O
	 9L39giPUWDYBtidG0CAwpu2CyS6s19kxvujwInaRGjh6WFg31cPlALATh8tuGZOD8YiMD
	 9Htz27CQBd7vVH47HCG98V28IwIpKbD2mrj+uehCzUTXAddeRzxNLj8h3qPokcNsjKU0K
	 9aQu5UuhdZIwG3QoN5+7RD/KgsscCi5A5P6DSxu0PBXxOPvS7iIhVxKC3BeBuEXUWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vur4T+wJ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EAF606A31A
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 05:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vur4T+wJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796880635; x=1828416635;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=yQwxJhnAWVITFAWQjBpm9frHBJi1uOIMy4Xx01a8quM=;
  b=Vur4T+wJIpCzuhZgDHvNPEdCEMxSKMN2wgtBOD8TRAVveH1i0OJZOet7
   WPaxlOxiP9bypQh6W4kAwHRp6WSIOmIn3/z0N5+ylqm9y2WTKtlHq4QyV
   tGje+w0wjrChzSmBd9s299aw0vBPLIcnAJhAw9k7DnPWTctm24ODiZFmP
   8rtDCCQbwZ+00L+IDTYCT1MC+6HbVZkrZWUori7YMv1KYmq8C+WL3GVD/
   PY8x65qDopvDEX+wNq6z3oMzUerHhCw+k+WFTK2zx9CvoTckA3SYcM2F7
   0uO4bbd5zN7YeCn6SsWN+lx9nuikEyYPRPwBkeBoR9U6K+LjahYhMumq8
   A==;
X-CSE-ConnectionGUID: K5DdoSLUQ7u20nejgNGMpA==
X-CSE-MsgGUID: Uc3evCLCQ3izsTeqDWQcSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5886272"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5886272"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:30:20 -0800
X-CSE-ConnectionGUID: gODkhLJFQdORYpl0Dx3vkw==
X-CSE-MsgGUID: NUtF2dYQTau+yK38Eo6ZHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6984047"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:30:15 -0800
Message-ID: <8ba6d7c1-6ff7-4f00-b320-988afe8f35a1@linux.intel.com>
Date: Thu, 10 Dec 2026 13:30:12 +0800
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
Subject: Re: [PATCH v6 3/6] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com,
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> The TDX module needs memory to build the extensions. The TDX
> architecture implements the extensions in such a way that they use the
> memory outside of SEAM range, so the kernel should add the memory
> upfront at initialization time.
> 
> Introduce a new memory adding process backed by a new SEAMCALL leaf
> TDH.EXT.MEM.ADD. The kernel queries TDX module how much memory needed,
> allocates it, adds it to the module, and never gets it back. Note that
> the initial implementation can't work with DPAMT. A subsequent patch
> ensures these 2 features can't be enabled simultaneously. This doesn't
> break bisectability because the extensions remain inactive until some
> subsequent kernel change enables an feature that uses them.

                                    ^
                                    a

> 
> The TDX module accepts the memory in the form of an HPA array. This
> array is passed via a single 64-bit SEAMCALL leaf parameter, which
> encodes two values: the PFN of the container page holding the array, and
> the number of entries in the array. Create a helper to encode this
> format and name it after the TDX module term: HPA_LIST_INFO.
> 
> TDX module extensions consume tens of megabytes memory that will never
> be returned to the host. Use contiguous page allocation to isolate these
> large blocks entirely. This is a simple way to avoid permanent memory
> fragmentation: requiring the full size to be contiguous is more
> expensive than needed but should be good during the boot time. Print the
> allocation amount on TDX module extensions initialization for
> visibility.
> 
> The TDX module provides a metadata field "required_pages" to indicate
> the required memory size. This metadata is meaningful only after the
> add-on feature configuration. Don't read and cache the metadata in
> tdx_sysinfo. Instead read it right before allocating memory for the
> extensions, when it is guaranteed to be valid.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

One nit below.

[...]

>   
> +#define TDX_HPA_LIST_MAX_NR_PAGES	(PAGE_SIZE / sizeof(u64))
> +
> +/*
> + * TDX module in-memory ABI to specify the memory being added to the TDX
> + * module. An array of HPAs, each element points to a 4K page.
> + */
> +struct tdx_hpa_list {
> +	u64 phys[TDX_HPA_LIST_MAX_NR_PAGES];
> +};
> +
> +static_assert(sizeof(struct tdx_hpa_list) == PAGE_SIZE);
> +
> +#define HPA_LIST_INFO_FIRST_ENTRY	GENMASK_U64(11, 3)
> +#define HPA_LIST_INFO_PFN		GENMASK_U64(51, 12)
> +#define HPA_LIST_INFO_LAST_ENTRY	GENMASK_U64(63, 55)
> +
> +static __init u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
> +				   unsigned int nr_pages)
> +{
> +	return FIELD_PREP(HPA_LIST_INFO_FIRST_ENTRY, 0) |
> +	       FIELD_PREP(HPA_LIST_INFO_PFN, PFN_DOWN(__pa(hpa_list))) |

Nit:
To me, PFN_DOWN() read as "round down" to a PFN.
Since hpa_list is guaranteed to be page-aligned by the static assert on 
the size and kzalloc_obj(), is it slightly better to use PHYS_PFN() 
instead of PFN_DOWN()?

> +	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_pages - 1);
> +}
> +

[...]

> +
> +	/*
> +	 * Allocate the container page for the HPA_LIST. tdx_hpa_list is
> +	 * guaranteed to be page-sized by static_assert(), so kzalloc()
> +	 * guarantees the page alignment.
> +	 */
> +	hpa_list = kzalloc_obj(*hpa_list);
> +	if (!hpa_list)
> +		return -ENOMEM;
> +
