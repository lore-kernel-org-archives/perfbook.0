Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894273;
	b=TV381W/J0DPCI4Tt776XkI3jWCtWC7fJO0/O99nQlseXF9JyFV6kk8vHmYGHBofZT461
	 IC+D63+aC8MBx/wPnLwSZdlXDFVN7vmNcYFBGSFLOR7kVFp1Ek1LL8/FyGZMwnkL3qSwD
	 DM9j0wR4C3OTQ9g/eeUp8lYlKRTmWv/WGAdwgQGoZeVfd6GpEqtijbctn89zizq3asuBH
	 BK17PnonkdUdySTkzZdbKUXo7hkVUiBYg4iq9ILeLG+pGKQ7Bm4d3rJun2Ku7MhQUTuzu
	 hkyfnlKcA+2V/ElH8gS10KMvmX3sQ7eTTRJGsmHfm2WCGZiV8S3ewcHER91KjpGX9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mEK92l0AXFSutrIQQNwemdcdUlAVcuc3pUAfGjyxji4=;
	b=TeyivQ/dSV5AckEgJbnsWa8Jsly0Dr03/gCjWiLyhMvBXY3PgzgN/rNDrVkBymXRUdbE
	 AVm3CpkodfgMb7gE6TYOWUqK41zbJTOeG/e3PGyT6PeoGf6A6tkHCQT9AWsYUrrjwDQlo
	 pftT9NzSsbg5yWVTUqnRBI6D2vH/WOD810aqb8nmjD+ulRLyBPCV27uczcTF58s0drD6p
	 IFUPmXV/zk9H9QtC8p+Qh2297u1HsGDeY40T3mnee5xhLDAH+54S0JS9c+PkHthTJWdNc
	 81iSRWOjMFbRvqQmDLoZe0Ul70/vKgP/+twDDLC8CqgqXGOQtYQuv6VC5RwmCHpf/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+zp1ddk;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C8E606A329
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C8E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+zp1ddk
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so12690485ad.2
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894272; x=1797499072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEK92l0AXFSutrIQQNwemdcdUlAVcuc3pUAfGjyxji4=;
        b=t+zp1ddkrTN9D0K0NYFf/vGLUlA4nB4AU7s5x9dVy1iwIMSemDOarIVkm4LxVwhOrQ
         dyLsnviDqCMoTshJnlGs/yeOFjrULpwnieRNB71SNSA3gG5pYHahYybaJeF26z7KnoC7
         2GZgPOYJZXR2n8gOTEx2UlmOxMttaRaVVV1R4qFRAWN5YMFLi/R9j4zJhlFGDDmBWN6o
         pCj5mY+ClN0pdgC14gXIEUmBaJ1Ce61X6Spst3GAiNvKaS3Y3A7BooqQJnO9b9PFbna+
         WombosPYDFvrGgh6qQu12tfeGxxU26MMp5M6X+WqKjNeVwZQvA8cOH1r5qabGamQtZSk
         ARsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894272; x=1797499072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEK92l0AXFSutrIQQNwemdcdUlAVcuc3pUAfGjyxji4=;
        b=Au+qTCjDHtioVEVD7dZh0zcsqesvpjBc2Ntodf0YulfKvklAQP36xWbPUcTqsKs1ys
         zkuCBhZYQcjlj6CQmDQLxV0vFs6iaZnMI/mhkW9BIQUGVO5/oawM7hnuuWyjzQj6+Xia
         FAPcttuu9Xwv4xHgzGhqLEunk87UZHQqKmiAddTZzQbA0lzirOWMR4yhbKZPe70Ta6Po
         kZpyJzSRH7X7XGV48FV3BOBHrPehMOi0ZZul8JZUR5jcDGrufYV+/+ACLtRdi0/VU++w
         JXAtIKHIOOWUCq0q3pjRfdprpKuH5B0KS+mabVrl4n9GtFHNqV53WXYWbFUWpDpeOy/A
         P9Fg==
X-Gm-Message-State: AB4q+uFhOrn/dHMg+18iv11IFg7dMkf1k16vUIC1xzfiUKmRupNhoFxk
	cPydW1V23Jx7vwwPH/BPg9iUuuci0nCisQfQaWlwhyWVmiQ/idgkvfpGwjVyRg==
X-Gm-Gg: AZFdTZdwlVj2uWAglWWYSuUv6zHfBE8LXrwhLP7dVwBmOHAXycp8EEsdeD3EvR1jnb8
	riI/6PU4XmXlJRjhE8PtEr9GmDw3w42lvbhNBqW9F3hAxCyNqPHVH12G95hkaEVXPTonyRzreBW
	8CvPZhR4JNukdHmszQnuCeHTtZxTMcpXOyJ86Rt5vkvYtYvfLieuq8M010f4qXFOEvtczw8xGUk
	kNMC/BjxJi89G0uhXaBjcXDlKn1T3Eb+EXmiUBGK25M/WtwmSXjEccDjCa+1NXgl9R5sA8/6D8O
	FetXF/VLKfvGyNRYgMLXTx5uxINVgw8edWIyh3b/61Uh5N5ZfeUau7cEoau3CPDlrfgBDAtMVrO
	FR0a4PGi8pOII9LmyUU3BHmiaHUEpRBJxZTl52Xdv/yK9o7m8iG5+TBkK7B7c4y8fx3W3V1KYth
	q5n4XJ2/hXWe/JJweRMjbhAczxuieo+bKAVw2Salm59tU4g1ZCrdz5ehXXmb0bYdJg2IuMCtSsd
	3TTdQKJ7t9n9HTHdUY0SMljt0gox8SQcm8UzhpXZ4f3UIQiyuXvDR6kObBtjnrwNq40yepNkyqt
	K/sYLKkZXH2L6EuxirzJu7kNoukUe9kZ9umcn1l8xzw2zAwpqyVwPN89Pv7mxJPhQnMS2u8FTQ=
	=
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr52620975ad.17.1796894271951;
        Thu, 10 Dec 2026 01:17:51 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm35803025ad.28.2026.12.10.01.17.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:17:51 -0800 (PST)
Message-ID: <f32963f4-e85b-47c4-bb85-3a7399cc2671@gmail.com>
Date: Thu, 10 Dec 2026 18:17:51 +0900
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
Subject: [PATCH -perfbook 1/7] intro: Silence warning from "make punctcheck"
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
 intro/intro.tex | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/intro/intro.tex b/intro/intro.tex
index 3fa4bde2..535a6701 100644
--- a/intro/intro.tex
+++ b/intro/intro.tex
@@ -1369,8 +1369,7 @@ Key points of this chapter include:
 \item	A given project must choose at most two of performance, productivity,
 	and generality (see \cref{sec:intro:Parallel Programming Goals}).
 \item	Use of multicore hardware is one optimization of many, and there
-	are many ways to optimize for
-	footnote{
+	are many ways to optimize for\footnote{
 		And things to optimize for, including battery lifetime.}
 	such hardware, as discussed in
 	\cref{sec:intro:Alternatives to Parallel Programming}.
-- 
2.43.0

