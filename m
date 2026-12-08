Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736759;
	b=ysIi+GLp4QBnEtjpWAOsigiBjV/fZvkWbiJkcT0XcchLSQ9U4jrcnSBCb4DEcleuJiiU
	 MJczTpVKLlXMyHCFXiKyrR6JrJOIiNv1Qgxql/oBx2pA0QadPQti+WT0lZpgL3uYhf9tL
	 knOaoXm6Uw81H7/4ZKoAZ9qDCKO6hN3O2/uR80jZZUpy+oXDFZjAQjAlyim5lDhUtwVHs
	 9kFIc6BnsAPdv1vz17q+fJ8peB+xcn17AdOi0TgBMBhP3JlWC2r8GlTp2xJKDiwGQbPhM
	 9z2bBzujiggbDE4ELmX9hbY5B7r6OgGNV5CFky4+c1nxBeK/69keoQt/4XROy6IK9Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
	b=JcN5rTjeNmeHdXFLuPPEzSRfETyLrQFLWM2vIj4X1U6fxNh90bjyDrPW55VFg0zk/144
	 mYwgQHhfVwVSWRypRDVllWBDM9i6IRfDuxQ6VrRWY8GtJdyiXjk4cMHzCF8sqPer/dGNF
	 2LgA3Lds8VFv4mMIG3DtqucwUi01xu+vSwLP7E8FWJOMS0z53eGdzJc2HmnJcFNjeadod
	 0s1kaxRqKxQ8vK3tY+atAJ7be99Z0mY4eaNxZyV+/ELYtHZyULdxxe/4p99FbGprLxmz7
	 ldizES+s/IL4HrRrTDGaYown3sFRPBUkSXYwIMki6J1jgvjBMv5hqNYloOjS2wq6yOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="X/4htQA1";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0367B606A32D
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0367B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=X/4htQA1
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7badcc59so438811685a.2
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 05:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736758; x=1797341558; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=X/4htQA1lEQ3up8iK0nMGA5Xbexzmc1PulTOekSmh5WdSwM0bVPZoru9gubRLbig1J
         Ng/N6+OPZ+wTAPgw9fR5Ed7wg8pVOFqkiqY/AgVz8ApBTkykOhkmJTfBTPBw3+iRPGzj
         lUvotIyuUZAIEcd5+zCSa5eOXKE8pD1wHQFD1W86iuL2N1/HieKiP70kqmhcoiMyeUf+
         pXMLgphgEbBaD9W+SWiil7dBYSVy+yMuVy7YLEH2zH52V9z3xNSO5qXCPCM6ksRaeXET
         cjSIIXO9Rrzk3wYB1uckJccBxIJFdOM6ttEQNXKT3SmFnexNn3Qs4ANyINkcm4ZkeYVk
         N0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736758; x=1797341558;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=kAVvkK5Dtm1eX3eqKQqrSHZBgU+kPuoISim8NxOJ+OCSSD07miojmKVPfPRXhG6l0q
         nuJ0zih9RwwARErAd7jXLhAyDJenRf7HdRwYKcEaSTugYi5qGU/diKBQAqKJEG1PSxfU
         HODlxYiVvw1dxU2aIbXecpzZ5OrpKA84s9NwikBjW6buquatJ+d5iOA+9lcSyyO5zM/l
         v0wKtJMqztS+UsaVfXUpPSxsBp1fcJXe9Sja7JHR8boAvko5eV7l0bZCg0nGKBv7Wi/g
         nzmx69qOeE/u/mU59oJKws3RBfvDHWoP7juQfz1wsPq125+pudArlTjRohL7A5VhXuI4
         KZ7Q==
X-Forwarded-Encrypted: i=1; AL+hErGl5ZJ6ApsaHHfKI8X4gKDKrn1O1N62UdrN+6egQahEHtoOLZ1HHi4DxyjN6hIYPeimd628xdV6WMHs@lists.linux.dev
X-Gm-Message-State: APuU4Z/u5v5V4WOYNoPKPzPug4kUb+DLaopTbv3+v9P74wa8O4n51+tM
	i92JRnyq0s0EeNn8+ZMkOQ2sVYzqewQOlqfBryjrWnGiFm6UqORb+0t5v3EHZZEG1Qo=
