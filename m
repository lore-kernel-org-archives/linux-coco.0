Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928080;
	b=KiE2e7OXurZwHublRHghq1UAKKWYMz+aNlAs7SNpaEq2uhuSD+amFC9u5ElfL6RjRng+
	 YxMOwpKdBHLCuHAemfbF36o7tA2q2vcWW0Wuq8K9/bzRYf+DKqGoEfuprprXd2xoojs9V
	 wpVX0fVKo0rexciAksWTavuFfEkwVZ/C85SaXndMIMVXAz/Z8zR5Jtgy4crytl3wkCyQQ
	 0ayBCpZr/CuEUIk89CMxiZgzBzwBMld2yTeXpLdw6+MyM9GFg8fXm1XnTAyC2CTzjBkGv
	 BkuDLpD/4eDBH1c/RvRtXYVUgBNLImclUElNF7vjHdYpkyFFAgzpQFUgvkEzp+ADBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928080;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qs62AiRWjhzpjuc3Le1EEVxDWW0CIh1sITIw4oOhqb0=;
	b=DOrR2KIa3T5RV+SPaUNO9odSzAC/7hh0pXkqfFdne1KIJfhZydyWtblRUtVgbpBNeiTv
	 Rd7V6mv0IYiytr02s0yut/OesQVd1rRiToQMmnCZJI0nqPLRUAwdkJf6TdDt/nWB0Twq+
	 p/UQpk+oJS1AJQcvgOvMyDdpXJx2kWrnno69lqzc6rvrFGkl6YH5eds5ntdLAFhs5+ywt
	 6nBCDDFvamd0TaHkzp8A/cgNpkFQCEe2Hq94JPkWgNWyGUc96lgREd4SDLGHRe4eneHmi
	 gTHBfV762q412lc2rF2oy2dJtpD04GaTpg/ciFjuVwgmslxaCkPOglTempQzFfmHXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PnL/yNNO";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E01606A334
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 08:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E01606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PnL/yNNO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928080; x=1829464080;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Qs62AiRWjhzpjuc3Le1EEVxDWW0CIh1sITIw4oOhqb0=;
  b=PnL/yNNOrim/2sI8m1MxKgCXoBQzntngHr6I5v2/yhByxAhxxMh3CzLd
   D4V8oDTU+HPK5lWplY3c5zHq86zfAPuDBZbrLPsqFeSCAt2K6vNTM4hA2
   cWDhHEfz7RsoGGEHOl/O4xiHDPVn9+pEAMvUngie6DV1z1Rp086GRsxr1
   7VGYTjTKpZ3WV/vc98RDyn/mLHXPCL30GjfEH5GgzjAm+ILc2GnYglqNc
   hh7AikztFBEtxjPA0/TyCFksuiI4rrnrTreQ8mD3mIWw/S8A2Ze75VukW
   a/Ykl/++d01OB+k3E6bY308Qc44kz6a6NrrLGph0p8sKZKk5fcYuze6yA
   g==;
X-CSE-ConnectionGUID: 72sNIFv/QPiPMfMY4WfKyA==
X-CSE-MsgGUID: QNrz1kTxQfuhOXt59UrWqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7052770"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7052770"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:27:59 -0800
X-CSE-ConnectionGUID: hZtG+Rg+RUiFsRJYT3tVPg==
X-CSE-MsgGUID: xWwTCXehQMW5UV/n2rLNBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19154006"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa007.jf.intel.com with ESMTP; 22 Dec 2026 00:27:55 -0800
Date: Tue, 22 Dec 2026 16:14:11 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Binbin Wu <binbin.wu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
	kvm@vger.kernel.org, yilun.xu@intel.com, xiaoyao.li@intel.com,
	sohil.mehta@intel.com, adrian.hunter@intel.com,
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
	peter.fang@intel.com, baolu.lu@linux.intel.com,
	zhenzhong.duan@intel.com, chao.gao@intel.com,
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v7 4/7] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <ayoxUzX0p65Vsoj2@yilunxu-OptiPlex-7050>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-4-712075981c3c@linux.intel.com>
 <04e70962-3bbd-4a92-a576-af3f7e284875@linux.intel.com>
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
In-Reply-To: <04e70962-3bbd-4a92-a576-af3f7e284875@linux.intel.com>

On Tue, Dec 22, 2026 at 01:07:15PM +0800, Binbin Wu wrote:
> On 12/22/2026 12:26 AM, Xu Yilun wrote:
> > Like other memory handed to the TDX module at runtime, the TDX module
> > tracks extension memory with the PAMT. This means when Dynamic PAMT
> > (DPAMT) is enabled, the kernel needs to provide DPAMT backing memory to
> > cover the extension memory it gives to the module.
> > 
> > Simplify the initial implementation of extensions by skipping that DPAMT
> > maintenance work. When DPAMT is in use, just don't enable any TDX
> > extensions so that the TDX module will not request any memory of this
>       ^
> Nit: add-on features ?

No, the original sentence explains our purpose, it is accurate. The next
sentence...

> 
> > type, avoiding DPAMT-missing errors and TDX initialization failure. For
> > simplicity, force the supported add-on feature list to zero in that
> > case.

... specifies disabling all add-ons is an implementation for simplicity.

> > 
> > Don't worry about bisectability because the extensions can't be enabled
> > yet until some subsequent kernel change enables a feature that uses
> > them.
> > 
> > Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> > Reviewed-by: Chao Gao <chao.gao@intel.com>
> > Link: https://lore.kernel.org/all/20261126005417.976523-1-rick.p.edgecombe@intel.com/ # [1]
> 
> Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
