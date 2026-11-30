Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032831;
	b=B3QNF4hiRsveTnNf2zGKImdlU6Fb1PriqSHERlNT65lEYVCqk/ZYHF4ObGAOWL1Tc/aI
	 tNmVqzytnaEg9t9PJrey6q4ViCTsOH9WNt7dVorRslKXpK37tPz+J7wx/EvrPB1hffAEk
	 0N3pD8Zjq3mRSxTaX5bKRNdnvC1iNBMD4gWhXTT6bjLQb6qLN7Ek96T5vTrgBZ7CAn4l2
	 ulzikpj7rq0qI+5A3PFbzYjvtASkVK2OaIjYUmC7E1S9kPmm6mU2MYCRCX1N4BXpTRhSG
	 fbweunxS8haD5s3R4LDcLyWF5mFmlYfhfpeE/mJu1FXZhdHLDMJE82aA+rMXPdedmkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032831;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=oiDUMarOPbbPPbU+r8EEISjuJk8vXJYLRhXaIOGXqiI=;
	b=ZT0MeZeyAxIN/NimFFXyxgWF0RsVFTB2VSQsHyign4WdClNOqcIaJueqylhbflILA/Vs
	 diAKBvb6kFB2aQWl2WYaXz3FQCL1/KOhNnB44I87e+ewmdoGARIjeovS4L1IK6EtdiJ0U
	 LNpN99nuu6sCk7ZNQZXfMPd+7T8YvNRNf7bkvDNMnv3ncd9STyheDocOnoclHQqZh0m0B
	 5xJvHuYp2RWUgl1YWMU+riaWWyy+hwz97DefkcjwkHLIeTupq+0Ec9/llKrgF+NzkMGbU
	 Msl4av2UsRItWh8pnhmWU2WOeSWzMjwgLyiOo3lFdNeU+ddgKx2JMJIb0RDZBLQ65iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LRb2QPx2;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5564606A32F
	for <linux-coco@lists.linux.dev>; Mon, 30 Nov 2026 10:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5564606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LRb2QPx2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796032830; x=1827568830;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=oiDUMarOPbbPPbU+r8EEISjuJk8vXJYLRhXaIOGXqiI=;
  b=LRb2QPx2ff4PbVWo72kOkYrr/ERXvmntaj89F7oMmgjmT5cXLUGMt248
   BUz/ZHKcO+lV59nzxoIcete7XX59PJUmG3bKajMmrxqzajsOXgeZV+bGz
   7Sj53Jf+pvJ25LVkn1743PLB0vuAbbny416EbqDDh2yGeNfYjwitEErbz
   uoO+vUYNwCyR0vGLP/ruSHS2x+2lRzOz3lMQ6UF2XmrOeSgNIqe+k2Vca
   f0xnNbFRdqLOKR1Ow82j3ios4yeWl811ypVRlHiCEQSGE4koqv99gTsbg
   VpIj7l+W4+MtF/n9DIoi289NIx4U8mdRgVq69ykHzfgDdLv9E6wq/u71V
   w==;
X-CSE-ConnectionGUID: A07cdZGuS6ex1buSbCydrg==
X-CSE-MsgGUID: e2g1iK/PTUC5kw2vq5EXkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707452"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4707452"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:00:29 -0800
X-CSE-ConnectionGUID: g4UG3rWFS1mKYfzJ/cpEfQ==
X-CSE-MsgGUID: hmL0MuMDQc6sEHP6f7ZkuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12773175"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 02:00:25 -0800
Date: Mon, 30 Nov 2026 17:49:47 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"Hansen, Dave" <dave.hansen@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"Peng, Chao P" <chao.p.peng@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"Tian, Kevin" <kevin.tian@intel.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"Verma, Vishal L" <vishal.l.verma@intel.com>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"nicolinc@nvidia.com" <nicolinc@nvidia.com>,
	"Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"aik@amd.com" <aik@amd.com>
Subject: Re: [RFC PATCH 00/15] PCI/TSM: coco/tdx-guest: Implement TDX-Connect
 PCIe TDISP (phase2)
Message-ID: <aw1Guy+3v/J7bKL6@yilunxu-OptiPlex-7050>
References: <20260924041032.1096569-1-zhenzhong.duan@intel.com>
 <de1262f3-4097-4aa0-bcee-0dad05ec5538@intel.com>
 <8acf514600526e3a2b0af151b0fa8a7b7a779c81.camel@intel.com>
 <5b6837a8-f8bc-4e7f-8419-01853eecd531@intel.com>
 <244d504ddfefd2c2bfc17da62f71685dc8b4205c.camel@intel.com>
 <b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com>

