Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372829;
	b=ifS6oYZQIg4doXgZD2pL0O99JLovZw+AaPUzgrQB2Ge68pqJXS30QThZG8pHyO/oGg5X
	 uRK07OKy11vxiQQjyuhHpiShrCmxs7G8QwCQCqAtQIBf5cEgkKxaV4WYdhmkg7tOD9jev
	 SAHJZRFeiqWi5OIg65DEea/hPIXBQOodboK6gnl2SX+ooF6I/xakGqgwMQWYiXsxxSdSJ
	 Uu8Jgg08m9Hk+0xbVTANZSB/+6MvgwgtdJoGn3ulJ3ZlIOiKNredk9ReYYMz1EPZ1pXh8
	 EJNfGwei3ADmQpydUvVz6JC+ANW0YM6djjEVBccmZGso+qyFNvqy8J7s1UwnRd6tbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GKgkiLE9DV9eAH2nysJWr7tFcICo52l/PI9qn1f5Vcw=;
	b=oNYClwX28bG/dLSxjBIrOyVZCz2qidGZ39hwZKlNW1p/2mx02jH+k29e2Rlm2PYG2bG1
	 +dNR+X8i3euhBOw1r7yBWiSKuNKzbPNkBlcs78F0HtsmkEbdSpDdhuRyHbqZd7rRum++H
	 ZQHKzSoZqk1xjRzeEhRLFWNdLp4l/mSBDhzmiVk/Oo8SYhLHDpeky9DA2Df6Y1/s5cEZC
	 RE/zTbIREGuOLboBVbqp3l8fg+LfjU1q37zbIwlp9oggVA02fUD4IDoxzayy48taxp+GV
	 i1ubULU05VnAHCw5WhdSIZ7LYD9DK0vt2rK0uT7fhL5pYSya0Dxp++mfB483dLiW2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJaUWS4M;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E051606A322
	for <perfbook@vger.kernel.org>; Fri,  4 Dec 2026 08:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E051606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJaUWS4M
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f020d0169eso3982255ad.0
        for <perfbook@vger.kernel.org>; Fri, 04 Dec 2026 00:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372828; x=1796977628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKgkiLE9DV9eAH2nysJWr7tFcICo52l/PI9qn1f5Vcw=;
        b=HJaUWS4MW1IT4QTjulXEcv8KTy3vfM8sE3pN27f12TLbjx6K9tZXBapKQ0NMA/xvza
         mP9zW5CH9VlwRaJPvZfHSxOlutA2Sz11No6uRFLjxMFTlvl2CbVS5x/STTaBUrMe4aAt
         LRUeYliuAGhMfAORfwR1TtUmt9oeVasOX/bUlPXge6T/tfgoLwF1t0h4O494XaVCloIU
         Ub0rRZ7heMjsL1MsNfBHwIZAlxADqZBXl+Dc8XB+XAkLduMEbomLTTJfW2R7g2ks+/Tt
         2ioU1xm1TTtU+O9Y11SoYcZjkWcmyrJdu9Zd4NVufspPt6GcaUuh7AbeTdJLGDW6JNGt
         OxaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372828; x=1796977628;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKgkiLE9DV9eAH2nysJWr7tFcICo52l/PI9qn1f5Vcw=;
        b=oMHaXmzQx0/gMO8LEhSaIm2Agbzuk/zEFYtm6M6S+CqEwRJdfjF5EiB3xj9HpCDlgL
         J+KgW7zBNw43+NCXGBBG4Ni/0J2coICjaiO4C3UQ3zfUJ50zIh5c0RlMAkZlKxC6xzv/
         Lyh0f9XxbbXuPc9fTkm/0kYPpUuhU5V1SFs7JV60AZwPVabrUYU/oFm/Agg+8BYd2HgG
         r2go+93/rx4V8+yHUAnJVl2qvMcdeyt/TtpAysmrbD0vK+Ry2sfKLYMZnUwndPJTMonO
         pESjSXP9ZY8aVxJhl+6a4DsTXw8n5moLrU/faxE5QfCAOatn9PcCQJ1aPvihsHPdZMtK
         45og==
X-Forwarded-Encrypted: i=1; AL+hErH/N6Q74TdLRSVjrp78HCeCx+RvinUxx5bfAq1ogkVxDGZbfsKgiIMgEm36zvBvUFmVEKVO0HKzfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9rogIvzow/OXmN5dGezzEJb0GrRbLkfDUDh3ZgRfArCYuJoWrr
	hLm+btTt7QX9LfIGUTtlhjxtS2NJsUwlTt3FSeykwSjfbOba8K9WCqOS
