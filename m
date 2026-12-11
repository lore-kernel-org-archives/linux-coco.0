Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001093;
	b=uPdLHUV324j5BIFObejVHtngzWKU/whxqY963GJBKYIgUKbgEIKSS/5B/0TogncEq+P3
	 murxAO+BW/I2vb7k5y/+hs88InzJ3YJeKs9vTJh7ij6QFpMXiNcPqsqq2fsQdyOoFw0t5
	 VMTnlvtS6TISkPIWhtm/9Ws2YRBGvZLGofCt5iBJafeNG1OYrVU23j8k4AmMAH6aY6BKe
	 R/WcfXAsKgJITThHAIwfDj7vXzlY1t5y6Lg7sfq0XK37A5hDzN8ty3/t4k8qyrf8zqn3j
	 FMie1c/WCOjf8pSxVPRWUeYQP4uC1MbGjTH0LaDd/fgCkmlBy6HLbFzDK7Jk39a/B5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8TaTEJVMW831LZq5YLyCJkuwQgPDpSYbLYTzVLthsSw=;
	b=NL8sI2Kb6B5if+2QAHNMOVyJGZp4QU9OVmJiLqelIrl+gbqAkLnwkh2bfdaoQTo8PUg3
	 HVnIHu96pIEotPyS15ZaOscc3IpecPfetYBblcItJGY/mV2XTp7czuS32emhM0+2zy7qy
	 vGi2JTdYhEoB8jBLI1G0WPO9amIsU2E0JidY+uGajayCl0dhuILsUXMMn31VsKBHVZrqN
	 Dwo7bNCkB2js2kDWwpJuyqxGGgOgt5XgF+uCH9OKHGTlK2mzuLHT2EQMKzMJg1IQDaWUF
	 QaoOLC/ur2miLYtvcj5w7UdCUOl4hPHG0sjCqTD4bokg0+TmYNqHXRYul/xwXIn2NZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KciIt153;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C9C606A32E
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C9C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KciIt153
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so8362155e9.1
        for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 06:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797001091; x=1797605891; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8TaTEJVMW831LZq5YLyCJkuwQgPDpSYbLYTzVLthsSw=;
        b=KciIt153SdstY9hZB5LL2z46HQ2QqWyT12QGe7fUBlypPZ6rGXQFnmaN3PuVZNhPor
         7mjDQaaRjVpjPSN3OJUcwu7GWqiyYdfiesIwf78gim1yvqlJwaSVz61SA4E2qsLK2EX8
         ML54lCjtAAtHCag99G+s6g0EDYbU1snuGsSbwN12SPRk6Ij/NDewHZRV7KXxZMxuNfL0
         nsCcqz+grGwyJTexCX0W6Avs9IXIt9WWutKHOn214Fcbs0MbCImOB1aOfwQBcyh9pe6M
         W/IUroL0JY7u9cpE7FSZmgyofdgZMYXbeYA4LBztL8dmg2tCe5g/1n2TzmPICV+tD9DT
         a9vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001091; x=1797605891;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8TaTEJVMW831LZq5YLyCJkuwQgPDpSYbLYTzVLthsSw=;
        b=lSY+vzQQvhyVS3i6x128nYhSsy0puKJBHh36PD7tyHjv07gagdfFNvyY4sFMouNTyD
         efBGQ5R7IyErL8ixDLFdfkM5ARO53cuN9YWqy1YO4ypp+Re3LtsBBxX609tmYtH8OMRU
         GTpGNWVP+gMnudd/SNCqE/yvlluSloI4xvuKfMCsflfcLY6pzeXyvkhRjPyKzZvprt+f
         6BZBx/358PKoNo/oKssx6UdJx6jf5OTR6L6+NsrHsluB/moSCNhAcsgxf8kdhk5fMrdG
         +nnRs+J2HF7tNfwa/cjhFO4uBd1V7GOij17AzaaUC4A+y62AwIO+DKTXAU7r2jb7JbO5
         MiwQ==
X-Forwarded-Encrypted: i=1; AL+hErHH1a90N87rsglDTsy7+mUj5RrjLtDa6CQqNuishpcd0i+D+ky5BDysa6oXF4qyiwGTTUS4jABXXcxc@lists.linux.dev
X-Gm-Message-State: APuU4Z80+D+9CIb5WmYjmeZYrX1e/l113RWM8GJM+Um0+3NVMgzoXk+l
	HTX4A4UjYaJNd82k8s9Ty/bTy4iLlSjC/+dvjdzxDeQvWYzFR1XY1dNGZH27/aL9Hys=
