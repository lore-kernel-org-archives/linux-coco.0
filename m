Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883317;
	b=W758eIZpeI3WCSV/jbtSx6bPEu/exCMLlXPAVuje4ZRN9E2x8qHv6fpLseYufzVNs0if
	 w1QxefNlbeFzqUzdU3tFJudiNa+FQ+mkRa3KIjPiK2ZRFQACnjuA7x7CpvTJ+7juq0BBG
	 +kjet/ne9aZtXp0ZmQ9O+bGAcRMTXVsiflOc6K2lR32oDr7iPyyIJJENiXOSfNBVpMlwS
	 5Xe1L0xMUlhtVge5ivsVbLHjxOrgE+22cRjG41v4eQU3HlUhjpP1M9H+xMAXIZkHQdKJl
	 c8qxNMpudTP60E1u9VCjtcD7dpPgICvxyiYmtlDOwDSr2VReDUTGyyickMmoTownOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
	b=RjyJ95k8N5tFpZS9bMqkW440fRbhVv4PQztvAzVQZhUiqUCxMnF+jCRb21fdgXgSijtN
	 384PwdO4anRh6OvOhoVsWWS9LwtWfQBqDgnT4O83kjnpReiTIFOeWUWbSsJpAR3zrG8wg
	 yJR7rzU7qm4wqQwLzsviU4LyIrP1xB02DC0orpZqgH77a1jWtKnM9vgx2a7QEQ3wM/Qbx
	 AD1/fc0UoeSNzB+lmQgDVVFFApnEQFhKMPITyLUvb826zXe6s5FeVH+bSE/lifDRKz6FI
	 qGpJLQbVkAqTyW8s/gniOAXkDCEJ6BxNWOaA1iQ6tEHme2E+J1H8FAFbgr8V+1fJ9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="Zd0Hx/8f";
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0323606A336
	for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0323606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Zd0Hx/8f
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso108531d50.1
        for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883316; x=1798488116; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=Zd0Hx/8fjF6oOiXifNvbL8I3U3Og9admPWHubuioSBl9ZPx0dacjTbkhQqvhvZQwHp
         l1gQBlPc4aghdY6k39sxIwUQGlbpYEcf43pCn6TwqHQEX75FPOpFSUMkGjQXSx1gtE4L
         uWULsS7c433oBFUanO7lELndb2hXJzVljRnQKc5MHMKx+p9Hsh1o8ernEXCLqEy3doI1
         33+X9/oFiD3QMHhkEMMVxyr8ObhM+PBg3Omq/gSueNx/frAcOk6q6VWWKUTjhxvB5Fdn
         r4F9ZDNm2TMuKXd6R9wlcpB/iOhlghqzFKYRnIjSPDPYPbqS+1+XzWd+z6uuxPNquf72
         zEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883316; x=1798488116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=WwM9jg19LV31I9rVEw5nJpe1ZXoCkRhR/ooh83Og93pX1mMy/T996W1Es6hzAjvP8P
         K2dIiCi2LwN6USmctBkINs6xr6bZqWspl+730J2xSEoVQdl4u0vX7oL9DvFz8TFgEdMB
         yla5S8+IN18o5msVm2LuyOT8rCupN4GjBOb2fKuW+sDxxc2pQgjK9rsv3hgkneBHWvyr
         /8KZzJmuewB6s6H0I9H+aggnr9ePkf6vWnDqTNrLUYLBACOjhHkYBOEDzfqtP0vJHMM+
         CmgettXOXImx/j7HWGk/uNny5+mu1LXE9Z8JP1W1TfGnympUi4soZlXv5ZUJzdeN9So+
         Rllw==
X-Forwarded-Encrypted: i=1; AL+hErGlpk9XP4mw0kZbqCNToamkbdq9xVtNJT3G1SB31EwUQwey6WZzpGsvwql2P//0jbBvMu7MrhilsCGC@lists.linux.dev
X-Gm-Message-State: AB4q+uG9YK7J35I2l65nyC041OeB8FdaFTmmmaFk/jU3qtFEKGPrgIav
	BdVM8UsDhiOzAUmuWNFd83MNPncwcwE7UWF5DCQCnmJnMQdS7GNtsieXIz2BPukbND4=
