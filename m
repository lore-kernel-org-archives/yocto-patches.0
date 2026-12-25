Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33733.1798234932019462584
 for <yocto-patches@lists.yoctoproject.org>;
 Fri, 25 Dec 2026 13:42:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Y1Asal+M;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b7839816d1so3600316c88.1
        for <yocto-patches@lists.yoctoproject.org>; Fri, 25 Dec 2026 13:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234931; x=1798839731; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9z8ME0b4ODAZV54Bnk+qa4+3Q6r+63N4JoSFHlJJ5jM=;
        b=Y1Asal+M18QXDK2MybP941mAMHni270wxcS/fXoaGHvVCSYuL46NFGuMZ+tQI/Jg5g
         0buLRYFOgTvE0apPS2SnIr9q8pb6aN2TrNFDHqjuj/h+sexwZPyryl4aKSW1NFhDevIJ
         9IPIQ1sFG6yV8l03K1Xb4BI3fQ6ZyxVvfc38TLY6Mi54azaAJJu++QC/TTfXss8DuqTW
         0mlpVGuxyHx1rK+CcyQKURf4MGsSXdjW3NnnmmOl99/ImqH0yiB1GcIpMky9tqPjl+wz
         qrL1C5Dn6Fq9wVKlSC+9GZ9OB3uwtsaALrnp0GZbQSM8B+IXWQwa1a/QLysT/sf+mzrf
         9A9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234931; x=1798839731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9z8ME0b4ODAZV54Bnk+qa4+3Q6r+63N4JoSFHlJJ5jM=;
        b=hxOyxiYvLvLt4nD4bjazIO5N6uHXed79Cv1T3CgzjuM44Wsy43ZpPNymK2CKtiZ4ax
         Mo61DRGzK/+F+GSTSFap+wGQW+6tXnlDmvQJ0z+SrPR6qnRLSXtr9wEelZwOf0Y7OCBB
         8AhO5fzMdpuazMDYe9AsOgEsNJWHRF6Lb0E5jLmdMLOYMGWd4RMlJtwjGMDVE9YtUsN4
         dWvhfr4iuXlrqVCTjdQVN16S6q0A11F/JKScdFTeTTYkkcpIKBs7G0wCvktVEnT4MzU3
         odcHVZMLM4RUMLAPeEOzRQ607shQhj6c0IsTa634kWDVZzwJErtGkiYOqutcz/9C/CY5
         QLEg==
X-Gm-Message-State: AB4q+uEOUACJdDgl+K3X9a7cCIddxxpbfVLJsYTKj+DhBVjc2tLW1j19
	ALnyBsGkQDQ9Sd0VABf316smnGxY1odihRkbRWGfoEuu6MG5lle4EUKHR4+JqqlodjM=
X-Gm-Gg: AZFdTZdV/t5sHP4HHBPakRylw6co7vzt16Sd16/6jRLmJ2LUWXrc599IuyD3p8rAflz
	sNBUtZtKZnsn5I0qdB2tl5lIClboiHUBPMLrCEQqxBpP+qlJC3orqfwxsMT36M3zumTH805fKkk
	0ItXPzJxqS4e/Rg0B5mVWbzl1crdmK12LS2qOq0t8mAPEqO2/+XRexLqfoUyeGWfS7rXlgQFxu8
	ELXCe+4ZIPOnsrmhRfskfYSRNmuSKNuNjaSePOOYgw54yqQQQpBxxikuPctj7h3qisLjjXeQP/Y
	LylwA5tjsenUoV5addCmvP+el4TItPF3yrcAR6T72x71U3M23GoacvHVKd/pTWKOMeYXiobozEq
	sQeq470wvm5Y04P4+fH5XTC6WKCW89Y+DWo+7/WPIP0zlfZZotIG/Y8wU4XRihyThV04gv0TuuT
	t/AGI0OCtNKZ21H4YnyGz4MRLbSSPKvTU7g3qXQSFZfICl0etERtuUXDOupC9UHmp25kNMlI91o
	wefHxzntjLK2KCBejiWwqbx+1o+yZQFIsiPjVXcUSoPmG7DGexhuxUQw3O7GphCVRQkD4OWqP0X
	CHibrluvJ4398bOYBAavQN/cv5kQZJ8425HpFXNpxW7bKfxadpJ5fAd+wxMsLA8Hc+e5gxCZuYP
	RowOzVhwi/ZuPnzU+A6Q3HODX/XsUZF54deDHhJLhPQtL/uyi4wDnUTlJbOuddciJYR2gOqjPZc
	21h5DVCGEER58uyVtPQ1+TVTOqS+ZSTFq0dCvC09p1l5pXtpJtU8QCU1Vs6R00ia2Pvojj+C/fV
	+ZixTNT5cWjPc9a6hqsi64t8Cc99ximHw91S2ZLu9hs2uf81v3drNuQ119anPrWXuEFkuPXhHZX
	MYWUu7SvMgStUhUAU/I7mHVe9UK4PXxhk1d0AQnyw7aNKaU=
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr19139264eec.1.1798234931139;
        Fri, 25 Dec 2026 13:42:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm61279186eec.4.2026.12.25.13.42.10
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:42:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [pseudo][PATCH] pseudo_client: Handle a server exiting during a shutdown request
Date: Fri, 25 Dec 2026 13:42:09 -0800
Message-ID: <20261225214209.3887683-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Fri, 25 Dec 2026 21:42:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5806
Content-Type: text/plain; charset="utf-8"

