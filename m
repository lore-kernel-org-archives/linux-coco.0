Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898476;
	b=IRvYe8qjVn1MzFp3gItuQUrZENYFBXIAdUCaXm7bUydKlq4ZUn8tMsUJEeuaK2fxg1LD
	 HeTxtShpTbcV0g/yPgrwryir6r2KKITj9hic0jBR0PkGnCKryaPdbirIEjb+oTcPZebFD
	 mzjU1Eu9dQ4anmLhJcgIfDX5AubBnFnjj0esFZhJKEWZinwRiQrpTcAfNld51QSXDbNhA
	 VNuTJYbq3ef3/hA2XHQTxUoPzYDA45KF82pdP5DM1wPusLPkfU3ar21GfQt3bQkVxkhRs
	 8WT2Bn8lX5Bgvwk6baq7s+tVWzYtEO7WHK5VUynZWQ5eSWIcapgsptGEiGfQf3BIimA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MAGuNmIGBSAXBuw8Y7TN0jdJF7cFI43q9U1voENAgFc=;
	b=42p7oAlduziEN9uY0ruZQyGfNWA8i+4vhHIPlIDOA+MEnEf7zzMmWS7IR1sau/s+LowI
	 QzYGjOfNWpQphBOtLTIGrIwhIqeVu6sAj0Qr6dtrqlCh0KfDtVbw+xHf8M4f7xL9oLwhb
	 k8EXvxzm+K9YIyv1D9MZb+B/vWzUEZWsphxBGyQtZAL8vY2o5VNVGjQOVBldzFQO5UloQ
	 0z7yG7eDy4Mmu4QD4VLOUvzv+dq+Fwg9NFScZTteW6rbxFUk0/KmB5EAYUaMUNhAm6FIJ
	 CpHNTDCjGBBq//JAi7lc7sUjmnawCnDebVMJC6VzmBlBp/Vl2MdjACBksodAeT9rjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UUBloiYg;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4234A606A31A
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 10:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4234A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UUBloiYg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796898477; x=1828434477;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=MAGuNmIGBSAXBuw8Y7TN0jdJF7cFI43q9U1voENAgFc=;
  b=UUBloiYg+i2NOWtKOoG2g5A6U3S/8x6anaZ43e8Z5rQ8gHfKi7daSgHa
   jQvP7esSTYpePoudF/OPllb2jdZwyVdeq5M/TxryWsi29HFFKYDdnKF6z
   88jEXKDwEiug8Cp9qDfrDvJNn4+nvNLwloc0TLjYVq7S8uUQ/ou3/vYir
   yYWvMqSU0tuifDRefDXjiH6nRVSu0eAM/MJfynKwjUWAJSMe1S9VSetJ0
   e4hfR60XGH7eaZ16WMG/Je2uBo5pTjJIIY3eeNbOPL+s1KirgeCwEOhTX
   1cuxHkHxRL3+u68+L8eb5ZsIg1FWjGbDkgQbuGjK9hXSR8IhtbTBg9H55
   Q==;
X-CSE-ConnectionGUID: WxLh9I6eSIWuyR2d+Q4+Rw==
X-CSE-MsgGUID: q80X9bVaR/eUnA0IGlLDCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5764020"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5764020"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:27:56 -0800
X-CSE-ConnectionGUID: uZNEc6P9RSaRywrhI2VeiA==
X-CSE-MsgGUID: lVbHfq/aRgWzoPs7Rm8o3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17284250"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:27:52 -0800
Message-ID: <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>
Date: Thu, 10 Dec 2026 18:27:48 +0800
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
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
To: Xu Yilun <yilun.xu@linux.intel.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
 kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
 adrian.hunter@intel.com, kishen.maloor@intel.com,
 tony.lindgren@linux.intel.com, peter.fang@intel.com,
 baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com,
 artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
> is not exposed to external callers (such as KVM), also because the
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
> variant of TDH.SYS.CONFIG by adding a new leaf version for it. 

> The host
> must select the version to call based on what new features are supported
> by the loaded TDX module.

I think this statement is incorrect. The leaf version is selected based on what
features the kernel wants to enable not what new features are supported by the
TDX module.

Otherwise, the patch looks good to me.

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

> Before the version selection makes the caller logic even messier, move
> the register ABI operations into a wrapper.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