X-Gm-Gg: AZFdTZfFpujbKj1qoI7fmIbP4yMyB89MvKiYReNyK0CeNCl0S2kxLatg/sNeW36IQ3w
	0t5keWtII9Qhuxc7yKLdSmBkEDUEsSmU5Qc4vIiWrBxa59C6KLdCf6Cuxy4tt9VgTROPa5lGcPY
	x4O/d/WPpzIDtwh8Wr7cbpuVOjBnRx5RA7YvqQ1AG+sS+ezzrFZ0MwCFhZK0zteiBhvRtrjDcvZ
	oROlbz7msaQSSelcub/C1v3PRKKpJcosFB9bTJBTEunuAw24JcO1plmOESUzFmfclAcpchXd0hk
	i+OnBhKrC1OI6fvqjxyuqtcX5jsiGlfHAODBfR4oay21ulty9xtaMKf4bvV2c6icoPIWL75imW3
	Bw1kHjz7cYxG1MjVSO5hE8KEZhXq/f9eiKg0Wa+ePOaBP5Dp6IOMKx00ZT1fOaivPp6ac6y1Zot
	iZUXELZ9jv7akais+8xwtrYvk5zbxVnAcW4NY68qB2vF9KGnQt63WIWHqT0y3ok3LZQmeaMRVCA
	41VVcOsOdm9/14TWrNRrRue44+aqJ9rtFcIn1sODTr6Wx43OYA6yF0Eh15K+Y4re8JNzJ/fiAiW
	GzSeKLYXfGFoYq9RNIWbWaLneLojwV/Dfb2lPL9c/c/94o79EmHwJ3mTBtjG2baGKdi4a65hTT8
	C2QrmKduFTvsaVhaJ1GTgpfMZa75zwMU=
X-Received: by 2002:a05:620a:6606:b0:949:6775:470c with SMTP id af79cd13be357-94a8267e33amr1899478385a.9.1796736757851;
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5180a5sm1176045285a.38.2026.12.08.05.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavJ6-00000003PUr-1QBI;
	Tue, 08 Dec 2026 09:32:36 -0400
Date: Tue, 8 Dec 2026 09:32:36 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261208133236.GU1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
 <axfclvint6AYbKTb@FV6GYCPJ69>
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
In-Reply-To: <axfclvint6AYbKTb@FV6GYCPJ69>

On Tue, Dec 08, 2026 at 02:13:03PM +0100, Jiri Pirko wrote:
> Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
> >On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> >> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> >> From: Jiri Pirko <jiri@nvidia.com>
> >> 
> >> [..]
> >> 
> >> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >> >  name rather than 'ccel').
> >> 
> >> I renamed "ccel" format to "tcg-event-log"
> >
> >I'm not sure this is fully best, tcg-event-log is a data format
> >
> >but ccel/acpi/dtrm are who created the log, and userspace does need to
> >know that, I think.
> >
> >Maybe tcg-event-logs is a new class and the format is the ccel ?
> 
> Does not sound good to me to have it as class. It is a format of data.
> CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
> within. I did asked Claude to do a little reasearch in this area, this
> is the result:
> 
> +---------------------+------------------------+-------------------+-----------+
> | Device              | Object                 | Format            | Profile   |
> +=====================+========================+===================+===========+
> | TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
> | machine             | ACPI TPM2 or EFI       |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
> | guest               | linux,sml-log          |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
> | guest               |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
> |                     | only                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
> | Intel TXT launch    | heap                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
> | Arm dynamic launch  |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
> | platform            | ACPI DRTM table        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> 
> In future, there may be more formats to come, like tcg-cel-tlv,
> tcg-cel-json and others.
> 
> Note that one profile may be allicable to multiple formats.
> 
> Makes some sense?

I don't mind a 3rd classification enum, can probably use it elsewhere too

Jason
