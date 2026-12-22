Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916044;
	b=OOrQQ+hg9F6DhsA2VgTZteYjAPoDnkIUa+IGjKdus9T2gSDlcFYWwe4HAY6W8mlan/Mk
	 at3xHDA9hqYihFeu5wIxbyBiYTujfsVA4SiZrwNv83sjHGMgz16JVrFxd4IK11eYoNCGU
	 q/BmsFBVpEn5YKTmqbj48wmFnmKrxezm/FR2vP+rGw4EeDcKgpnk1lcuiHrfrXj98zC5a
	 bbAeUnDh597KkfISasFJ32NKDQ8lMDQSVD0pF3OpBzHFklu60dCGSpDeZqNWnvO+tFa35
	 qsk7HTlcfIwOrKet/e1bEKvHTodrQQ0rxK9hxt8OjlxN6UydvI3L4+M2BnLTT01L4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916044;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZgXAyRRa4j2mzIYQkx90hI5eTHgW0x3fK3cbYgJjXxE=;
	b=d8JTEXtq9wo4Tq1C3COsPnoJvHUejR0FK9jq1PrSCoYYFTu8kGlhh+OD7woTaZ3bl2IQ
	 B2asfyUHkaR0NKgUBxmAnml2Dvb2klu5//9zPPDauf0FzGa4Z9R+Fo8Duid4kOl9cNUYT
	 R1HIfEkZDu3nNc49j52KFd15cquxwmZzTlV+EPNyveg43R5ngZ58hx/aznO/RGb+Yi94x
	 601F9WYXS8GxMZnqjb8QvjcVIUS5GolseiE3QgohP5CZVK+qqJkMHCGG3nvxaloOqt90D
	 S3lK0fII4TQz3zVmBapMXa8B3O1IGnT+Pnwy5e++CDNUhSjKJ1+mKI0GLsRnZAmBU+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bpNWlFQd;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2542606A333
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 05:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2542606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bpNWlFQd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916043; x=1829452043;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ZgXAyRRa4j2mzIYQkx90hI5eTHgW0x3fK3cbYgJjXxE=;
  b=bpNWlFQdrv0qkOvS0oEyCjaia3oxmbMjlpn/+FaIW/e5AhGbuVV08FvA
   6THgs6Jwz+/+Fi/9bmKNf6rtrYvuel9VLF+NA/F6ColU66jGjnmEJQGgU
   ZdcD1n5FfxK6rygkLitPY5ckBbL1u3aSrNONfj2WGOwdI9/DJALYgqiMr
   S68wijoQIuv4Ggfb42C8l1CpkHICICc43tg2a5C83TAEZcLJFcpRz1Jy9
   rpjWv3zUYutmH6yOAJHPTzGcBLksvBjXPEbmURy19gGbUdG0OLED3S//K
   Z4MJ+oy61p3BT3jQxrpltQ5BommxRl+0shv4H1HuzlSQfE5AQ0vj+9Ts+
   g==;
X-CSE-ConnectionGUID: 46DNUv0zQ/eYsnBrf+pFuw==
X-CSE-MsgGUID: ECgm9z1eSW27LEc774Yb9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6901815"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6901815"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:07:23 -0800
X-CSE-ConnectionGUID: aBvSz5RrQAG1mcmL4FQ1bw==
X-CSE-MsgGUID: NKhCAyqsShCc27IGvhy0jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19667987"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:07:19 -0800
Message-ID: <04e70962-3bbd-4a92-a576-af3f7e284875@linux.intel.com>
Date: Tue, 22 Dec 2026 13:07:15 +0800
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
Subject: Re: [PATCH v7 4/7] x86/virt/tdx: Don't enable any add-on feature when
 DPAMT is on
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com,
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-4-712075981c3c@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-4-712075981c3c@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 12:26 AM, Xu Yilun wrote:
> Like other memory handed to the TDX module at runtime, the TDX module
> tracks extension memory with the PAMT. This means when Dynamic PAMT
> (DPAMT) is enabled, the kernel needs to provide DPAMT backing memory to
> cover the extension memory it gives to the module.
> 
> Simplify the initial implementation of extensions by skipping that DPAMT
> maintenance work. When DPAMT is in use, just don't enable any TDX
> extensions so that the TDX module will not request any memory of this
       ^
Nit: add-on features ?

> type, avoiding DPAMT-missing errors and TDX initialization failure. For
> simplicity, force the supported add-on feature list to zero in that
> case.
> 
> Don't worry about bisectability because the extensions can't be enabled
> yet until some subsequent kernel change enables a feature that uses
> them.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Chao Gao <chao.gao@intel.com>
> Link: https://lore.kernel.org/all/20261126005417.976523-1-rick.p.edgecombe@intel.com/ # [1]

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

> ---
> v7:
>   - Refine the changelog (Xiaoyao, Chao, Rick)
> 
> v6:
>   - A new patch that replaces the DPAMT support one (Rick)
> ---
>   arch/x86/virt/vmx/tdx/tdx.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 4b02b215a4eb..12c4fe66c3a6 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1038,6 +1038,14 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
>   
>   static __init u64 get_tdx_usable_addon_features0(void)
>   {
> +	/*
> +	 * The kernel doesn't yet support TDX module extensions with DPAMT.
> +	 * Since most add-on features depend on the extensions, for
> +	 * simplicity, don't enable any of them when DPAMT is on.
> +	 */
> +	if (tdx_supports_dynamic_pamt(&tdx_sysinfo))
> +		return 0;
> +
>   	return tdx_sysinfo.features.tdx_features0 &
>   		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
>   }
> 

