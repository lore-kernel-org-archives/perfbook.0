Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629163;
	b=kJwzGf83vTTaJ29jj+jjKslqnfDPNN2vTAsSA94WIEou9obPVP8NqKRtBmuxrHOUXYZE
	 5hAezgfCVxmWhpX7CoY+C0sbb8H+2uVz1ndydIMGvZ+zPfCnImiNIQQnZVZPxNvWvGyZW
	 5GxKSKpQpATpbOcW/+hgR8Fk+NzbnpVv+rwFGaFkO5R7spuD37mk8zGdvwDVK5FjNejt/
	 4/Wm37AzjQeNJsTuPsLlCBtY/dRuzxMRmon30bj2dTYEScB11MEbHobXVs17YgklwKbpg
	 tD5LfQ3EcRU7msUdz9GOlXWXsyKFoMM20N3dEvk7Eo7da/NReo3ksELUxWBrFsQSKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aIzlYEx73rOJoGB94jmoXZZo4t1wNt9EmNGf7Y3uSv4=;
	b=Rer7+Mu1g1g5Ui5L+dmZM9GqXLlby37lMolvr6d8pFOU5zsRT8+JZ9T3qLXVuE3sHUCo
	 ybW8Jzy/WD3nd/ETFUeiaVecBZPrgNob476iJ0Mqxm1GZDtjKxHi1sB3mehYEU1H5AR/y
	 7jncA1ABxqrdSlEMim0cioVHN/PssDqF1gdR5A9ZwF1n/wY+UJm4wsGQD4iI17TCUa78t
	 RnOd73t6WE0pz6JkWHwEhaxofPHwfMsjfHM+MP3b73KJFDM3AE7bNfbRgj2JPYMVn6SrE
	 i9kCLOxDRXj+CLIjQ1QZHB1DM1l5TcKYhnUg4ulz8K0ZMCvhcuUP/kvUkhuzgD9tIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="INBMurT/";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79779606A31D
	for <perfbook@vger.kernel.org>; Mon,  7 Dec 2026 07:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79779606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INBMurT/
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso68947b3a.1
        for <perfbook@vger.kernel.org>; Sun, 06 Dec 2026 23:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629163; x=1797233963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIzlYEx73rOJoGB94jmoXZZo4t1wNt9EmNGf7Y3uSv4=;
        b=INBMurT/DsM4a73ia+FpqObtFmdghh7byjxjbjftsNxWOEhvIYzP57wYUBTEXyiJzs
         wkzOBlxbMaoB2bpBZEYGWORvyt8/3E6B8nRIYnOWG9TXWUp/VMwHdEUT6OvZ1ARd44AS
         bRe/c636dLUYnhsPMOpX3dQQ2X40CDwy3ddy4yQPh39zlIZNLv6vQX1dpiSXzcbcuo32
         q7+8gvfW9F+BmW/Q63XQ7OMKi90HuYh1wCayTC83kIHgeJvxBPUgXfoTTV55kGegp4Sn
         y3acLJ0tFIZzgzcArSbt7I/S17/3NYEVSmcHnYa050FV5X/OeuJru59v3DZpBeAyuEbs
         WXMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629163; x=1797233963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIzlYEx73rOJoGB94jmoXZZo4t1wNt9EmNGf7Y3uSv4=;
        b=vyOW1q+Gsl8SxLs60h+mkYgsN16EMi8jCfp+iI0cpx4UK3XmI0af+qNWwGbKkDaWwJ
         lVsJ6OtJ/XU9y0x9POT+bdCs12EDWVvvC6jUPo5GxyUUWrke9MPonax0JWDnMpSABHuJ
         ZaK3JQ2ruTzlnl6Jlws0S23K4nnxsnkxOW1Ppb1VF+rzjW8PYye2R6JqM9EL2Z57vUJY
         lg852nBVMpDfEt3XvYPBxN3mcsR44JN1GxVqZkAS10rtLAvCxMR+ALEJSazIFtIXcIOJ
         6qNMlDRhkZUsrY7c6xk+mHn0ej9E0TlEMBVbI9m8CU2I75LDgbkOrJ3oqdutzh3YGSFg
         J/sA==
X-Gm-Message-State: AB4q+uHPTu5BfaFM59+OpdBc4iSwv034/Q88nU8cvRQsKDQLCZmTbisl
	htK0EBV+L4yhRbB7zGwhRZtYXXH+8awlzF0mwukAm01eEB50Nq4z3nc/
