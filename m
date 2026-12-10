Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894546;
	b=gaTi7g3YVY930lpZU1VejRvW9m4s28U4PZpw0qNwzdlKCM49hEKlrhKoyHOXJMD2ZiDp
	 Wg8dhqPnW045dckdDg24qSifJWkcYUwfRVenWBtCZxwJLZuhZoa8LHiptNT3Q4uRDgDM6
	 DS5rNQU9PR33ZnDDwXdQHarbdd8frkIIvAt4kOFrJlbD5ZRU76ffGqDsjfauYJxDQcGuJ
	 8+COZ6nwHHhd6T2GB/X9+KBBXnNywjnm1viNdn4myGsG5sQoQOnpIUY/d4N0pJdL2kSf7
	 Lic40gwTTHdimm7WE6lHQz3ZZrTKmNX4dU0v4nbABYCFEbu9ddOfziXQGlSF+hTQTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=50sjqfbCBehrztVrMs4ZZPoZyI/OG7ATUij0rU1ADOU=;
	b=ziuZJzsBbNXf5XkH9/9VlQwPHz/GVHAu+RSM9BX3xTfmFglnZYu+uQKgvXfiY2qvagk7
	 ro14yclsWGdTjaKNfiprKMdccxAja/7ukb1aiPDeToJmB9R1ETgJDW2UmIAQBM4XncwR5
	 nRnKN9k8QiUuBNM24FahK915GN2cdQVlylmceIZs58+9Zxb7wcelSINGToOBUcdv5TmMX
	 j0ySTHgcoqxXnSTiney9DpxFtjlZnwaZCJZlysjRHFDTppLOa+znidnUbhgwxMFPWJiNo
	 ViD7v8nXM2tmZmypuxyGT6u0BpknRWkQtTx7+SozJl83PXnSB8+tWCsQQIhhBS0Pk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8IawVJB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D23606A323
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D23606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8IawVJB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f01f296937so17494895ad.3
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894546; x=1797499346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50sjqfbCBehrztVrMs4ZZPoZyI/OG7ATUij0rU1ADOU=;
        b=K8IawVJBDwAiQiHXXIiKN1opDTBjScQI9Nne9MtwouL16q5DA2SEvoa421Irt5lWVU
         LvspTPEgNhypZfKh7VPJNammiZjyPihJBRzsJ2+kBuFkaIEWZ9iO0JVxJcAMge45NA1R
         pZ5qpG48UtYJAjCpRmMWA583njja2nu/aC7lfDx7L0C+2PSPtgK/dd5X2JgxrkNXQxKG
         52q6gnxSVgLyTlq65nF3Puv5tslJ/Q7XqD7Uv6agnD5RM3ImeUBkJowUi85JQ/zA4Qdo
         h33hHzhm9Yo91RIVZcX33sdu55eX6ZuUnTwfm/1TtJ+rMF8IK0O+DtCxPYnlqAE271b+
         HFHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894546; x=1797499346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50sjqfbCBehrztVrMs4ZZPoZyI/OG7ATUij0rU1ADOU=;
        b=PMej3/sO9BS4D5G1sqd3XlNCX22oXB4hkF3tmx/A4/txG7ANGQ8KrnYTn6sNx2qOx3
         Fy1OyBrXw0ssv+HfGKDIgf/XJcFto5Z5yxylg6flNVHp2Pnj5xehOKQ5VNuNisE0C+hQ
         FOcShYK67ludS10GmXtRu5WlXntQGybgmKo0FRYOQcVzjtOYom+SO+TRKMR0assj+F9i
         jB0mxCmOeBZObX2agdBDqJkh51m0/JO+n7kkz5tw06hhgbssgjmue0r7tGtdFLR6s5gZ
         eec/C68B0BZmdYHKyPeRKQTVs7QBn2We8ONS094+7C5AeRolfTJuzE2pOWMNueEAAFMz
         47lA==
X-Gm-Message-State: AB4q+uEwzNvTj0gW3PBhwpqPW6f/WY0J3LgsyIRZafxDoSJDlV1IqqO+
	/l4XNT4shhxGiSopYZKYnd0ud5bBzyTESobRj44z3Q+f9V2dAf/Agjho
X-Gm-Gg: AZFdTZcRg9vDfm0nZCFGPqLCuMpJRAsh6qJL2UVxHLOcTiStBxzFIjbkjaIcsHuMDdy
	IDCDg2tshEpyrgBUWrrY4eDnI6mSy6BNw6vwYG1IE3DznBgtR+HcFWbTf+uXadecEq+66PIP01l
	dJ3C4S7FDpuj/+E/cMTSJ1lfDRWMGeUB6GyU6vy2sZ1pcrSgMpsBfLriP/3y1VCtcN9XhJRrESC
	PpxV0jnd9lPrKQ+iEqeXSA2rgbXwc76eSheXq1y0aJBemgSLL+su4FAKOChYEFsbMcyozz2UxRs
	qSmzqpSPqXqWGmjYL5yAb4Zx6RWDm9zUCwBKgrx5CJKkwvZ9WFUnNHlYXAn6bsoXikvmVUtjTHJ
	66Q4VrOb4cSw2MpojCE9Oi7UmXT12umeFxtHJ/dsDPuFl8pCDI/Fu6MCK+hbzz650OH+D3E58Tl
	uFtC5EyPdu3EvA9ZWXv6+pEkWw1Z15sgaRNY904dfJ75BsOG7HgACCCm52xktfzK5VJ8yRxL9IZ
	x7teUR0EW3ChgvkrtRgsPhVg09JYejkL0RXBI7axfa/+lz0kjfUzJkXpEBVpUqleXesXcygy3Ja
	5ZIHhNQOtpQXyCk/HqSTYAPYW7pN21yd5PDvNWvTy+jtNCHI4+TBWOTwj4GIoQ1cN+qyoMq+7A=
	=
X-Received: by 2002:a17:903:15c7:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f42c34a4ccmr58726605ad.5.1796894545627;
        Thu, 10 Dec 2026 01:22:25 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dad93sm36242105ad.42.2026.12.10.01.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:22:25 -0800 (PST)
Message-ID: <217f85af-7366-4c7e-842d-69d51cc3a49e@gmail.com>
Date: Thu, 10 Dec 2026 18:22:25 +0900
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
Subject: [PATCH -perfbook 4/7] Add setups for zref-clever's "equation" type
 reference
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This restores the style of "Eq. 11.n" for equation refs in
Chapter 11 (of cleveref) in the zref-clever substitution builds.

Signed-off-by: Akira Yokosawa <akiyks@gmail.com>
---
 perfbook-lt.tex | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/perfbook-lt.tex b/perfbook-lt.tex
index 4797c951..8812c904 100644
--- a/perfbook-lt.tex
+++ b/perfbook-lt.tex
@@ -473,6 +473,14 @@
     Name-pl=pages,
     name-pl=pages,
   }
+  \zcRefTypeSetup{equation}{
+    abbrev=true,
+  }
+  \zcLanguageSetup{english}{
+    type=equation,
+      namesep={\,} ,
+      refbounds-first-sg = {,,,} ,
+  }
   \newcommand\cref[1]{\zcref[nocomp]{#1}}
   \newcommand\Cref[1]{\zcref[S,nocomp]{#1}}
   \newcommand\cpageref[1]{\zcpageref{#1}}
-- 
2.43.0