X-Gm-Gg: AZFdTZerr31aMWqkzC31RGmx1192b34Dhznyf0b9YvAaVvslE6sPsMxKj8w9zVLM0fO
	U2KUeiMhlrzh0MPfvJE1AQG70XTtW2ScI/FXWjRMeqEsTJN4Rg7cVr7iBSpV69qwQYvMolNLbFJ
	1/mNSHWrysbOeKABU/qsyPm2LutFuj43mPUZQti2YynIK74YOmZcaqNTnPymIPXuv0kXN1n/+Fv
	s67Jwr4fCOp63+sV61SD+RqEwaFxl5c/WESK7ju/Bh38LhA3kVgNyWQzt/HZ3K3sa4WE6Cluw9N
	PvVUq1F8oyPS5XEg2u26sJXuCUvP/X1zjmHcNvxTnx1zMhEOP512Xa68Mrxw/xMvSF3YJMQsS1+
	CaXQ0fTByP7VN/M+IF2fCcmmrK66JXcNZICQbdXphoVB8PvbsllHBBVb6B5ttEWeiSp028rh7nv
	fPfhFjntyGER3Fcd2tF6tDs1f+1BzoB9gdvaAN+t2PkIbg32Jp4jq49USwaDd85FLpJr9sac1fF
	ibLuUTF8/T3OuhnQJ9K7N5MPQ5nNAEzmJz5CxzncFHDlSe0rE6mtCwm5P+MetCS1QSm8A/sI49a
	JA+E9T0WGA+nrK1C9iq8nLAn1EhU8j4XAv5UZ9M+qGMtj9ptRks=
X-Received: by 2002:a05:600c:3e16:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc27a34069mr56077795e9.24.1797001090917;
        Fri, 11 Dec 2026 06:58:10 -0800 (PST)
Received: from [10.20.0.214] (ivokam.ddns.nbis.net. [109.121.139.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm45466415e9.14.2026.12.11.06.58.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:58:10 -0800 (PST)
Message-ID: <744be9e2-8403-437d-8689-051334753169@suse.com>
Date: Fri, 11 Dec 2026 16:58:07 +0200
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
Subject: Re: [PATCH v3 5/8] KVM: TDX: Report maximum Quote size in TDX
 capabilities
To: Peter Fang <peter.fang@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-6-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-6-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 20:18, Peter Fang wrote:
> Add a "quote_max_size" field to KVM_TDX_CAPABILITIES so userspace knows
> how big a Quote buffer should be for KVM_TDX_GET_QUOTE.
> 
> Quotes can have different size limits. They depend on the signing
> algorithms and platform configuration. A value of 0 means quoting isn't
> available in the TDX-Module.
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - New patch.
> ---
>   arch/x86/include/uapi/asm/kvm.h | 4 +++-
>   arch/x86/kvm/vmx/tdx.c          | 6 ++++++
>   2 files changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/uapi/asm/kvm.h b/arch/x86/include/uapi/asm/kvm.h
> index 9326f48c0d377..ee32d5225985f 100644
> --- a/arch/x86/include/uapi/asm/kvm.h
> +++ b/arch/x86/include/uapi/asm/kvm.h
> @@ -1012,7 +1012,9 @@ struct kvm_tdx_capabilities {
>   	__u64 kernel_tdvmcallinfo_1_r12;
>   	__u64 user_tdvmcallinfo_1_r12;
>   
> -	__u64 reserved[250];
> +	__u64 quote_max_size;
> +
> +	__u64 reserved[249];
>   
>   	/* Configurable CPUID bits for userspace */
>   	struct kvm_cpuid2 cpuid;
> diff --git a/arch/x86/kvm/vmx/tdx.c b/arch/x86/kvm/vmx/tdx.c
> index 704a267e9f8be..5118498a3f351 100644
> --- a/arch/x86/kvm/vmx/tdx.c
> +++ b/arch/x86/kvm/vmx/tdx.c
> @@ -189,6 +189,8 @@ static void td_init_cpuid_entry2(struct kvm_cpuid_entry2 *entry, unsigned char i
>   static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
>   			     struct kvm_tdx_capabilities *caps)
>   {
> +	u16 quoting_sessions, quoting_threads;
> +	u32 quoting_max_size;
>   	int i;
>   
>   	caps->supported_attrs = tdx_get_supported_attrs(td_conf);
> @@ -207,6 +209,10 @@ static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
>   	for (i = 0; i < td_conf->num_cpuid_config; i++)
>   		td_init_cpuid_entry2(&caps->cpuid.entries[i], i);
>   
> +	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
> +				&quoting_threads))
> +		caps->quote_max_size = quoting_max_size;

Those 3 members really start to look as if they have to be cached in 
tdx_sys_info in a sub-struct, similarly to how the rest of the config is 
done?

> +
>   	return 0;
>   }
>   

