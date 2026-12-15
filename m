Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300827;
	b=sB7Fj5Plgsc3P/1MAzv7OY3Hg2cAgTYwSlnnRf0HeIAxTrLslBvMUWD4d9ZJsJWdYRwA
	 5kBRn3yuwm/6l09jeBQSru2QygaVngOJSyRj5CTFW4IBwFer5OpxJfHOdJTYZFqjJBvt2
	 VyZ7xR/N3QzwxL7soWAYQw3/LCt2nWrrp+yQvpud1XqByyDFTeqCYX+d7VWFTSqy3Z051
	 IwPlu6u1RY43Lj/8RgR2Cx1E4LJUcebXEfVAMUAfqnUFtdW8iQz1TfmGUgzM8Jhj1+2bY
	 QyOAr1peNFO4OfgTj1P1rf3TEuaq0Jh5aA+EDZTnv08q3vF+KTP4/A0weDLN6ZkfYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300827;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hv35K6sJMfXNF+C5Wc/kFE6Yu8FnauCrrThLf+iIXd8=;
	b=d7FOw9+xs9jTgxL6b2TJHeEXdwfWCZJvlXCACXTKCbncQrnvL00sBiKlh/pt90ArjqZT
	 NMixy/M/ybQie5cIP4tt63c/g1bqBPgUEppNs86/ybB8HdNEljeHXATfj5YoQqZ0d9hmJ
	 HHDZTPKw5uCTdOBT3TU+scBF6KtpK/chQ4MknM67VkUGrxL9ATUUWwi+qM3cyzxczqBkP
	 pesWZmOOZUXX5yDVrjkRtVeykh8x+XoaYnq/jRhXFDUWuYjoszf7edGq6pIkUn79YCPmV
	 yk8amqVhJKd4b0k4nAtZh5hQeWiyn0QNK+iSiQZcmX7LLx+9bdr5wrShGHaSE2Zcp2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b9VAbClc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D44606A31D
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 02:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b9VAbClc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797300827; x=1828836827;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=hv35K6sJMfXNF+C5Wc/kFE6Yu8FnauCrrThLf+iIXd8=;
  b=b9VAbClcf2v2SPVzxRkSuSptBfgBW/Y6k0OVuoBsDFXUlByHO8+WWwz+
   z7KZq6SJEpRuvzj8U7MjK9+zF11mV8YiKbG/dRaFXG7Kj3AQBTCYxYNP+
   TtK+U2D+fC1MU6gVkPKIb2BEVwaD6pP1WZWfWnuIJWoj5d3gK3lUiaIZq
   lyiCWBzlnrW1Lvjq7GVGWbzB3xxqQr3G4ih9ldMHc9JlFRHWoJ4LUtnNQ
   2QeP4/6wanwQOg/3zRiGr2Cxjp0LO7xaCyLldoHE/WNLAPylo285el0WC
   UwNFeNV+EsSgHTm45HLeE/Bc21lj0r3x4dJDEs8JUG3B+xDspS4SGIiFw
   Q==;
X-CSE-ConnectionGUID: /WlKokVvSuWqmzcj5kuzDg==
X-CSE-MsgGUID: vZn062I2S96BBJa0+queeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6240670"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6240670"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:13:45 -0800
X-CSE-ConnectionGUID: g7d/N06WSf6m5We/TzqAzA==
X-CSE-MsgGUID: /LSQuGoYR3OllyYT3EVqDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16843558"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:13:38 -0800
Message-ID: <59fdb87b-c777-4eff-a7f7-1384aba096b7@intel.com>
Date: Tue, 15 Dec 2026 10:13:35 +0800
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
Subject: Re: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
 module init
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 sohil.mehta@intel.com, adrian.hunter@intel.com, kishen.maloor@intel.com,
 tony.lindgren@linux.intel.com, peter.fang@intel.com,
 baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com,
 artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
 <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>
 <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/2026 1:34 PM, Xu Yilun wrote:
>>>  #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
>>>  
>>> +/* List kernel-supported add-on features0 bits here */
>>
>> This comment helps nothing. I think we can drop it.
> 
> I tend to keep it. Defining the bitmap macro as 0 is a bit wierd to me
> without a note. Also give a hint to following feature developers to
> notice the touchpoint.

Then write a comment to explain why it is 0, not something repeat the name of
the MARCO.

>>
>> Other than it,
>>
>> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
>>
>>> +#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
>>> +
>>> +static __init u64 get_tdx_usable_addon_features0(void)
>>> +{
>>> +	return tdx_sysinfo.features.tdx_features0 &
>>> +		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
>>> +}
>>> +
>>>  static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
>>>  				 u64 global_keyid)
>>>  {
>>> +	u64 addon_features0 = get_tdx_usable_addon_features0();
>>>  	struct tdx_module_args args = {
>>>  		.rcx = __pa(tdmr_pa_array),
>>>  		.rdx = nr_tdmr_pa,
>>> @@ -1047,6 +1057,15 @@ static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
>>>  		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
>>>  	}
>>>  
>>> +	/*
>>> +	 * Avoid unnecessarily using version 1 when no add-ons to request. This
>>> +	 * retains compatibility with older modules that don't recognize v1.
>>> +	 */
>>> +	if (addon_features0) {
>>> +		args.r9 = addon_features0;
>>> +		args.version = 1;
>>> +	}
>>> +
>>>  	return seamcall_prerr(TDH_SYS_CONFIG, &args);
>>>  }

