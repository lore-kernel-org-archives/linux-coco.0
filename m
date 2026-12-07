Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652812;
	b=j3mP8Wu//6allAj1z/r0s7N1HafXFnz3vJKLw80FcE7MBXwIQc87mUDnz/+sPJjfRjlU
	 BrihzZ2EIAwznJKCC1qyt/6KpoCzf9GJ1ubWoe4tYn2G1qNiikiCxT8vJ0+dPkeIQgUct
	 2/5gcgI++z5MwOQEBfvONX8qQY5fkUc9PbYqrcXMHQiLJ6PDWaTACFBb+ztaLN9ueadNJ
	 Yud9BaX83O0XPe8RxDlyE2kJ4fvYykbVqWE1q7nY22j3BoGVN8btMpgZCJx6/mLLf6Xnv
	 0ftgeHxeWsdvqHWSjrMbZfDL67BdERdg9b5T5ztpkTAWM0z9me8lGg0JUoks68aWdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Os4i1u5cnTK6V43zTRt/aJ+or6cMNYIVWO0QsW0tMRQ=;
	b=0d5g8N8bQgXuwrckMSownuq4Rl8IxxOFDnK1ZVqggL79sb1h/65bOSoTFXaCmB8vRty2
	 7FFQfe/3DzyE6wMDxNH8ExwNel1P0JeCWyh14Il91co4Ag9WyjkJaJ8GCC4RYPUJjKmL0
	 em15I06Iyq+PVeA/xDT/sjhMfJQIMm5dJIlN++88EUr0h0VtfE7yYOzt1KsVF2K6Js1OB
	 M2hhG8gP37vQI3piE2WetytjBPMcHYTaCSplQX7yooVlalCjGI2w7PuWraELubkzyKxw0
	 SuOCo9Itw4LyoGpUD7q3i1t7WocT0b09DrNdnEjnEREWXD04VNmmEl02JoaiK1sWLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IB3FqBXF;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8FD606A31D
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 14:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IB3FqBXF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796652811; x=1828188811;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Os4i1u5cnTK6V43zTRt/aJ+or6cMNYIVWO0QsW0tMRQ=;
  b=IB3FqBXFSo7hu1Yiet5pBUgeQYTGoxKtYpAntJj9gwREwc4l95HwIr7B
   Nm4dL96zWQWZrbTvkVDt04jIocRnqdkRYYtKRMmwc/0u2KobRo2fbmBw2
   GCsDPOPs9oSByE9hQ3ayWPd1w4K9qZwfgJA/cQMoqoaXL/y6HLNxTHPpn
   loqZ8QQ6pmvCrBR1hrv16+r71ysLYIKR64Scx6oTkPLyOxf39xHnbJfTE
   F2PeIYAupITY3Y/ZOL18Fl+lOJov4DRJu6fXsyWn/r1p6f5ohvpDcbxf0
   dFGruMnXz2Gy8J4u1SQqOLC5K/DeeLs06/fLxqqdyn1JJvtejTuxTvfzF
   Q==;
X-CSE-ConnectionGUID: oGU8sFCaSgmNB6I0ZPgUFQ==
X-CSE-MsgGUID: InlYQOyNTEi4RS3PGOjdEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5476316"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5476316"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:13:30 -0800
X-CSE-ConnectionGUID: qh+QL41yQGCcqzRyPQKefw==
X-CSE-MsgGUID: dqeHOwF6RFGUxVHgTZyfcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15303590"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa010.fm.intel.com with ESMTP; 07 Dec 2026 06:13:26 -0800
Date: Mon, 7 Dec 2026 22:01:47 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Yao, Jiewen" <jiewen.yao@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"Tian, Kevin" <kevin.tian@intel.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"aik@amd.com" <aik@amd.com>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <axa8SzC8EWPgiQJT@yilunxu-OptiPlex-7050>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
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
In-Reply-To: <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>

On Fri, Dec 04, 2026 at 06:10:37PM +0000, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
> 
> I was initially pretty excited about this, for the reason of getting to skip
> adding KVM support for each new type of data that needs to be shuffled to
> userspace. But I've started to wonder if it actually makes sense once you apply
> it to the specific cases.
> 
> > Some ideas:
> > ==========
> > - Option 1:
> > 
> >  - An lightweight virtio-mmio like device, enumerated by ACPI or Device tree.
> >    It supports all "guest requests" that GHCI/GHCB now has: Each vCPU can
> > issue
> >    guest requests in parallel via its shared page.
> >  - Concerns:
> >    - The definition of the device is vague, the architectures decides which
> >      requests go through it. No clear definition.
> >    - To mimic the nature of vmcalls which executes on per vCPU basis. A
> >      device should have per vCPU interfaces, seems weird.
> 
> The nice thing about this is we could put all future GHCI calls that go to
> userspace in it too. However, what goes to userspace and what is handled within
> KVM is a KVM specific detail.

Yes, it is a KVM detail. It is not reasonable for guest to choose
between MMIO and vmcalls based on whether KVM exits to userspace.

Instead I think we should get some widely acceptable consensus that
which features are good to be the CPU features and which can be the
device features. The CPU features go through vmcalls because it executes
like instructions whose behavior is driven by opcode & register states,
and they execute per vCPU. The device features go through MMIO/PIO,
whose behavior is bound to the position (GPA, or Bar offset), which are
global platform resources. The boundary is not absolute but we can scope
something generally reasonable based on existing x86/ARM or other
computer architectures.

CPUID/MSR read are definitely CPU features. TDISP state transition is
clearly a device feature. VM scoped Quoting is questionable to me, but
at least it doesn't benefit much to allow every vCPU execute the quoting
in parallel.

> Where as GHCI is supposed to be a cross-VMM
> interface.

Since the secure firmware is controlling all aspects of a secure system,
it has the responsibility to conform to a reasonable architecure. Implementing
everything as vCPU instructions may work, but seems not aligned with
general architectures that KVM supports: KVM handles limited CPU features and
passes through various device features in userspace.
