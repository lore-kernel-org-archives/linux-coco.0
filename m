Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906721;
	b=MvlYW4+SnB9VkFfKHVtz2BvrOTKSRGknz03968nO4FYcMBFc12ySbZLqSjjg8B4Igiz0
	 ahCM8Z+ysDQ9WyNFjE/ceSo4ePcXydqJv7zXZmUrelVBf64iCfDob3Y91qd9FYpQtBHMr
	 e0n7tgDkYyAAJxlNMYCZZrr/d3zmRnWfkhHKbZkiNaRRWMdex9BmdrNEAHQdPXWaaSEK5
	 Ull0q5StPNUEGkfb7xT2eUlJ/G8EMXgoZ6NfwhxwGo6oYunOL8LnU6QGVCSh/Pk+Rd6rd
	 8vr9dLeXfiEE22HqHRLLoI4ni3fWuSJxfJIqDK3fgW0hh06JA9aNvXCBtxXzqN80x+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6HjY238hgZODkxenx2gLdqSA0BfmHm+v4ALXAMHB844=;
	b=VN6gzC4c9RsVVVzekDF2psGwrMF4NcZjQ+Qtz6Z9fGBlLJw4nZcQgZla7zJ3sH7P1Y4l
	 ifaIEU9BZoW8zAajL79D1u73UXJ7hCPG95xMHKe+GdWy38PqMmoXohq2HNFw4JqCWg51a
	 N0hA8czRSMAm5rCtZB4dppPEhpEZhEYWbBccdUfbrIxR4yIujUwGbgHqhet1myIXRugk1
	 Vd7avpDvUfpe1TlndPQBP02IU2OjY+tKaRTRPD8tE2jgpHI0lB5SuJtNRQUXNxOwgsSUS
	 FWPmr5AOgBOfj1bmL7Vjdb8BMwjlcYOSYc9cciCG6lqHXzBl5aGwMR07wPdE1OxJJHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gI2JbpbO;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88F3606A33B
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 02:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88F3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gI2JbpbO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797906720; x=1829442720;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=GtXSVYiURLkW9DXo4bcqfUUW5fjqUoEVqU/fh42U1Xc=;
  b=gI2JbpbO0j7KW4mGMC8ges5Xe0FvY6cZ55FCP+vxFlYje7CN7F/nWw5e
   3Qy8bq7WbQUzubLOLYFqQ2kUJNcQ8oJiDgaiW4N2WDrGTQAlQY/Xklc0+
   xeomLKoWsccgxRXuN6U4T8T1Fu4tZIDMfKkoMO9hVqo12Z3EW5Dz9YmB1
   LbRhVprhFTtgS6Zznl/AMFYWdOUtq0AMKrPzeyJPQ+aq6Mij8z0vU+tmR
   EsWTU5kTj4EC4fqHTbQR/Kln0P7RCnVSn914wtm628y9evZWaKwDaSQAV
   ebG7rE/u8vh4HXvGP/tYxNkWWD8PFt7WMUKOVTfcT4wvM3YkxUM+hFFJl
   Q==;
X-CSE-ConnectionGUID: 1Y6+EghnS8GLXNqovB/G6Q==
X-CSE-MsgGUID: T+I4ZktsQ6ux91agaLMElQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1762731"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1762731"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:31:59 -0800
X-CSE-ConnectionGUID: MZGbp8zCRT2R6KZv5VJiUA==
X-CSE-MsgGUID: Rc/LhW5dTj219u/kxa64BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18632899"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:31:55 -0800
Message-ID: <1da1eb24-b996-460d-946e-7b24518f6053@linux.intel.com>
Date: Tue, 22 Dec 2026 10:31:52 +0800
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
Subject: Re: [PATCH v7 1/7] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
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
 <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 12:26 AM, Xu Yilun wrote:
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

Nit:
Since this patch is the cleanup/prep patch without functional change.
Better to add "No functional change intended." ?

> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> Reviewed-by: Chao Gao <chao.gao@intel.com>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

