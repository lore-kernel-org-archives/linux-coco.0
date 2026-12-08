Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743299;
	b=fq8P3V8RNt/+v1tfvtxSb/VHGdiIae0XPl1Qb67QNVKhqfnWZ4zij3LTxqkmqCV6CW+Y
	 8wrWTrUrBnAz3q5cJ+sZCGyGVFE/WZvQAWISBMUoFr6geiVQa7BhqZcUS6ccildU2O+el
	 oBjsO6ax97KUEk4Ny7Xy5E5MAcOKJ7tSRDbFUtrBoO80Y8R+9BgjU3QNCFFc78yfKsWad
	 IzXx2gPDzQ2DudMjixTN+Hl0lwp4GJ+GaVFfvmDCAPPFAw4xIQMe7mJSYlD2IJlWUsYgw
	 J3Xvkfb1Lq8VvjDWy60i2GzK+/GEkQQAjQBpfstx76cJGCKO+BhczDsQXudSGMEnxyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
	b=1G96Ecc7WjYOuhMB6ptd/9aR3AMGx2lY3Zd9nEcBbAjKFVNu3YW3r68jcQOliu3q2tNj
	 jEDpQWWauRZF53Hf02zIi+uDm4UecW8wN3SUIqvtNTkElHu0Evz8HUm3J9nTR9ptpAMFJ
	 L5ObFXZnpHGmj/q/3MHVjRwHz6t8IMLQjpedCAVMS+5PWLWZ26guDci4IdqnVfm0J71R7
	 8a30YudHRP8BWSi8Uqid885N+UCRIEVUNh4WwolmAc8vdSKee2S8Ynr+EJBVIfW4U/N+H
	 zz1jJYUWJ2mXm6wb3/F2qH6GFi5Pr5yUYs8ADmFjyut411cnW1R/pRsLkJphNUt8THA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxAPRXIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AE0606A330
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AE0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxAPRXIg
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad2c6491fso605224eaf.0
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 07:21:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743298; cv=none;
        d=google.com; s=arc-20260327;
        b=HWA/+ZB+tpNapS9wDEtq3FAE5PFjRUprMH9toZnfAw2PXwCnOTLdxJy6R0/CrR9xup
         HNLTU/W2rL7DOpJbfxwZGAaWII8ERBOfST341ePGvSQES2dyqw8sxU18SBBpl8D89j5o
         aU7il1oAAj+JZc5HdZfSYPRSBLLeZ90SdMZpODgTK4dSUvc+Req2P6tbCYils3rA+NAs
         XiKu7Jl9ra+eAOU2sSQA4v2vScG9GVlQ4ppbKpuG880qzfVLho6RZU78s9tX2GiaOlJd
         Rx4VylcVvFDbeZ8Ldx5xJ3ysyEK2GHNMl+w3JHDZlAYqSpyl4O/kunEgZWlL/E6h095E
         hs7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
        fh=CLbhf013S4spPZ5GVxH0qEnOxsfC7aaFRLNGcmtDaUs=;
        b=Mn6DwaX20Z3LltyYOt4S6EAw4suI0O+rO0LtJNahutf1I7bzjE+bWDoJq1Tq+VJFYR
         DdrS5c/hyQL+1IZblhwyJvEy1O5TGTX+EIUMS5FGViZQlos0Dsi0/dANbVix0fcN3bkO
         QN/xLoQXC8A5SJhh/jzwipyYRk+Ei/rDsocGCQDCcD/UZcpANUAzSi8ByK9LKvvmUHim
         zgXMmlvAM4A4g8p0fhcnCDNQZByes01OFxGaXw8SPjV9rGbZrBPj68w+mqg70+QpgPRB
         e3vCHEysKX3AYM/I+1oX0I4rmiTq5Nz5BSw3iZqO2lmlOJvjrYrCaaxhcEByimQFoGm8
         pKQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743298; x=1797348098; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
        b=MxAPRXIgOevvkSKd1f+4oVGi9Ay5BIi0RiJ0orY/Wqahc2Sujbv7rD721OTNkwMWRB
         1XVB9FvB3ndvP6yqqFlSKI9nN/CuINJMVSZyQliuEHTKm7ot/nmRnA2+39IaZPBUG10q
         Bi7JLmuBcZNv1TjG1A1LCWWZCCw4LczZ2nwLIVEXpaxFZSAc/P2dNe9wUy6/mqIQrMLj
         xZD701Bh/VWdHe+6ZgQ7TjhnxgtCiWNuTy20L760olWqf1B9H+FU/+TBnwdZ1MoGEFyy
         OsC6zibEcsg6w7vrdfPng0r/3AHjviZHIQwBMuUg6dmlZGBhpMWQKxkkrfYep3n2+jtk
         EEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743298; x=1797348098;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
        b=kYXeL58K3/Eh2m3v26VyGcfQdMpVsJAkxHoBI45L5VDMdw6KL60tyb1DVGxkdPnd3E
         KYStylKfOOcZ37E8ki99sBxezBY/nEWeqZnMSCnmSHM7l2gFy/WllqI2XGzplrmGBDlm
         PtvApDW11/n2lSGRGsFR6rtp9DOiL1jXq5kF0QYIDJx0SOOR3f6VvML9408CLx3fR+BA
         vHrqZAe72GHz7+115mEWYWrffyVR+1fInQJfSs4lERem/hjAFx+vUB3TqmZnkWEo36wY
         7jT//QKC8YnOvMRF4LeAmZ+RKRwzGJ8D7aiyLLvLACRePBhRnra9g0HCoCQ0cQkS8oiI
         vdQw==
