Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=4qhaEIiUco06NxeYOoglemRaUNcF05negPZqJRs2D7K9dn6+tYCAJd4W1jBz4lxbLOWa
	 XdY8Qe14coK3KIfuRFs+4yL7MaayPd5jWTtY3N75K2AWX3lNx9l6jCCuRdyUTLb+lxOEd
	 ERBcPliEAB0eh/ohtD0hK3ipTGCBuptlGZJJ9iykZFjj6jnR2yz2svCSKHiByYfq1iAtr
	 Oe0ucJnp467uaIyr4YTraDRfl48rjxRprIY7HDdt9HB1RRTlbDJ0o64i8xX2QQ66wfuR1
	 OteHxP8PDDXBhINloi9p5XoVmn/08gJJG/uhEUokJYQcacI1TzLQuYPg70KD/WDI+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=veSVplFLkv84IDONCWu7xfyGTkgeM7klUvu3g3bojeT/Q1jm0WHTb2fm60jk2ZTyelQ1
	 pj7Ofwp80gnUbRg1q6nnB1ITVOfBKEdhnsRgyvVg9aqBQMIHqApljDo+X//5uT8U5JbiR
	 xVEFAu3MmJ/ZYBWqVPCBf6orrC/V2UCyLGbxPoPTi7rC4JLBlupvKaN3tvjtNvXHHKJB8
	 WQ/ubrNc/gaQs+zoKDosDtardgIFR0N/QCed4eqsMZ6IPBcAoGC2VWynGbhEMafwWw6tz
	 2mWSngZhiAWkPX0i/hO/nedKTBdZdaEAg4D+jtffM8+IEm3cIXUgBFO9g0xcRLXKp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83514606A329
	for <linux-debuggers@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83514606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso9507705ad.0
        for <linux-debuggers@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=0/qwjfVWKtTpAXagk0obebRkgVLfLWmqF6gIL2sUv+KjHRDC+OZVWQGBACcGrgV5tI
         y6+W//Op5UwzwF2L3glYze0RQLd0s0P0ftSvoiSAQOOgzK+4dqWlKwayVMbatmN3Hpu0
         0/Bc2XioGU/NhNmBFY+CHs+biGGH44BaYiiUqKb7l+dSSLrXpVf4zErzlHApDJHldboP
         2POWXb8n1P1miGS/QKdPn4RpZVhM4QnyIwO39Ium3BLNYRxNRLPM2mGzAIoDGwTlQMt3
         Ep9OLx6sWvny7y6d4dyom7Jx9YF66z4r2G8OIZNz3/Zsb7U/VacLElhAZt8FCdTAoLVj
         EBwQ==
X-Forwarded-Encrypted: i=1; AL+hErF5IIeOhR9Bg41z7xR4MYCTEVlEFFyeMIcZg95suR+Lzfe0RnGNUt9gFcA4B3a+859ZYBvcpGZNA3N8jIb2X44=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzIfmZWjb0pNFS/2j3gjcs0IIf/u+TYcAJwPayFbTuQEnP0L1L
	N3U6lO8FtljJDIeiW6meyrUt5ZJFgbUiFV7UwAEp0P9Zz/6nxBymRghw
X-Gm-Gg: AZFdTZf5mV+Zh7ENu8/GOSKI8aLIfNKm57RfeRrchQ70z+cnLNHQIb2vMP9J1l0XI97
	KiMSowkbFatTAFIViRSEkexu6jlw037RptQRl2VXR44ehftFGNiDgrBZRGkbD+ddvJ19TyT9KdZ
	HHWiVZcbs7oXDGqRuXFTHOrLwkWh/tTeRgGhvrnCXyP4wbEm7FvUaUzmhV8kJvBZ86XR8iQHoPb
	yJzig6QOeNRKawln1rohMnu2WMoKQ+U8r7KyCFLvD0WkRTptETTaXAKYDp2PqVSxxmA+4lZniY+
	1vWq26l0c7OB578X0TbmnvLE+QdN8RpwTecGsvHOZEtccvu2GAcuv9zwQc1/TziLwZO11zasbVk
	txeo76EfeDMzkwb0p0HtNJzLthzviF7j2lieGS1ui1BxdpfXog3S3Qte5W0vL2XVRtvTDTMT0xa
	7qLkFC+sbBVUxBxLZD7Z+X+CdHXIoOU1QPA5fiof0pfYUxi53NOqp6B5Ku0ZKnNYlLxVzMCfmsz
	LvH5wmTIX525it4IVmOuAjn6n7+lWkGIqAGNmspouzwPCwdCA81FgxORXHnR+To2LSBFqrETwh8
	n9i04pYxSpzhD7xYNxs8ZqDYOS2nV/HLMrzsWazsTBGAMSBk/esGNdm3ziOz5DoXAWQNdUtpe68
	v4jDRk4gP5f4i0eivy/ejPoWDvR+D44Gjk0s=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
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
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

