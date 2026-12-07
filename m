Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660110;
	b=XOUEt9LM+CYcTLtCedjp4RP3geObFZSbOQc4eMddZGbo1TQosKxd0raQpOf2aQnUZvdf
	 hUDbBmc8luFYGW1KZR0FafdZvLQQwRxFzyZow8S5S3OwpUq1s4W6BfLWMu8gC9iFWnvf5
	 hi/IyEBxigHTj/thgRUnu+13saHJxNRXIs/54mIidEWsYjtc9QjUyQFpZbNj+ibfup4kQ
	 dN7gW4SFVG5Mqbmyj6bj+s9qQaV0uNsq4VH/l5LBN5GEf7jqPFFX3NnChik/5I7YHrcZ7
	 1/NCK+ae074YZfRLHp6trBR8S9SAkqtY6WfaveX/hfybIlWZEvF/YAwXoFTcCQB7M7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
	b=JLypTj2wRG27e/HBDwF6EYax+r/lu7WJifHXOpyzpxv7bSGAslNvaL9v5UwoCYr6djqh
	 9RVTwe9o4/x8bcmyR1XqQEWwmgpnc84ZnC1XORgHCRbGBVVVa924sbKygFQZtGd80FW4i
	 iZXgsfYtPfpw1bZG706dDsbAh4bOAX04Q2kYQeGhWLsQh5SKzqE7olaX+pmMDHoAS1Dku
	 QanY9Add8+7Xnz3fyHhilBg8/ffPzMkq3jJ1OmmDq6GgQ+K1kk7Bm1Qy8jH58mGhdDL6R
	 oo3mLPlFN+I66/ikFcGehkJgRufWc+YH5UdLsUpE1YtZI68XI+wKN2Tx4RUmu3VYEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hrz6kVFW;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E2D606A682
	for <linux-coco@lists.linux.dev>; Mon,  7 Dec 2026 16:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E2D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hrz6kVFW
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92110499585so32966666d6.0
        for <linux-coco@lists.linux.dev>; Mon, 07 Dec 2026 08:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660109; x=1797264909; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=hrz6kVFWndN0MkpYxDVWq0r0kKG5dwHXeQqFXoQgBY4limGJ0R+5bSZZYPAQ4pvPz4
         8p25cGxoyRHmE2MdNSroKfoA9cc8RzHAbIBfmsxwVdjDH9UjVNjaFyBledpnrzvfXWYi
         4RctgLFHY49kl/ZwwpshO0V8GlbqtoE59dN2jStiCNXzYMLcUq6T85erzo3mLPzM963J
         iDY7rhEgWIFTDHoWz7blfWbbvVvDGnM6YUpkT6zDMRzEPf0YFjwun/yxTaSJzeOHLWr+
         Njo2a/EYzVuLSZjNSPlJswC+epvKv/7PN6/bxKZlVaw2uIKZsx1v1fWQLvzUKgVVKD9P
         XFtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660109; x=1797264909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=L6Wg9XZGNi+dpLOlAUIU/HP2Vozq/FtydcBGLhciYBUbgNwVZSbMNMaPscvBmj80S6
         pesIy7KR8Zwz3ifPFBYrt//2HOBcRaeWmBp2FglRbLU2hbhfGUvzv21EsBvaW+kg8QF+
         nQFYuOlQ20kc3wm4w/VmH655CA/wajWy+aVhbAqOrqxKwI+PFAdGr91xTbUtUdGU1We3
         8r/IsQ8KD6N/qST2WhMvGzDYcaN76iekwROs808U3xkdAdTYsew3EjGBuFCwu6XalIP5
         fpDqPFqmS5W+a2nzR/b7eRKAn3VQO/dBIwXt+ARJBXDiKFvxbhGzlrmzUqxn44Wq5Ay8
         Dkmw==
X-Forwarded-Encrypted: i=1; AL+hErFPpk7chMtLm2oiu39GMs6bY8m/3dIMw5tnj1n8DwTHCsWYa6N1/UOUtPPrfKTNxrTkncdM1REGwQoy@lists.linux.dev
X-Gm-Message-State: AB4q+uHwTbi9DLO792EQzyLjoLswiVnjg1jy5v91994YL8wk6FDRWodB
	obRI6X3u3Sa5OnUaIGgWU1NbAHOj/+PAKcSqQvPpLulnU61vDRQwnURv6AOoequ29gSu/BMdJVn
	O8ukg
X-Gm-Gg: AZFdTZfuhKPdGr1V9XiNUjf/FcWedFW1HUVHS8Li9ymGtNQgRPFl34nZQWFPZzueOGs
	ejoV0+m82QfHdAN/kSd3OR4l1k64iUOVUdJ7nXhM6EyF4/sm2ZKtoWEUxuvcqKvu9Z3LDJRg1hF
	FWyxm7mShQgAp3793dmzCQBdxsBP4225VxU7QeM0LpBkfxxF08kntCxFAn9Op6trgkHiepGLyeo
	idtGSJr7P29I3feURpDQ63OYQL+4jr70OwoqIGQCgWUmYieLtHdWKKnkH/Glda3LisUwOQWslP0
	yZiTPzHfkoMlD+k4+3N6ARH7GkrDZFmf9k+jQfkTDdfoM4bi605ZGY/raNfnKG3epR37rE3Qq/d
	2xna8qv0vmuy16EBlUtJA5Bb8rUriQEfU3dgyQR0uW/0gp0AsqDeVi6Z8MausAJA0grX547lcQ0
	AV4Fc9TPbPcR13MBxst+SOeIE32Wp7GBgKjD9cBBi5H+v2lz8EruBpa3h+7SPpPQRSdGsXTJrmN
	zNAx5QkggBOVvUkjGXri7Gd1BNpXwIFNwkb3tIE9OGjNNg7IJzGfUQcv1+I3secAyy21jW054Ua
	HAUyD1UtVX8nNmdLps7+0uI=
X-Received: by 2002:ad4:5c4d:0:b0:921:de4a:f696 with SMTP id 6a1803df08f44-921e244f227mr169254056d6.10.1796660108438;
        Mon, 07 Dec 2026 08:15:08 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm91707636d6.38.2026.12.07.08.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:15:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabMp-00000000M7u-1ILk;
	Mon, 07 Dec 2026 12:15:07 -0400
Date: Mon, 7 Dec 2026 12:15:07 -0400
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
Message-ID: <20261207161507.GP1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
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
In-Reply-To: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>

On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> From: Jiri Pirko <jiri@nvidia.com>
> 
> [..]
> 
> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >  name rather than 'ccel').
> 
> I renamed "ccel" format to "tcg-event-log"

I'm not sure this is fully best, tcg-event-log is a data format

but ccel/acpi/dtrm are who created the log, and userspace does need to
know that, I think.

Maybe tcg-event-logs is a new class and the format is the ccel ?

Jason