X-Gm-Gg: AZFdTZeM7AOjAP05zVMe8prfTOwEi9G3gfSk9fCe2O/IQLHmowIBqRydaXNag2gspYr
	qdaXcPQMs22k03JHNIxAFtgpiE+JQT1rPorETuIx223fsX5jh28T3LNVurwIxwi+ejD9Ny9R+vO
	557I+JscFgG/p/tVhyyr8wrCchTIQFczOmbkhX1JyM3j7AO/rU7lSjXBfpwzuDwlLHJqE9OAUIk
	qJ0tMxvwnUHJtxX5vRqmnvyk7MNFGkcH8sh3z8hil7rJOdZjZTc7DwbPG4LSmq0ABtxe23AM1+O
	4XA5xAlBsbhrs/OTUCD53oDaknewUwCIiHm+f8C6hSyDMEbI0Au6D56bhnGz+sNS/NRpPnK8jdW
	PX+SUZLmEPFLtY1JWU9titBgmW7Q9VCapoNC0zVTUmyn/y9rzWER+QiwZWtAJVRoNzQoLqtzEq6
	i6p5+WVSgNmQBLDvQKU43IJyP19g3Sj4Mm9xnTanbkhLVnncoi8pIb1tU+Gnss+4m7b2PnLci53
	1RVPjhvPVWk18ivbNahyiSQCtR8mzT3VSE3WiJMzcaDhH4rIwnXc+UiKL/AffGfp0apWUf73U9c
	NJixJJqPC9XOsFyKmd7nT8GO75N4Svj3yQPMlzTXI8q3NXYEsbUOx/YmbqqyF2mQ5HePt6ju
X-Received: by 2002:a17:902:e541:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f1ba1abab3mr12438315ad.38.1796372828235;
        Fri, 04 Dec 2026 00:27:08 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac04sm7540895ad.20.2026.12.04.00.27.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:27:07 -0800 (PST)
Message-ID: <83e86240-395d-4a38-9f95-42407f8ddb02@gmail.com>
Date: Fri, 4 Dec 2026 17:27:02 +0900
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
To: paulmck@kernel.org, perfbook@vger.kernel.org
References: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On Thu, 3 Dec 2026 21:49:20 -0800, Paul E. McKenney wrote:
> This one is mine, this commit:
> 
> 20200391b2ad ("C-multwrite-overwrite-1.litmus: Demonstrate sync-free RCU updates")
> 
> If I do "make clean" then "make", I get the followiong output:
> 
> sh ./utilities/precheck.sh
> sh ./utilities/gen_snippet_d.sh
> Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
> Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
> sed -e 's/setboolean{qqzbg}{true}/setboolean{qqzbg}{false}/' \
>     -e 's/setboolean{indexon}{true}/setboolean{indexon}{false}/' < perfbook-lt.tex > perfbook-df.tex
> make: *** No rule to make target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms.litmus', needed by 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms.ltms'.  Stop.
> 
> If I remove all of the "snippet" and "lnlbl" commands from this file,
> the book builds cleanly.  And these very similar files:
> 
> CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> 
> cause very similar complaints.
> 
> For the moment, I am removing these commands in order to stop breaking
> everyone builds.  If anyone has hints, I am happy to hear them.  ;-)

Litmus test sources for code snippets can't have header comment.

They need to start like this:

-------------------------
C C-multwrite-overwrite-1
//\begin[snippet][labelbase=ln:formal:C-multwrite-overwrite-1:whole,commandchars=\%\@\$]
...
-------------------------

It is reordered to
-------------------------
// Do not edit!
// Generated by utillities/reorder_ltms.pl
//\begin{snippet}[labelbase=ln:formal:C-multwrite-overwrite-1:whole,commandchars=\%\@\$]
C C-multwrite-overwrite-1
...
-------------------------

, so that .fcv can be extracted as the same as other type of code
snippets.

Sorry for the inconvenience.

I think reorder_ltms.pl can be tweaked to allow header comments.

Note that you have garbage files under CodeSamples/formal/herd/.
Run "make neatfreak" if errors like below persists.

-----
Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
-----

Thanks, Akira

> 
> 							Thanx, Paul
[...]

