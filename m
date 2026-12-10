Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894436;
	b=f7Ox4lzs5eRaMfjBU4K1CmSlTz5jdOO9aJ3LsEPYSJoCS/EIK8tY861dquilAFlSSeWo
	 iCTwp/ZZWjUEis1FqmMwkxGy6sbEENZYIuq6E72gFxC/nO4Y1VJKpx4ZQaBoE7xv6+FEW
	 zuuCAeUv36jPWrVjTP5G526w0fz/wCcBEk6q9aIDLDJCPz5A0IY4IdbRVdf6ot6V3m1+M
	 s1gcKvzjmB+9x3FeULefg6JkduCB4DwGAIk/WBI5wKkhl7fJKiDdZH/OcGtkUca/f4c+W
	 WxpPlgA6a3FMsO9zPlgl1HSfgF/HlYeI4IRkET6VvD+JixOyYVQh+Lp+38NnY+Oa68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eCRCLxF/XDr6m33uEK7eRbhHfevuLf6Vn3MY+8EeYaY=;
	b=NmWpK2ffod/vGXbQMk3VtE3jYqF5m8lwoOLKaQc8u+FIXJF6GrI6r3ahtCg4+m67vzYy
	 UeKbA2o4m5mzxpTENQgWS9MgkbmdSjq2uoxwJLEVK9GyUrKOyLChYwgmQNZ5juUqlIuTf
	 4d7R4GWe/SOGDRr71BvGbo5lH4XgGucoXY6VtC06Ur1VYXtzEhvCJItLNhryXplPVfAcj
	 yZ6OPJrmPRIsSlYPW29zXad8D8xJs2xxunoOqf2UsjCy0uztAdSsSL2lTaqaDaHUXYeH7
	 fhLwffOfR3pE6pyImCMOdms3NDrSLqa8QH46pGP6rv/aNcgSxceP+AHZ4sVRjyrU+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLuBdAUB;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969A7606A32E
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969A7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLuBdAUB
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso425124a12.1
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894436; x=1797499236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCRCLxF/XDr6m33uEK7eRbhHfevuLf6Vn3MY+8EeYaY=;
        b=PLuBdAUBFhzHHFnadLPXGzLtKnZayQz+pOCXcj2D3+ceKSN97xr5Jh7wh8Fgq1k2eH
         ucX9HnSkskqfrJEaMFCb+pB4LPV7A41ADOLjijDf/pcjxlnTY7JClMhwns0Xmlz+4Kiv
         +9330CcSd+WEQdTDQAXr/jE9zGdbdEF0mqrrKURgt6tYozJvE7oLjvgMl6zlERdeJDYe
         kZwf+VwZ56kb/Mgs47dS42gAygteo6a+7eLXxo4W44zu0kSdBuMmH8jPFagyZgDuBbO1
         pZKtVK1YENOnHCfmYmH+nvJ3adWlaua3RUaTZZaZBOrP/8FadTC6D9xIdCcb2KKkzlla
         WTfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894436; x=1797499236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCRCLxF/XDr6m33uEK7eRbhHfevuLf6Vn3MY+8EeYaY=;
        b=rp9D+7noexsKr/wyo6b4G/tZxHOHszUqDL7QJTw+sABZR0T8Kjo7vQKi1pGrb3RpAJ
         33cUQeQ+X5+tX3vdJpvJH4GD4ckcwFpi0klPaNDQnlUM+sqxT+I9L4z7MlYmb86qux34
         +ruHv74ok6D+3UVcE50kr8keHHoUFSETigGTNptR76M0Ek5FzDnyB/twWvZfudVPZKzT
         2h7ejaz0BnFQjnPKCughy/QfpRyyVnRBdoJaDZr4cMrhzfCA4FTWAOhZDKcHJ9wa+0ks
         9LW2z7+WNcUa94wgN4b1D6TU1zm3cTfC3pj7d1q2ookEXW72fbvGH7xzQ0Vf+xBvJh5d
         gugg==
