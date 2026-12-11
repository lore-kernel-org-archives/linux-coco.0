Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018875;
	b=hH+k9M9GrTLNTVcyvNW+kD9HZPYlfNjmxMUuoFpir9uuEUTxbnGaUnVygE9jyR3KU6LT
	 yrEua1Mn9+nVIpiPwgUGgHDxOdvws6H7otGUuXu8VDa/XspI+/3KKme1lR/DxLNnAQbuL
	 u09PnQstzXw2HrNYe5+RrjccI++Prcw5+HiM4tvIh/uIctOuMo6fnP/KvPmBxpFPa5u90
	 N2KFnv3UsmtWWeDuLl2856h7b+QMWDO4AKukMYRDCjM1wEm8FqbmrMF8gQaMyFkEup+MW
	 EMPewJAvsAGjm1onbR/GT5mENG9l7bO//Jm4Ahj1UuOV9jUfkQEEt7F6X0BjhkPt7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
	b=VXTrGxIVjOSRBGAmtq+8mSDRS9XNU9V6Oo541XG4NadMpnv0R9kUe3egBzN0m8QE5WED
	 +xz4gqRg4JYX4pNxlyZVnI8LPVqDLSGU7OjS9jzZFTYh+VVpAhZx/aRxr+4r+ck3Mg4/O
	 LNPGJnWZeKVXlRpsMY95ZfCZp1/PXPz9pyNNqMaWzEHfwl/CxS5SmEI7iYll+di64C3oX
	 WX0wPEy5r7gJcXFDLuSF2MBEck3IWI/sJ4ZRUjk/rUEshB4hbDFPBK4gUKlH5oW0uyOlz
	 FAR+LmwfGK1RtJpB2l12OboldfHwqj65vX64TqdF7RAXPofmYVBu7Fmjh91+L4eEkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=VUrf7fg8;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746E6606A329
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 19:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=VUrf7fg8
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53639b8903bso11875621cf.0
        for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 11:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797018873; x=1797623673; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=VUrf7fg8EwlETHMvhGijfN1kpoX0QLfAyrkNXv81bnCX6QavXtW+0c/xdvN4x2p4Nc
         iIaWGRSbmke5fEOXxb4OC5OEoglevdQZSehwU2rnWStqYSyKwMhzG1QgE1iM+gfBpu30
         AdXYUX9+CwB4KzTacsuY2joq2ijq/LPtu+P0sbtHYDI28tMqUen0IwJjlUFz6d0pDM/h
         2OIf6mhJY/fo+kWBJE59Ynxh8u66jxxh/LtMGh8DhzMoPDiaAySrKnFNn7/CwMOzykm4
         W/jHb+DM4gjmH28m4cjT/ZKR4Sx7eyXg+0PxjY5XzHOQDweLVzleWy5ZkE973GJkzn06
         QycQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018873; x=1797623673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=whtMrMA+pGNF6nkuf/OB//Lxwm+GIJbwR9YLNDQbioECs3gNQYNxYWJC//Loc8yhQp
         1EFbVMYQt9dXXKrvXCPNoRd/aaVcodYuImP9UcCKiCJwegWnzCTuCaK5xr4fYryg52zW
         /icOTrCyv/Q4+TC6qr6HYBGVIzLnoUOqr7q2AvnIN34jeeoEx3E6wstvy6qTXWh8J2C5
         /9BkCVPtGo0jem/w2jSJqzsi+pDN2y+Npwd4w8/E4Ei8hzgcWnad1OBrJMqERSWtosMD
         8IYIKmSSR7j4lgIdJXmbtROKLnYnKIlLD6sMJpAugb5e4pgBcc4/gFVgVkWjhRRYiyLO
         Mq7Q==
X-Forwarded-Encrypted: i=1; AL+hErHGGkRTX2Kqc636OIiPhn6ja9jzD3wsZeIr3jjZQYPoiG3GnPVRi/EK4gm31IX9bL3yyMywA+bwNFh2@lists.linux.dev
X-Gm-Message-State: APuU4Z9pTO3xAmIw96nvfvZ4+p4hcAGg8aQcaS0goiOINHZbZxsrxBvc
	2jjR0CCrShtvbBQudGaApKWlPl5PaJvtM+F0g0BRLRBWpgrqRTGE/MGP2hn1PSeMotI=
X-Gm-Gg: AZFdTZeTkcQaf+0a3AwUQxwi9f2laSWt7U6EKEFj+pYrn6LAnDf0Xgq66brGfIgEsQU
	erGVqlWNIDh6VoASXCo3q5dIiXZoPTH0jvcsDDKOX3cHxO7F6C99NLo8KJchKW6ODgUoEnFIuBK
	emxs9Gzv0HXNpcXJvh2WOEhKl626Gy8JzORvO+nKeGXHTWTeeYy56tACjh9rbSYCYiI26/Tamv7
	715aU7SMat9etotZX8dgn1qz3hJwDpnMLdhGZKNTuOLxNb7JxXDkRvB631FI4/L+XliTdySoPq/
	m+DIqI+av84t9h8v/FxE/fFRBFzVOSvopSko9IsyY/gxWwmThHUQ8ffnFCu7TFy1YjEOxMOqs5m
	7K9qPP+PucoJoPP3vk5RI8kIsHD74g0/bM8I5ASqYLJj/bvH0M1UrAWM+Nm87M+N98Q+WIgmb2O
	XBhBTLib2UcrGUFrhJRxsRGag4FbiwncYeF7ZlqFRAHQDOwpImlE9ZokPqSzQajgY1nWCiDu2CF
	ICws4pYcK5Ufal5IZY5schLvhbnZub1f1blvXkcnv0ilfCUP5AOApM2GpGh/sAYpWqR000hhmjt
	MLvrvaUzk0UVqqXn102Yac4OpuFhT/pc7IOnuw8ruXKFfH385ZPLl5B3q0vijMP3dfsAI54Rfj6
	vBhDq3NN4YxwQ0zSfRlk70OR9J9a5lWvs2U99PPQLw5OJ3qRZnGuj
X-Received: by 2002:a05:622a:1ba6:b0:536:5880:18d4 with SMTP id d75a77b69052e-55ea6ccfee4mr3287051cf.11.1797018873324;
        Fri, 11 Dec 2026 11:54:33 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a7b0f54sm24257561cf.28.2026.12.11.11.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:54:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6hM-0000000DWxQ-0byW;
	Fri, 11 Dec 2026 15:54:32 -0400
Date: Fri, 11 Dec 2026 15:54:32 -0400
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
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261211195432.GH2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-2-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
>  
>  	memcpy(t, tio_status_page, sizeof(*t));
>  
> +	/*
> +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> +	 * refuses to connect devices.
> +	 */
> +	dev_set_drvdata(&tsmdev->dev, host);

That's because this is an anti-pattern for building a subsystem :\

The driver should own the memory that encloses the subsystems struct,
and everything should have a container_of relationship so this doesn't
end in troubles like this where the lifetimes don't make sense.

It is probably easier to fix that after this patch but <SIGH>

Jason
