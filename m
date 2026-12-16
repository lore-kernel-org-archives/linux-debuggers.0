Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397219;
	b=M5OPzMZNl0rlRuoUX6jxfnw++V0Pz8AaGf29BjbP30+vlhyboCEfRysMg4ryWwwJPOd/
	 NgOFi7o0Pfb0mPlgYo1DCjApgH6HA1lzhpan5mcPsRMoI78IzVmH6/pR5TuESUu9D69id
	 +KQF7V4AfGCNFmQue60ud1qA4j35tjNuPoVBUbHksZwae9yjcQQKJy44ZQ2LIOcbrrlhF
	 hSECYhtxcriXVlWbMrIk2OY9CCzuL8byxOgH1MIU73sDf6v3CnA0G03tQ9RM1rDvhFUgW
	 8yL9nyYPpfCmD2ZTvYCuOP8sUrxMecRb3Y0BGN/UhSrzWQKgXpPpC4Z2m3WPftZc1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=lQkA3q+Emb5bdvflotEbB40B4nCc6nwMiklMBbg6jzv2Q1EWSYZTpwfamVHdBFBJWsjZ
	 O6W7Exk07uNzqQdIhy7QF81LfHAbs99WexstpvujJRKxG/ZhWDYvnN63yX4+wEQGIhO2U
	 0WG0qENW8eSz4Cu4kcqOf0abXl7yBCXpBfBYJKkGuI/T9fn9oMu0SV7hb8p/wMdhr4T8N
	 CB54QU3TXfhBveIvoRFB72I9/KkrREYlP0BbvDwOsu4t+YBxosPwc7zTtIG8MWszaubLq
	 3ybt3WFgJcAL9VFub7Cq/Hm7kUemS6iFFkZiERgFbQyfx/gALnAVilaX/dQE4jUVDeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA12606A322
	for <linux-debuggers@vger.kernel.org>; Wed, 16 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so568961e0c.3
        for <linux-debuggers@vger.kernel.org>; Tue, 15 Dec 2026 21:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397218; x=1798002018; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hZ2txz7ssUGDxfNsebWB55qH6uelE3Pr9UTivW6+KVHAcDdluitCVFbr6C4b9OzXns
         ir01wZwajVLgio8hYV8cVXKqDRBIo5fUDd9RekoHjOt7TJSVP0+PoO61KE/FzyKMUdl+
         r9hod+RB1gXhCJVmEivR9FMgce0UJ7Y9gAL/XJuA3wmn8iEBadWYK3YL4+B6DTX+zIct
         Av5KGu7xqmI2vBz9P8oePeuSmG0GxjHKxT7f7uKenJyaMew/R8XkikiN6ge0qK42MVs6
         2Yts77iOnoqUAWLyhJRTgjyulI8RYcvXTSEIgd/xEqPDrgwYfYfMtDFfrmpxoidi/8rh
         9TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397218; x=1798002018;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=e3C/2f38WGLbNWky1f3xSoBVlLxa5gOYgwRMkZwIEWtCXMJ1K43yJnJNSC6CSJYlLH
         AwXku40qyWwKxyPDpSVYlaeVg7x/L13IEVtXluaWzZCVQsPsGRHg2nKCQSqyDqtK6CnX
         RWp9QMMH4x4dC6rA9GYpfGrDVv+4GrBWDeT8itocya8sjPlLehhjnQVaFIr6KLTrmX5e
         lyU6CRGvECO/0mza4UhLYxskfdEf0ux1zL/JvQ0vHrr8RKDyAGU3XjU9UTchQzOz1MeX
         lkl/tTn94NmUzw80XJt1gZhwztFVi2jsDdZl5p5UXKCWd1+Q6GRe136nlwK5bwKXyMzl
         MMtA==
X-Forwarded-Encrypted: i=1; AL+hErEWk8vk9HsmXyO+Aq4mwrtHK1ZoZYIQnmkZoVD83HSHO0jYKbxSESKxzcZLetJrm0mWjvs3iSOLtNFpYCUEOas=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn8ZqOzWJYINxqJMjYDMhHRMRdARgNmsueJ1M9JvFoeG0mhseR
	ugOYoZRgGr3DMqls16nYnqpX3mxhGX52flUsnxLWo6TD/w3g73Gobnae
X-Gm-Gg: AZFdTZcIDMGoAPf666MyA273fEhHMbsxQSChA0lBliGQYAfzC/ozx5ZbufUhKT0u1U+
	K8QiRIYd0wjQlLiTbXMMW5hT4xCU0ou1k0XcpG7YWNw+WEYDtiFHvBVaVpqsTIGKLCNpajfbhlO
	73C7Rnq50hxq8xmW8l7WOc+RNQjiuxPSbMooA2FLXG4wi6Vyejbjncdq9dX3LIHyUY8yeDSBX/f
	4gQ3WKQ3UHTfPhxcPsUoqUWPnPjzSmcpgtEql2UyNagM9LelWDZRKw4QL7PJzQpJ5NUWKKEHF5o
	ego/++nNGo1oIBqsYpMUwVeM/WHwO6OtiF4ERd3f0FvraO2v/hgR76sTxrHqe/BUGhqOkhkEZW/
	IXAzeOLtzBJw7vTmLNXyJWUBj0Aek524z+bhVFXU2UIQ/mEYOLvMMEDN+0JJ++szvAcOSaql5dR
	UMQJEaQ76Z5jsEL3HsaLulRgpMwLmhmnHl67LWkwQT90p0yM6mVR+ztzcKK67lsuGcmgy+DeWDO
	ZF9oTAhMradm5eXI6GZOYH58DOAHlGT6R79sgjQH4jLivaZS4Gqr4r+5/TNlZhAghLSCs2FZzZA
	WBoRW69bXaHlRejh8jcgyT+Jeo25/yd2TLMAQwZUDucVvy2n0xRUod0fZIGuqlwZGXBvvlEdtbb
	bW8BIquO7ikBOvP8BIvofmAwtwSXczezS4QRx6wLOmoUBRIcYhL5sKOTH
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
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
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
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

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