X-Gm-Gg: AZFdTZdpr+EBJlcMpc8+1gt+rCI6b5guChAIe2kh/rZygzcRd3LF2KMvXffAf15rwsV
	zz1A8tF7rZxgitmCeu17Ou8KCrlQ8xmjoK3RrKSun/zw6yPkkofl59M1PdF8f0QfSf/tvnJb2Zh
	GUKDy8diHkUWKGjd4Atv7fSYTOVEA3pk08AzD1Kz0GNSyLQLM7D6sqrivPD2RmS5sk0g2eUl3nt
	p0/rW8fm/NgVuwwV3By/pHu47KA7U2pczuGqtMkaBU+6vI82pk7F+lFsQxNunuaKnWzQM6lxvzn
	kYUa+aabPvXny/WpAjJIaSJ6yvF+yRNzGo5ncDMjRfvdH/saMIj1C4dmdWxvjGfArclRIAqCpOW
	B6B1W1p4PDVoFD3orIiCS59ePYk0i2rna77l9C+Bs4XVFJLKoPzxTRqFJ6qBoxYydezvXyHf5eL
	Kg4R1nO5w/UIAlHK34UOG3g2w4nvp9BSntTB5ThC953/kHiTX+U4NfDHAh6WYe8JeuJDmbuUtxR
	GAW4uv3x29DGcXiQlvYrlsRLpLEW6rvVkjf3ZuTF6OhEQUeqLRrqPGw7WtmahDmrj8GVQWsnsRc
	DEHR0jj9D0mS9LgRp3hY+z10S1eLXSuu/G1gbq6aOcUYKkJy1wBAQJVcNcN2IwiNJ2G0b4o5
X-Received: by 2002:a17:90b:562c:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b5e0636263mr8475488a91.31.1796629162467;
        Sun, 06 Dec 2026 23:39:22 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm15420523a91.14.2026.12.06.23.39.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:39:22 -0800 (PST)
Message-ID: <617504c4-b73f-41a4-bbd3-2d288729e23f@gmail.com>
Date: Mon, 7 Dec 2026 16:39:20 +0900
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
 <e45a5451-5a03-4511-9f60-7aca90574a4f@gmail.com>
 <4d163f22-5376-47d9-a44a-3fe8f0748f78@paulmck-laptop>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <4d163f22-5376-47d9-a44a-3fe8f0748f78@paulmck-laptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Paul,

On Sat, 5 Dec 2026 18:15:24 -0800, Paul E. McKenney wrote:
[...]

> Good point, that should be 2:r1.  Does this diff below make things look
> better?

Close!  Please see below.

> 
>> * On C-multwrite-reread-1.litmus and C-multwrite-reread-2.litmus
>>
>> Again they have "[1:r1; ptr; o0a]", but no r1 in P1().
>> Which r1 do you mean?
> 
> Ah, both 0:r1 and 2:r1!
> 
>> * Header comments in code snippets
>>
>> Your moving //\begin[snippet]... above header comments would result
>> in too wide code snippets for 2c builds when you start including
>> them into perfbook.
>>
>> As a tentative workaround, putting \fcvexclude at each line of
>> those header comments can suppress them from rendered.
> 
> I will apply this when I include it in the text, thank you!
> 
> And thank you for digging into this!!!
> 
> 							Thanx, Paul
> 
> ------------------------------------------------------------------------
> 
> diff --git a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
> index 2d802cd2..a1f18493 100644
> --- a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
> +++ b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
> @@ -12,6 +12,7 @@ C C-multwrite-overwrite-1
>   *)
>  
>  {
> +	int *2:r1;			(* \fcvexclude *)
>  	int o0a=0;
>  	int o0b=0;
>  	int o1a=0;
> @@ -44,5 +45,5 @@ P2(int **ptr)				//\lnlbl[P2start]
>  }					//\lnlbl[P2end]
>  
>  //\end[snippet]
> -locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> +locations [2:r1; ptr; o0a]		(* \lnlbl[locations_] *)
>  exists (2:r2=1)				(* \lnlbl[exists_] *)
> diff --git a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> index 867311e0..f8aa12a6 100644
> --- a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> +++ b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> @@ -16,6 +16,8 @@ C C-multwrite-reread-1
>   *)
>  
>  {
> +	int *0:r1;			(* \fcvexclude *)
> +	int *2:r1;			(* \fcvexclude *)
>  	int o0a=0;
>  	int o1a=0;
>  	int oiv=0;
> @@ -50,5 +52,5 @@ P2(int **ptr)				//\lnlbl[P2start]
>  }					//\lnlbl[P2end]
>  
>  //\end[snippet]
> -locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> +locations [0:r1; 2:r1; ptr; o0a]	(* \lnlbl[locations_] *)
>  exists (2:r2=1)				(* \lnlbl[exists_] *)
> diff --git a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> index 4bfbc548..a7ade20e 100644
> --- a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> +++ b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> @@ -19,6 +19,8 @@ C C-multwrite-reread-2
>   *)
>  
>  {
> +	int *0:r1;			(* \fcvexclude *)
> +	int *2:r1;			(* \fcvexclude *)
>  	int o0a=0;
>  	int o1a=0;
>  	int oiv=0;
> @@ -53,5 +55,5 @@ P2(int **ptr)				//\lnlbl[P2start]
>  }					//\lnlbl[P2end]
>  
>  //\end[snippet]
> -locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> +locations [0:r1; 2:r1; ptr; o0a]	(* \lnlbl[locations_] *)
>  exists (2:r2=1)				(* \lnlbl[exists_] *)

