Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327146;
	b=47eMQ941nj7G8wDz3O8ck8a7GTXNFySofngU81nUUJWvfqVu+/Sllbu1qUygQXjB+DPs
	 +/WPye/yqlKPNHhAes+0XppaUEOt/oja3dWd/A/s612yzSvKgt3Qt9t21wxI0WI3ZSkcM
	 v80lGJnmDGpdxelVKnBCzksdPrFmb3zKCUUncPiwS0xohxBu9xNDPmcj5VrHkcNSa+ZjA
	 RQ8OtWRM99tVajg/rFTtV5vmC5U1UdncpfdVw3ordIy82fMVh9G5bvDiWxAo+ROXa9NIl
	 TAy/fFIAM/Xf49LWK6PBcNQ9oRyN5T2it2Ylmi1kslV+goV8jsFXlTe4ssJVh2QDTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327146;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UUyEbeBW2J+2EnuQiFDpZCAjTU839mS4adzWKNlNtQg=;
	b=beeqAcAACFmH3RiNGAYeZT3mhKmBYkV9dUc5+adJ7OS8rhamiJt3X9eiRkP6Gy2wyD5T
	 XP49jSvoGJa5Wog+3G9WSQHMyCN/KNEW/nPdk8ZkW++XOX02ACGCCSnOUaHwVOVObcE4S
	 qX80Eine+VEbNWJHhBpCxM8dNg8/AEBl60eumw5RdCed4kmp8UfFGs4MP6nFkvPSy0ABH
	 WaqIzVvNtW7y0x6dZzAdpdkzu1c5mAuQA88qJL+kvFefjRveZYy9jviP66++c4PAv7Rgb
	 MpUZD/PtyhtE1Ov8St2bx17OQ08O4BL72flej889V/VN/IyaMaPVSbkfamweOptjcww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NBPNf9u9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D30606A31D
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 09:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NBPNf9u9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797327146; x=1828863146;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UUyEbeBW2J+2EnuQiFDpZCAjTU839mS4adzWKNlNtQg=;
  b=NBPNf9u9494Z0+qC+2ZrMfLl9NYZotz1UsnwkIT3el+FJIcEP05JUTs/
   ZJo3e/Mdiix6R+RgWxDRLFO59wupQA3hyYpKx4lVPhlrM3HX4fReB4yOZ
   PUJHMVtR5WuGJrO7XE7Yzwl3bb62ZXXtdVZi5L3RZxVWprY69/9tCWtY/
   5uure7j+AjYLkOOusliCk1RwFsAhFfjUjONXNSutA4+2/gYkDEppfmUN7
   YC6NrgPYSfTP3Z8npoyYYCHDBuRXUhDheVEus8+5kSzLW/ihbCgL3ugoU
   mtpy5rzMLHAfr3lZ5LXcFNQXN0tTh20AePvHGLY8oldN+KYEvOnCSmWGn
   Q==;
X-CSE-ConnectionGUID: W75aQ1LKRE+NzMILjp93Mw==
X-CSE-MsgGUID: 3zPhsYvkQIycFrRQVKS8Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6270352"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6270352"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:32:25 -0800
X-CSE-ConnectionGUID: 2HvRkl71Tcu8Ufw8sf/cvg==
X-CSE-MsgGUID: 8kJAA6whRjud+b7AQM1CYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17154854"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 01:32:19 -0800
Date: Tue, 15 Dec 2026 17:19:35 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <ayEGJ8aFRxekTJ3h@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
 <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
 <ayB88djf7jh5hnp8@intel.com>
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
In-Reply-To: <ayB88djf7jh5hnp8@intel.com>

On Mon, Dec 14, 2026 at 03:34:09PM -0800, Peter Fang wrote:
> On Mon, Dec 14, 2026 at 04:04:52PM +0800, Xu Yilun wrote:
> > On Thu, Dec 10, 2026 at 07:26:57PM -0800, Peter Fang wrote:
> > > On Fri, Dec 11, 2026 at 12:26:07AM +0800, Xu Yilun wrote:
> > > > > > 
> > > > > > Why does the TDX module expect the host to provide the session_id, and
> > > > > > given that the host just picks an arbitrary value and frees it anyway,
> > > > > > what's the point of needing/choosing the argument?
> > > > > 
> > > > > My mental model is that sessions are a global resource in the TDX
> > > > > module, and the session ID points to a slot inside the module. We
> > > > > actually discussed having the module allocate states internally or
> > > > > having the guest provide state pages in the TDG thread [1]. But now we
> > > > > are returning to the host-based approach so the kernel does the session
> > > > > allocation. In theory you could have more than one session per TD but
> > > > > it's not a common case.
> > > > 
> > > > The changelog says the kernel only allow one Quote request per TD at a
> > > > time. So I'm wondering if we really need a dedicate ida to manage the
> > > > session_id. Why not leverage some existing TD identifier? kvm_tdx->hkid?
> > > 
> > > Hmm... That was an effort to protect the uABI so that a greedy TD
> > > wouldn't be able to make other TDs wait. For example a userspace VMM
> > > could in theory flood the kernel with quoting ioctls (even if there is
> > > no guest vCPU asking for a quote). So to me it feels more like an
> > > implementation choice. Using kvm_tdx->hkid (or any per-TD identifier) is
> > > an interesting idea. I think the tradeoff is that it puts a new
> > > restriction in the quoting architecture.
> > 
> > No, I'm not suggesting any TDX module change right now. I'm just asking
> > the possibility of removing the session_id IDA management to reduce LOC,
> > e.g.:
> > 
> > 	/* Explain why use hkid for session_id arg, if feasible */
> > 	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
> > 				 gq.report_size, quote_pages, gq.quote_buf_size,
> > 				 &quote_size, &cmd->hw_error);
> 
> Oh I see. So how do you propose we map kvm_tdx->hkid to
> [0, NUM_SESSIONS - 1]? The module doesn't always provide as many
> sessions as the total number of available hkids. There can be more hkids
> than the number of CPUs (the oversubscription case).

But from your description, we are not expected to play well with
oversubscription, is it?

And from your latest reply:

 1. TDX supported sessions < num_pcpu		=> -EIO
 2. TDX supported sessions == num_pcpu < num_vm	=> -EBUSY

Do we really have to make so many policies? I actually don't think
userspace can understand what they mean. Can't it just be simple:

   TDX supported sessions < num_vm		=> failure

> 
> > 
> > > But there is no hard security
> > > requirement for a TD to only get one quote at a time (even though it's a
> > > common design choice).
> > 
> > The kernel doesn't have to retain the same flexibility as the module
> > provides. If per-TD quoting is what we want and the fw ABI doesn't stop
> > us from doing that , we can implement our code that way, is it?
> 
> Same question as above.
