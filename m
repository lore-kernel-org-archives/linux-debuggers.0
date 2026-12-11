Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=I2aCd/1g03PGzGpRPKNUTJ9rOumforhmWKN3X+07BAjbwjL4EApKvExhZdfWc+ZswBvk
	 ca6LzowRIgabqgNXqjWcrMoN/CUxDOrYh0ctO8ItzK+osO0ZfJ5Re5kEcwI1v8nMf99Hu
	 M1ljqIS0TpQebqwUz/SYZVN0RPHmmb953EgnKjW9zYwHndS8wtvzCpgChBkj7GizlKi0F
	 /rzZwUWbp9PJ6jmvrAGzP7cLal3tTzfQq+5NAOJHD3mZRTZBdi1hQn2zQ8fi3KnISn1xs
	 cOPPq/Kv/jueeb4YMC7OymBvfOfQr5k0MR+WX8jzqcnuV/9CRrr6/J47Q80ykrSWfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=cgX72Mllk4Nw/fZKr4G74pOV8saa6cW9GaFDmF2SUipP8yqAauSFOstMIgEh3H33ocCg
	 w7ykqOVSzmHQ+w5+0Kjl01A+yfAMBakrgwJr3MRJITy2YTKQ+5+jJ0trc1DRbzMrU+wyr
	 1nJkM6FMxNf3B8p6hS8Msz4znJfr04o6K+PzcNtXKSaHd4okEdXJYGTh+VxIpZM+ICbHw
	 o2TdVMEDsqkpCVnR8aU3x1EsA8XSWvC3Q6ph+/5esRgw492pngWslQv4JsukkDnxn4Xu1
	 A4o5fp5da8UrAyJpixA/dS5grs7DYnYrOhnKsis4hRVHNkLrgiRwCEJuoMYx+mo2mHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EC1606A327
	for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EC1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2da166818so779739137.0
        for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=qWtQqOKAe640U5umCsZ0jTF1sSCy5yTcxRGWzhjIHn1YpCepTlH8UhRcbYYAUvPugV
         ws0C7C5as1/w5jcGCWdCXF8QfEZ2FTh3fXTTi/Eq0iV0jXYNUTaVryHJhSpGR132pXWn
         TEwj/ZjZfxN/9iBRWl+VQgF/9fe/zRFJ0g/bfrZGNX/vfHmovRb1cbMGZ980d26/Ge/l
         r70s1tayPcRCcIUTsMeepVtDPeAoF81qUT8No4Wag7po4EndOb5EicNNL3t2pRLsxegJ
         PxMb7McWoi+BudEe5W7J4fHF7exu8Ewj0JhS5FmIrP4YtARoh28j/f0e41tSJc9jo5L9
         SrPQ==
X-Forwarded-Encrypted: i=1; AL+hErHKUdCgPARkgTD7xH8ZqlZs22GHidHFp0j5tBZmEeEDx1L8sd0csmnq7ifsani8OCF8EGBHsgU5lf6LK9Tc8Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIEdm+kUVdWTzp8VemqY+btpQ3JkB1Ca4GeqToH+BGtIQE+v4c
	rRBEPS7sMX6m9yTLBn9Mf8LTrTXxTxWXtA+70CliK7zo5cBqkzanVVTT
X-Gm-Gg: AZFdTZeyFWs4xub4Ntpzbhh7HDehN0Ozw3GvO8x0bJ8hTdJpSBjbOMhpARn1/skrdBW
	iwqDNG3o1yzIwsvuqOBl/D699EAjRoYrGWAHMaZ92iAFezVZ8/erm9DKZ4gwz00TkcXPUJu0tdS
	M4fpgQBPrQPIuGvQovF/vqkjLpgIvZWEFK757/zX+ZfjQlxuhOysV7qW87PpAqpTIasV/GYAxw7
	rhWzvi7+IG6WKMcd1hr6teUUbu6xo60tTqv0fzyfMDSUPuR++s5zQfwu6fl3+FfqpY88B4xTL+0
	Vj2qm0vLsHuCOOlMkQiArtz5R2/Kf3FPx0e0vjV3VU2FU9nOymhGjF/WB+w1tc7zADHCbx6Tykh
	ZKg/txohhC8tBzx7YdeQYyhMqd5+DsbKx+oLh8bFMbqSyOr3d8R33bx8dKqbsy4JLELjK2z0ckb
	oY+5+NxPlZA0N+insyuVmv1GG9zrnNHuz6jUf/Nv7NOINkwqmAfsUEq0FzqGSVVlMqGj43q74kT
	gTvEfEyLQwYO2WDyqpfdTCSqKk53OBMOakA96n38DAOzUHJLNTcKsaKXunQZ/TYi9v1d+vk1U5O
	tjm+WkDTBBcIFNhHSJkLgAMdfY5CztAhPw1XNFZ4Nnv3zpLZHyRc+7H8OepIWhN/DV1NdqihqRL
	O8Z0hSHi6ywa07GvwhWajln9SQnzVFB63eg==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