I needed to apply diff below for warning-free compilation of
code generated by klitmus7.

-------------------------------------
diff --git a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
index f8aa12a6..7e30b77d 100644
--- a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
@@ -26,7 +26,7 @@ C C-multwrite-reread-1
 
 P0(int **ptr, int *o0a)                        //\lnlbl[P0start]
 {
-       int r1;
+       int *r1;
 
        rcu_assign_pointer(*ptr, o0a);
        synchronize_rcu();
diff --git a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
index a7ade20e..2648d286 100644
--- a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
@@ -29,7 +29,7 @@ C C-multwrite-reread-2
 
 P0(int **ptr, int *o0a)                        //\lnlbl[P0start]
 {
-       int r1;
+       int *r1;
 
        rcu_assign_pointer(*ptr, o0a);
        r1 = READ_ONCE(*ptr);
-------------------------------------


And JFYI, here are results from those 3 tests (under x86_64):

-------------------------------------
Test C-multwrite-overwrite-1 Allowed
Histogram (6 states)
4       :>2:r1=oiv; 2:r2=0; [o0a]=1; [ptr]=o1a;
6       :>2:r1=o1a; 2:r2=0; [o0a]=1; [ptr]=o1a;
7       :>2:r1=o0b; 2:r2=0; [o0a]=1; [ptr]=o1a;
895528  :>2:r1=oiv; 2:r2=0; [o0a]=1; [ptr]=o0b;
1104454 :>2:r1=o1a; 2:r2=0; [o0a]=1; [ptr]=o0b;
1       :>2:r1=o0b; 2:r2=0; [o0a]=1; [ptr]=o0b;
No

Witnesses
Positive: 0, Negative: 2000000
Condition exists (2:r2=1) is NOT validated
Hash=0d5e5f9efaa163117ebadb4aaf4f60e1
Observation C-multwrite-overwrite-1 Never 0 2000000
Time C-multwrite-overwrite-1 15.21

Test C-multwrite-reread-1 Allowed
Histogram (5 states)
1       :>0:r1=o1a; 2:r1=oiv; 2:r2=0; [o0a]=1; [ptr]=o1a;
8       :>0:r1=o1a; 2:r1=o1a; 2:r2=0; [o0a]=1; [ptr]=o1a;
5       :>0:r1=o1a; 2:r1=o0a; 2:r2=0; [o0a]=1; [ptr]=o1a;
949528  :>0:r1=o0a; 2:r1=oiv; 2:r2=0; [o0a]=0; [ptr]=o0a;
1050458 :>0:r1=o0a; 2:r1=o1a; 2:r2=0; [o0a]=0; [ptr]=o0a;
No

Witnesses
Positive: 0, Negative: 2000000
Condition exists (2:r2=1) is NOT validated
Hash=718a1b4cb7886b1cce0aba7b2e03c928
Observation C-multwrite-reread-1 Never 0 2000000
Time C-multwrite-reread-1 22.18

Test C-multwrite-reread-2 Allowed
Histogram (6 states)
3       :>0:r1=o0a; 2:r1=oiv; 2:r2=0; [o0a]=0; [ptr]=o1a;
4       :>0:r1=o0a; 2:r1=o1a; 2:r2=0; [o0a]=0; [ptr]=o1a;
8       :>0:r1=o0a; 2:r1=o0a; 2:r2=0; [o0a]=0; [ptr]=o1a;
975539  :>0:r1=o0a; 2:r1=oiv; 2:r2=0; [o0a]=0; [ptr]=o0a;
1024445 :>0:r1=o0a; 2:r1=o1a; 2:r2=0; [o0a]=0; [ptr]=o0a;
1       :>0:r1=o0a; 2:r1=o0a; 2:r2=0; [o0a]=0; [ptr]=o0a;
No

Witnesses
Positive: 0, Negative: 2000000
Condition exists (2:r2=1) is NOT validated
Hash=b12db077cd3506d26ef6e7512c7e068f
Observation C-multwrite-reread-2 Never 0 2000000
Time C-multwrite-reread-2 19.36
---------------------------------------

Thanks, Akira