> >>>> 4. TDX_PAGE_ALREADY_ACCEPTED is listed as the possible return code for
> >>>>    TDG.TDI.MMIO.ACCEPT while the description of TDG.TDI.MMIO.ACCEPT reads:
> >>>>
> >>>>      If the page is already MMIO_MAPPED, skip the page.
> >>>>
> >>>>    They conflict with each other and lead to confusion.
> >>>
> >>> I'd think if the page size is incorrect it should return
> >>> TDX_MMIO_ACCEPT_SIZE_MISMATCH. If it is already accepted it should return
> >>> TDX_PAGE_ALREADY_ACCEPTED. In the case of mismatched size but already
> >>> accepted
> >>> page, ideally it would return TDX_PAGE_ALREADY_ACCEPTED, but it would be ok
> >>> if
> >>> it returns TDX_MMIO_ACCEPT_SIZE_MISMATCH.
> >>
> >> For private memory accept, if the mapping is not accepted by the guest yet:
> >>
> >>  - when accept level > mapped level, SIZE_MISMATCH is returned so that guest
> >> can
> >>    try accepting at a lower level.
> >>
> >>    TDX_MMIO_ACCEPT_SIZE_MISMATCH is also returned for MMIO in such case. They
> >>    are consistent.
> >>
> >>  - when accept level < mapped level, EPT violation happens so that host can
> >>    demote the mapping.
> >>
> >>    There is no behavior defined for such case. But I think the reasonable
> >> option
> >>    is also to EPT violation to the host to request the host maps at lower
> >> level.
> >>    Forcing the guest to a higher level doesn't sound reasonable because the
> >>    guest might not want the whole range of 2M MMIO is accessible by the
> >> driver.
> >>
> >> Regarding ALREADY_ACCEPT, we need it for private memory because a successful
> >> acceptance of private memory will clear the content to 0. TDX module don't
> >> know
> >> the intent of the guest, so it makes sense to return an error code to tell
> >> guest
> >> the page is already accepted without clearing it. If guest wants to clear the
> >> page, it can do it itself.
> >>
> >> But for MMIO, there is no such clearing semantic. Skip on the already-accepted
> >> MMIO page and return success seems to have no problem. Besides, private memory
> >> accept is operating on a single (huge) page but the MMIO accept is operating
> >> on
> >> a range. Return ALREADY_ACCEPT would increase the complexity on the output to
> >> tell the current status but without any real benefit.
> > 
> > In the past discussion on private memory accept, someone made the point that re-
> > accepting memory should be fixed in the caller because it could be a weakness
> > used to attack the guest. If the kernel is confused, the host could zero memory
> > for the guest as part of some attack, or the new caller of accept could be
> > surprised by un-zeroed memory. This came up when the memory hot replug bug that
> > was eventually fixed in qemu partly to avoid allowing survival of re-accepting
> > memory in the guest. (and caught by the already accepted error code). We
> > discussed if the guest could handle the error by simply re-zeroing the memory
> > after a double accept. But then the debate was whether this would cover up bugs.
> > 
> > I think a similar case could be made for MMIO, which is probably the purpose of
> > this error? 
> 
> Re-accept of memory has the effect to reset the memory content 0. But re-accept
> of MMIO doesn't do any harm, as I see it.
> 
> > The guest could get confused about which MMIO address is mapped at a
> > particular GPA?
> 
> I'm not sure. Guest doesn't care the mapping between MMIO and GPA. The TSM and

I would not say "guest doesn't care the mapping ...", guest absolutely
cares whether a GPA is correctly mapped to the expected MMIO...

> secure firmware will help validate that the host VMM has mapped the GPA to the
> correct MMIO resource of the corresponding haredware device.  And MMIO cannot be

... and yes TDX module helps guest to make the validation via TDG.TDI.MMIO.ACCEPT

> converted between shared/private back and forth runtime. During the lifetime,
> guest kernel only needs to accept the private MMIO once after the device is
> locked and accepted.
> 
> > There must be some trusting intended as part of the operation or
> > why even have the MMIO accept in the guest in the first place.
> 
> We have two reasons:
> 1. the same for the page accept. Accepting the page/MMIO by the guest prevents
> host from mapping a new page/MMIO to the GPA without guest's awareness.
> 
> 2. TDX module will validate that the host maps the correct MMIO resource to the
> GPA.
> 
> > So I think if we don't need the error, why even need the MMIO accept call at
> > all? But we probably want both.
> 
> The ALREADY_ACCEPT error code and MMIO accept are two things. We care if the
> MMIO is accepted or not, but we don't care how many times the MMIO is accepted.

The definition of TDX_PAGE_ALREADY_ACCEPTED is still not 100% clear to
me, does it mean:

 1. A GPA is already accepted, regardless of where the GPA is mapped to.

Or

 2. A GPA is already accepted && the GPA-to-MMIO mapping is also correct.

If it is the later, seems good to drop the error.

But AI tells me the module code implements the former, that seems a problem
we can't ignore.

Thanks

> 
> > And I also don't see a major simplicity benefit to dropping error. What is the
> > savings?
> 
> It makes the guest code simpler that the guest doesn't need to implement the
> skipping itself.
