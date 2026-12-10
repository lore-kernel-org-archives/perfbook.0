Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894649;
	b=hIVP/qyaeESuO5rzBish9Jn6K4tv7rXiOwa6rwaD/aWsM0mOVuZCZvkUjDjhQlypvSF9
	 BWZZTLykmmnZacmu1cewWR4Nwkiu7qWSVD/rAb+R+u4ywmDBLnL/2JPCrRueO5PaJlmWG
	 dLNpuno8Xxg6KtUBAxHMu0v+t8+cYQuKdLEzjrPwYWPcBSpN+tteQC453316c956s9HWC
	 QpLPoqNUANX7wJRTKW/UYAlRYgBai8kN9uWw2FXkQzlCtr01BqknZiu3HkFoSAYP0qTrg
	 5pwZJVEw5FM0izU0SUADFvcRfcmRHdtU5UWyqzJD1Hw5jxFxgWyzWETC7WVzvGzu5jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XJcEiEarhE2qdMBSoqIFnsB6qpV3nz4CShXA5HmrA/k=;
	b=SBDlfvnYAOqdU9ndVCyvc/6rNKlvX+yRUPTlLMJy1w6cM+isutRaslTN99V4xtOnXRp8
	 sPW1vVtM0ys7l6DvMz1Aa5b9Y9Pifx/BW9b6sGfgbWKLAKUeK6wrdyrxLPKgJytennRlJ
	 lmVw+u9V7UMozFQNlXzXlGH5VWatNxHu6pHBsFblL7RLuQuxpb6Wo4cukE6u24lfdbd1e
	 kEsNFrSto1vOThyDCoctKW+PCc5Gq33LDpuHUwZzSIIYj4RRFn0epPwvGI15IqyHfPWtR
	 t5rgHowbTEVDeqNr7APsfwS7ov4BmXN+qoYse66rdyXF7ZfmFC6iRXnIieqA8OQ2m+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ff1Up4A3;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83CD606A69B
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83CD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ff1Up4A3
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1385361b3a.1
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894648; x=1797499448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJcEiEarhE2qdMBSoqIFnsB6qpV3nz4CShXA5HmrA/k=;
        b=ff1Up4A31cu5f6q8mKNGIn9fMkyCZRg6S0eZx6aqmC5DA7xicYgiOTo+cX9GTvOqhK
         um8xnHOF7ieT2XlF2dnr/K3TKM02+ND4OlpvM8fuJj0PEkqSFZEgU5yrJTC6zzHMrbAg
         Xd/hmHSBRQxUMQOdW4QOqwzVyZsMl2v+QQ7JYbArLNDTmJ8Xz0sKtNQv8zPV9abC65Su
         EVGer1NHMTd+71b4eod0RBkVno71tau/1TEf0k/9PwojqJe8WDCuCfgTIdAVDpuL/Gpw
         RmLgsdwmkF/bu/s//nzWxObYG6BID4wNhIv9HqHVcgJZJqgdn8zWFfs1DeY2jGjN8/r8
         sF1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894648; x=1797499448;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJcEiEarhE2qdMBSoqIFnsB6qpV3nz4CShXA5HmrA/k=;
        b=FjMpcMgbvxK53kCdyisMTkVo9aA9G3mSggjc8EcTIm3v+QTy/fUWOJghneP6jYGsB5
         pXdO3es0XHEv6lSHdaiVqC8+NIcuQYb0b+GQsimpX2t7lPkZIY5NQrb5uu5kmrFuXOej
         8CdIHQfoVLPnOpx/hBr83ubLO8Eg9cyzgSCtUoZS2re4m8AWeJJM00UnW0Hbnhy1sor4
         Twx00Am7Rgq0BaKZCEq/RM8ZlLui9r6CP/YaQXs5MRwJORW507UdrTVjrvb47Bu4QXxU
         oGFlqotvf7teameLnxehnvenD+fhWmCogXjqb6tE7ztHye3ZQleTcsoU1WStUzY9gDQI
         YurA==
