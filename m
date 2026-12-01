Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796087838;
	b=CyacafCGPvVXQeOAffUULiCTCg808+tmz7MB/kFlLrjttyFIgQ+FJQEiss6u1jklOS/N
	 gk7Tcutpq/tkAdmLKm7S+wKQf/pKSaghfEk42XBbzZSF+QOxES6+h65azqgSsbkJxSAj5
	 DxzJNvz9EeoQhbZHbIubEf64LfvZ3KdnjGZP5if3zSUsLCvaBEFRjpZdQu8uHvCtybJr9
	 cavFzA9NwLCLxIlUJuiJ2zGXS1eSrG0cXGJ/CxtB89druteJsOoykwVFLtf2liVNnYdPa
	 WicO0ow8SUIeVoF/mamRw0DunvQPPubpBFsarF3ZOnWx8C2UtVhWpCSTDEek4ClrUsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
	b=FvcBQdnXRaTxbayzycJ4c05F+/+eDKbuCgJ5cT8k3jLPd9M3GgG7zfvNJB+LQER1Gu//
	 kA8Crbly6yNgIGY3jMiMMPlQ9JuMe6V9/nvgexkdxK/TKm0kHMTqwRaFF3Q5Z1feJSx33
	 By5jjXgbc7pTD8cSj0wXfSNH7vhpQAZdLCSA2ki0bohzxg/i1nlLDtA72HZzIg7Zv9h4N
	 hyV+sKHh2bs4PdbRZc9/U1T7k2Jpos63S9dHnNe7kW25PwQnmTEjJ3LHgT0IizJ9RycA/
	 h2RKoR2azVhdYuAaipf1u2u50F3E7/zGpP5amiZU16n5JZrMM++IzuoE52+Vy/GxYXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN1etWn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F202606A31A
	for <linux-debuggers@vger.kernel.org>; Tue,  1 Dec 2026 01:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F202606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN1etWn6
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8396397fac.1
        for <linux-debuggers@vger.kernel.org>; Mon, 30 Nov 2026 17:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796087836; cv=none;
        d=google.com; s=arc-20260327;
        b=pSPZZ6EuzG7dpiZCO283zmObJqYy1kM3rjXjprrHidfUCwS6kulHHixMH8Upb8SOwR
         5tDiN40XjI9Saxs4Yj9jlLuUKXA/y6o7H5NctT2PS01nYcZxO/elGDGYVE+UjYD45OhB
         mo5SThU0UXiPcQDrLbuFEciCaXCHzKYkSNmIK/eCQtCWr6cX2FuV0csTXns6PJgKS7yt
         urnAX5XU65UGa51NJeJBwW1pf0bWv7s04kATyFGh8nqLD7LoUhLZL2Y0Oi3s5T8b9Xpx
         vvlL19o0KnzIpvntgVDzHSx3Hog4p1LgWWeGX7SB/rIPdIRmcQhtL2pb6lRSF6unyQGS
         arFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        fh=a9GSH5lQ/N8rYN/VqC46I/bihfVVzbxnyZe5g0qlL2s=;
        b=cWtOURxORab4e4dSXUEIGmarxioOsBaRYPN18ChRFu4nVdsfNlcQbsGFEiPMgRrPnq
         mWb6AOt35wZYpm8rJz6hG/qkv/ihleFxx7OOxkTesSWve95peXYzaKZ/M9J4+64iBmRK
         gVQrPsTZdKpwqJNvUm9iqtTzqOifY++YIXzyOnHIzVwuSZ1Dh/WlPQwlMLVKbOYIS0ZS
         iCkto3cTdrAlqiuXht8FpbBeQMspeSMiITCkzl7kSDOREgOUilJLAHi/hE8RZnOfFLnT
         PMZQ/zFSS6bypt1bXmENsB6LGClj3UqliEtxDPEGfWuSMZTSfMfyxTC2xqbRYdhMyS3V
         t4zQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796087836; x=1796692636; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        b=QN1etWn6hI/tDhCEShpHxyAUYLn4TXfYgF25L0EgP24XRcbucUih4/cdRpYpxbLlzj
         HGPFIN9WehLPbcm0Yx3IOBVDJmNTJqApPi0uhRNOyvIjQufkb3Qte+ztvuSUuQi51Ggn
         0cRqUrwjZo2fMJCWyhes6GpJWUwUBc/faYmvvOU2pUgQBFo8LgxwLABjme3eaO7EheUo
         YmC2y2JHBga2TbHn6MuMy0WBPlxbwrkgPd6nh/zVWbBe8cyZpY7p3OYYTnzI7FpZjAoC
         AEvzbkLzm5krJXRImPeWNnKdR2gGwgVGfsXY4zszQ6eq03zpCYlwAl3sXmNJq6FBNzNQ
         ecYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796087836; x=1796692636;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        b=PYt/0aqh07U1k5WODyVl3iMqUxX+aQPfEiLKM4HSjm1EqhCfVmvmpppophxBG1i9lv
         kGxblJq+wqpjrrITVZST/SZWeQ1zVS5FgEyGd8Y3kN2oxp1Ic8QXJ0XdAMW/zV2kleYV
         TtDP9PMPG9Kk6yxK0fE3eh8HG+7r9h9vm7rfGbDHlSDFdkTcTX8MhUck+zJ4erPCmyjN
         XuPTPUfRHYfOD8v2jnvlfkdQ3zLm3f1ozs2pF/Ik7VjQcC/ZJRdEgMXiXoyQ73yV4mcC
         fDKAVnH3mpa0ypxvrmYGnow+BBL209+synEYMeOvWvTR3m913Dxhcj1es8gZeAoA7kKQ
         4eqA==
