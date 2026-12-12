Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=zKjjH4t8LGyIJtZWYI85d2Bc1CpfnaAMpbnsToumhOMWVK9TqKTwzkvvcItvJWBbzH/T
	 KZ2i1f03fD4BbW9NbRwmNMhhCWpXx+fafz2NFXNJ3iZ/AC9VeZ9X+1YX+l+EJt3a29wB9
	 V5Te5uSXbebUIwts0zc58ItncD1rNnqF1cm0o3BxXt4uXe19veXjSevi0zGb6cHGeH2QM
	 vXhIfLyXXMYYni2zPXXH3VxInmS6RuNj4dah2kCbc7TMcdRyB2Qu7Yl9tSlvWg3R2GChe
	 CwtamY8dp+xKWmrfvcsb3/hn+oPFtn/eaJOb13wcIe/n+R7DJoz4LO+qkgDTQVGIJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=oGcbukGZBE8i/l6MRW4Z4MKHcpohEOdPqg2JxkXIGVlelDT0lJI1hl1p023hDMBWtRdH
	 2IaX8Hx5jdwyEhugUTO8GrjkktMxHL0t4DgTlSJ1ArldoyUsfsYX3m1SD0woiZOpV1Uyy
	 3PhA/VHjwxcriwgCmJml2yqCgC/hAckMNxjjVh88g7Jyx413ubUbh99wVh3jmVpipjZMW
	 62uqm6BICgacJegQPBiFjTmqYdfzPsaQDCjWXK9PN7p1utFTrq58Jon5PqramOotT8x2D
	 ExmVSbzon9unCbtkWnSrXlYuDfVTu0D5DpwNxzLgCDwIFAz8oBIXZoX1ZWoKjR6GsvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFD7606A31A
	for <linux-debuggers@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso979294137.3
        for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=BPVCoAhEDU+xTi6yi//vjNjFLyegxhEze01D5qw9nDOCog2CUQGNNqkJGEQiU301Jo
         F+MuslqD/KkDP06v5As3LXQkbcNtWsV+nhqp6hMsF1ENNCItBIltt+G1SToQ/D0HIDUE
         5Btm84RDh7J+zqWYTuxIzithltYippiJlCp2lhhdX9gb1jWsfVIApp1nQqjs6QgwAhTs
         oC6yofdlKntFVw5B1m47ktGNAGLb+7xDTBTe/xgqgekkY/twtUjDLgEbqocguRihKr1c
         J+YyVWD5QxqRrRStC7TKQZovtIlXFBRhzafWxcSV/+Z27WCnQQX5B5jEF/VlbDGTE7Y2
         dIaA==
X-Forwarded-Encrypted: i=1; AL+hErFEkkMwOoUD7x4xYYRTGC9L1LzS/JtayvXKOM58hB8U747N0X+1RfblNy6rC/d2ZuJ8rQYbKHvuViUNpwNpJt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl6r7KdwDgYT7o39ucrGAwkTfJVDcKhl7vOWWfPazd0VFiMIPk
	7HlGnrNiw3CjYfnxdOyxkCfEso247/0F3KP9ct3UymmGfJ1tHoUVCFIL
X-Gm-Gg: AZFdTZctu1H2oOfMtmJWM9sSdodGWIFYBhgaOPa+X9yOnpUvlE8K+AHqXF+R8muVQP8
	H40rzGo0kSCC2rg2Ar25HhI2iNqZ3JOnKv66gEAAsKwtAOMvkkajypycA2r9tJpJh5VfvIXwhOp
	ChgPsEm/1L8TadrAh+cjqqPgzeaPXqRimd3byafmWPnUYRvzaQMO+/kOmT9aREtFiVs0yBhiSRm
	75kzGFIGq2+YVz1Dps7cLdIYxmaA8wSgFZBM6viki0j8gI0O1VDNef6fcqyIxNJ1qf43xENomCZ
	ERq7UplCTBXq5PJeTkeGyH4RSTOd7OTJyfTZqsv0kEdu0BwPJ21VDVA7vwwctJxWyo/7h9ZqtGK
	kpQJmqcumhrU9Un/1Cja/Aj4CfGZojHeWni40JxbH7ptN2QIujmKc6oehF1xe6Fj4SZPTorU3HV
	h0+FV5QTX2s6qwwlOCdcdh/8jww19zzDED5B6k76HgGEaubKgFVR3DXYiRFAQ1a1S04NMAH91Cx
	DvPp3pWQz1k3dvOJQTVgIIkg6Qwry0elv8xgS5lObDAsf9P9aAQ1BoJbbzYF+4tnYR+dd7IUiSE
	sw6o68dELM+VS88ItfVPykbPcMddq+t3cDvgX+4glh+9d0IDKyGvBEuki3T9+OUcXUQ3bPgG4hS
	cKo8GVx4+T4FvsngTbOK3Yp5hJZfl28oGrA==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
