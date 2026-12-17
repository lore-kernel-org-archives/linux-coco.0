Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491188;
	b=MpzySlWyvBEuHfjr3XqIdFSpXRoVIdoLz8w3ihRTBiHqALTA7IyGh1HvnAJ+7z5ZYAii
	 Fznx23gSjHTlSaaloZTXDt8E8Wfti8agNa69aFYkVwwhZZCiXQRslayAfVU6u56ObDAiJ
	 p227EL3MUO4D+bqqbU4CbupXvoJKosJ5T+fRrwlozOTzT7V291QxBwkNcYpOhl3h1O/aK
	 P++N1hsvhxl1TDZOFlC8crQY6J9F7eUU9ctS73B87p2tpBSddL6z8STloGExy+WD0yJ4E
	 GjrVpPNoKSzBUJ82Q6jcy2Vs5C6NUCSgzF1AiNXsTlbKXiJHX5Pr7/K//bFqs9Ppc7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491188;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SdQYNp0UBmQ7/+GMfw4z5dpPIs6dI5Ca44zEFnrIGBs=;
	b=5o+GfZfLnvjkjkJZJPwqSTUHypymHnpuN/wvohrxPUQq3k245GnhPISpf7miGiOGPxsa
	 IoQHr83iJWBLQd7ESEGP+NX98UdRZy9pJce+i6Zx+JoMufO8LeJ2eapRiaaafhmb6TmbX
	 /pivi1MY9Y1clZqR0YNeWMflCtXG3A+s5B/HcSoI8uZcSmpLSyjE5A7EKFW4qzRA4cAdB
	 63Gf6ADBlQG34fKsAyWvgw+RIGq+5Hiv6cxzoOHL5yxycdwiNYaZfp4lFMoth+8FhgKt8
	 bDy9uf4icBXiQG6O6OZkWLo/LfpPPSzhfl8zwhRtmBTvtpFMk7pfYwzaWPT31Fa/qRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12B5E606A31D;
	Thu, 17 Dec 2026 07:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eec0632d74271fe6a0d.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:632:d742:71fe:6a0d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id D4BE4246B4C;
	Thu, 17 Dec 2026 08:06:20 +0100 (CET)
Date: Thu, 17 Dec 2026 08:06:19 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: Re: SVSM Development Call December 16th, 2026
Message-ID: <ayOJ3off046iZrBa@8bytes.org>
References: <ayF1F7Clc5aFfeg-@8bytes.org>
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
In-Reply-To: <ayF1F7Clc5aFfeg-@8bytes.org>

Minutes are here:

	https://github.com/coconut-svsm/governance/pull/132

-Joerg
