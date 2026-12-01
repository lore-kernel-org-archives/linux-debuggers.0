Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085629;
	b=cYAhr53gLKtdBDryyJPPiiVy0ynCLkwWTwn+r9mYQ0dhvROHbDC2xb/Bs2OsM5NgItYi
	 b/RCI36+XBT+/VbvbZNmOUEvvdiCEhxSxeuDgWNppA+XxcvcvezzsLs0p4xnlY6a6FiO1
	 maByEpP5LZQvlp73JaWiiN/V33tiygNR1NXSK31LXwUJP1QbeN8vzcD3//893fp5K26lx
	 QbXeHXeCG1DgMr38aF0rTGoakz7uHopGroGjpe6V+6VDJoIDfsYgy7HBW88mfLfazcgJe
	 RaZ/Kyb5dJIj+mOBTd8cZrOpdLlQgnYygTYJxpHF4HZXtlKjENauK7YIhSczln18FDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
	b=C0eJt0cUFjBx2qV741fQh65+5Bn3cIk1f+9WAlUQhJmeCBGbQFcEjtHHIZC+T3h8fGNr
	 3cWG+NpxT2DB3duxmGfGSsXAISx62U3abGnSKUQQ/TlWOL7ne7DbTfV99w0NjqZUsF/lk
	 /ceKe7usOdNJCIoPxLK+DXXsDOyvE6NUY/cKaPfkDm55oEhWZSoik2cpNRUrM9RMSNrcD
	 JtJK9+S/4096TMBg5M0FVAJMFWt6IcpobEQfrz9yfzIHmH7reDJLgSsBYYAl0dPYqC3Li
	 36sCs4ZOlRidG30DKkcb78c31GXHzt11hW2pxFy9kysTUGIctXPFFostIzfS/XGIO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=osandov.com;
	spf=none smtp.mailfrom=osandov.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ESct79Si;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F218A606A31A
	for <linux-debuggers@vger.kernel.org>; Tue,  1 Dec 2026 00:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F218A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=osandov.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=osandov.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ESct79Si
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb86da313cso704436a12.1
        for <linux-debuggers@vger.kernel.org>; Mon, 30 Nov 2026 16:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796085628; x=1796690428; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
        b=ESct79SiWgn4+xvGec05GlF7EhJrUAB+8CNyeH1gk1XYFHaxEbeSMGk/v6pKh59LC3
         G0Ld66J3U/ZF1KBHHq1AKKCF2ilwsTUZOaJTPSFkDyYWpuJst6aksmsvvQMC+fTNrVcf
         UiaUaU88LuRUmL9sr23vQrAS+l1+0qxErJVU2RBR+Yxlfo3PJcNbkr6y3YTAnTl9FLXw
         A9mivTp+Au6GJzQXZkYWtF6Ivmj2bihBRAmmNLFqPcvnkK7L9CwlJ1WK6NeAoNmbYSgD
         T9C8xTEeWWlGEN8oS74k+36CQvbZPQuIWLePCgO+Gn7JK3VHXQVYAgFKI7WH3ecbrhZ2
         w0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085628; x=1796690428;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
        b=JWp/vDZlNIIRTsPZMp0bP9qB1Pvt4o8zCSb7Y503Mku9Wf0LuydRkOflqXq0u2RHcm
         0znI12+823D+s3P5lgwPDF3wKMvoKSSZvEAVHQNfMLTEGo5hyHuD9tqoAcRNSHnpCFQY
         UTyDsHAEnrgcajpi3D8Vbtzq72fkNyXxf9ue09N0PKBahijIoFcrOtwcc5cqdjxoGSe1
         mDWMyED8AzuI7t4+fsjY7NwQO/q1kcKyqQHj5hNbXpKRGZ4oYe1wZKGIBWrFn3I+tvfu
         EKkryUmmY4+xm1zclpQ/H9dWv1MQr7Jw86d/r3Xi5peIJF+C/C+PyvB/vi8RzNxxA2rC
         A1MA==
X-Forwarded-Encrypted: i=1; AL+hErFXqQFd+CJ2ZtyLS1g8yn5M+khKmQxCDC2hYavNlrqPym6s6JkdTKfwS8dW5CptZUXoxXEpC1nCIh+u7MNfyQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BnqqVa2Lby54/idV7Fw0A1bUVJ7h23oAZ5kdww5SY6h2nYHZD
	micuEdBhvD7X18tHZfuBQtcaih4qV7TXfuZsz/lpAvdCpW1hCfuHESl8ulLdx//n204=