X-Gm-Message-State: APuU4Z/uvPl70MYVY2Ep6j4wSjARRpWOdB/4ErR/Wk6C96NtzNRppd/C
	vK/C0MHLARRj/yl6uJTgAjxN37UdWCkhKDt8Sst/vYumOKGIlUtu1toT
X-Gm-Gg: AZFdTZeE7R7TCJ80YYuTZoCEkrKfXNjrXBwTBObKnEMhjGBLVQmQ5VkU4mbTuZL6vGb
	CFldh28zf7mItGYmv6t/abuyQA1z9Fq2J1qLOC4BgaqY+lC34x3uZHLpC29Zjy6iuXW9yKR4Y9k
	z8hF4oN1HjdzmNOo/q4gGip4eDdEOgM0jf5t+6Y6D99Pe9EKQA/5tUr3di/Fk2n67xFVocfLcjQ
	VD2P1qYW04sShhWWP9fP9ML4vV1Wre9ybboeXCWyK9u1jbAnMD/sQSYpkbnQJN0603qRYhcNVVn
	MJ3emxJJV1vqhsV1ZwZ69CXkq0xnfEhjiWnae3YrdghJVeJzoMT+OZ2UKlkpLsKClE/9sLry1K8
	g7OVr8grP1Q7PlO1wg3f81joOHElg3UDpWrGEzZJ5HzV0ZrROv+CnlfYVilawmqvacRVhdzGUrf
	rQyQpfuZExAcmTQSU0GTjXOmlszXpxJVXvn7E7cOvWZ+wRRR/ljuoBf3+Qj4EqV1oH4nFO7ES3u
	ISzfaLTmq5OeXf4VFijB2Lv13kbdb3mHJYZtp/mdTAAisoVbuv29fGapHs2CS5AYf857q4d5h2d
	elslECBzZ7UmBruNCk7enX5oQSPjrM0p4nhBOFlXXFtUr7LYIMlJZyERT2L4CxGW4k5Gf7bR+Q=
	=
X-Received: by 2002:a05:6a21:47c8:b0:3d8:e57a:5a5b with SMTP id adf61e73a8af0-41dada9214bmr1297744637.5.1796894435821;
        Thu, 10 Dec 2026 01:20:35 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce173b81eaesm3249792a12.1.2026.12.10.01.20.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:20:35 -0800 (PST)
Message-ID: <4337420d-6f80-4329-8410-41c32631399d@gmail.com>
Date: Thu, 10 Dec 2026 18:20:35 +0900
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
Subject: PATCH -perfbook 3/7] Suppress header comments in C-multwrite- litmus
 tests
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Make use of \fcvoff above each header comment.
(Example 2 in the previous commit's log.)

Signed-off-by: Akira Yokosawa <akiyks@gmail.com>
---
 CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus | 2 +-
 CodeSamples/formal/herd/C-multwrite-reread-1.litmus    | 2 +-
 CodeSamples/formal/herd/C-multwrite-reread-2.litmus    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
index a1f18493..7bccd38d 100644
--- a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
@@ -1,6 +1,6 @@
 C C-multwrite-overwrite-1
 //\begin[snippet][labelbase=ln:formal:C-multwrite-overwrite-1:whole,commandchars=\%\@\$]
-
+							(* \fcvoff *)
 (*
  * Result: Never
  *
diff --git a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
index 7e30b77d..045068b8 100644
--- a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
@@ -1,6 +1,6 @@
 C C-multwrite-reread-1
 //\begin[snippet][labelbase=ln:formal:C-multwrite-reread-1:whole,commandchars=\%\@\$]
-
+							(* \fcvoff *)
 (*
  * Result: Sometimes
  *
diff --git a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
index 96b5ce58..e7b06c03 100644
--- a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
@@ -1,6 +1,6 @@
 C C-multwrite-reread-2
 //\begin[snippet][labelbase=ln:formal:C-multwrite-reread-2:whole,commandchars=\%\@\$]
-
+							(* \fcvoff *)
 (*
  * Result: Never
  *
-- 
2.43.0

