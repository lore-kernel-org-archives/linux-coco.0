Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338689;
	b=xlQ2nP0MdH4j/vVIi/D0KP1k3tNdOOhWuYLwHH3LNn35q/PqUquYSZg3xsgiFyKgvc89
	 ShQhQQTDZZwf1ogKx7WtXy8RBG+3tKTzId5btKZJLLyx2+jB6mv5FDnszNrrSiiRB3CbY
	 xLBx0vSnAPzIIy07jrDrWCNcJf1HF0j1fxSXu2dltOGRs4lLfcMUWBhv3r4FGX/VCea12
	 +vQlXV/NnPdnSqqh+jYvrAG0SMPE48NTApFKPQXcCodsVDmeqx5ZNIjUQ0Is5PExdfDsH
	 nsIfOAzulpW6AY0dVpvhfgCs02CYNsRoaLHoWgCv+0lTvUXNMxM0wZJUliswB0jOWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=E1LP4baYtlYhnqfdqZGoOMp8bnWJnMlgMLdzVXCghd4=;
	b=5XE0CQlO8YfS60iWlS0E1/TylnUXDPOpbAFd05V6OsEhgF8/qFnzqggziX7Mj88kHxah
	 8MCGNeIBYZq1KHrY9pS3Rc313iQ39FBGvKBT2ODuhbU+Ef9HJuucoNwpRR+OL+CaII9R7
	 No/7XsOkUJuemI4cN6pIzPdgDfZAemyt4PU/Ph8rpKZeSyD68GNOCfV4c9L1e+rZHt+7F
	 cJ/LrMVDwl2ncjjaj/Zofnkjidi8EtfK3fIJqyT/nV05YL/Jgn/roXsSVV+r7OZs6xyoM
	 Ng1b5i9+ZYwV56tGrf1HWYAOOFkMg9eQsgJlakoFM1fXq3Oq/FWNCN7lmBzU7adzjag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJbXuAkg;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BAA606A321
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 12:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BAA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJbXuAkg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338689; x=1828874689;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=E1LP4baYtlYhnqfdqZGoOMp8bnWJnMlgMLdzVXCghd4=;
  b=BJbXuAkgF9vV1VCkII8TQ9aE2CeFgz69ePiitrtDiVLpXn3iTa3iVyuB
   wrRQsAmjmK8KKVfPIMAKogG3FJ9Ex4ugOkF70271PtKFTIi7UNr/wA+gq
   SdozfFoyTFpKQRTTvYBDx2oxWQeSdJSRR28iT9I2blwXQLTVeaw+j/hY4
   ozBEl3zUubIzMwq1kf5DDF9fS+7022/PD+t7SP7+viX3lArE8Dh7TwVGY
   t+odWuvf5JYMcscmLKDSN/tASFNWuHtGca0T8ENJBTBVu+VVCXwgeSpUP
   e439/S4vfuR5yn3AhQ4oonhB8WSkCHbb5D8b5kBuM+/wUjDw3tmFrG+8P
   A==;
X-CSE-ConnectionGUID: Okv/VwMyR9qd2iGzCXJYHQ==
X-CSE-MsgGUID: cAwRGBkmQumlJxSJVnGEvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377878"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377878"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:44:49 -0800
X-CSE-ConnectionGUID: gX1NALYGTzOIMtWo3n7mhg==
X-CSE-MsgGUID: Y1lw/fzcQm+xpZJyoWOqtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17240870"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 04:44:45 -0800
Date: Tue, 15 Dec 2026 20:31:59 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
	kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
	adrian.hunter@intel.com, kishen.maloor@intel.com,
	tony.lindgren@linux.intel.com, peter.fang@intel.com,
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
	chao.gao@intel.com, artem.bityutskiy@linux.intel.com,
	nik.borisov@suse.com
Subject: Re: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
 module init
Message-ID: <ayEzPxcyV0urFHtJ@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
 <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>
 <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
 <59fdb87b-c777-4eff-a7f7-1384aba096b7@intel.com>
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
In-Reply-To: <59fdb87b-c777-4eff-a7f7-1384aba096b7@intel.com>

On Tue, Dec 15, 2026 at 10:13:35AM +0800, Xiaoyao Li wrote:
> On 12/11/2026 1:34 PM, Xu Yilun wrote:
> >>>  #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
> >>>  
> >>> +/* List kernel-supported add-on features0 bits here */
> >>
> >> This comment helps nothing. I think we can drop it.
> > 
> > I tend to keep it. Defining the bitmap macro as 0 is a bit wierd to me
> > without a note. Also give a hint to following feature developers to
> > notice the touchpoint.
> 
> Then write a comment to explain why it is 0, not something repeat the name of
> the MARCO.

OK. I'll change to:

 /* List kernel-supported add-on features0 bits here. None supported yet. */