X-Forwarded-Encrypted: i=1; AL+hErE0TGKlDTS0CIk/m3wYL6YtUG7o8g6hzhg6ZjGS1b+0ih9p9xU30fhgzmBTbgEbR3cjsPGNUbesI18O@lists.linux.dev
X-Gm-Message-State: APuU4Z8PzAnu73DQiOGG7qC5v+cL2DjgKJJ7cZb92nThQ6Sf5lfNX0We
	MYDu0LKlzkErse+D9u880eTQNebS/+Rg+OxFYkIJIpssmaVbPs1EhhdvlbWkZJtXNq/59hPvePA
	JQ1GswY25U1e5jPAffNu2UFuk7fEDbTo=
X-Gm-Gg: AZFdTZcWeWvrpAd5ltet1h1OgM3HVXk16ro6nyDPSqXP6J5qR5/fv1xhcW2yFAO/QGm
	QLokSk/TckfeSZo+wILgYgqqSVK/omMpxN8OsArg+3eQmxF+/BC2am84OBkJe0J7k5ZZACvefhp
	cnpvWpKITAcd3eCWd26WTnru6XFT86Xia8MZ6XHIzIRWKAiiIVDDl4ggO1C9zSdyRO+FQ7KZWNF
	Xl6JIKVDp3lIozIdk+sRFBmnRV63NF2FRBn/6gaKoTwcWo7MpLOdRloxYIHzCCEUDXXHiILRCzv
	03LocfLf/SJwPCSqVnq2PMZhV8iF99Br47G76OHrLs5WtRleOmIdlJdykQjlLZi1D0pHW36wYut
	T44fbtzvobp/fuy3pVJtJq/AR5ctfAaZEsXW8K83oqayXUusFVJloORy/HDY=
X-Received: by 2002:a05:6820:1621:b0:71a:f24a:a3ab with SMTP id
 006d021491bc7-71c1b05030bmr2219280eaf.44.1796743298131; Tue, 08 Dec 2026
 07:21:38 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:21:37 -0800
In-Reply-To: <b7aa7714-d331-4801-8c1b-27fe6fcf8a62@amd.com>
References: <CAOFUVe5OvJw7SKNLc=9MG3BroVcavz+6q6N9Eg2ZtmnDHVmNZg@mail.gmail.com>
 <b7aa7714-d331-4801-8c1b-27fe6fcf8a62@amd.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:21:37 -0800
X-Gm-Features: Aa3M54oJ5K-1FbFcdHxIe-64x1I757I8pqjzzWhDlY5UHQfOrnB2wOQ0AaKyIzo
Message-ID: <CAOFUVe48HW4wza1ya0GXQ_Xoxr-1X57W=5pu8-6uW1F-aHsqCQ@mail.gmail.com>
Subject: Re: [PATCH] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
To: Tom Lendacky <thomas.lendacky@amd.com>, Yuhan Ren <kh05ifr4nd98@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Joerg Roedel <joro@8bytes.org>, Ashish Kalra <ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 08:02:01AM -0600, Tom Lendacky wrote:
> If you reach this else, then ret is ES_OK, already. So I would prefer to see:
>
> 		if (exit_info_1 & IOIO_REP) {
> 			regs->cx -= exit_info_2;
> 			if (regs->cx)
> 				ret = ES_RETRY;
> 		}

Thanks for the review, Tom. That's much cleaner -- I will send v2 shortly.

Best,
Yuhan
