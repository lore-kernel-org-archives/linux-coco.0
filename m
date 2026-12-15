Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346133;
	b=qkZPC9XvKJgTjvvIwOH7uJGPpVs/Kj2K3Udxb10PqkgdTUaZva3Y8akKs/6UUEOjBwqN
	 NcJuu7ked90S9FiDu++/8yPxtyt1oqyqTuPLksIALVb4xlqTsf+rJr6Gsel8LJW39ZmM5
	 j6emv1TdFL4FKkWmaeWjS8Tbtra8pdtABRRniL9Q8J9mycXKoNtnLByzaFfF/lpoYZOx6
	 fG0SJjll7lzuaPqaBfW2DFbo94CHD4KNksx/hEiupcJOkWs0eZHRDnT9BnNU9I/o5ozgn
	 RxjDnKcJa6kEQ4bUF1Hy92ORpC5w3wQ65kRX6RCH70ZDykj7TKQJpVnUn28pJmvT8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346133;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TKbYsFSS8PDYQK7mGti+th6jyRYx8u1fdOazAOfxMD0=;
	b=0ItxIADNh0aRhT3NAfcBctsUMkKg5SR2h9V0xWBwze3XkXgf66VcW5Jmsib/SnT7m4iY
	 QPgof3jYspf4/0zhtr9rLWW/s+Rtu93vcdLiV0pzZi85rjhEFP1CR8iCMLYnU2Vih3xop
	 JUNeHWaY9PjxIs1htVRXiI6GushjEAoY4aMWosJgA0AjzyC9J1/qlA4FGmTu9j6PFtfBV
	 fcwNDYbixJs5uRnlzJW0B4KkGXGexbiV0F1fSOf4YDQWUgMHupWLxu1AZXvZ6MnJdBrgf
	 fhisqPFfUn9g2djB3ohfV+y+9NE4MzXWwzI0FVTm3s5AGyR+9aM1Y3Nc8X0pQQ1gQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hx78PJ4P;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D649606A31D
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 14:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D649606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hx78PJ4P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797346132; x=1828882132;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TKbYsFSS8PDYQK7mGti+th6jyRYx8u1fdOazAOfxMD0=;
  b=hx78PJ4PeoCSZvFop9UqneYvICujKdHpRhGErmJhSiy5VUkAVfhudZWv
   USXa65lZ6s/8a7It+l8bIJypXWScsfC1cmZ8ZP1ZGrGMEioGPX8psRMVM
   AdPJr5pm4nhGXwb9wSh5pQVmNqwq7tvvRbMVft6cEZJUugq7YFMJJQc63
   +n8vF3O8AKSHPbXWxFsxF24BBjkXn9TiqvYld/ayr6RVYJqTjlj+8HJfT
   TJtLc8yWPpwBeKLMYa7VrD6AqAjwSKKCgu+/XGD9quZUIsiu2RK0ies0w
   M8apDGDon1a+R6WVKqmzcl/ICAD7mcExybZNAcIHw01YXe5LbUeqIQJjn
   Q==;
X-CSE-ConnectionGUID: /GFhsqY2TlWlDAJm3mBOKg==
X-CSE-MsgGUID: wBAKoeHKThm+P5q7ZNeRHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6307481"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6307481"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:46:56 -0800
X-CSE-ConnectionGUID: CP39ZnvTR/6B8ZRrcwPH0g==
X-CSE-MsgGUID: Q7ssU6QmR5W3OgCSCaf4og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17521462"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 06:46:51 -0800
Date: Tue, 15 Dec 2026 22:34:05 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"Mehta, Sohil" <sohil.mehta@intel.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"Maloor, Kishen" <kishen.maloor@intel.com>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <ayFP3SZ2LHQlWmIY@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
 <axpJJm3BxXQGbWhD@intel.com>
 <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
 <ayB_cbexLHjCvL23@intel.com>
 <ayEIwXWWTfjVweLx@yilunxu-OptiPlex-7050>
 <ayEY-v6AV-wcQLSi@intel.com>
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
In-Reply-To: <ayEY-v6AV-wcQLSi@intel.com>

On Tue, Dec 15, 2026 at 02:39:54AM -0800, Peter Fang wrote:
> On Tue, Dec 15, 2026 at 05:30:41PM +0800, Xu Yilun wrote:
> > On Mon, Dec 14, 2026 at 03:44:49PM -0800, Peter Fang wrote:
> > > On Mon, Dec 14, 2026 at 05:17:54PM +0800, Xu Yilun wrote:
> > > > > 
> > > > > I think the shape would look something like:
> > > > > 
> > > > > static __init int init_tdx_module(void)
> > > > > {
> > > > >         int ret;
> > > > > 
> > > > >         ret = get_tdx_sys_info(&tdx_sysinfo);
> > > > >         if (ret)
> > > > >                 return ret;
> > > > > 
> > > > >         ...
> > > > > 
> > > > >         ret = init_tdx_module_extensions();
> > > > >         if (ret)
> > > > >                 goto err_reset_pamts;
> > > > > 
> > > > >         get_tdx_sys_info_quote(&tdx_sysinfo.quote);
> > > > > 
> > > > >         pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));
> > > > > 
> > > > > out_put_tdxmem:
> > > > >         ...
> > > > > }
> > > > > 
> > > > > I feel a tad uneasy about this because it leaks a bit of extension
> > > > > details into the main init flow.
> > > > 
> > > > If we don't do that, then we need to expose a dedicated kAPI just like
> > > > what tdx_quoting_enabled() is doing.
> > > > 
> > > > We need to explain why a dedicated kAPI is needed, punting the timing
> > > > concern to KVM is not a good one. One reason in my mind is to avoid
> > > > misreading the optional metadata (and get 0) when it is not supported,
> > > > The reason sounds weak to me, more over it requires all following new
> > > > features (e.g. Trusted I/O) work that way.
> > > > 
> > > > So I lean to let the TDX core cache the metadata.
> > > 
> > > Yeah I don't disagree. Just expressing my concerns. I haven't thought of
> > > a better pattern yet. So not burdening KVM with yet another kAPI sounds
> > > good to me.
> > > 
> > > > 
> > > > > The lack of "ret =" is intentional to
> > > > > cover modules that don't support quoting.
> > > > 
> > > > But it escapes the case where the module supports quoting but doesn't
> > > > implement the quoting metadata right, which is cared by all other
> > > > metadata reading.
> > > 
> > > Isn't that a TDX module bug though? Does the kernel need to handle it?
> > 
> > The kernel is already doing it that way for all other metadata, so I
> > think if you want a different way, you need justification.
> 
> Oh did you mean in init_tdx_module():
> 
>         if (tdx_supports_quoting()) {
>             ret = get_tdx_sys_info_quote(&tdx_sysinfo.quote);
>             if (ret)
>                 goto err_reset_pamts;
>         }
> 
> And this follows existing patterns?

I'm good to it.