X-Forwarded-Encrypted: i=1; AL+hErGaw2eOoE4mZMqHn536Cx8LWRjMZHoJYxhSE2U0tAPFvuTBSLsxK2Nm/+on8qSW+djIzdE+NzlB+5qNbGmem7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z956F1BmbroYuOtUC+YtN5NiSgaHQoyzt2/y2rehyV0H2AizqDl
	yAtP2uBK9i0850R5Qf5uO3aDzM4kLSnfvculJNDguYT8MZ63w60+0D0QRy5cTIICbp3gTCQ/2tl
	ULMJ3r3cAoOGzR4/2Lq1eaG2DcEs0IWg=
X-Gm-Gg: AZFdTZfuA2BTmnMPcwl0QXqnSBaWOlcC0HO1sJB6SdqjDQ4iwYjOdCkNRrgl7BHZwv9
	i/TBxHVRT2NEK27GA/tC0MtVpojJUinK3lxS4oRRV+IB//AOzj6Zaga1Y0CMrGXd9YvUFJUZpZr
	BrQlajlVJ8JNeCpi3H7FfcWAcGHzA7UxnZROZTwYZmpzwDwZwbRBwVBTjtstWmeLMaUEVFQjFnx
	soTRaocSBqbu8bNBbekn+zdsmsi90XK+HehS6zk2NA8lgViRGcb7uXLhaGVP8UShs2doV8Z0ptP
	6wBV1guKqmRNeF0zkHSwCQPk5zAGQiNicHNTKCO0ex8thb4xePN7sS8BJ9czwTtb5oL+hBTwBwy
	6mAajczAd63ouf1ipTy6h69o5wEtB43LuipyCwKAhrWEsgEvEmtQaT/NQNhidsbNAntPEiEelm9
	OhDGgQC4RrTvvuH1x9Cv8VINaF3Y0ZfurTs0qZ6KiKEvw5k/xY
X-Received: by 2002:a05:6808:1a1f:b0:4d6:93c3:3e8e with SMTP id
 5614622812f47-57a0d2e7173mr32435081b6e.65.1796087836414; Mon, 30 Nov 2026
 17:17:16 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 20:17:13 -0500
In-Reply-To: <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com>
 <FDAF27F6-A5D1-4911-BB86-6645272E2BD3@linux.dev> <179578806997.38.3754686117717776990.b4-reply@b4>
 <43b57ca6-cffe-4fc8-9622-c3e3645d2976@kernel.org> <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
 <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 20:17:13 -0500
