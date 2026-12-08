Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711342;
	b=DcO4vuiMO0tR1GT/ogwdmrutc6TS71b+1Uvs/IjnqOz06ZC1IzKaUKmgJA31JlL/ysup
	 +2yq40xkRGm4pdfEoh8ebt/zRrHCywk8BML0ts1tWlzJvXmljrUr1zBQIG2dL2X1C2DgS
	 u3oVOV6xVZoGoxrZd8rSSzFi4bQXRj5ptTTCuhv7Ahal55W8Vgryj1AukEK01v556Nlt2
	 QoHmtTXRfg5xPgBbDy8WMS1loZ0wgCIdu4rmJtxVh0YA/MSozz15/Tl9wye0fgSjIooRO
	 Dgmvfu1HNKxybybTjIiJ1cfc68ymHluMlPYIXrbHJQuFrI+F66ZKkMMhe8tXpUqZL3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EO7HrGAmcTJZ/lCldioS0MVvaATAHbe+nTHJbRk3rvg=;
	b=E3HaLYQGFlDU8ZgHNrkF+gJYEvThfx6rbG1tb46ND4+5jNjY1IhYESxmDZa7WG7kpNca
	 h+hvTUNfyElKMtmkjYqceBBHlkq5I9X0+vZc/1q/NPS66JqxWCJ9W2OVCqVKxavEzwKTD
	 UhzhGAxB++jaHdDCS9L+jDIjgzRuP6yQA77OQyPFw41fO69zgaaytusRZMutKwB+qOmi8
	 HHGdUCbTWAAI9qOX1yRGsRZOLJ9IdgCjPOfJOJqWgzP9yw+XD2udoV1gEC53mSaKr6bLE
	 w+QoPa80xH8cmPt+Uz5xdV7RVpX3vjWM1+5tR9IxMWR27uSdQpP0DyquLWZgRMaNOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CZovBT68;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A5F606A32F
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 06:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CZovBT68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796711342; x=1828247342;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=EO7HrGAmcTJZ/lCldioS0MVvaATAHbe+nTHJbRk3rvg=;
  b=CZovBT68GX40NKvNVo5dNWs/PMVWzNdinYnFr8DZjGiiAPoSpkx+TcLs
   VquKgQU8ze+yM5lHqzcWm/tU727MXXlTAq6jrEgmHKpmu1uk/EpHKFcmd
   gweV/4+wGdqOZ0ZxJ67kNoXSAsmjXVAmpgwxybOgIpvxNNxPM8Ic79uQ3
   XDO0kxKNQePr7XlKycEbGkwpmcxj1WYa8K19Hqlop8sebEOjGy0xBMtuT
   /XZirMSWi5ZKFKD2+xbzh9OmXBaIP46bZlLEYTF3WvvL2eAhxUajSpZcU
   0sdmaCA9Rb9tlAFWlCkFoAQD/AvWv7xvI/NTmbTgrgw+Fx2MCHyoA4gYc
   Q==;
