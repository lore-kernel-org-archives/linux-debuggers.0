Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538618;
	b=bn1Ttu4BEx0pLzlKwAyOfvU6uebXM+IYOfCVB9wPV4PoTuyYI+Zd4y9JS+sWXNYXRCDa
	 rk6JKK1opR26AGxkYATcW1zg+euA7aazzURlc5QGDBAgmrOLBPGA1BuBdILTfVMibSIVI
	 HR1g1G0D4ZBCe1ktUFLNMMpj7SuYmkvOVYPAo6hH03i7qOPBArYSQRYeqs3I/rnHWEeC8
	 6/sdqIvBBleZWIZ+uXU3u4KTCVPcQ6wHrIzFwPaVkpqxQFOqgrtE0M7qOI1x/kn9aqVl/
	 PBc11PUYxgg7oocknHF1sBRiH62ZazWm6tNsLdgKHF/+PT476YDTUM/QC05fb4t02dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
	b=O02WtAocGKrwrblIjdT5pYlRICm1puYj4W7u+yLgwIZsnb9bshjbS83NqsXsjLUYcwCP
	 HDtHSt04ZtxX8wbDHj6CJpg7ylgi0UjFT/qwgpdbqSIJ53jIrfPZTLKcO1clM9EQClJge
	 stExp2ZUkKmAAmBr9iUdD1MGw5HiQgC7DMbON8EcLp8VYwOjO6mtV+3Y0ZafRAuSRS6dS
	 9/ZIZw0e6wW36+xCVY1A+znUy+fJpNtp2j5i9hf9K/6XBqKdBJhWTjc//TjAI1b9OA/Jo
	 avh+PaDyXOkMyRuFEpir194bcU0/rex78+09+CUisAtuwK52ANtTssNQspyQMqlnenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p5Wf/7+m";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF445606A31F
	for <linux-debuggers@vger.kernel.org>; Sun,  6 Dec 2026 06:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF445606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5Wf/7+m
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so501676a91.0
        for <linux-debuggers@vger.kernel.org>; Sat, 05 Dec 2026 22:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538617; x=1797143417; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=p5Wf/7+m3ituEcq9ZtXje7ZRzfhPmnJ76l8S25UFFGKxiVatOFVEmYfyVPbeNSM8qT
         SZld7N8SpZlIqkR8dpI1Dp0fZNeG15G2jdvjBj2v1R1fJT6GpOf7PzJLXpEJBAgzxk/6
         NLRnDBRHIWMO+e2gyoyCixNsCBllVu1M/tXBE6OVMQJOGQ+5RSwN152Yhl997KXLnHnL
         8RS5+EqJAUNsDGUOcIrvHA5MkvG6wfCx/RxrFcGUCFTfX18dkEDDQuUd54mwC5QdA0Xx
         wYZXq3E7RWNRrLZGGUWMqk5rGHPi2LSzpx5lYMhrAe8NTDDqdfIfAqaz3a39gVdaC5sZ
         Y2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538617; x=1797143417;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=kCZYSV4UpR/KmLk4/FPLKu9xzrXFcbJ/Us3iutj7/YpxcRiUwawgANRYDTzbAy4ZWy
         MLyywYR4irWhgqJ5OwdrXkmUON1UlfOhX3EpTztSXjK3wAEoquFqMrptfKN+DxEGKx58
         kyFTJdJtLMxJ/1LGcrwpaZ9z5km8t/bIQcyW6pdf/gmfIDDL0/QuiDbCxVTIeZwXY4bJ
         ZcxmFNqZv96/EyD7rL4CMrvjEg4efQovBis0Cp2xluDlB5tglr/SyDxcc4p2aRKeUHLk
         L2/vy3uQXj45Otge/zWDXXpM1fqDVqgopJ5jbiAlCQzOY/pgyjQbri0iwAJB2BWB9Yf7
         Eqig==
X-Forwarded-Encrypted: i=1; AL+hErHJSXZFPvo2CkdFZWTWAg6/aNuZPjILE0K+82D7ZYHS9/0hiT5LWKnxSPXWH8PN1t+fbQPSKF9jMCMVxdcKYFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmlSrkL/LI6nckWuLI5I8b6P41rrjBvjVeDjskGRBw++/UsvYX
	FkpP9iYIc5K1jbUMM7nRU+Hf123CfmIHRvHTmI1SsDGGPTYloNjWYatH
X-Gm-Gg: AZFdTZcwaXBj6RTKpvGwY5Qaxyj+qUFVY78fbNUfuDfsrh4VzQ4WNLWVPrPjW1GTfbz
	rqxnnOtmOK41pM6R1tYa2OCwpv5eG89OYpbL0AGgbTFIRI5TkrVqZ/3Rm/2tTeUAU1qmr/6vxYY
	DTLRrGxBeC+U2FKmqA7twLIuOSzqLcrj5K5Dtp1G8iTAvpWO0iHzcpk/pundeattha3/m0gdTxX
	uZALvIpaheuR1wF0FJqgFfR8bh/yvZRroXIojVmqYs4UVsTrhauALswz+OoF+b6pZHju9tGHO2+
	VBZN+VrARvHSIzawD//INN8RcvEqaUxbDbfsTKR2hez8LwkzwpAKUYXbufv7ekFFHgBDED+w+3G
	ULOCXId4LJ67hjO0O0rKuZtUBZFD7w/8UiLdwEVeoOWjxhkKu/s3tlupPgQ50Ww73UmOvRKJ7/v
	dIKpqYoUHulvrWVGbDOkQYtsNNFVt3nRWTYv74THmO4+9iF+idwGXZn2vMq15TXnm8z0OPiLgpZ
	NML5zb4/ecUQRgEGlHsSsl4FH0IwBtVXNGz99d2ZTvhf3Uc5pdoNMMClbBG5n859SWZCndeqACV
	vwPdYQSta4RROWjWihKrpn+U67i47FN/+RM0VTNU9hGlUkeG9khhw3di294U7vU5/ER11UJvDEo
	OjiDB+eEVtNc9TKunMs4OmhFBliTQJ2GreOS1hOcOiOgT1/PHRTDIZ9OxX/YVJw==
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr6653961a91.47.1796538616942;
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm16875360a91.4.2026.12.05.22.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 17:26:07 +1100
Message-Id: <179653836707.1483123.8470666280016473618.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Ackerley Tng <ackerleytng@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zhao Li <enderaoelyther@gmail.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-debuggers@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Omar Sandoval <osandov@osandov.com>, 
 Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <sashiko-outbox-252190@kernel.org>
References: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
 <sashiko-outbox-252190@kernel.org>
X-Mailer: b4 0.16.0

Hi Sashiko,

On Sun, 06 Dec 2026 05:44:34 +0000 sashiko-bot@kernel.org wrote:

> Does this container_of() drop all inode names on kernels older than commit
> 2420067cecac ("struct dentry: make ->d_u anonymous")?

Yes, I'll use d_u.d_alias on older kernels in v3.

> Can private_mappings() walk inode->i_data.i_mmap on the already-collected
> hugetlbfs inodes instead of scanning every VMA of every task?

Makes sense. It's a bigger change, but I think it's worth doing, so
I'll take some time to rework it.

Thanks,
Aveline Noir
