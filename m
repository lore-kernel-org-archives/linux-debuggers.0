Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978313;
	b=Fmel8KxXPDfbox6k/eCKZ2pqhCRCL8a9FFHXPGvkJs3n0pN02YSvciDFC+SsPOmedSP/
	 B6xr4OMectFbR4AKXEsCZep+35i23komf4Bympvaw/D6M4CkBLLEvCqQt4SveChY8CA3k
	 uCxeIF4NvupssiaP1McwQuPX2vr+wXxTFT93ZNbVVSCUONEC/XOYuRBQYloIh/myepcP3
	 fHfLQ3tJ2yJv4G934YGAGgv4UDD2Kt64NFCcz2QPEa6miJuyjUOVD8bWVFVoljM1kWL9U
	 0UYOmRiQ5ALbJp/ldf6FdG1AOtL3yH8FMuuJrK/09Oi03+R6qWRkvkPqvEjhnBV78bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
	b=26wbBJjapEL2CA2xlhEXdkUh2jvfeOS6K2xBvj5xeA836t7hDvlg/6mChOQhy0DhB9ie
	 hplIiLADMKLOZWzN2Xy09CFJ6HMm9WoGkUOjKOlq69v7v8vFI/tyDt1yv90ieZg3w4raV
	 iFKFpui2xMa7db9CEk3f5CLN25lHcqS81hPC7ZC+0LrTAjMQK4QW/ThqJzLwRoG2HCk/V
	 tZ0r2w8rJNR+jJnz3XS2F1rS0bdL8l6KaircX5PwyGA/0Uzc1JN16m3Te03HGPgOFmP9L
	 hw6GdbRwm7gvaUFzI0TB2BMZKAw+8TQvDkLGZrvO7eXHac1IMEWUYFsskCQyyCV3uVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3z4HZ1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22AE606A6AA
	for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 08:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22AE606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3z4HZ1k
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so434206b6e.1
        for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 00:38:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978311; cv=none;
        d=google.com; s=arc-20260327;
        b=dIVDUnNEN33xvRNkIuccG8ACCXT6arSAOnhZFUjEhekin3NIK0nzhe+jFd1oAIUEB4
         ifg77C18zz1uX9nf4RzQFYJ9ZD2qjNgbejWV6JfebIiLEUB/+plqKErjXAZ7niOyg34j
         M9n6Ig3QcxbRIfTf7+iGXqZv+kpjWTqo/Uv8x7JlXWoqkXGnI62uYVVmBo4O73xkDCYs
         iGWyg8x/Nawg9Ph7/dy6ILzgi+vmxbZZn0FIeLTiYb6thTcu35rgSHcLTO0NGWRsoh0e
         p4oCfroRWBMrZSjUiM4VpOxnguO4o1MD8md5dCNZjawuQEOGZ4WzI4PcFwWLVxKrWkZx
         0pug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        fh=X8+n+OnuQ4vLAwDV8CMX2nghCfOZ2xh2Sd+j2KQ7SCA=;
        b=Br6FJ2agejRc38HfTbHP84MfVKci1FhI86ilZloCmhM7PFnc5FETiGzUc9CVgnOiKH
         qqhgRhKowdtTjBJ5+v7tOhM0q61jYJWVFnhJlbpBkvsE1L8IpP0c32UqVW+xLo2uzwaD
         tOlbPx/ZulFT7rK/fjgHdLZyYLAbKq2PZ778OoeLfBIbpI2RhIsKiHH0EfUdB6CWSZ0u
         IVfm1yGIjxn3krh5ObTEN35DX4ee8mpXXtnb4ipJimNhoN6dGmj3IitK5+s5q8XVdT1Q
         wWUYbM5P+EXHPoue3B5yviQzhwDESqvkq1AS6YqrGp48cjbClKppJTcGt6JN6aeSS1sJ
         9aGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978311; x=1797583111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=k3z4HZ1kQqRnnRY9ttWpuHnNcG7nAnXSioSon637bzib/3j9S4UgP7hUMMwgrpmJ27
         MCJEiB93KGzEPhYhuXs/l59rMUBZvYGzPKSHVt/lLl2RbJh8U3SdklKexegBg8aa8STm
         EqBwbYhe9m/M69eXTIYwxRB4dOkx8A1yg6V3Ciy5WfEWp4SKDSe2r2raXEItUNVS5GEV
         L8FoEh25bgmfFLzkeUVSh1r14P+F69QlAFP6qH5gujwFmngN7wvhRJ+wmoqBFgvzmfjq
         HuYgZXYi7zl+Z5TahEynLJxtXi+q1TWE6O/YRAmrGT/UVC5bcW9eyKfFHjLfJhAQm1Af
         KY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978311; x=1797583111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=K7gh+RAkF1/hC9aFz8LRh20DYGAlbniX9/F0Sq2BpBRMeinP3+VLewVqEVzkUm3UM5
         yX6nezIMA5XPZlCl1nGkO1sIyQ8y1L/rZz9EcJu6R8dXgLfyEYdi4B1+tQkFik99+J4r
         WOHRQxXMcHGmko6tSlgMSJC2/YVIIVgmOHFD3B1HIRkTDbxhwU0ITQaUyXa1SGpFO0cf
         47vUjO65Qz21IAotZsB54g85S7FpWn3IPf7araRhT2F081+xe57sg9XDhk0l2R3nEnLy
         BE1TRqAgbuJGTwZ8GceZnF9scAnn3A84rCDQw+ZjK0kJ8zg+vOPlyZxJdMCTEP8p3K6S
         w3/w==