X-Gm-Features: Aa3M54qGpN_sBHfIL4BSKOUj-Wc9DN-dVZpbUIGHOh-UTriIxULEEfVIkIiNHh8
Message-ID: <CANOyQmEAe945TGN5rNJ_tFdgF-23bx2384_mkuk_vPKp6HNxBA@mail.gmail.com>
Subject: Re: [PATCH] tools/mm: add a drgn script to show HugeTLB reservations
To: osandov@osandov.com
Cc: vbabka@kernel.org, muchun.song@linux.dev, ackerleytng@google.com, 
	akpm@linux-foundation.org, david@kernel.org, enderaoelyther@gmail.com, 
	joshua.hahnjy@gmail.com, kmehltretter@gmail.com, liam@infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com, 
	osalvador@suse.de, rppt@kernel.org, usama.arif@linux.dev, 
	zhoujinmeng@bytedance.com, ye.liu@linux.dev, linux-debuggers@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Omar,

> To be fair, just about everything in drgn is closely tied to subsystem
> internals, so I don't think that has much weight on where a script
> should go, and that wasn't my point in
> https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.

I agree with you on this.

> 1. How reusable is it?
> a. Very generic -> drgn helper
> b. Specific but generally useful -> drgn tool or contrib directory
> c. Very specific to a handful of developers of a specific subsystem
> -> kernel tree

Yep, that's also why I submitted this to tools/mm/ in the first place.
The tool seems fairly specialized, at least in its current form.

> 2. Who will test and maintain it for kernel changes?
> a. Kernel developer -> kernel tree
> b. Author will support all kernel versions and write unit tests ->
> drgn can take it and maintain it from there
> c. Nobody -> either drgn contrib directory or kernel tree, doesn't
> really matter. The former is usually easier

Personally, I'd be happy to maintain the script for mainline and major
kernel releases. I'm also willing to write unit tests, though that
might take a back seat when things get busy on my end.

Thanks for your perspective, Omar! These guidelines look quite
reasonable to me, and I'd be interested in hearing what others
think :)

Thanks,
Aveline Noir

On Mon, 30 Nov 2026 16:40:25 -0800, Omar Sandoval <osandov@osandov.com> wrote:
> On Fri, Nov 27, 2026 at 08:14:19PM -0800, Aveline Noir wrote:
> > Hi Vlastimil,
> >
> > > and automatically detecting which scheme applies (not from version, but from
> > > what fields exist or not in the relevant structs, etc). Like e.g. the crash
> > > tool does.
> >
> > LGTM! I'll work on that :)
> >
> > > IMHO it's better if the support is part of drgn itself and can be adjusted
> > > with kernel changes while still supporting older kernels at the same time,
> > > [...]
> > > the user, who doesn't need to fish for the right kernel version's scripts.
> > > Which may anyway become out of sync because nobody notices, and are only
> > > fixed in a later version.
> >
> > Regarding placement, this ties into the discussion you, Omar, and Ye had
> > back in July:
> >
> > https://lore.kernel.org/all/20260715-b4-objext_split-v1-0-9a49c4ccf4c3@kernel.org/T/
> >
> > For tools closely tied to subsystem internals and accounting logic, I
> > think there is still value in keeping them in-tree alongside the kernel
> > implementation, as it can make tracking relevant changes and maintaining
> > the tools easier.
>
> To be fair, just about everything in drgn is closely tied to subsystem
> internals, so I don't think that has much weight on where a script
> should go, and that wasn't my point in
> https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.
>
> To phrase my preferred guidelines from that message differently:
>
> 1. How reusable is it?
> a. Very generic -> drgn helper
> b. Specific but generally useful -> drgn tool or contrib directory
> c. Very specific to a handful of developers of a specific subsystem
> -> kernel tree
> 2. Who will test and maintain it for kernel changes?
> a. Kernel developer -> kernel tree
> b. Author will support all kernel versions and write unit tests ->
> drgn can take it and maintain it from there
> c. Nobody -> either drgn contrib directory or kernel tree, doesn't
> really matter. The former is usually easier
>
> Thanks,
> Omar
