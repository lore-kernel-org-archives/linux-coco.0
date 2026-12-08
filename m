Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713330;
	b=nAXr3V7+ZiWCH/od4dRCZMY10uWNiIQrkc71oNYZeN611WW+X+sMULBR3vq01A6FgQZ4
	 PO6WKu+ZARGAWQO/zyn/9eMXL6729Y3llaYQhk48afpvvys2z/E54TZtNryncfcQ8VG5y
	 cUvIazvOybMqRxxdXUazYYoKhwSIdEQu1l4g6ZSObLeDUXfm/kMPkXtrsCR1vQoWAAZhc
	 HHXabyFly0UaEEWrbsnaE3oR0TgAtKBMt25ovIXisotCjH85+mporkHBUbdB0QkjpuaY7
	 NbfMlEyrVu66hPLCG0ZrfKxe+XceBpA7Z8zYeUl0yV0LeVJjR/DcPbdDiw91YXfwXuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713330;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=R6Q7bIVKbzBGU3tQIAlroxzFIZ58kHPpjAejZTj/Ruc=;
	b=B+AFuvsCjq5X9lBYT/jPu10q33DlN4+eC85D5uGAf1VALkFbT04XRXqGmLUL301udS+S
	 VUpLL5XhnjvyEpuhHMVJk+fAdc+ftC6izpAQoQcUdnG8Eck5sFiNOUZhGOTXV/ympZPoh
	 rux+OV2n/0jKrsEv+Usk1OS3Gt6G7qf4v/8Y+5LBOeeJ5uRaeXEikhX79HJ+NJxjiW8d0
	 +H73l3rVzkVXlF5vtgzZC/dATsF+XxNpbxvywgdAmw5hLw+yg9db6uWd7TfwHxLhG7lFG
	 QzV204h3WwR+t8qS3Fnd9GtTfoGvU3TF0rXG82H9wgrPXdPPdob+LzI5pmK7YG84cjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cpMRNOg/";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAAF606A31D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 07:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpMRNOg/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796713330; x=1828249330;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=R6Q7bIVKbzBGU3tQIAlroxzFIZ58kHPpjAejZTj/Ruc=;
  b=cpMRNOg/pITqW+m8NwCF0Af75Bsd3Z+md28YqIZv72ZspcMyg4XdpTUr
   EUDLVVN8Q5oHLA/f/eKWfOcK1SlxcVo9OCpisPINmyV9S3d/JjmZdsiK2
   cNb7EgoScmbufXpXu8ck5uoyKCkYGzI1xNgSez3B0V6vTd5R+okJO/A9E
   5cGvolsMtdmf+bC2WqaS5Mr+zFovEaOpfNDzS7LEbtG6cEblDPnEY14+u
   SPnk7GfvPMUCwOxG/aX/1TBlzSkH6IVODsQGJ4eJwHiwFgEkrZlidPGNJ
   stpRIG2UHme6n6U+SDo8qSN+rbENgR5FafoRy04PIw6cf6Z8QGqqfEsI8
   A==;
X-CSE-ConnectionGUID: BXYsVZ8VQ5WnsVN1fAi9FQ==
X-CSE-MsgGUID: VCMV3t4rQ6aBTbOgPwlRUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5666184"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5666184"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:02:09 -0800
X-CSE-ConnectionGUID: 38+AwZMfT+WSB7QUD9W1Vw==
X-CSE-MsgGUID: oix1H2ScSXK5Nzr+nRoU8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14918769"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:02:04 -0800
Message-ID: <ab006501-2991-4eef-b7ca-6c7ca30ff1e2@intel.com>
Date: Tue, 8 Dec 2026 15:02:02 +0800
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
Subject: Re: [RFC PATCH 00/15] PCI/TSM: coco/tdx-guest: Implement TDX-Connect
 PCIe TDISP (phase2)
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "x86@kernel.org"
 <x86@kernel.org>
