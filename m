Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391170;
	b=g+Ekv56JlVkov6MJ6BXkBgwd0V3LkrZ/ohp9/8DIJpyQoftCBPOkC/Tz5NVWD+HBpVd2
	 K/Qef3dKTSV0p96igUQSvFEW8sva4JkAKg2uZZemp0ZtEU6VtVbgHdmAcE+Y/wvag8Mfm
	 5vuepPL409Y8i+GE9W60Cf2foax7YDPRjWiBTaLRa/tKSuH07BV/XWOmvcJAEoTZIGGbZ
	 SH2MTs9K6upuprkxQ1cbvwDa/GNopafcFvg6+d40dgb8lrJSHH4dj9qmWuKy6EzHM4hUF
	 ZYeUEylaYFgaMR4cB7mgzUg2S66oDHQpcnfETx8khFA4/dzMTSaEPK8EDBYF8eCkgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391170;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=h0b2KH1OCPw76dqiAOef6LTtsOKzBhvsuFdcy+FpVxs=;
	b=qVmi87ExREfrAO9F6vzPChwOjyLbUXHIkoIvD8SP5w5tukOd2F+oqivUZ2lEDKe9PXsV
	 Zddket/5ymruRCo3887ucHt6YoQ0LH7HmWcSxBFK4FHJ2UhFEzoBZBaaXNiEdydEeMHx+
	 L96VYexGyjhC8oV7xGjKShGC66gCKowcMeCeH/5OIMO6G/1UEbewjptGho2G7lRDn3bXC
	 040wkZ9jd6xJ0rM1y8ImYzoU2zlBq2g5E2WbrgDlo2MNfZ7ehI6qvYRaYINC/djTtM9z/
	 bWRq0NVxMlA35IJBY+Po78esCXI4qSCC7uhqj+uuwFTMSI6TF0+esjdiMx65ZfowmPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Il97CDof;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62E4606A31F
	for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 03:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Il97CDof
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797391169; x=1828927169;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=h0b2KH1OCPw76dqiAOef6LTtsOKzBhvsuFdcy+FpVxs=;
  b=Il97CDofaSgC8tNy2ufYleIE3AZhdy8hgZg33QwAoqGhYEJyJHBAlbUh
   KNV5zTR0iAuF6kNKSjVKcRC6uTj6I9AEc+nNso0zfWLiMPp3SFki3q3t0
   pkFY9sP8s7BU4jJJ91X0Qv/+nqNuymdGyAUGr+ftFeJzPvF3PRUjRZBI6
   IjV50rKX84s55fOurFBfLXv669KZYPm79EGhp+ic4nh4wVe2wfIszyFXp
   aZDB9mHVyb8D+hG0nkjGazMu05+GTP0YM/VJa/p94/W9nG4z8eCZH8oRl
   5O7x5I0NrLtGdcu/NZ4SLRb3JDOVO+1YV6ytmxKyxodi4BcBstCrwQzA0
   A==;
X-CSE-ConnectionGUID: sjqBs8TdQrulTds5avwt7g==
X-CSE-MsgGUID: 4861aNByR6Syd9KLndb36g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6437095"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6437095"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:19:28 -0800
X-CSE-ConnectionGUID: NJAkKTezScKAfxoPMKePvg==
X-CSE-MsgGUID: MVtq+cgBTc+gaONxiXDXzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17412928"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:19:22 -0800
Message-ID: <0b35bdf9-b804-4394-847f-a84d09cebd5a@linux.intel.com>
Date: Wed, 16 Dec 2026 11:19:20 +0800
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
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
To: Peter Fang <peter.fang@intel.com>
Cc: Nikolay Borisov <nik.borisov@suse.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev,
 kvm@vger.kernel.org, Xu Yilun <yilun.xu@linux.intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Sohil Mehta <sohil.mehta@intel.com>, Adrian Hunter
 <adrian.hunter@intel.com>, Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com> <axn76QgLsAWX2p8J@intel.com>
 <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com> <axprYApj8Efd694S@intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <axprYApj8Efd694S@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/2026 5:05 PM, Peter Fang wrote:
> On Thu, Dec 10, 2026 at 08:45:25AM +0200, Nikolay Borisov wrote:
>>>>
>>>> According to the spec if there are no more linked entries then the last
>>>> entry must contain NULL_PA(-1) this is currently misssing from this code. So
>>>> even if you make the LLM fix it or use the version I provided the NULL_PA
>>>> handling must be added, because otherwise the TDX module might go off the
>>>> rails.
>>>
>>> Yeah, my previous versions were more conservative about this so this
>>> used to write NULL_PA to all the unused entries. The ABI spec [1] also
>>> says the length can be supplied separately and the TDX module will know
>>> how to walk the list. So in this version I just let the module do the
>>> right thing since the length is provided in R11.
>>>
>>> [1] Intel TDX Module ABI specification, Section "Physical Memory
>>>       Management Types"
>>
>> So 3.5.3.3 states:
>>
>> HPA_LINKED_LIST is a linked list of 4KB pages, each containing 512 8-byte
>> HPA_LIST_ENTRY entries.
>>
>> The first 511 entries point to 4KB-aligned pages. The last entry, if
>> applicable, contains a link to the next HPA_LINKED_LIST
>> page. This link is a shared HPA. If there is no next HPA_LINKED_LIST page,
>> the link contains NULL_PA (-1).
>>
>> The number of applicable entries in the list may be implied by a separate
>> parameter, e.g., specifying the total size of data
>> contained in the set of 4KB pages pointed by the list. If such parameter is
>> not provided, unused entries must be set to NULL_PA (-1).
>>
>>
>>
>> So the 2nd paragraph states that if there are no more linked entries NULL_PA
>> has to be set. And the 3rd paragraph is what you described. I can see why
>> having a separate parameter is sufficient but then this makes the spec
>> somewhat ambiguous. Unfortunately the spec is written in such a way so as to
>> give leeway for interpretation. I guess not having the NULL_PA is fine,
>> however I think this aspect must be specifically called out in the
>> changelog.
> 
> Yeah totally agree. I'll add that to my next changelog. And I'll raise
> this with the TDX module team to improve the language here. Thanks for
> pointing this out.
> 
> BTW I confirmed with the module team and not setting NULL_PA in this
> case is indeed fine. But this needs to be clear in the spec as well.

Chao's [PATCH v6 0/9] TDX: P-SEAMLDR: Support large TDX modules and 
sigstructs has been queued by Dave.
https://lore.kernel.org/kvm/20261210135704.43196-1-chao.gao@intel.com/

HPA_LINKED_LIST has essentially the same structure as 
seamldr_tail_pages. Could you check if we can consolidate these two 
cases, and whether doing so improves readability or makes it worse?

> 
>>
>>
> 