X-Gm-Message-State: AB4q+uHPD3bBW2qeisTXLlf11MTScyx7hE+2T3Tx6JHnD9+LX2WbI9LV
	EPKc7i+QA9oSe0Rp4z/JYe19hdG35ujwyy12w8O9oMb3Tpx3rroQLUJa
X-Gm-Gg: AZFdTZfoy2CU1+5/pTelIuJM9jA3kT6lq3VmVqCL3ivWedFx0rNFD76d3hCt0zhlAzs
	BpNdljLkJ1SHcEb6rhkzFfEAych7/Op53J/MKAkmDoSpzt0M5w6g2KL53K0vYewq01jkDtdqsAu
	n2dE/7Vm4q3bBOAqJn58xzkqXuIkaTFWNdoAIpceUmuDUzvgaTsoFt7u7YUZcf4w601SWd3zQEv
	vgseuZGDb3aWV8n/GzXoEzSKDhW3aCpV+Q/U82PH+4W7em6mxklRiebXWxJms5xXn31AF6UzZP/
	nenEFk2PANX3DMyq8/08bo+EJ45T8pZt7GYkBl5QAaer7aDA38ItHClOx7omg3EGPH7DTNqPwX3
	PnFZArg6LKHBoe1fVhbDPyM4/MUQRM4GvveiP7XEI2MxzMz1f+g0OHCeZFJBJkYlDuSmEMHqjL5
	ynZi+MqrTnAvMhtJYSEU8U+c3wV0XuodfSIALHQTTTN4pPAMAkK/tU3qUl8iy4lLPhgU37ZNQHb
	hbBM+GYmMyFAFPmBGT1SWNXaK0F5cqXB911Fd1DYaTg7V14si83l47dZ5edcKyNC3ClNUGfHmt7
	4pC2XDjLD45AzOQKbMTpe0mPLZE5POnnHI2SBt8Ek/cBig1GgO4+xetomPbx3L5pBwubGuDSdg=
	=
X-Received: by 2002:a17:90b:2749:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b86f3873a9mr5056182a91.36.1796894647943;
        Thu, 10 Dec 2026 01:24:07 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05433c3sm2521983a91.7.2026.12.10.01.24.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:24:07 -0800 (PST)
Message-ID: <a85c96ab-fcd8-4aba-b3f3-8dddb66a5c99@gmail.com>
Date: Thu, 10 Dec 2026 18:24:07 +0900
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
Subject: [PATCH -perfbook 5/7] Update QPDF recipe to cope with strict output
 file name
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Ubuntu 26.04 has stricter default apparmor setting on qpdf
which prevents suffixes other than .pdf for its output.

Generate a destination with .pdf by mktemp.

While at it, swap argument order to comply with qpdf manual.

Signed-off-by: Akira Yokosawa <akiyks@gmail.com>
---
 Makefile | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Makefile b/Makefile
index b4f34c51..2d36d3c3 100644
--- a/Makefile
+++ b/Makefile
@@ -560,10 +560,11 @@ ifndef QPDF
 	$(error qpdf not found. Please install it)
 endif
 	@echo "checking page group in $@"
-	@qpdf --qdf $@ $@q
-	@./utilities/extpagegroup.pl < $@q > $@p
-	@diff -q -w $@p pagegroup
-	@rm -f $@q $@p
+	@TMP=`mktemp /tmp/qpdf-XXXXXXXX.pdf` && \
+	    qpdf $@ --qdf $$TMP && \
+	    ./utilities/extpagegroup.pl < $$TMP > $@p && \
+	    diff -q -w $@p pagegroup && \
+	    rm -f $$TMP $@p
 endif
 
 CodeSamples/snippets.d: $(SOURCES_OF_SNIPPET) $(GEN_SNIPPET_D)
-- 
2.43.0

