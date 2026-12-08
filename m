Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735592;
	b=Dpjqjlq/m0/Wt9gLOHOLpTqiUzzg7fevBvalmEFIY8B3qaDOPJSkCSqOowOGMb2Y63+D
	 MN+ydkX5LQaZfv4PnxoASk4xxIgIW3Xd/v7nb+PgIVJeIaLPizQB10oimMeJRCMnburV5
	 Nal1pAy5EqEu5qrdzpi8fxagNagkFogEtL/KfwZnChBkHVMLhRwHDA/emu28lQyeC2Zrm
	 Cp7qmpfhTmZg2HFvaPSoYWGtFlyMdLzoyYg+cURU+qahG+y3fQGov7oM/W1IX7kmEDxGg
	 1OU9904+L5shG0T7Oo5+bqvdKtQMq9PXttTUc2us/fwFeUU2QGBNkMz9HQilOE0Hpaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
	b=wEbfGwCp4w0dEICeFFsbxveULGRsgclkYvgckL+KjFUN3s9IXoiykaaVOq6uuRsNo4uw
	 V7eDvXFW3MDtV/h18CsmT6EW4IGUcsqtj2znyUjVV5vf8PNCc8I51GGJn6YsWNnJzMuyv
	 cedSqmHZ87OE0HDKve+M2V1/O51SNa7Or1vERfLA/fh6TH8HuAls+iGJgTuqn3FvPpQTk
	 FUjWpQ1F5VoTsNAhiN2t29EyCWXK1HynO4caweu7HX7r8yIJcfwzOIiBtbbtYLqGPM7R2
	 GZ5BaW9yLgGr56oy4UXM3beehE0+Top33C9M08PHEFdwcI7A6JtaxXPYxRVvSUc0BRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="Fm2nTy/P";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C37F606A330
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 13:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C37F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Fm2nTy/P
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1442034e87.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 05:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796735589; x=1797340389; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=Fm2nTy/PmQUxkN8Dzly0IA3l45Jx6BZ1A9F+LSGPx7/6/m/ZTrKawKguLXn/6lniYU
         U/Mbir6OirVpz0W4RsYNFH0TOSulNPaSPMnniBW/FA1y0bUPWn+Hh07uSNaDQS5fDzP1
         zftejSKwi84JKS4sk5GVsT2XE+rv0Usb5GkrehZOIIqykNs32gtmZEME2Znjb1Xcy8uf
         ptLMKYdNZEq0asIhb5XtmEGUKHVrybMJKPaCb/UWJyTwpfxdoVX8LjENjvJ2p66+S8yA
         39wAAM+fsDZaeE+rDkJbQLn0SKE+U5ZUKLiSORnm0Ft9ssK+xpRX9EUQ1mIS/aH3SIWg
         daig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735589; x=1797340389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=E0/mQGvEsVC98AJxowHpNqqAmBvtILuLpPW3A9LphypHkDBzSIetxYtTx1O7uNyd4R
         DWaw4L/qE8M+yIr3e+TSIltgzLue2S+DjrZYSSAXOTyO8CdzREj6HaqUnhBJYCZWjXuI
         Y21vK6dVTUdrqiXayLK/PTQWegxSv6v8P2HPutyuIFg8Z8UbBOMVoewMepIwG2+rrjUG
         c6Y/UvPIaJm3oCHBzEmyg+4nfdCdLHB/QqgKNhTe3hch34IT1eNv88wVelkEw5KY2YHl
         IlKmP+AuI6rs7elzq2TMgzK0xERR8Ty1Di9u0Iwfdd326WRsd171Xg2OAETG551Hjq5y
         8k6Q==
X-Forwarded-Encrypted: i=1; AL+hErGop+YYJlquzknEnsPIL0N2i8jsUfd8es3IoT+c3QMUqxL27Jow9Mz4QZLze6DzFg9ADVUHhe+I/vNS@lists.linux.dev
X-Gm-Message-State: AB4q+uGrleUfZKCwW1W2xnCWpdzuv0I+Bm/CIfJgzXrwa1CMdu97T5On
	PxdubuA5MYgW9b7eaqIh5QyQDA+wKpHbhdE4H7s/XQZDsIavEI9S1PRasfbxfNksx0E=
X-Gm-Gg: AZFdTZe3c+8bakJcQxQvZ4joZt6ZVSjIify0ENJgfLVwBvXOgxlSb9cf+79Lh2iz0r6
	zvHvdVXTNIioLM9eMRpiH6lBxP9D34cnxsQbYC+V7yXB1CJOojMCkm2HcP9tYYoD9ri/8W0kmSd
	6RCCpZO5Y0IQ0CJ07asPClcK0neXfdAgPnoo7QVjOUHTeSdPi7dEELNJHJj0QpkCr7Qu/+4O8dC
	jCKpFL5OKdc+ojle5T/i1h9S5qIiWjM8cYBAqriqJ+sOP1TeK/b6+YzQK3xUgEHxajwaKcOnKf5
	ZDasnhecpHEz0PWNTgI/R7QmIna1DFrYcNbhPUzEjuA8aO6wJo5s/u2IRMdhCUctGh+swr962uM
	ixqINt/4yXTOboLjEf7UKdbLhDw2nHwCHpo35BQAtrdj2x3dqokYDKVRkHUFYHcQSpIrL7W85kC
	iweVCaSo2AUqjJ6zAvnzBG5SI0GG1xDf3dDOppmaBWGKjXHt5v11fJpr80NkpKx0OT2Jp5G3JNr
	xGt/WwiBs0q/pnxegXH2oRdmTll9JqdHf2k/vyOyInPJvGrR5NCq6/VA9MfOyfmTbxBeILlPGeC
	/qISyqPJdy44UrgrzBL1jQDutJt3euLGNvUCYfA=
X-Received: by 2002:a05:6512:3a86:b0:5c3:a845:c32c with SMTP id 2adb3069b0e04-5c3a845c502mr710922e87.65.1796735589043;
        Tue, 08 Dec 2026 05:13:09 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c38fa28752sm2573430e87.76.2026.12.08.05.13.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:08 -0800 (PST)
Date: Tue, 8 Dec 2026 14:13:03 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axfclvint6AYbKTb@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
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
In-Reply-To: <20261207161507.GP1074888@ziepe.ca>

Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
>On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
>> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> [..]
>> 
>> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
>> >  name rather than 'ccel').
>> 
>> I renamed "ccel" format to "tcg-event-log"
>
>I'm not sure this is fully best, tcg-event-log is a data format
>
>but ccel/acpi/dtrm are who created the log, and userspace does need to
>know that, I think.
>
>Maybe tcg-event-logs is a new class and the format is the ccel ?

Does not sound good to me to have it as class. It is a format of data.
CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
within. I did asked Claude to do a little reasearch in this area, this
is the result:

+---------------------+------------------------+-------------------+-----------+
| Device              | Object                 | Format            | Profile   |
+=====================+========================+===================+===========+
| TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
| machine             | ACPI TPM2 or EFI       |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
| guest               | linux,sml-log          |                   |           |
+---------------------+------------------------+-------------------+-----------+
| SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
| guest               |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
|                     | only                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
| Intel TXT launch    | heap                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
| Arm dynamic launch  |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
| platform            | ACPI DRTM table        |                   |           |
+---------------------+------------------------+-------------------+-----------+

In future, there may be more formats to come, like tcg-cel-tlv,
tcg-cel-json and others.

Note that one profile may be allicable to multiple formats.

Makes some sense?
