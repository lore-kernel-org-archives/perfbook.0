Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462570;
	b=ZvP9oxPPShqk1SWRQvW2dOd9ba2GZMnVUz4teqfs6VflIXV4SJ7fXG81KopurbhpznIp
	 4STVHNR76ha0QmcRdZdaRnXB1+7d5Qpg5WEGku6tGYckRpwSFgrYw1gMO3birpCCWLeII
	 6kXF+hOv7a75iy3qh7+HlYigxv3WBUgXFOlPhGA3pzrVIBuD1DxWj9Glf0XXK402wrZm/
	 jFvEAbZxFapa/EgvT0OpGJsSctkNbueojt8CMstBP1QyAYsYC7kEm1NMAe/M+//7PZf1w
	 p64PB4zVAqhwAK7SeIDspVJ8qDRPX6I9flElJ17/K1L5hu7IYNFuILQB/F1NG0J/MrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TkiUFll3wyCZS5QyiRo2xcJjj8DVivXPgyG2H7zxBSM=;
	b=bLnkk6wU/nCyp2tPJl6Xhmz6K/ZfLka5TfjUmIZWujkBYv78cCmRuH/ycB7gO4g9M3mU
	 U6zwZ7zmEavYnydsMxb1Bax9893uekdD5tOtG7HOO27DXAsqAa3Nmz0GFn7BBD61J0qCJ
	 wUp6qWCUL1f4H3zAvNjdHXoDNFVN7mV9WFDIGKXltDAz3bJ2jP8t6SeMYfWivclGrvsk9
	 bgujquHJqvUX8TcSIsUywNWHMKxIE/uBMI5y7TjGi//aIKRBe/fET4JsHme3h3HF/Ryyf
	 af3EUplGjNA7alY0V7AKCII/ZJh1hAXBkRKSmJtkl4Bg1aBkBoC3DI1rUxbEvcXPQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSkFX01A;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A5E606A322
	for <perfbook@vger.kernel.org>; Sat,  5 Dec 2026 09:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSkFX01A
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so887180a91.1
        for <perfbook@vger.kernel.org>; Sat, 05 Dec 2026 01:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462569; x=1797067369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkiUFll3wyCZS5QyiRo2xcJjj8DVivXPgyG2H7zxBSM=;
        b=ZSkFX01As+YuUXKjFNUpzXaNpREfkgCiD3oSRZfbH8lAn6bLdhnskI4CJwqbRYyTtD
         8k5ClytTFr+eYKKaQqmMlcxVr4j31BlOYiMGfd/LgqNGJV+lE0WEMbLhRzlPbcdQP3Tb
         J0NxesLhHp8kDwsOgsOsftDNiDL44j1ob7kzop6WKvZ38g5g7rZpeQjvBEkP+izsVxqG
         sxevmVPYEbY9jupca7kDITxi4x/FJxK3cZHXVErQhZxiTKM5cOSF6DLSDlzPNBmJ90hN
         ew5m7cNn53Y7e3TkJwht/sJ+GKQJWDJoEjATVZxTJodouz47UqaBzh9v2Ku/cx+ShQGm
         0Trg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462569; x=1797067369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkiUFll3wyCZS5QyiRo2xcJjj8DVivXPgyG2H7zxBSM=;
        b=SxWO1AlqDCiXFxfDUZnoJAZijcRT9iiVSy35aHcVZSww+x9EU6Er+F2T1zWHbw8ZoB
         sBQH2xsRc221Fj4Qi78hX7jj/KlOZqQ7KUcRa7J/nFQTvXNhUDWFbr1xkVpQ0AruTo5/
         V4wa3XPi3FxODe/ZNhe9tCX5sSPs4YmaZnBZg44y9ardFW9/pWknRZkO0QR6XGGSUXct
         ZlVpohX0u0pFe4Oso85YmKu6WyyC01fvAo7PrXhjIr+bvHykFLED43doDvonXzM6E+ER
         3XuWG9At+RWICYhMoRbJejpsg+nXin1WUCB4NEwHNS302yNSawSb7hOLma0OMUosZ4q6
         HuKQ==
X-Gm-Message-State: AB4q+uGwymeQ2gRQvlrv8shabUU4T3md+snSSgKQ7uTz2RaziVqgm7CP
	Y09o8pt0nIPm2t2Ly8mcHQgSRZiNe0ReAFYEw36ML7CfB4l1XtNPTX80
