Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39763.1797806600461410189
 for <yocto-patches@lists.yoctoproject.org>;
 Sun, 20 Dec 2026 14:43:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=bVjH6BlG;
 spf=pass (domain: snapchat.com, ip: 209.85.221.51, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef905a6745so507003f8f.0
        for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 14:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797806599; x=1798411399; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=We9TaDzBiNPzdAtsh2g0e9F5e9mOSJvdqxz4C4zgPtw=;
        b=bVjH6BlG1wTpO5UwK89vVndW3N1/dsVheTp5I1xcyH4yU5p8PKoHqbIoWrUphpMNyT
         Eot66wwWCpb9TYicxXjccsaFaisVaIfQYVAj4D1lHLaAHomhsEYLPzqvNNTTJ32eun2z
         vyTt6Zf/YSimRd3MKGZwti7bmrIu7kAhX2Jpw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797806599; x=1798411399;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=We9TaDzBiNPzdAtsh2g0e9F5e9mOSJvdqxz4C4zgPtw=;
        b=lQhoN+obZYzpD0WfMm/hVj+bVL7UlWfV+2DLQ1n1pkDzWSEhvjk6WDWc71WD3B5SEO
         rGXXmr7HLzvcFPmJRc6FH4cMxdsd+2RAqZxtmpqPuw/dzRG+O5wV+jfDx/D7OqbviFEN
         123J5Q9ZdjQh/73SizN0hqXRN6Bl9uuErDJ0joxTSWxBwTW+tjRiUIvuH6sTkqGgP34s
         B5gNixknlZmXA6ppPvdq5efwmG5BpYABDWrK67b7qp1Ih885SLiUfDxN/CQmgcaiXniE
         yHTmomlLcsZg4YvAHGSukeHWpVRykNcis1/yt1V5gaRICwoCvCwTfv6eaGDDcg0FJ0KD
         5CSg==
X-Gm-Message-State: AB4q+uFub67dLbaGqYN9y0kUN3gURb9TO8SRK6pMIWl20HrMSg2YN3gO
	c0ecmZz7SAC8h9CLtzQhPpZOMo4HjRZu5XGh9yD8oHfFKUyhp2htftB55Bcsqn4GKkPBNDqzgzV
	k+TpYL1M=
X-Gm-Gg: AZFdTZc1WXXH3hwVfEcdKQxs7Pfzi0CB7zm1PUqUeCaUW9DbXJibgWvdQ5rCqHc/f+5
	BG0mgGs8isYi5xxmS679RezhWHnNmNO0ql+Ouo2SBpAcCRBXSPqIP0k6E/hWgHxqaISx/W3SfTd
	KfIRehlCD+DLbgVnVvf1QqXuRnz/2mZL7azwzOro7ejwQzDbnKaTCCockubc/g5rk9jcEfJn9ud
	5QsppNqUxqlpbTJB0re+URxtwjD091IGQ3hEwc7idO/Ds557Vhg2XliU/ML8oNJ+YONDPxM/dQA
	PGlIQl1Dj9pGQt8d1ub87WV3sNtzKsW7N80CyNVhFwWAMsHQbxLNDGiBwQs8hMAXQy20OPO85Rr
	29TWMxDdTJ200tMkUgsHQ93AcX+uMYDeIHzVDVRMJy4ovYqvenKiMcYKOcG4kmJzOBiuCPZo3cA
	JkqLM7W9lQK9HfjnUQnchmyO/PRtDftBe6ds3NqPff7JD2hZUDEBCsjXF1pgLcKmXH1t7mjDMvo
	RydOoTg2Nq3Bc8bbeINw84JZ4YdHlQFhUUSB0i8UGWrunQXl88EYlKzVZVlcCLGrYqQTJU2HgWZ
	E4c6uNHimPQgQy8IjZnIQrEtKXoJE99hwrVYe8iGWbPSiLvMsNuTHSUAjRZnurtJY4Vfzuw2DGY
	zfkDQGhx/2VLBnI2g5TIKJX6RCqusgT+CQ4gxo8blskTRrA2hl+anIqVa87UYWoDklpFE7JEC5G
	Z4Xes=
X-Received: by 2002:a05:6000:2285:b0:4ef:df90:e893 with SMTP id ffacd0b85a97d-4efdf90eac1mr776459f8f.36.1797806598664;
        Sun, 20 Dec 2026 14:43:18 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm7532658f8f.19.2026.12.20.14.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:43:18 -0800 (PST)
From: ecordonnier@snap.com
To: yocto-patches@lists.yoctoproject.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
Subject: [PATCH] pseudo_client: Resolve empty and null *at() paths naming a descriptor
Date: Sun, 20 Dec 2026 23:42:10 +0100
Message-ID: <20261220224217.28048-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sun, 20 Dec 2026 22:43:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5785
Content-Type: text/plain; charset="utf-8"

From: Etienne Cordonnier <ecordonnier@snap.com>

An *at() call with an empty path and AT_EMPTY_PATH names dirfd itself,
and the kernel also accepts a null path for statx() with the same
meaning; statx(2) documents this as valid since Linux 6.11. Rust
programs use it for the metadata of an open file, and they may open
their files with raw syscalls the wrappers never see, so the descriptor
table has no path for the descriptor. pseudo then printed "couldn't
allocate absolute path" for every such call and left the database
lookup without a path.

Reported from the uutils side as
https://github.com/uutils/coreutils/issues/9288.

Treat a null statx path like an empty one in the generated wrapper, and
resolve an empty path on an untracked descriptor through the kernel's
own name for it, /proc/self/fd/<dirfd>; a file with no remaining links
is still treated as unknown, as its reported path no longer names it.
Unlike passing the call through untouched, the database lookup still
happens, so fake metadata keeps applying to stats by descriptor.

Verified with the new test-at-empty-path and the full suite.

[YOCTO #16075]

AI-Generated: Uses Mistral Vibe (GLM-5.3)
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 makewrappers               |   8 +-
 pseudo_client.c            |  29 ++++++-
 test/test-at-empty-path.c  | 151 +++++++++++++++++++++++++++++++++++++
 test/test-at-empty-path.sh |  21 ++++++
 4 files changed, 206 insertions(+), 3 deletions(-)
 create mode 100644 test/test-at-empty-path.c
 create mode 100755 test/test-at-empty-path.sh

diff --git a/makewrappers b/makewrappers
index 84dc563..a7cd0d3 100755
--- a/makewrappers
+++ b/makewrappers
@@ -427,7 +427,13 @@ class Function:
                     "\t\t\terrno = EFAULT;\n"
                     "\t\t\t%s -1;\n"
                     "\t\t\tgoto quick_exit;\n"
-                    "\t\t}\n" % (path, self.rc_assign()))
+                    "\t\t}\n"
+                    # A null path surviving the EFAULT check names dirfd
+                    # itself, like an empty one; treat it as empty so the
+                    # canonicalization resolves it through dirfd.
+                    "if (%s == NULL) {\n"
+                    "\t\t\t%s = \"\";\n"
+                    "\t\t}\n" % (path, self.rc_assign(), path, path))
             if self.preserve_paths and self.noignore_path:
                 # path_int is only read by the ignore_paths() check
                 continue
