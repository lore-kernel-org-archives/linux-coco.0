Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810370;
	b=cy3It5NDECRUVK4pZVBpJEkv5RdErRT8RadS7w+HoXql/Hg/eehCdF/rQ0v+SZy2rwQ8
	 DTacntdJR9eHc4FXY6MZ7rCT+KoxgkJ2MaBxul66Trbn8wdb5qOsWTBsK48I4xT2gPEp4
	 rZ2hSWNfu6KErEIeJlTqXxdVMekxDiv+uktvtzx42gyP1pVyDkt4fVBtbcs/TS2dMLsa3
	 n++ifmY2KjmD860+J3wwIYZJ1GTYX8YX6KhJOdiUoXtdbMS5JEbrFiYe//Mnipd2zJkAz
	 Df+jDLo2aOxvmMQ5Ibprh64jpfnCRzRG9IF0p0mzfhYPfVibxROxvU+aaZ/XUjiavNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810370;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=A0NNIN37esJJ4+1rjlKjfjqxzJ8vMS3xeWoEWsGcZvHECT44UPgHqntHM5/WPFgSWPEp
	 RmsiwmZoLDXPaCxtpk00lfbEh+vEpocwmKpduFne6RfPzoMUqWyhpm0fvPkcYa1OlxlTG
	 hxWB6LXMiTR0+3++o2lhgd+6VHBh+KcTYJadDW54AX7m7FxKBv0EVIc1/f83UAYcQXX1P
	 491ELZfBwfr1MFGticoCSGS60eh0LVADt02OYXkLxNpjCqIMISKwHh64RPFoigyYVKxJd
	 CmpKwUyCNuTvhn7WV2M3beU/Ixe+W4Zn0FimhNpUcnWWwMD0KVLXkzSVaq+ZW76u9rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nCiGX4ot;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19204606A32F
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 09:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19204606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nCiGX4ot
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810369;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=nCiGX4otA15RW6x92WSYMy+roDZeLrkGk2PQd+9uFEHz5X5CuDQSLUtyg28ydLMD
	ud7tbTjEWt7SRYpHK3VHsXzodMz8n43fNYdT1bclRh446E9zrgs5btk3LRKO2DPPnbM
	wFcvpJMvMLCa6G5BHz8jUE4YXVspjj4xxiIyfLaM=
From: Customer Billing <support@mslogicmx.net>
To: linux-coco@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8C?=
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3e67c3-1bfec0b0-6b43-43b3-a69d-fede21559ff1-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:28 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8C