X-Gm-Gg: AZFdTZdT7CWT6JtuPc/y1HBoaDZtox04Vsg3AMxPP8DelAZibcGUS46aL9WW4q5VrUX
	/647ZCzGW3BeGrT2nCZ4oFDsVz4i/pGdVkUDkY79p8ID0df5YKhNAkRKPaUcPN+cxmgUcB1njo7
	wHcpQpzXR+bKwt0wckOk41pgByC91op6q4LPcT1c3FPxRiVkwJ5T4Be4MD1Tdo5FKpoN88o9AGG
	mGUsuibgE3LZLJcKzKo4864kiJSKjf1TZ6fqdv8onABLMMv7BW215R4vwZJa0qT1HTNOVSqNILL
	u0LgEE7VtKvvyORxSgYJN5sgfhcJ0syG1Mg5j0VywM/aG2+4wdj/79RnIIiPvj/vt7fs0nrjxin
	0cxZ33OXmOfso88b2MO4ORDVu9+z992UBHgxYRPr+5WUZVO375K89uf6mvJ2h1gDxq0nuDyTHu1
	NrQG9laSQc/bAgLV3icrEPifcpzDiukRDlu1ZJIyy7e2NpDsvyIYolqq6mKUsk4rirts+3UKZ/2
	M+43Roha8CWefC+vBfV8sNl1kAJFXs70xJBu5Ga+z2GDfBeBf91nLVM+xxqHKjy3A1Z43etRPYe
	S82tqOF9vnBcdYZHngM6p1zqKG0p3UEPFh/ukCoWSSaFdDcpKghuknPio9ywn6LHIP0gcEIZrFs
	leIhq4lcn2aAJF22mdSBOh2XKEn3pVW6zlse8benbZJj9/1o=
X-Received: by 2002:a17:90b:39a7:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b41c96302emr57274483a91.5.1796085628201;
        Mon, 30 Nov 2026 16:40:28 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net ([208.184.142.138])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm25587432a91.2.2026.11.30.16.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:40:27 -0800 (PST)
Date: Mon, 30 Nov 2026 16:40:25 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: vbabka@kernel.org, muchun.song@linux.dev, ackerleytng@google.com,
	akpm@linux-foundation.org, david@kernel.org,
	enderaoelyther@gmail.com, joshua.hahnjy@gmail.com,
	kmehltretter@gmail.com, liam@infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com,
	osalvador@suse.de, rppt@kernel.org, usama.arif@linux.dev,
	zhoujinmeng@bytedance.com, ye.liu@linux.dev,
	linux-debuggers@vger.kernel.org
Subject: Re: [PATCH] tools/mm: add a drgn script to show HugeTLB reservations
Message-ID: <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com>
 <FDAF27F6-A5D1-4911-BB86-6645272E2BD3@linux.dev>
 <179578806997.38.3754686117717776990.b4-reply@b4>
 <43b57ca6-cffe-4fc8-9622-c3e3645d2976@kernel.org>
 <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>

On Fri, Nov 27, 2026 at 08:14:19PM -0800, Aveline Noir wrote:
> Hi Vlastimil,
> 
> > and automatically detecting which scheme applies (not from version, but from
> > what fields exist or not in the relevant structs, etc). Like e.g. the crash
> > tool does.
> 
> LGTM! I'll work on that :)
> 
> > IMHO it's better if the support is part of drgn itself and can be adjusted
> > with kernel changes while still supporting older kernels at the same time,
> > [...]
> > the user, who doesn't need to fish for the right kernel version's scripts.
> > Which may anyway become out of sync because nobody notices, and are only
> > fixed in a later version.
> 
> Regarding placement, this ties into the discussion you, Omar, and Ye had
> back in July:
> 
> https://lore.kernel.org/all/20260715-b4-objext_split-v1-0-9a49c4ccf4c3@kernel.org/T/
> 
> For tools closely tied to subsystem internals and accounting logic, I
> think there is still value in keeping them in-tree alongside the kernel
> implementation, as it can make tracking relevant changes and maintaining
> the tools easier.

To be fair, just about everything in drgn is closely tied to subsystem
internals, so I don't think that has much weight on where a script
should go, and that wasn't my point in
https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.

To phrase my preferred guidelines from that message differently:

1. How reusable is it?
   a. Very generic -> drgn helper
   b. Specific but generally useful -> drgn tool or contrib directory
   c. Very specific to a handful of developers of a specific subsystem
      -> kernel tree
2. Who will test and maintain it for kernel changes?
   a. Kernel developer -> kernel tree
   b. Author will support all kernel versions and write unit tests ->
      drgn can take it and maintain it from there
   c. Nobody -> either drgn contrib directory or kernel tree, doesn't
      really matter. The former is usually easier

Thanks,
Omar