X-Forwarded-Encrypted: i=1; AL+hErGWeHSNXmONgIBHhsM+2cR+NaYhI+IpoWwnZvq354pWgBicTEnekoA46AQtAxJS1Nk17pjqZKyo9fG8goAQwqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xCbv1aH6t9TX5iu8xOTSrea8ka1qXd5kL1zS82q2GcDK1Jyht
	HSuUMf18f6ku+OXga2BjzGfPmKReMpU4nZc1j59llClsxDrmSshIaAkYhU6sgRAN8sxSEjCWYNL
	6s1PG3tWK2FcOhLrMcjWWeNpdHpEfftTko21+cJ+DJg==
X-Gm-Gg: AZFdTZeF/Y9BwV81x4uu0gxQN1Iopz9aj/8lkGzmK2+fgLkixE1bR7VR5XREL+tkjO2
	063Ks8c3jg2dBRNo+fw1i6Hj2iWH347tPYcr0NZmd9JWZfJIadbIMEQZggmKEyFqqO5pAjdOS+i
	f+Z5erjF4BpCyJboSiCrNWMkwYxLQ/nKikNveFkA2t5RMqLB4n3Ji8mSzx1SJL+202Q6xC1e2U0
	xGpw370b8rtxWmnrCjVQiARRh92/KzJhQDJLw26BxZ1QDeiEIBu+yusPMcDac/NrPBQbHyOpV99
	6cUo0MrXfriYqCottGeHE3ZAZSAHpljhM808jqm5FP/QDEBi+BAaRBLmFSTp9OI5vuMHmvinpPJ
	knYUlJjHDrHm2mvGcytbxD7KQq9vMmfXoSUX8Mlev9yKxtkvUpODAenFQdNhbiIK1QtJe/wNzE4
	ATTiAd62mRjTbXt/C/MJ7r90fhJzS+
X-Received: by 2002:a05:6808:244e:b0:574:93c0:5ae7 with SMTP id
 5614622812f47-57fc6294617mr2267611b6e.12.1796978311450; Fri, 11 Dec 2026
 00:38:31 -0800 (PST)
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org> <179687823067.2.17019287329055344427.b4-reply@b4>
 <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
In-Reply-To: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 19:38:20 +1100
X-Gm-Features: Aa3M54qRAwFXuwGwxyWlT_4tRyPzEJZ8DUqpeMJkRSvbA2223P_4kIaCEVUleGM
Message-ID: <CANOyQmEkp4eHFVmx_d_ErSWfsET-rQhjEkE+cjxpai9hwW3PrQ@mail.gmail.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB reservations
To: Omar Sandoval <osandov@osandov.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Ackerley Tng <ackerleytng@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Zhao Li <enderaoelyther@gmail.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
	sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev, 
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Omar,

On Fri, Dec 11, 2026 at 5:02=E2=80=AFPM Omar Sandoval <osandov@osandov.com>=
 wrote:

> The bar for drgn's contrib directory is "it is relevant to drgn" and "it
> has a short comment describing what it is, plus the mandatory
> copyright/license stuff". So the considerations about how widely
> applicable a script is aren't necessary there.

Thanks. Then maybe later I will send it to the drgn's contrib.

Thanks,
Aveline
