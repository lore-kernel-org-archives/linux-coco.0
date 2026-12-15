Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353899;
	b=G+x0U1GjqxfkSDcRKdxX5675/eIcDMK5YldwdPsabqG6A9vIeZriJVrbRYeirHUPWTDO
	 4y58qF6nsBz43A2MlLzOg2PgKo9XmokQzSNuXHVDwRMb47OwMa3Q3wf7EiwjQBtiEskKk
	 RVPwhFmS/hAWCG5/aUILt3pmxV4kB4l26S/BcQWGZdRGZ9WImb9VQMem2Q2AfoOVzWCvB
	 /QGf7/L8ci+B9PE+FIR1aGT/sSOxFbwXc+hyZX80hMGjhE0wkibmJ7iAxYZpjV9m3GsDE
	 erTON4SuUNopEEun7bZpfp8pprZvUbVMZvVd/9zvEZw3Q30AlAV1ktp+aKpe+0JfU5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+ow+wc0nKvkLcl+3bdgGPNmJX5NbISJCVIsNLLW3yn0=;
	b=TNS3uwLvpYCHBS0D474ldMkqxiOv7CI/akjJC+AE9ZDcHSCdzoC7NUAkmTvHFH69YkyR
	 65z7WMzWlsKGvlq9mXEboPiTnOftGmLfwIfeBYYP0IygvIp30xN/D+yR7ikITlGbNQjXF
	 P0h4UWEKjf0FSrAbp+kt+8ltBQj7cSlkuO8iiTRHU8qegWWuAYAsGa1zQT//1KM0otQ90
	 ezGhitXe4+JVfL8jfYCLSWBVGBXtIr2yHJTCsm9AMdi0DrVgyFehMiNzHxXGGBnqmaZIT
	 RYP6yB1uy4DPOc1Q4307RT4n+QNjwWCOwnLFurdel3P+uVvr2vSp+tVGK5HF1V1CK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W24VVfc3;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F089E606A31F
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 16:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F089E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W24VVfc3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797353898; x=1828889898;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+ow+wc0nKvkLcl+3bdgGPNmJX5NbISJCVIsNLLW3yn0=;
  b=W24VVfc3GJ56yWsj8tSW9uromrtYebzs2fZkMcdUQkZR+FLzJA20mGi3
   dkF7HSgcLZ+C/dZ82+QXtKZFl9ebVpFhFX5kBcfwVfnjZkUwdA2FY787p
   veXOdFZS4mRdSGSDoLuhtM0uyOT5vWCipcUh/hpLBfPF2KTcPkJxefZJ0
   l82NSQXHHmz63jBEy9yho9FJjMvbRk9RzmDCkFaMyy09MMh6LOlh/zbze
   sN5oU41qjd9/s1AxI1zHQj7XW6QZNnCLNRpg6iOz8O92U2SGiNYUFsD11
   HFVLSK0tw32Dq4SN4ZV0mwEBVKAn/JepwPKfp2VZdHdyR0Ekj5c2yjzSh
   Q==;
X-CSE-ConnectionGUID: HF6zxpVFQ1+UK8NVsOG75g==
X-CSE-MsgGUID: eoBtCK2gQUWamdwqV1LmOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6420050"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6420050"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:58:17 -0800
X-CSE-ConnectionGUID: ReDZjmD6SbaeE54M2aVKpA==
X-CSE-MsgGUID: kxvSwdZMSgmAx3CnFxFTeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16991089"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa003.jf.intel.com with ESMTP; 15 Dec 2026 08:58:13 -0800
Date: Wed, 16 Dec 2026 00:45:26 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Chao Gao <chao.gao@intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
	kvm@vger.kernel.org, yilun.xu@intel.com, xiaoyao.li@intel.com,
	sohil.mehta@intel.com, adrian.hunter@intel.com,
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
	peter.fang@intel.com, baolu.lu@linux.intel.com,
	zhenzhong.duan@intel.com, artem.bityutskiy@linux.intel.com,
	nik.borisov@suse.com
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <ayFupvqZYLXwz3XE@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <ayE1xuBUUXGVYTTG@intel.com>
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
In-Reply-To: <ayE1xuBUUXGVYTTG@intel.com>

On Tue, Dec 15, 2026 at 08:42:46PM +0800, Chao Gao wrote:
> On Wed, Dec 02, 2026 at 12:43:28PM +0800, Xu Yilun wrote:
> >The TDX module uses PAMT to track some state for private pages. The
> >memory for the extensions needs PAMT backing because the TDX module
> >transitions it to private pages when accepting it.
> >
> >The Dynamic PAMT (DPAMT) feature allows saving memory by allocating
> >4KB-level PAMT dynamically. The kernel must install DPAMT before adding
> >any 4KB pages to the TDX module when DPAMT is enabled.
> 
> >Although the
> >memory for the extensions is tens of megabytes and the kernel allocates
> >it in a large chunk, the TDX module accepts it in the form of an HPA
> >array, which specifies each page at 4KB granularity. Thus, the memory
> >is subject to this requirement.
> 
> I think this part can be shorter. How about:

Yeah, in this phase I'd like to make the log shorter.

> 
>   The TDX module accepts the memory for the extensions as a list of
>   4KB pages, so the kernel must install DPAMT for each of them.

Good to me.

> 
> >However, TDX continues to struggle with large patchsets to enable new
> >features. Doing DPAMT maintenance for this new type of memory further
> >complicates the initial patchset. A parallel kernel change [1] gives
> >users the option to switch DPAMT on/off, which simplifies the initial
> >support for TDX module extensions (and other upcoming TDX features) by
> >starting without DPAMT.
> 
> We don't need to mention "TDX continues to struggle with ...". I believe
> it matters to Rick's DPAMT cmdline patch, not to this one. Just:
> 
>   Since DPAMT will be off by default [1], leave installing DPAMT for
>   this memory as future work to keep the initial support for the
>   extensions small.

Good to me.

> 
> >That said, don't worry about bisectability because the extensions can't
> >be enabled yet until some subsequent kernel change enables a feature
> >that uses them.
> 
> I don't see how this patch could break bisectability. I think this
> paragraph can be dropped.

No, Dave explicitly asked for the bisectability notes. I want to keep
it.

> 
> Apart from the changelog nits,
> 
> Reviewed-by: Chao Gao <chao.gao@intel.com>