Cc: "Hansen, Dave" <dave.hansen@intel.com>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
 "mingo@redhat.com" <mingo@redhat.com>, "Peng, Chao P"
 <chao.p.peng@intel.com>, "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "Tian, Kevin" <kevin.tian@intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
 "Verma, Vishal L" <vishal.l.verma@intel.com>, "hpa@zytor.com"
 <hpa@zytor.com>, "tglx@kernel.org" <tglx@kernel.org>,
 "nicolinc@nvidia.com" <nicolinc@nvidia.com>, "bp@alien8.de" <bp@alien8.de>,
 "Gao, Chao" <chao.gao@intel.com>, "aik@amd.com" <aik@amd.com>,
 "yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>
References: <20260924041032.1096569-1-zhenzhong.duan@intel.com>
 <de1262f3-4097-4aa0-bcee-0dad05ec5538@intel.com>
 <8acf514600526e3a2b0af151b0fa8a7b7a779c81.camel@intel.com>
 <5b6837a8-f8bc-4e7f-8419-01853eecd531@intel.com>
 <244d504ddfefd2c2bfc17da62f71685dc8b4205c.camel@intel.com>
 <b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com>
 <60b6b60059c2027752d416243eeafad6955215dc.camel@intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <60b6b60059c2027752d416243eeafad6955215dc.camel@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/1/2026 6:00 AM, Edgecombe, Rick P wrote:
>>> In the past discussion on private memory accept, someone made the point that
>>> re- accepting memory should be fixed in the caller because it could be a
>>> weakness used to attack the guest. If the kernel is confused, the host could
>>> zero memory for the guest as part of some attack, or the new caller of
>>> accept could be surprised by un-zeroed memory. This came up when the memory
>>> hot replug bug that was eventually fixed in qemu partly to avoid allowing
>>> survival of re-accepting memory in the guest. (and caught by the already
>>> accepted error code). We discussed if the guest could handle the error by
>>> simply re-zeroing the memory after a double accept. But then the debate was
>>> whether this would cover up bugs.
>>>
>>> I think a similar case could be made for MMIO, which is probably the purpose
>>> of this error? 
>> Re-accept of memory has the effect to reset the memory content 0. But re-
>> accept of MMIO doesn't do any harm, as I see it.
> Re-accept normal memory error could then just zero the memory on re-accept. I
> raised this as a possibility, but there were security concerns IIRC. Either the
> first user or second gets surprised with the host in control.
> 
>>> The guest could get confused about which MMIO address is mapped at a
>>> particular GPA?
>> I'm not sure. Guest doesn't care the mapping between MMIO and GPA. The TSM and
>> secure firmware will help validate that the host VMM has mapped the GPA to the
>> correct MMIO resource of the corresponding haredware device.  And MMIO cannot
>> be converted between shared/private back and forth runtime. During the
>> lifetime, guest kernel only needs to accept the private MMIO once after the
>> device is locked and accepted.
> We would need the host to not be able to zap the MMIO PTE and map something else
> there.

It looks we cannot prevent host from doing this. But if host does do it, the new
mapping is not accepted and it will cause ept violation to host I think. This
won't bypass the guest.

Let's continue the discussion.

I think the original problem is TDX Connect ABI lists TDX_PAGE_ALREADY_ACCEPTED
as one of the possible return code for TDG.TDI.MMIO.ACCEPT, which conflicts with
the statement "If the page is already MMIO_MAPPED, skip the page". And from the
reading of the src code of TDX module, TDX_PAGE_ALREADY_ACCEPTED is actually
returned for the case where guest is accepting a 4K MMIO page while the page is
already mapped at higher level. Considering current TDX Connect architecture
only supports 4K MMIO mapping and such "accepting 4K while mapped at 2M" case
cannot happen, I think my proposal to remove the TDX_PAGE_ALREADY_ACCEPTED error
code for such impossible case sounds reasonable. Does anyone disagree on it?

Then I think you are concerning another topic, which is should TDX module return
TDX_PAGE_ALREADY_ACCEPTED when guest accepts a 4K MMIO page while the page is
already accepted instead of TDX module skips it internally.

IMO, there is no implication like zeroing the content for memory accept,
re-accepting a MMIO page has no security concern. Guest will just treat
TDX_PAGE_ALREADY_ACCEPTED error code for MMIO as success and continue to the
next page. This is just 'guest skip' vs 'TDX module skip'. I think by making TDX
module skip, we can have simpler guest code.
