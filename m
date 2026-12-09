Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815160;
	b=R9fK5ZkXyOqgiMV1NI2XsgfdcGPcLb93/9/owAlL5KmMjR0/+g9TNEKUhUJOVvSJ3wg5
	 plyWPrc56ew71FXLDO/9GGu7lxRtTfVphrCh3OO1TlHMnA9vmOmh5zPNZ+gfNgjDfO0JF
	 eB1lVreKzZnSsGYiXezcUWTNUpVit8sufCBl27wf5HL0SG9XvtvLBzmPzYZbh4N2w1JrD
	 Zr2hSAfwzWmnE8+dpJZbTS9QV/8hQL62+Pp27S2MonEOpfaK6YxAF2xYhfqNPPbV3O4pk
	 mB6nu8JdXR7cUCTiEROfnza+NvfFcnQky40sitdVdYp5RViTG8d3Hs0XpN3yS7nWyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815160;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aOh/vuhvpoxxqertktkpjh1MQ93vNqjhTJyYWA+MBzY=;
	b=TFXSVYeOXJPfb2X71sUwEKgYTBJDTC1ZaEqUjczHCldmGYfjna1AiGdEfq0ICQEjb97e
	 t1IRasQBwJWcFYi6/rh121a+2mgeAkLLGLSsQR6GW2km8+reGi8bOHBk1UOCdQ5Tlscbr
	 9/TbE7OS+JWUvjOJ8HB5xSuP97Ce6+2LD+2URQNZx2kE5tmfN8rSkTNU3fWi6uwo4nRD9
	 wwVLKHVGwngZzzgvfx7RWdcsSVvp/cOJwDiZYlm2PTIE1AfBWZt6HYHDHSVCU9b5piZkD
	 9b7qZdrg97Q7XTSpekHhsuUXsHKH7YeYDVTVyQ2xjnHRdx/MLjirPEvDF+oqzReJN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqhIZSsu;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7710F606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 11:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7710F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqhIZSsu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796815159; x=1828351159;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=aOh/vuhvpoxxqertktkpjh1MQ93vNqjhTJyYWA+MBzY=;
  b=kqhIZSsujzHEp22zq8TIm6RmU5PthKcrRaz1KUnxzfq10E8z56Lu817B
   F6KTbdsDt0HsSeqBYb5hBf4I3xBSZo8uJ0NPh3ARBkqJfuLHYySwnthis
   ZRut5ZR6B8z3XaF27XAi37q3SQLSL971FetY3kcKZ/k7wxdO3uLaWdEpY
   JVfikrgu93hc50jMV/OrkKdGNat9gpWRYyTzYa/CDiKN/EAD0EOJ+0AqX
   to0oV++vqZAdxx8EMX9wWcijwgr069uPt5cvCvWOcuYjgN+tPHw0qr+20
   8xip14Hn9aOR7xxy+4g3Yern62ZTsnMP7amvPc+5QTMFeqwh+4J5puO9+
   A==;
X-CSE-ConnectionGUID: mndbB5u2RzG1pEIQwc5VEQ==
X-CSE-MsgGUID: 4tdWu+82ThiKJ9YzSdQmuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687690"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687690"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:19:19 -0800
X-CSE-ConnectionGUID: hm0zaQjITauoGoPZu/PaUQ==
X-CSE-MsgGUID: jvJA6FfAS+qYJHCR5ap9DA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054068"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:19:14 -0800
Message-ID: <35378e8b-c7ac-4af0-9369-98c9008044c8@intel.com>
Date: Wed, 9 Dec 2026 19:19:12 +0800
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
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Xu Yilun <yilun.xu@linux.intel.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "x86@kernel.org"
 <x86@kernel.org>, "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "tglx@kernel.org" <tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
 "bp@alien8.de" <bp@alien8.de>, "hpa@zytor.com" <hpa@zytor.com>,
 "Hansen, Dave" <dave.hansen@intel.com>, "kas@kernel.org" <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "nicolinc@nvidia.com" <nicolinc@nvidia.com>, "aik@amd.com" <aik@amd.com>,
 "aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
 "seanjc@google.com" <seanjc@google.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, "Gao, Chao"
 <chao.gao@intel.com>, "Verma, Vishal L" <vishal.l.verma@intel.com>,
 "Tian, Kevin" <kevin.tian@intel.com>, "Peng, Chao P" <chao.p.peng@intel.com>
References: <20260924041032.1096569-1-zhenzhong.duan@intel.com>
 <de1262f3-4097-4aa0-bcee-0dad05ec5538@intel.com>
 <IA3PR11MB9136465096B2B1D5152C1E1C92422@IA3PR11MB9136.namprd11.prod.outlook.com>
 <f8102f9d-118a-4255-a332-11aabd47b7fe@intel.com>
 <aw1U5ujSeVQr0XbJ@yilunxu-OptiPlex-7050>
 <494288bc-2f54-4094-8076-ed94fefa3968@intel.com>
 <20261208132747.GB139675@nvidia.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261208132747.GB139675@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/2026 9:27 PM, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 02:28:50PM +0800, Xiaoyao Li wrote:
> 
>> Drop the ASSIGNED state sounds good to me. This provides more flexibility to
>> software implementation.
>>
>> So the new proposal is, drop the ASSIGNED state of TDI and
>> TDG.TDI.RD(GET_BIND_SESSION_ID) on longer advances the state machine but only
>> returns the BIND SESSION ID. And it is guest's responsibility to read BIND
>> SESSION ID as early as possible (or before the attestation), to catch the case
>> where host VMM rebind a new TDI after previous attestation.
> 
> There will be a mechanism to get a cookie at locked and carry it to
> run. The guest TSM should use this cookie to guarentee there is no
> bind/unbind attack.

yeah. The BIND_SESSION_ID is exactly the cookie.

> The host TSM should use it to ensure the SPDM session wasn't
> restarted.

I'm a bit confused here. The host TSM ensures it for who? for host itself or for
the guest?