diff --git a/pseudo_client.c b/pseudo_client.c
index 44a6b88..2fa1454 100644
--- a/pseudo_client.c
+++ b/pseudo_client.c
@@ -1837,8 +1837,33 @@ base_path(int dirfd, const char *path, int leave_last) {
 		return NULL;
 
 	if (!*path) {
-		if (dirfd != -1 && dirfd != AT_FDCWD)
-			return fd_path(dirfd);
+		if (dirfd != -1 && dirfd != AT_FDCWD) {
+			char *fdpath = fd_path(dirfd);
+			if (fdpath)
+				return fdpath;
+			if (dirfd >= 0) {
+				/* The descriptor was not opened through the
+				 * wrappers (raw syscall, inherited, ...), so
+				 * there is no recorded path; the kernel's
+				 * name for the descriptor is the next best
+				 * thing. A file with no remaining links is
+				 * reported with a " (deleted)" suffix, and
+				 * that path no longer names it, so leave it
+				 * unknown as before.
+				 */
+				char procfd[64];
+				char target[PATH_MAX];
+				ssize_t len;
+				snprintf(procfd, sizeof(procfd), "/proc/self/fd/%d", dirfd);
+				len = readlink(procfd, target, sizeof(target) - 1);
+				if (len > 0 && target[0] == '/' &&
+						(len < 10 || strcmp(target + len - 10, " (deleted)"))) {
+					target[len] = '\0';
+					return strdup(target);
+				}
+			}
+			return NULL;
+		}
 		return "";
 	}
 
diff --git a/test/test-at-empty-path.c b/test/test-at-empty-path.c
new file mode 100644
index 0000000..f351d34
--- /dev/null
+++ b/test/test-at-empty-path.c
@@ -0,0 +1,151 @@
+/*
+ * SPDX-License-Identifier: LGPL-2.1-only
+ *
+ * Verify that *at() calls whose empty path names the descriptor itself
+ * (AT_EMPTY_PATH) reach the fake database: fchownat() on a descriptor
+ * must record the ownership change where stat() by name, fstatat() and
+ * statx() with AT_EMPTY_PATH see it.
+ */
+
+#define _GNU_SOURCE
+
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/stat.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <unistd.h>
+
+static int
+check(const char *what, long long got, long long want)
+{
+    if (got != want) {
+        fprintf(stderr, "%s: expected %lld, got %lld\n", what, want, got);
+        return 2;
+    }
+    return 0;
+}
+
+int
+main(void)
+{
+    static const char *file = "at-empty-path-file";
+    static const char *file_opath = "at-empty-path-file-opath";
+    struct stat st;
+    struct statx sx;
+    int fd, pfd, rc;
+
+    unlink(file);
+    unlink(file_opath);
+
+    /* A regular descriptor: fchown would also work, but the caller
+     * (uutils coreutils, among others) uses the empty-path form. */
+    fd = open(file, O_CREAT | O_RDWR, 0644);
+    if (fd < 0) {
+        perror("open");
+        return 1;
+    }
+    rc = fchownat(fd, "", 123, 456, AT_EMPTY_PATH);
+    if (rc != 0) {
+        if (errno == EINVAL)
+            return 77; /* no AT_EMPTY_PATH support */
+        perror("fchownat");
+        return 1;
+    }
+    if (stat(file, &st) != 0) {
+        perror("stat");
+        return 1;
+    }
+    rc = check("fchownat uid seen by stat", st.st_uid, 123);
+    if (rc)
+        return rc;
+    rc = check("fchownat gid seen by stat", st.st_gid, 456);
+    if (rc)
+        return rc;
+
+    if (fstatat(fd, "", &st, AT_EMPTY_PATH) != 0) {
+        perror("fstatat");
+        return 1;
+    }
+    rc = check("fchownat uid seen by fstatat", st.st_uid, 123);
+    if (rc)
+        return rc;
+
+    if (statx(fd, "", AT_EMPTY_PATH, STATX_BASIC_STATS, &sx) != 0) {
+        perror("statx");
+        return 1;
+    }
+    rc = check("fchownat uid seen by statx", sx.stx_uid, 123);
+    if (rc)
+        return rc;
+
+    /* A NULL path means the same as an empty one, but glibc passes it
+     * through to the kernel instead of rewriting it to a path, so it
+     * reaches the wrapper as-is. This is what Rust's standard library
+     * does for the metadata of an open file. */
+    if (statx(fd, NULL, AT_EMPTY_PATH, STATX_BASIC_STATS, &sx) != 0) {
+        perror("statx NULL");
+        return 1;
+    }
+    rc = check("fchownat uid seen by statx NULL", sx.stx_uid, 123);
+    if (rc)
+        return rc;
+
+    /* An O_PATH descriptor: fchown refuses it, only the empty-path
+     * form can change its ownership. */
+    fd = open(file_opath, O_CREAT | O_RDWR, 0644);
+    if (fd < 0) {
+        perror("open");
+        return 1;
+    }
+    close(fd);
+    pfd = open(file_opath, O_PATH);
+    if (pfd < 0) {
+        perror("open O_PATH");
+        return 1;
+    }
+    if (fchownat(pfd, "", 123, 456, AT_EMPTY_PATH) != 0) {
+        perror("fchownat O_PATH");
+        return 1;
+    }
+    if (stat(file_opath, &st) != 0) {
+        perror("stat");
+        return 1;
+    }
+    rc = check("fchownat O_PATH uid seen by stat", st.st_uid, 123);
+    if (rc)
+        return rc;
+
+    /* A descriptor opened by a raw syscall, bypassing the wrappers,
+     * as Rust programs using raw syscalls do: the descriptor table has
+     * no path for it, so the empty path has to be resolved some other
+     * way. */
+    fd = syscall(SYS_openat, AT_FDCWD, file, O_RDONLY);
+    if (fd < 0) {
+        perror("raw openat");
+        return 1;
+    }
+    if (statx(fd, "", AT_EMPTY_PATH, STATX_BASIC_STATS, &sx) != 0) {
+        perror("statx raw fd");
+        return 1;
+    }
+    rc = check("statx raw fd uid", sx.stx_uid, 123);
+    if (rc)
+        return rc;
+    if (statx(fd, NULL, AT_EMPTY_PATH, STATX_BASIC_STATS, &sx) != 0) {
+        perror("statx raw fd NULL");
+        return 1;
+    }
+    rc = check("statx raw fd NULL uid", sx.stx_uid, 123);
+    if (rc)
+        return rc;
+
+    close(fd);
+    close(pfd);
+    unlink(file);
+    unlink(file_opath);
+    return 0;
+}
diff --git a/test/test-at-empty-path.sh b/test/test-at-empty-path.sh
new file mode 100755
index 0000000..e7bfcaf
--- /dev/null
+++ b/test/test-at-empty-path.sh
@@ -0,0 +1,21 @@
+#!/bin/bash
+#
+# SPDX-License-Identifier: LGPL-2.1-only
+#
+# The C helper checks the database effect; this wrapper additionally
+# fails when the client prints "couldn't allocate absolute path" errors,
+# which is how the empty-path regression shows up.
+
+stderr=`./test/test-at-empty-path 2>&1`
+rc=$?
+if [ $rc -ne 0 ]; then
+    echo "$stderr"
+    exit $rc
+fi
+case "$stderr" in
+*"couldn't allocate absolute path"*)
+    echo "unexpected client error:"
+    echo "$stderr"
+    exit 2
+;;
+esac
-- 
2.53.0