X-CSE-ConnectionGUID: zIFaWD+tTtKO6wvPrGCACA==
X-CSE-MsgGUID: BLLSXU9URgiSJBnlslcIXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5545940"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5545940"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:29:01 -0800
X-CSE-ConnectionGUID: KzPbBm+/S8CQIjYVmo09kw==
X-CSE-MsgGUID: JlRG+dZHTPCyG3UfCU47Jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15492409"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:28:53 -0800
Message-ID: <494288bc-2f54-4094-8076-ed94fefa3968@intel.com>
Date: Tue, 8 Dec 2026 14:28:50 +0800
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
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "tglx@kernel.org" <tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
 "bp@alien8.de" <bp@alien8.de>, "hpa@zytor.com" <hpa@zytor.com>,
 "Hansen, Dave" <dave.hansen@intel.com>, "kas@kernel.org" <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "jgg@nvidia.com" <jgg@nvidia.com>, "nicolinc@nvidia.com"
 <nicolinc@nvidia.com>, "aik@amd.com" <aik@amd.com>,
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
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <aw1U5ujSeVQr0XbJ@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/2026 6:50 PM, Xu Yilun wrote:
> On Thu, Nov 26, 2026 at 04:15:03PM +0800, Xiaoyao Li wrote:
>> On 11/26/2026 11:11 AM, Duan, Zhenzhong wrote:
>>>> 3. TDG.TDI.MMIO.ACCEPT requires TDI to be in the ASSIGNED/ACCEPTED/RUN
>>>> state.
>>>>   After TDI is bound by host via TDH.TDI.BIND, the state is BOUND. It
>>>> requires
>>>>   guest to call TDG.TDI.RD read the TDI_GET_BIND_SESSION_ID, which changes
>>>> TDI
>>>>   from BOUND state to ASSIGNED.
>>>>
>>>>   This is a hard dependency for TDG.TDI.MMIO.ACCEPT not to fail and it's
>>>> not
>>>>   mentioned in patch 12 where the call to read TDI_GET_BIND_SESSION_ID is
>>>>   added.
>>>>
>>>>   The SESSION_ID is used to ensure the host doesn't bind a new TDI after
>>>>   guest attests the TDI without guest's awareness because the SESSION_ID
>>>> is
>>>>   verified in the following TDG.TDI.START. And making the read of
>>>>   TDI_GET_BIND_SESSION_ID to change the state machine of TDI from BOUND to
>>>>   ASSIGNED, make it mandatory for the implementation.
>>>>
>>>>   But it doesn't make sense to assign additional semantic to a metadata
>>>> reading
>>>>   behavior in a specific phase. Instead, we want to propose introducing a
>>>> new
>>>>   dedicated TDG call, e.g., TDG.TDI.LOCK, which needs to be called by the
>>>> guest
>>>>   to lock the TDI after it's bound by the host, and it returns
>>>>   TDI_GET_BIND_SESSION_ID on success.
>>> What TDG.TDI.LOCK locks? 
>>> Or is it essentially a renaming of TDG.TDI.RD(TDI_GET_BIND_SESSION_ID)
>>> to make the state transition(BOUND -> ASSIGNED) explicit?
>> It's not a rename of TDG.TDI.RD(TDI_GET_BIND_SESSION_ID), but a replacement of
>> the semantic of transitioning the TDI from BOUND to ASSIGNED.
> I have concern that we need to explicitly expose TDX module internal
> state to the guest, though without the proposal the internal state can
> still impact the guest if it doesn't do attestation as expected: The
> evidence hash verification fails if TDG.TDI.RD(TDI_GET_BIND_SESSION_ID)
> is not executed.
> 
> To the guest, the correct way is to get the bind session id (like an epoch)
> first, then retrieve evidences. Otherwise, the guest can't tell if the
> host unbinds & rebinds the TDI during/after attestation and finally accepts
> a different TDI from what is attested. So the internal state doesn't
> impact the happy path and the guest can pretent it doesn't exists.
> 
> But now we want explicit the BOUND to ASSIGNED state, I have to wonder
> if the ASSIGNED state is really necessary. The TDX module uses it to
> ensure that the evidence matches the bind session, but I don't see it
> fully reaches the goal. It prevents rebind before attestation, but it
> can't prevent rebind during/after attestation. And it doesn't have to,
> the final TDH.TDI.START catches all the rebind attempt.
> 
> So could we just drop the ASSIGNED state, a sane guest knows what to do
> to prevent attack. It can also choose to be lazy to do no attestation
> and just accept, the TDX module can't prevent that.

Drop the ASSIGNED state sounds good to me. This provides more flexibility to
software implementation.

So the new proposal is, drop the ASSIGNED state of TDI and
TDG.TDI.RD(GET_BIND_SESSION_ID) on longer advances the state machine but only
returns the BIND SESSION ID. And it is guest's responsibility to read BIND
SESSION ID as early as possible (or before the attestation), to catch the case
where host VMM rebind a new TDI after previous attestation.

If no objection, I will take this proposal to internal TDX module team.
