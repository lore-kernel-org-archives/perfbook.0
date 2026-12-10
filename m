Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904172;
	b=uPBAxl9yWtT7jF67+1MflbDL2aIYgfTDe8RtZT8KjYegGl7TFO7qKbKi9Slenl1vG3Hy
	 AhJtoOhsDHghdm1W3xbVx2tQlI+QVtAtj77B97Fe3xAmSKf+kDo/tWeJ1mDzh//9E3XPx
	 VKU2fmTKEFApxmlOV/rlxJFZlJ0kP/R6csoO06pRNJnHueEDwTWEBh7QMl7A9Mpi3izEt
	 zviTw6q1OJCNYcFpGMb+1tEix6FkFIpBv2zfe5LW9uV5GnAs4oZbo1KdDTbDQPAEgDNHH
	 aj8/wuJUGWPYv+YxNYUPHz5QpK8eCnJJKGwVyHAJ+BPnHrqRK/U03v33HqSk5xzxhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eCRCLxF/XDr6m33uEK7eRbhHfevuLf6Vn3MY+8EeYaY=;
	b=gmIe7xrW54EuUiMuvc9jyF7HlfQ8MWbkYjfHCb0R/A6cSFeczNHEipHxTdJAaKogmmvX
	 nAIt98guSH7gvBiB18g5iNug+OxRrj/0wprPIO5T7Q+YkQeFBKAxK8xJQq89xqphL4SBu
	 DJj3+cUMwLlG/IXQPPt0KvrP/G9+ftVlhcwh2hktO8+/58LA/8FJLoyPS9GhPR6jlOcRQ
	 j1fcJaqwOPw7m3qv4APKgpnETXYk0yd+ZueGS6crWB14y+bzGhbQKDRa8WOjbaQXb+bHk
	 BQKhju7HYyDei4aYrga/9vWkw02JJG/m+gVXdtQ9kmCE2axxft4Q662Z9H0MQDj88Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aG7+B1rS;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9F7606A31A
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 12:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aG7+B1rS
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso13029405ad.3
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 04:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904172; x=1797508972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCRCLxF/XDr6m33uEK7eRbhHfevuLf6Vn3MY+8EeYaY=;
        b=aG7+B1rS/18U8PJTX+10yzy+6Nx5CxzpwAkOU0NufjxcoCBcWsmLh6xZLFfAW3S4lk
         f4WOTWN4qRqQoh/RcP52ft1AOp4xmkhjvf76S76TObXoKRJxNPYvig7UkN0RinrcGpjm
         pXQGn0fsJ1oLjm/8l68pqc+k+I10QckJbbXG5OgHnuL5SLtlVIKxIjUZb8M/LABgyKeA
         jvtjHG707cortDTvvtkWuFpPi+TelQho+F/uKBpBNZ8hj6rkCYAa3yVhbVdkcaNsvitk
         Glt7Jais0dKfqyVM9MQ+M9FqDidkY8tG2NRbhL3TVRhoBTtp3Lyg7+KcmzHK6ra5CFPo
         SbaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904172; x=1797508972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCRCLxF/XDr6m33uEK7eRbhHfevuLf6Vn3MY+8EeYaY=;
        b=sAQBuonXTcLuRx9x/4WKN9SU6ykSPZvXzTwXbP/yzQpbkVeVAAB11qIs+m69ZSfXxc
         KEnoQXqzeOMjGtsmFwj87gqNcgMBqp3nZMowJgPBUg5apGq8YqOrOa861XO0/7RK7oOp
         5enm5ik1PbHIYvvtkzobjHoBjTnjXPro/u4/WukK/ptcyeMLPd9w7nNGFVM+8hv5dUwN
         R1fkZGx7b+RUjUgR22NP3YskxEhEpYD5rV8+XdBDMi4417Kr4+2OZ5ap9VYKSxHNjCXb
         zqZlDB8DpXl0dhQtHGxnvUo9vhF4ESKOQ3QG/dgeqqolyjvYimggow1MBeYAs5e2Cwhj
         4hZg==
X-Gm-Message-State: AB4q+uFRnprg3QOqL3TgYfAp8csbP9C1j0/kuwZgRx94/IO7GGxQSK9v
	Lr1LbGkfaeq9XwzeqAFWKBwFmtp7s60wJVwjSEHH6m/4RCWwf+kWqQCWXJMWVw==
X-Gm-Gg: AZFdTZdbaJrBODnwOMyXTEhMwX/U+4ZHlWtorXRECO6JnNVf6pe5KYGSPnm5QrrXHGU
	DYCzVR0+Z3kfnifcxSgP3wnGcyAl/akEWtkSSdPPanf0Roz6C2skx5fDO+xIrJyOZDXFocbZycq
	ZoyQx0xMFG3SFF58/lVqZ7UDPRmncO3xIbEMU6ewfAE9MiBNaQuF70JQ7tNhxLuhTpruDM1otlR
	DtWHlCY2YmCuqGVD+D4myoS3MugXWBpSJ/2A2dS0DhSjg3qr64eMplV++fbuWoyy9WkGXWBusrB
	FW+Dn3WpXd4v7CXXpilcKA0uNTakro3OgaHYpNw77IirqYrEU2rCvUyXufnS0jRypjAYCMvT7Ou
	S1+FFukAZhlmtfSeQcCCD3iZhrE+vVEYxkYliTGvlR+IP3DaF/m0yUYm9TTBdXGwPhLjYUthQ6M
	aVL4uACurAmhBQIvGfqFYLpMa2xLHPHtD3auzmZ7Ez8WGShcuCL9Gqsv0RHu1676iHZoW6fqmcR
	WIwmXV8kq08gMs61qsG6JzLKMlhjjHAqWqHeSeS/L4BtdyKfzneRC417u+UFL8mgexCCvN52+NZ
	CFRWqzec3L/MZAIHLckK0yqtFGhOLsgr8MrSV+izIx7HDFYAdGCClz1PfwSjWIu/Hn8qGTqoXQ=
	=
X-Received: by 2002:a17:902:d2c7:b0:2f0:5e53:8db0 with SMTP id d9443c01a7336-2f42c43d8b5mr63437395ad.25.1796904171498;
        Thu, 10 Dec 2026 04:02:51 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4720c31e0sm2586655ad.32.2026.12.10.04.02.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:02:51 -0800 (PST)
Message-ID: <55cd6e82-1c1e-4ac0-88d1-f71a484736d2@gmail.com>
Date: Thu, 10 Dec 2026 21:02:51 +0900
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
Subject: [PATCH -perfbook RESEND 3/7] Suppress header comments in C-multwrite-
 litmus tests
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