X-Gm-Gg: AZFdTZf6kTnl8x2XWQvlqgrW2N0MB+5IjHtqGsgDZKeFyCkztPmCYyHobMu3rawNfoO
	RoBwQzL1Hrou0FUhi1sgr+axsBPNot6N9nK9zoNDeTwbxobsh97GFnYaHLqieFuVZs841F4L6R2
	gFQR3Wsu4zSJ3FHupsExyCpv7QUK/d3xk2eIEOdEAJ6mU2DQBZ2Jt5+lnn2cCcmNmB6bbK+GSol
	LxZekklwBKURn2w9B0Vh4nv7fi0zlCpXIYPCDQKEW4epPWDsx9VW6TtbHG/oJa2nBZvAl7HJ/Fp
	yz8aD4A6X9kXusfrP5wu1U2X9Yp1F2B4D6O3uC2pB8oXZn4ZJkwunAmYJXe/kIqpCu6aa5U3Lka
	XvqBqHWAz0SlNXFiKEx/FGOT56hCV8ASkQs0pksUTV8mkC3WJlwzlhL4y7WJHYzjJCeNrXSNUdk
	Iz/cv7HUQcJYWxHoRvM5n2THxihra5QMWjVfRB1mpIRecjv2rXcinWkW/08UXeGdpT0yserlDon
	ewcGEKz9aq/KqWpdUmiYaemAFsaBi8X7oSRJ92/gSDM3hoH1QLEcxwIx2xDHuqTLszjSsdw3wVU
	zVuHb9ukAK8PVbHaZAM0eDPErVMA1GqRSxOWZoGFQcH85z24zXNiwFXWUGrRZE+2S2d/W1f3
X-Received: by 2002:a17:90a:d450:b0:3ab:884b:659e with SMTP id 98e67ed59e1d1-3b5e0623398mr3547393a91.9.1796462568854;
        Sat, 05 Dec 2026 01:22:48 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168d1326sm1659772a91.4.2026.12.05.01.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:22:48 -0800 (PST)
Message-ID: <e45a5451-5a03-4511-9f60-7aca90574a4f@gmail.com>
Date: Sat, 5 Dec 2026 18:21:57 +0900
X-Mailing-List: perfbook@vger.kernel.org
List-Id: <perfbook.vger.kernel.org>
List-Post: <mailto:perfbook@vger.kernel.org>
List-Help: <mailto:perfbook+help@vger.kernel.org>
List-Subscribe: <mailto:perfbook+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:perfbook+unsubscribe@vger.kernel.org>
List-Owner: <mailto:perfbook+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Fw: Perfbook | Failed pipeline for master | 46d8e618
To: paulmck@kernel.org
Cc: perfbook@vger.kernel.org
References: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
 <83e86240-395d-4a38-9f95-42407f8ddb02@gmail.com>
 <283091bc-6331-4258-8b35-dd8f3e9fe71c@paulmck-laptop>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <283091bc-6331-4258-8b35-dd8f3e9fe71c@paulmck-laptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 11:11:38 -0800, Paul E. McKenney wrote:
> On Fri, Dec 04, 2026 at 05:27:02PM +0900, Akira Yokosawa wrote:
[...]

>> Note that you have garbage files under CodeSamples/formal/herd/.
>> Run "make neatfreak" if errors like below persists.
>>
>> -----
>> Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
>> Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
>> -----
> 
> The "make neatfreak" was not needed, but good to know, so again,
> thank you!
> 
> Should I add .ltms and .fcv to the .gitignore files in the
> CodeSamples/formal/{herd/litmus} directories?

No, they are already taken care of in top-level .gitignore.

I have a couple of comments on new litmus tests.

* On C-multwrite-overwrite-1.litmus:

It has "locations [1:r1; ptr; o0a]", but P1() doesn't have local
variable r1.  Do you mean "locations [1:r1; ptr; o0a]"?

If that's the case, as it is not a plain int type, it needs a type
declaration in the initialization block.  Otherwise, output of klitumus7
won't run as expected.

Please have a look at C-MP+o-xchg-rcusync-o+o-xchg-rcusync-o+rl-o-o-rul.litmus
for type declaration of non-int local variables.

* On C-multwrite-reread-1.litmus and C-multwrite-reread-2.litmus

Again they have "[1:r1; ptr; o0a]", but no r1 in P1().
Which r1 do you mean?

* Header comments in code snippets

Your moving //\begin[snippet]... above header comments would result
in too wide code snippets for 2c builds when you start including
them into perfbook.

As a tentative workaround, putting \fcvexclude at each line of
those header comments can suppress them from rendered.

Thanks, Akira

> 
> 							Thanx, Paul
