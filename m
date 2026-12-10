Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878450;
	b=3I9tlPnpJEETcZcFnKDkQ9MndbSiU2Oeepxu5Ez7fPl3/jwiQablid5CvjIA9HHxgK1e
	 +yKPSzEjYANdI5kNfRCiFM6oNnWYFVKiWBkyDGBY3ym4PqIfAFaK8hsAtc/B1GGZc0SD5
	 CxxM0GUvrKiKs9hiIidhaP1A4oY7D4AnTFJIzS4kNWEajVg+x5bsQJKZsqDxvlcXsOusz
	 itLHtQosEcHFZlvGOnCdOPyuniNWogVHH+eEt52NO4tp8AwdUwK0zjivPqZyPMPGYEUPE
	 HpIFIDiIitPgKSlAHGT7O8L9dqPU+DM2wbp/vgQc1ey1DvpDCmIoN7+6mIxQX1dVCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
	b=4R1jih50jyv1PS0qpIKkr29+iAlMofjPkrR6dagsDuqqxpJXZwMiZkerUYz6D/qeVSKs
	 FaV033PuIfAm/4AJl8+RNjIgtjkQYwln55TJHtrMdI/Up1jirLgNvKzAj9x/7LrcsvDuv
	 J9eVelFWGClAS8ua2snAF9Z2eQ6h2fbE3xYuSyvltq73HN9gInMM/Zqc46f9Qo3+ez7Gz
	 PC2IKrUGVeDqJXen7yIKXnwsVni7UyMm0RQjF/pHLNCNEW/JgWs3FR1hm1b6p6qN7+4j/
	 17OgyxPsyh+3u9sP2c3QSiGNtsLfp3emHcNJjz2/BTEBEVw8j/CNXq3kKD84Tl9INlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ0KtUjc;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE12606A32E
	for <linux-debuggers@vger.kernel.org>; Thu, 10 Dec 2026 04:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE12606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ0KtUjc
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so6155025ad.1
        for <linux-debuggers@vger.kernel.org>; Wed, 09 Dec 2026 20:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878449; x=1797483249; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=zZ0KtUjch9UqcPLRRCaoasOeo/XrIxN7XMshXP6+xQbM+e4ATrnvplouXXtDDtCeji
         9fqSjhDckg0qvCljQOwLtmw0OrCjJmgP8SRwz/N9ga29vEVX2JtxeADyMIIW7XKo5An6
         s7Gmk6C7SaRLi7A7qw1y/aFw7mVMJ7HYotjF/FR4g8oFZcN3jPWMyR6dQdgEqLxEMq3h
         FFkLocN1vu2Kc6XaxPO43Pg/Wd/y4nsk+ExsyGvA5/V0jLKXzv72X97oxzI0CkjCbcHC
         meALlPF7LZ+yV4Fz1HT4wCOiDGN43fQvNZ9cJ08IogauyRq2JUnflu/LICwQ3/CLamtH
         C2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878449; x=1797483249;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIF1lXGxfSHhQ9HYTb2cTeBop/Z9BenXKiWMHX6OaWY=;
        b=xM1re10EyyJYquj3+yiGmYyLm7XEynk4e5deMStB4Lc1Ez6e71KjacloTeYH0I1DP3
         upt/UYwl8ROe7qssymexzrRNVMDvu4427VmKwnY835LDGIAoq4gOtx2O/LPwyapMJTB2
         EaGw8rAPHedBz/iJIoXKbXc/eAnb661ztjLJ4SXlECj0+e+kxafF19Se/z1UqxpmlXV1
         A37sUlW3k4Z76kCby2CLvwVhXH7eowVhskYZ7FCZJ/gaHN0We+4sRj2y/r2+RwK39etJ
         f2d2QtBXo8FRdSb/XhGNLTfj45SoqTQuR2+uFLTPUYi8weKfwU3vqbgSEJ24agiOsusV
         0wNw==
X-Forwarded-Encrypted: i=1; AL+hErFS/bpyqzS9H9T33ByPjeaFkh1alMGnrKk4EN9b0lLrehzRZ5ahg/vpsHD0MTM8GyDk/U8B0lK5KvzQPst9hIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlPaNsbhJudj5Q7WH1HGevFQFlnTGcruhoQqJEl/miELjo15Lq
	9+NMTJJtRg83NDb4PzjtQxpXVbesPvJ8FBiuFftCNFj44+xbOEfDnxJB
X-Gm-Gg: AZFdTZc3y+l//vcPzjmGHAx0wmX97Ck5IhiwHEx0f1Z+8U/1WUUOOqmGajckRE8zs8o
	uJtht6cYev/uDt778Q6G1W4vxGKDGed86cyikEv0QI+Rn5v0URuaQy/fUql2N4u2HqYWEC1UDaq
	CcCzcb0WGuwjGCB7Fh0JotnJDbfRjIBXXiHJDdeNke6GpWmTGJf2boLQBec+MD2cwloPYFePetk
	+NSl3u1mv7FfingnKE/qr9KILxvfgR4cvd5H1+CdoDMEWSbqVd0091iRO4/+lE/q0toTCf5PXzq
	Z/oz3l0KaKZIwgAhEAfOKfUJdJW0BH5I4AdBnyKr4qBtva3f2zZnIWBDOcL15TtcM39Zn8C6Bpa
	hoGaRE7hQTXfUqsMBEjpVUpF8rZHPZsBbhWRu4Eo4z5El8TLIk/ZGlGcp5+gJs2b5384LZYcxDi
	hjmD6DpM+a/Fyctep5McFX68rdWsA+8n61Bo4lEmssAGmYtfb7jpQBeOId0iEu+5+YkVj2NtELO
	wsI6CVWADcU1S0rxN2JE0TV+Wzmx2XU0G1rRXGXOFGSU6y39TyOt4fI01KTtQ7GLeq9W5otTDfK
	hVhMWahm4KN1a083UjusBDlF5rXZswcfXHxqJcWoSRX0a1FOHlYmdfljLb9Y1inO99G6wLiK0ep
	nL44DZWewTihVj8+lIopLSfcuISBpjVSuLKXE9rY53tPHwPnrgU8Er0Vz4FTWEt4=
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr4563855a91.54.1796878449039;
        Wed, 09 Dec 2026 20:54:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f99b243sm904074a91.4.2026.12.09.20.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:08 -0800 (PST)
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
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:50:30 +1100
Message-Id: <179687823067.2.17019287329055344427.b4-reply@b4>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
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
 sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
X-Mailer: b4 0.16.0

Hi Vlastimil,

On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:

> The "below its minimum" part was a kernel bug, not a normal state, right?

Right.

> Will it be still useful in practice now that the bug has been fixed?

I think so. Even when the count is right, it might be still handy to be
able to tell which file or private mapping is holding the reservation.

> Which I'd say makes it a better fit for drng contrib directory, as we
> discussed on v1?

That's the part I'm still unsure about... If only a handful of HugeTLB
developers would use it, IMHO maybe it won't be a good fit for drgn too.

> Yeah I don't think we add maintainers for single tool/ entries, sorry.

Ah, I added that entry because I'd seen one for another tool. Some
guidance on where these scripts belong and who maintains them would
help here I think.

Anyway I'll hold off on further changes from now on and I'll wait for 
your opinions to decide whether to drop the script...

Thanks,
Aveline Noir
