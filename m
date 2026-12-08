Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706474;
	b=q/kdBM0sh3rOFUUD2z0uWfl4fLVFxmclFjRlw5RRR4fzuU5QL8g/GDbdXo4Mgs981o5I
	 qchtUTDrtJcWPwo0UDjAtb3hlRCWEyHu2BzQu+2n8FrI33Y6ZJyR96Xk5fcNWYPTve0GF
	 m7IjwRvg/J4EwOzdnWET4ndFt2TEUjumh6O61662hKko/ScS/LlXHZo3VH4n+y/topYAA
	 ZzXSVkPUvca1wzDqiBLZ3qFMr6LSzTakBkU4Wjfk6RXZz4WX3+k2C8AsB1mGvBMvsi09a
	 +mEbHCtPlvXg6t1+2gxnU6NVkRQuOTmFabSSYMWHXnb74RbmFxR5JFHqWXt5J5UrzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r9I9U8O9jtJlAilOHmtrVral/QnGoBxuPbP12roPULc=;
	b=huKLvigz5HO3xQDTajlAg9LYj/W8Q2BuCzulnafQS+s+RDJDYk8Zcm2xKmERkCCicci+
	 EenBCjmH2tb+FfA9RZ0yZJBZndM3pBluJUWqtxdNdrtIFwy3lsqQ1bVI35WE8ZL2pjokB
	 IqDTaRM/EKdp1lwAsRVmYFU0g847aKz+UdAozACKpRxc7GzHr2UU21eJJoo7Xb+SbDRJd
	 6xd3uJsyWyHifnYx1f/T4qgsPMFYEwTs++jiKl1A9/JOOQnngAXcdqMm1Iq23x7GMXs8p
	 tzzaJB1Ofi/0NjHqKDjKkYX514yphGtRt3uMPcVwm7nK342syCWt2uAYelojfmJLhZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cC0LzbrU;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B9B606A31D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 05:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cC0LzbrU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796706474; x=1828242474;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=r9I9U8O9jtJlAilOHmtrVral/QnGoBxuPbP12roPULc=;
  b=cC0LzbrUUVcmiNhus60QYiU/4f6oJ7qToc5PUNw5UH9Oi2w8u86MkUlf
   Q4XHD/UN1uzstSTH2WrqDYMiX1zepKXaK6DMWXOQ7yB3SsXHuUzamm8nt
   kKKMIs9GehJhIn+IRxYuwtI0BELCO0MPXalFPiy4CdC6UUPc/HSmMicMo
   hpH4+PpmW7iNzyQAbSMNKaH3SfinRj7hdZxMmKCiH07iTuqkNsZZ1DKqn
   AN6RD0JjOWs/7pYTJPlC81+rz1acaCM3qlPRxB8hwWOBzWAbWxeoygBpc
   Jj5q4to22mdBF9o9vpZpVHtqGL/d52uvo4jg5VEtpkVgrMlU86f0hma9q
   Q==;
X-CSE-ConnectionGUID: 0mr7HO2CQzS5riuRgE54MA==
X-CSE-MsgGUID: EQIF7qexQKeIzMZv6OisLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5562241"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5562241"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:07:53 -0800
X-CSE-ConnectionGUID: rI2zR4ePQlG+WL0qbHAekA==
X-CSE-MsgGUID: eg5pc26ITBa5VGmaVgYKSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15186863"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:07:49 -0800
Message-ID: <da1c8988-052f-4ab1-91cd-6e466114dec5@intel.com>
Date: Tue, 8 Dec 2026 13:07:46 +0800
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
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
To: Xu Yilun <yilun.xu@linux.intel.com>, "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "Yao, Jiewen" <jiewen.yao@intel.com>,
 "Reshetova, Elena" <elena.reshetova@intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
 "Xu, Yilun" <yilun.xu@intel.com>, "pbonzini@redhat.com"
 <pbonzini@redhat.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
 "Fang, Peter" <peter.fang@intel.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao"
 <chao.gao@intel.com>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "aik@amd.com" <aik@amd.com>,
 "x86@kernel.org" <x86@kernel.org>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <ac8a2fc285baeff816d2bd72aa4eeb84e6103a54.camel@intel.com>
 <CO1PR11MB4835925ACBDA84AE646D0F068C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axeC/dosR0vBUjXR@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <axeC/dosR0vBUjXR@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/8/2026 12:09 PM, Xu Yilun wrote:
>>>> Some ideas:
>>>> ==========
>>>> - Option 1:
>>>>
>>>>  - An lightweight virtio-mmio like device, enumerated by ACPI or Device tree.
>>>>    It supports all "guest requests" that GHCI/GHCB now has: Each vCPU can
>>>> issue
>>>>    guest requests in parallel via its shared page.
>>>>  - Concerns:
>>>>    - The definition of the device is vague, the architectures decides which
>>>>      requests go through it. No clear definition.
>>>>    - To mimic the nature of vmcalls which executes on per vCPU basis. A
>>>>      device should have per vCPU interfaces, seems weird.
>> is there an example that a vcpu-scoped request wouldn't want KVM to handle
>> explicitly?
> I think KVM_CAP_X86_USER_SPACE_MSR.

I think you want to say KVM_X86_SET_MSR_FILTER, with which the userspace can
filter the guest access to MSRs to cause the exit to userspace for handling
instead of being handled in KVM.

But I don't think it's a good example. This userspace exit is explicitly
opted-in by userspace, so it's conditional and special.

I think what Kevin wanted is an example of a vcpu-scoped request that is
essentially not cared by KVM at all.
