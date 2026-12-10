Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894816;
	b=m0mxAqK1TZQBm6DgDQh36H5Bs4wychRUBRG2UBPdWgHbpgw3eWrRMnWVDBdVOC0oMB29
	 hU4P+JvtANQlILbl98rIpZHpG2LSwHrAiVMY0FS+Yl56vRre3xniDN6yFDKOqYD1eAvry
	 BGnQy4kQ+eF28SJT7LpZg88LaUeX0AZdpK/6lgwDTh5lo8EHFHwhbYxQ8tMAwZxs4C7wW
	 mrcVNy41hMCwVLlr1oRUvPizZQ8+7CwGnIn+HxNSSB/qogcrwhF+ABXZCwjnG61WoBv2C
	 kfVZ9rKqd3lp3xISYDuQsgslj0PKFyb8JOLDi54fYm4fFpv4mlrT6aZPWs7a4CiUZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lSAnP3rxxBIw9UV07iaaOPUG34cA080p+BgH+VJj+Mk=;
	b=kU7Akh3RCNfWqB7G/DB8BeTK1YVorrGiXMppEA5Y6WxZrHbGlwEmgpYmryj1DLVdUBGl
	 0iZVC4vwc8uY4Ua+nnPp2JrpcbZo/A/5dqFGbX1/A3HGSYgHxr6KEpFGgXX49jfgRiA1x
	 9SolTpAGf1PH88W/DeEvO+e4NX1iPUQ7ETx1rUF9KBQlWKdDVTGoj6FfX18Pv7wdQDp5V
	 eOdVKUn9llcjYKLwk3AKWfUeiHAIuvAhyoPFVaIadDjVo+5kYCQ666ngAVWOZRgxjB9H7
	 EokKOm8CgNDz7UP1ReRlOjno6NK7FB0ve+GpZFR6Ly+Gof9ca+lodTscGXkrPWZh9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7mczWyW;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090B9606A323
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090B9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7mczWyW
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso256164a91.3
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894815; x=1797499615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSAnP3rxxBIw9UV07iaaOPUG34cA080p+BgH+VJj+Mk=;
        b=v7mczWyWnax3q1H6lIhFxyOJ0guU7qxHeYSyNYsF5V7TFR/z0Xm22OqwxQAuyrL4x6
         pifBSCvMQmnU0NyHLrp4anKd2+yF9nzcpiU+vouIB7u1I4ok2N/Yk3oVZj29Vf94/JRr
         s2FZ0XK9TfFZGxgsmTihPhtbCsqcwqPoBOPfLKSpHSyFMen876GbTMHnDA5vk7XdUPRU
         s6aiLBe5plDvgq2/uEfZsUBmj+8/fDCPfOZdzzwz8QpfQ2UzJYvA/XVTSrAssru38NwP
         KiQFAvtbLKETG9iVpGRXc3COmAvjppqpFZ6B1lgV4F5wV49xfnlAx6i7ivrfLExvhrvU
         9LpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894815; x=1797499615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSAnP3rxxBIw9UV07iaaOPUG34cA080p+BgH+VJj+Mk=;
        b=sO2abAAFuOrE+ZJZncF/BHzhIa5cKNq5s5P251DXUXabRapjFLcZxfFOaylrVeuxUA
         IuanRJCeGxW3QGVHuWcf5pJnCzp1cMH+3xeJwvoHQSk12JDOAxVLCpbvT+4hXgCQ65jb
         m3hRe8NDpudMEN2RBquIFajKlNxijRiaDOjyR4Q+OPBCu8xICBfnt4rScfT5pnFuOxK1
         q/tBwrECo2z9jht/20ajxofGkVtOVelwxEuTYPiGbw2G+P7B96OXp/srZ1MZbKuOKwcg
         CCMJjQbgeEeUIEQx0ewGuP61YRV4rmLzw+GJA/J6ly/l//piFqOeT3nmzEkaakGXcJC8
         zM+w==
X-Gm-Message-State: AB4q+uEy4dkZR+9p3xOjTW78Ca6444MYeoBqSBIH6dq3GTw1A81Sawi0
	iXMiEgs9E55LtLFGzqny2VctyLiN4/1wn7GKenkl3ovCBMJlXhuYb2uCO1kIWQ==
X-Gm-Gg: AZFdTZeBUKBY8nM4K2vicJry9bGrkg7TtJxUnrppeuz2W5dxsmDl8Szc1JWHluLwq1E
	lcXWraC1ovAYPRS6vlMVaPbJPTiMyJVxjePVTlunYZHZm3NP1XDCaMcrlY4YqVjF1ZMomfhGS5w
	Z7mxabHAzR4VmBxrrFI8/z43CfNbW+PsXmp7EvpY4sO/MR/KGFV+4NMox8pO1OuF+9S83Q7N6HC
	g0ccEX5KCtdxssWGCDq0e4oYVBlGtwl4HaYocQfNoOidVIh6BlKw6H9ppA1DnE5ZG9gTK/6jYKf
	pgWARLsCS7s5+rraIaKrwZkRf1NMYtVv/IUkkZhL4z02mJ8gPPs3arx1aFWT/XlWUf9EuDgT2ep
	itf/ts+OeYi/0MawDWI1UlJhuXTPj7oPouSwUD5ZZqEaVIeHx2HyDz/gAD6C5f0j/Pvc0MlPBov
	/GZWsVs17czXsJAeKkVLreZVvili/wovjaB6NL+ZZ8oYkbGpPIrFep8Z/duJWRn0/K3LAyjiSnt
	ZW29cVpivhlX0ANKEucao5gzVG4/kUcjIOtUpwqIbtcsQPSu2yN5tOzEAxlFyofi6H5UDoGBjcc
	fiq9DZL3MzFJsfcz6z2h62lqo6XvIWeMspU/BqAAaKCInMzAeAGC74kI0CGQZQAOMmvcK8RPAw=
	=
X-Received: by 2002:a17:90b:55c5:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b86f727214mr5316210a91.38.1796894815257;
        Thu, 10 Dec 2026 01:26:55 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d39914bsm3203309a91.9.2026.12.10.01.26.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:26:54 -0800 (PST)
Message-ID: <54af27e4-3234-48b9-9827-77c475196d0a@gmail.com>
Date: Thu, 10 Dec 2026 18:26:54 +0900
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
Subject: [PATCH -perfbook 7/7] Update rcu-test.dat for Linux v7.3
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Signed-off-by: Akira Yokosawa <akiyks@gmail.com>
---
 CodeSamples/formal/data/rcu-test.dat | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/CodeSamples/formal/data/rcu-test.dat b/CodeSamples/formal/data/rcu-test.dat
index c04f613d..12eb22d1 100644
--- a/CodeSamples/formal/data/rcu-test.dat
+++ b/CodeSamples/formal/data/rcu-test.dat
@@ -109,3 +109,5 @@ v6.16 22370 12983 35353 36.7
 ""    22884 13848 36732 37.7
 v7.0  22359 14019 36378 38.5
 ""    22456 13924 36380 38.3
+""    22481 13964 36445 38.3
+v7.3  22850 14181 37031 38.3
-- 
2.43.0