X-Gm-Gg: AZFdTZc+blr2xbeNE9Y4RPuJjeIGw8YWR/gHRxFRfBFLtQxZAndW1suZNOrcFZzxe5Z
	iMmwMl3ZMCD/l9PMRUwy/QytdyxHFY2uJi4U7lVoORqmi/V0upBQIL7R7Ry9aE6ELRZ5XtzIpDC
	a/ZoRIrvypHxPjpmf09JuWMOn6VTclB+x/xNlTbbb3691hhkJ5sRyUxdQtIv4E5myl939TmRWiS
	yF+gOx7iQOV/LQrPtj7ukwm3D/+fD4d8wbLil3JHm8PTsTBp3Y5r2jIa6pE+VF3fSskXYTNX1ds
	jfWanIHq4CCFzcQ+5uOZPCAx6n2E3BwPjx27Kv5r0enMJyth605skq8/Ps9nL1oRyo9BQrZ+Kyl
	bYyxbASxJCF9WsVWDtBLCuS5Jezlqk/ORFXAuVx/fk9m1KytzAqX4kYLxcyelMo2XuRA7wR1tKU
	9222lVmv1xWN1hNhIYT67ajVTnuE3mazrgatjo2gvUb4W7VoThUgoLAVLFOP1lREX+TLKENXqVz
	SNlDeOV9LAJjZSORfEYT5DsjRbZW8p8UC/3TUyWXsCD0ucTV1yS/g8GAKunWUpO20La44uWPmJg
	YN6WyQ71aBxJowsi7OuJKt+9eacNb1KeCKGWBjfQm/7wW7t6n2EzGBBLab69WM3rNuDcaJwILwm
	7/v0WZ2eXMWJF0baQnppR2SRLMDzQWjA=
X-Received: by 2002:a05:690e:1386:b0:681:dc3c:2f24 with SMTP id 956f58d0204a3-681dc3c332cmr2826660d50.45.1797883315826;
        Mon, 21 Dec 2026 12:01:55 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm70373201cf.24.2026.12.21.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:01:54 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjZx-00000001OsM-3mJi;
	Mon, 21 Dec 2026 16:01:53 -0400
Date: Mon, 21 Dec 2026 16:01:53 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261221200153.GH134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
 <20261211203031.GJ2497031@ziepe.ca>
 <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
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
In-Reply-To: <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>

On Mon, Dec 14, 2026 at 08:00:52PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 07:30, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> > > Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> > > headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> > > as a separate module, sev-tio-host, instead of linking the objects into
> > > ccp. ccp does not know about the TSM anymore.
> > > 
> > > The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> > > snp_free_firmware_page() and sev_get_device() which is exported now.
> > > SEV-TIO commands start with the length of the command buffer, ccp uses it
> > > so it does not have to know the structure of every command.
> > > 
> > > sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> > > KVM calls them as before. The module also tries to create the TSM device
> > > when it is loaded, and destroys it when it is unloaded. The state of the
> > > host TSM is the driver data of the TSM device, the module finds it there,
> > > it does not keep it in a global.
> > 
> > The module init/exit functions seem really weird, can this exist
> > independently of KVM or not? If we have to wait for kvm then kvm
> > should be the only one to init. If we don't then kvm shouldn't be
> > involved..
> 
> The module init/exit for the built-in KVM (which is allowed),
> otherwise not needed. I moved the setup calls to KVM to make the
> cross module calls simpler (like that now dropped
> __sev_do_cmd_locked).

You can't have built in kvm calling a function in a module, so this is
impossible.

> In general we do not init SNP in the PSP until KVM asks for it, and
> TIO is initialized by the same SNP_INIT_EX call. Which would not be
> really needed if we wanted baremetal IDE without SNP but this is
> what it is now.

So what happens if I want to do SPDM but I don't start KVM? I think
that's going to be the expected flow from the initrd?

It sounds backwards to me, you should have the shared cross-functional
SNP parts in their own stuff and TSM can init SNP, or KVM depending on
need.

Jason
