Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893621;
	b=VVuD3w3nAK2rWhBoGywrs/qebBrnOC5OTlgDaTJ7At3zRVJ0+2bDrNKmLOIDWCVOzVTZ
	 CRyzO6iNQNjE/zyuuWA3Oj6dldxNRfNsUblWGDcjWjqL1sJ2nd0D2SQ2XCgUaNzCopPkU
	 vbwvsS2oBMIY5oy+AYqDHqMYbDKWawb5vx7d4OAlyRCIE2FmcnznVbQzCegAeleCVrpb6
	 rYA2IYi2/+YpkDoW4+r56Jyx1TtKTjc+Hs6Ot2Xu3QjKyrzL5y7fDmS2TLpTAfXR2PwyS
	 t3XrPMEfDkWkPJevAAqYpbTOLxfr3zsWBpKEPrS2NIJBP4giFDY1AAw6N1sF/c24haA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893621;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=5nF1pCxncKr/rpEa8wYuwRb8Q28jMfZtjYSCU683dgF0WxSCNJSVn0bkRs+0hE79xaxu
	 83ZYjJNuLVAzTon2KjjNx2VyeW8YkR3aWM+AnoUwY96HFM9Dhb+fIdzHM+8YgJqwhHRQZ
	 HxqdrV7oGqex692lvbUvjsjKcVxWErtf2IgwVgK5gY4Emn0rWRFi4W22HvQo+vI0f33S2
	 hQE59fK5g+ocl4dQ9Bj3Nf9UiVIoIEJHWVWS8Sf2HKBqcSyPWlcNfRdHLO1saOTCO3md/
	 qrNTQkwQyrk1+gaxdvILB09s9oL1k4hDwy2R5EWGuWzYAv7iNJyJKPp5CxjSTMHe58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=ReTqbK3F;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=ESe2LMqX;
	arc=none smtp.remote-ip=23.251.234.101
Received: from e234-101.smtp-out.ap-northeast-1.amazonses.com (e234-101.smtp-out.ap-northeast-1.amazonses.com [23.251.234.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E50606A327
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 09:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=ReTqbK3F;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=ESe2LMqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893619;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=ReTqbK3FRZXXmRlvbz92moFPk78//+J5DejCg9CNC7ibrJ04nL5TlGL7QYJqlENK
	A6tvIIyHGgkNA+L09QkmsBES34F1X/NOsDqj8JGe4AHWgHR1+VkvII9N5jJh68lt/9k
	skxNYhwWHKas61tLFOsuCQcboRoPlRKViUI8ly/eX8LYVdJWzQeOHs8qWVzYblqDIKL
	uEWqvCcDuMtDP8SpMchV/qXwF4MUr/YDW1S3oKLaIIKIfu8FpYadMKKbwoPnfEh9tm9
	HomHt82Hx5q6B2BnWhDv9Y1WN1jdLQgLO1XMdSwCV+qozifKoRh4Pp5eomm3yjNAuR1
	yePoV4Qn9A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893619;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=ESe2LMqXVUVH5ev70ar74SWd4IZGZKyT9hJgSH9ss5/my0pHOUierJXExRLiA3cv
	xWb+cYlLzLbepNJd71kZNr6w60PO32LCJh1cdwUpXnI6BUqE/mnHWautzOGNxhUqHuq
	aOwbEs0v5CLgskJJ9rAghRrI1mQrRJFHzIVjQUNY=
From: Customer Care <care@chinamailservice.com>
To: linux-coco@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8D?=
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
Message-ID: <010601a25f34b54c-a39a82e9-a0e2-4e15-91fd-0fb3b18d6bf8-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:06:59 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.101

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