"pseudo -S" fails with "server did not respond to shutdown query" when
the server decides to exit, for example on its idle timeout, after the
client has connected but before the server accepts the connection.
This makes do_flush_pseudodb fail now and then on busy build hosts.

Connect again if the request gets no answer: if that fails, the server
is gone, which is what was asked for. Give up after three tries, as a
running server can also drop a client when it is out of descriptors.

A server killed in the same short window is now taken as offline too, as
it already was when killed before the client connects.

Tested by stopping the server with SIGSTOP, running "pseudo -S" and
then sending the server SIGTERM and SIGCONT, and with make test.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 pseudo_client.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/pseudo_client.c b/pseudo_client.c
index 44a6b88..75666a9 100644
--- a/pseudo_client.c
+++ b/pseudo_client.c
@@ -1641,8 +1641,9 @@ pseudo_client_flush(void) {
 int
 pseudo_client_shutdown(int wait_on_socket) {
 	pseudo_msg_t msg;
-	pseudo_msg_t *ack;
+	pseudo_msg_t *ack = NULL;
 	char *pseudo_path;
+	int tries;
 
 	pseudo_debug(PDBGF_INVOKE, "attempting to shut down server.\n");
 	pseudo_path = pseudo_localstatedir_path(NULL);
@@ -1669,23 +1670,30 @@ pseudo_client_shutdown(int wait_on_socket) {
 			exit(1);
 		}
 	}
-	if (client_connect()) {
-		pseudo_debug(PDBGF_INVOKE, "Pseudo server seems to be already offline.\n");
-		return 0;
-	}
-	memset(&msg, 0, sizeof(pseudo_msg_t));
-	msg.type = PSEUDO_MSG_SHUTDOWN;
-	msg.op = OP_NONE;
-	msg.client = getpid();
-	pseudo_debug(PDBGF_CLIENT | PDBGF_SERVER, "sending shutdown request\n");
-	if (pseudo_msg_send(connect_fd, &msg, 0, NULL)) {
-		pseudo_debug(PDBGF_CLIENT | PDBGF_SERVER, "error requesting shutdown: %s\n", strerror(errno));
-		return 1;
-	}
-	ack = pseudo_msg_receive(connect_fd);
-	if (!ack) {
-		pseudo_error("server did not respond to shutdown query.\n");
-		return 1;
+	/* A server which is exiting drops connections it hasn't accepted
+	 * yet, so if the request gets no answer, connect again to find out
+	 * whether the server is still there.
+	 */
+	for (tries = 0; !ack; ++tries) {
+		if (tries == 3) {
+			pseudo_error("server did not respond to shutdown query.\n");
+			return 1;
+		}
+		if (client_connect()) {
+			pseudo_debug(PDBGF_INVOKE, "Pseudo server seems to be already offline.\n");
+			return 0;
+		}
+		memset(&msg, 0, sizeof(pseudo_msg_t));
+		msg.type = PSEUDO_MSG_SHUTDOWN;
+		msg.op = OP_NONE;
+		msg.client = getpid();
+		pseudo_debug(PDBGF_CLIENT | PDBGF_SERVER, "sending shutdown request\n");
+		if (pseudo_msg_send(connect_fd, &msg, 0, NULL))
+			pseudo_debug(PDBGF_CLIENT | PDBGF_SERVER, "error requesting shutdown: %s\n", strerror(errno));
+		else
+			ack = pseudo_msg_receive(connect_fd);
+		if (!ack)
+			client_disconnect();
 	}
 	if (ack->type != PSEUDO_MSG_ACK) {
 		pseudo_info("Server refused shutdown.  Remaining client fds: %d\n", ack->fd);
