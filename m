Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720156;
	b=bAkfvf4bmfYeyEZXjFFMgRXry8ajluE5LiICjrvJIl2eRhQroDvsUscnHu/OxIGUG5Aa
	 MAeDsC74gelD8bOgB2dJtt+bZ4c1o24ud7w0d3gljhiJOo8jiOVuqOkPDrAyYTo/pOoGy
	 lrpDZz7DNwYqOWxKQ45GF5woqAAwPtU/gTmXhvEjXyHZeyzUXvgHeeAiKbiOB8+jRGBo+
	 m/qKlgVmLZQsR5Oh1WRkfvyFMXq4N8sJm4IU2LuGMwouuGk7A20j2QGF2WtRH/zzFM6kW
	 6yiEJy6cCos9KLLVFdlu4MGLY/OJvaIBDQTfR8iY/+iP4P8n9ArQGT2kEaPo67XYcrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720156;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=S4lqcennstqtIV8z1lAh6OMpvHOGqtQ5Qd2BmETDrWA=;
	b=2DbFXlWIn9MTF6TF7HrP4d2Uno7Yt6BoYRTKIICaPaEGObUcSOFF4TYwFNmQLfiowFnb
	 vUks7feqq7V4Pe9jOGTqDEygLKszz5ImwqKb4rOi0dyeLiFOUw25bAXZ5Oxbb4ClZXPrc
	 WFmXCg1aDpkTiCmo3S0AtHkcaLgk8NV14WOaz470jIMdKp76NvEbLiXrRSxXJiDryKUAk
	 rkeyp9WgWoB/dj3YOzr0zJ8VUK1RIU+YClawALzo29/3f7NKjw/SxAAO4XzuLETyY8RXM
	 gxhe1GEwBqK1o4+cs5mK+xKt8Wa+TxDTOUS5/CuJn+y/lrJxMV/SXVGlHE4RRcjCMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/II/YAC";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DBB606A32D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 08:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/II/YAC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796720156; x=1828256156;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=S4lqcennstqtIV8z1lAh6OMpvHOGqtQ5Qd2BmETDrWA=;
  b=G/II/YAC7blQFvHN4g3NgX5XD6+KHMKo1isqCKaIxzJBHTKcuM8LUaoV
   uugLCXIIxgCeONGPWanU5bPPMhD4LWUdoiPo3DYKavSEZqOQRRwpDLxtS
   0FUivegwkqfwJW8oXVgQEnvJWBzTLWU2L65njar6MJMIzI5akk1YpRw0O
   1jcVfQ3I/1QUedy/UyqVE5dfAssqWvbFpZuHBE0Lmi7Z4Wve+ldpgtZa8
   PsacjsdqkHDRcv169cRtrD9YTs4cIZuYZyRsyUx8WLSjp3HAX/t77alm+
   RrM4fp7ZdIJDtLT+NLhGQutCYo68UzUM8nkqvCx+d/FIWOWhMwBjb6sD3
   g==;
X-CSE-ConnectionGUID: WgKRUJwhQjGUTyevkUn+hw==
X-CSE-MsgGUID: pb4/jpqrQZqGB16+tcDvkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5701272"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5701272"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:55:56 -0800
X-CSE-ConnectionGUID: 6fxsQm5OTLGMEGaLYZvEIA==
X-CSE-MsgGUID: WkrbYpesS1mPLfcrFJtfGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14980492"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 00:55:51 -0800
Date: Tue, 8 Dec 2026 16:44:05 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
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
In-Reply-To: <20261204182022.324230-5-peter.fang@intel.com>

> +	/*
> +	 * There is a 1:1 mapping between a quoting session in use and a
> +	 * quoting thread in the TDX-Module. Since KVM guarantees there are at
> +	 * least as many threads as logical CPUs, limit the number of sessions
> +	 * to the same number to ensure there is always a free thread. Using
> +	 * the module's own limit would make the ABI unpredictable.
> +	 *
> +	 * In a typical setup where TDs aren't oversubscribed, there is always a
> +	 * free session since each TD runs at most one session at a time.
> +	 * Otherwise, let userspace handle -EBUSY when sessions run out.
> +	 */
> +	session_id = ida_alloc_range(&tdx_quoting_ida, 0,
> +				     num_present_cpus() - 1, GFP_KERNEL);
> +	if (session_id == -ENOSPC)
> +		session_id = -EBUSY;
> +	if (session_id < 0) {
> +		ret = session_id;
> +		goto out_unpin_quote;
> +	}
> +
> +	ret = tdx_quote_generate(&kvm_tdx->td, session_id, virt_to_page(report),
> +				 gq.report_size, quote_pages, gq.quote_buf_size,
> +				 &quote_size, &cmd->hw_error);
> +
> +	ida_free(&tdx_quoting_ida, session_id);

Why does the TDX module expect the host to provide the session_id, and
given that the host just picks an arbitrary value and frees it anyway,
what's the point of needing/choosing the argument?

> +
> +out_unpin_quote:
> +	/*
> +	 * The TDX-Module bypasses the kernel's page tables when writing the
> +	 * quote. Mark the pages dirty so reclaim doesn't drop them silently.
> +	 */
> +	unpin_user_pages_dirty_lock(quote_pages, num_quote_pages, true);
> +out_free_quote:
> +	kfree(quote_pages);
> +out_free_report:
> +	kfree(report);
> +out_unlock:
> +	mutex_unlock(&kvm_tdx->quote_lock);
> +
> +	if (ret)
> +		return ret;
> +
> +	return put_user(quote_size, &ugq->quote_size);
> +}
