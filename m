Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929166;
	b=PekRn4zGWEFw+QUgDygZVs8qHO9/j5NZgsDfMsleLhWsWV7CuO/Vy/AxEnwRSGE/+rpV
	 mZjCj3y301/3tj8C5/O/N38sdYys5MpDcc7cXV/VZuVYjXDHmBWX98hX1j0RZc+hL5DI0
	 EGZdFCPA/n1WYdCaTOPMwxfhmG4rWqKea6Ke8k3lLkn/C4KlmGVlpPySq+hwDQjLS2TLt
	 nJKIJDcBUN+RK0cXyJg5jJvCcXa8wYlFXKxGWNjwrvlJzDp+8EEan8usuV70hwTUsNIbc
	 A5D5Hwg3tjEw1r6CabrSdt5mc0DH3jJ2E5//NyvqI6FCYZrJTu8BHLZSTrYbYo1Jmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929166;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qFhR2ZqDjYUV7nW2X+JBjQaHUM+fE3mgXzQ1QI2dQZg=;
	b=ZTOM5hn1oa8pjardz19xCKL43S9GzSSjt7g2li0HBwTgl4hmqQNpgHXOvf+bDZG6F7kl
	 q8ZZXFGSPxHWcdsM48weJnNKKIr2FCgl6yjJebDodq6OjNKzb7prFUqNCRaZ2sFwm0e6F
	 V3xvg+ehSQ6eXmmJ2V89xo57PlDBdCza5cL+BqRSSIM1kVuarXJtC/KmwN0kQv+KF5raX
	 I4wHrFW/nmdZVdeWgXTgKaJhLfwNToMJ+BxfTIS7mbz+WL9slePh+SaVtoC+gz/2cBKbo
	 cZUsw4WoPVcz50GNXh9GL/TRtMP+KwAAffueCnjXScYsmgECaKt8OotTOM6OtWpALOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L6Zr24aF;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB52606A31A
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 08:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L6Zr24aF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797929166; x=1829465166;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qFhR2ZqDjYUV7nW2X+JBjQaHUM+fE3mgXzQ1QI2dQZg=;
  b=L6Zr24aFCFLKbmZaGKkHjq0cFGLOukvd5ReChsAXVJhh5gARhRb5WRAC
   Lu2S293C6xgMdAQTha5o6obdKe6a9fMj06KfIHERIPA1N2obOP20ErzGp
   rjdIhKyFI25qfEVsmVLK+JYPXhxM5B+Zc/pbM0FZ2n/tEUUCaSf933Gw1
   ZikesWbRnV0Dpdx0wja2CgMI17cut0uIkxyRfvWrbXoOGzqY6J3zUx80I
   HbBbTVPhvPjRG55tc+iPZ2JfLeoqT7vK0FscScvN//ZKtSCpb9GUypJyi
   1BRlJV6uxFxjxHQXCnXzeJqP+ktOkh6x4ptVEcSvIChLONmB09Mp8mbs/
   g==;
X-CSE-ConnectionGUID: kFC4UeA5TbqvwQpBk1hwXA==
X-CSE-MsgGUID: Agm9cTp0TfCJPcANWs4hyg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6948095"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6948095"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:46:05 -0800
X-CSE-ConnectionGUID: QroK5Q9mT9atO9G+S63UcA==
X-CSE-MsgGUID: v4UEotQkTlGJQ4U1UDOLDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18925840"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa008.fm.intel.com with ESMTP; 22 Dec 2026 00:46:00 -0800
Date: Tue, 22 Dec 2026 16:32:17 +0800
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
Subject: Re: [PATCH v7 6/7] x86/virt/tdx: Re-initialize the extensions on
 runtime TDX module update
Message-ID: <ayo1kZwT5LnVQt3A@yilunxu-OptiPlex-7050>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
 <530a9120-6806-40e6-a131-48aa8824a195@linux.intel.com>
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
In-Reply-To: <530a9120-6806-40e6-a131-48aa8824a195@linux.intel.com>

On Tue, Dec 22, 2026 at 01:34:00PM +0800, Binbin Wu wrote:
> On 12/22/2026 12:26 AM, Xu Yilun wrote:
> > Runtime TDX module update introduces a mechanism to update the module
> > firmware while preserving and restoring TDX operations. The extensions
> > functionalities should also be re-initialized as part of the restoration
> > process.
> > 
> > The TDX architecture supports an update flow which allows updated
> > extensions to consume more memory than their original boot-time
> > requirement. So the arch defines the extensions re-initialization flow
> > the same as boot-up initialization: the host queries TDX module how much
> > additional memory needed, allocates it, adds it to the module via
> > TDH.EXT.MEM.ADD, then re-initializes the extensions via TDH.EXT.INIT.
>       ^
>   This should be TDH.SYS.MEM.ADD now.

Yes, sadly I missed this. Thanks for catching.

> 
> > 
> > Linux runs the updates in stop_machine() context, which prevents memory
> > allocation. So for Linux, a compatible update must not install updated
> > extensions that require additional memory.
> > 
> > Given that the memory for the extensions must not increase, the
> > re-initialization skips the memory adding steps. It is simplified as:
> > 
> >    - Check if the extensions are supported via TDX_FEATURES0_EXT. If not,
> >      skip the extensions re-initialization.
> > 
> >    - Re-initialize the extensions via TDH.EXT.INIT. The SEAMCALL leaf
> >      will fail if the updated extensions require more memory, which
> >      indicates the update image is not compatible.
> > 
> > Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> > Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> > Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> > Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> > Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> 
> 
> Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
