Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589547;
	b=EddoroMd9R2p95fGsWuUAHIqjjIn2VoUKh0ffYeHIDGsa0Dx+3QPKNqhFnQj2Uk2KlNX
	 DGMDr7VL+HtqN3ADlLfb/zBZU9VwkVKC9YB6PryPZDTM2Oh/SFjbiqHR8I3YMQUgEv32I
	 Ww6QBJPAYv0dlSfVhBAup/PQRLjUr8Xy4swxFY8meMogsNzasiynvwYhNyiKE/baMHwkK
	 hhgLGpygc3cKwvMYT1Xlb+hJbObUkXQixI0ZcXWA27rx87k86UhRBtrA62iGAhncj9lFi
	 FOfns62epEeXQL6IEmebA4d1DF9ZP6gDFpdQqfMC7s6FsEKNcRCTL+5L/NkM7d7tSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589547;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cHDQIO3EwOJu+nfjkcXBeVvPP+Jz61sgelksTC/TJZQ=;
	b=DDKjHundutTm9fscW1GhwhunqmLucVmy72qvhoq++zJvxllCP7r8xtTiTQAOzXtWkHo3
	 Ddv3SOTzUPORojyCW/ZfnS/6X/kLim/zAwhCwQ3m9Lt+llWCu+X8YrFUbIs5h9eHW8USu
	 vLdKlTAwK27MKyUePJZaqbKR8OFaRxnlulAYz1MYq7LG03gKOfGVt3K6HcMkVZRTp/0mK
	 rKfrAOl9ulCQ7KIqMtOp1wLNfYBdWQiGN+1+NorNwe9hSv2kmNBSV/y1DW12e9wa1Agy0
	 Mc03QLL7ZzIvD30xCPEtwnoFm6qvn36DrL/Okhaj2SOv8c2CSyo6S5fZfEbCmcgq+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B7WzNUso;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D79606A32E
	for <linux-coco@lists.linux.dev>; Fri, 18 Dec 2026 10:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D79606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B7WzNUso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797589546; x=1829125546;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cHDQIO3EwOJu+nfjkcXBeVvPP+Jz61sgelksTC/TJZQ=;
  b=B7WzNUsoDGNzPmEBB5XlZGhZ+JofUBSj4I7/Vh3HxpiHXBX/dZemd1SN
   gF++P67KH7E7CW9Gw8BK4DBQeotgn6g+rlN9Dn0619mkXszyAtAM8Gfie
   UBs9ri+83X+ag6Z8TI9YFX+x9lLOcUJkLRFw042MOEnjpz8SMDUtw7bxB
   ZV/W87N1ukXep1nJ2fOZu08ljugIOCXInhm92nEBcOqP5P1ikw0tthGSd
   AnCafMcHhEZLqfARVpTdFPopX1YuJoTwYg0oY0yd2nCn033hqLyBhnBzD
   SQRN+2gCzeLB3J8Z8cmze5b/JUJnIxUV7l+htSiGJo4DPY6+rPo41h9sT
   g==;
X-CSE-ConnectionGUID: wd22VBEgRr6CxuVCDuxBsw==
X-CSE-MsgGUID: kQR1egvbQs+FCRIN3D5rYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6761471"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6761471"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:25:46 -0800
X-CSE-ConnectionGUID: LZyqWD9ZQNeEy9lA8/JM+w==
X-CSE-MsgGUID: ikYogyoCSU27jdsld4vIkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17984016"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa004.fm.intel.com with ESMTP; 18 Dec 2026 02:25:22 -0800
Date: Fri, 18 Dec 2026 18:12:13 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Hansen, Dave" <dave.hansen@intel.com>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>,
	"Hunter, Adrian" <adrian.hunter@intel.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "Xu, Yilun" <yilun.xu@intel.com>,
	"artem.bityutskiy@linux.intel.com" <artem.bityutskiy@linux.intel.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>,
	"Mehta, Sohil" <sohil.mehta@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Maloor, Kishen" <kishen.maloor@intel.com>
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <ayUG/eQMHYZ4i5HQ@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>
 <ayOvFD6WGHvsjFMH@yilunxu-OptiPlex-7050>
 <44e37a60-3bee-4411-a097-3baf60e81ed7@intel.com>
 <ayTgn9RSsZr70OHT@yilunxu-OptiPlex-7050>
 <CO1PR11MB4835384A9A76DED2E7C05BB88C5C2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835384A9A76DED2E7C05BB88C5C2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Fri, Dec 18, 2026 at 08:22:12AM +0000, Tian, Kevin wrote:
> > From: Xu Yilun <yilun.xu@linux.intel.com>
> > Sent: Friday, December 18, 2026 3:29 PM
> > 
> > OK, how about I add an Documentation patch in the end:
> > 
> > ----8<----
> > -Dynamic PAMT is an add-on feature that allows a VMM to dynamically
> > +Dynamic PAMT is an optional feature that allows a VMM to dynamically
> >  allocate the part of the PAMT which tracks 4KB pages. This reduces the
> > -amount of memory that TDX consumes while TDs are not in use.
> > +amount of memory that TDX consumes while TDs or some add-on features
> > are
> > +not in use.
> 
> what is the difference between 'optional' and 'add-on'?

I see. They are still confused with each other.

> 
> Can we say "TDX module extension features" to represent what add-on
> features imply in this series,

I haven't used "TDX module extension features" across this series. I
think add-on is generally understandable? And some features require
memory but are not backed by the extensions. DPAMT also benifits them.

> then "Dynamic PAMT is a feature that allows..."?

This is good. With this change, I assume it is clear to call others
add-on features, is it?
> 
> 
