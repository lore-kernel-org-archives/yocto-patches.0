Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17313.1796313527416805644
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 07:58:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0B9Y5xyQ;
 spf=pass (domain: gmail.com, ip: 209.85.221.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so301f8f.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 07:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313526; x=1796918326; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVqvDrFkV71ddnvUOBLiitFXp2dgaCTe5A9HayVIO6k=;
        b=0B9Y5xyQwog7WyVnH4xWwMhUKMnMH5DhGg6Km803XObf9XCF8t78Li+ZsXPOWg+QvW
         bhZgYrzE+1CaGV97gyqFGXhfLG9EsXB6vcEDWr4i7W9foIGUJhLiiz35ajtUI2l+MaFZ
         yf8O243xNuVQuXfvQyjEWmepbxJNI40s+q3USSOh2cFScOboPYoo9gm8G0B/deHZZpml
         gN5ok5u8Z00DtYTiDL7CHnwtp0ki33KzLWWoT2VqiOG1dPdA+IfyFiMNBGcxLr4J7O2q
         yljbXhdetka8d0/BkOEnGpH8ExtxbNnHARy7mST7ZJe8tcXbLRltzPI8pZ+adLLayUWl
         JBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313526; x=1796918326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qVqvDrFkV71ddnvUOBLiitFXp2dgaCTe5A9HayVIO6k=;
        b=BAfmQ+RhFkMkrUas++zUJCZqa069TZfa6Lm2IHq7k96OfKqem5Zpb4lMk79QOf8LLg
         J5RoDD3kSWbes1hKKfaUczVYgzMQGbAOHtynKk6ViJrpfEXXumq3q6S8SM/ZbcKo9noq
         RGeynfVURkZMSbKESx3J0LYSvg3N6a5uemAFeQkeDcs/cy5ToYTr4OwnFrndqf+IpfHH
         NQFw6wJM3kFbdpzDehReXN+J66arCfbmFQq2fvimWj8MdAk15HeTvfRmgmx004utC4EU
         qQQ5qXocBg022NZpMlIqeyqIUOFQEeH4T4O8I7L3gR9YTojxXnplx8dZ9UsyNYj7FGZg
         hZ1g==
X-Gm-Message-State: APuU4Z/h1z7j5p3IKsV+ju3aKZkAINGNZtsZoZIjcUHpI76/zFjPlAqJ
	a698C7DYqX6WWyrooXyaro0ItYNH48Sr6R9oXct21COy4CvRZLE1IaoWUVXWVg==
X-Gm-Gg: AZFdTZf0SIr+FbN17+sBq7Hmr5lUOJtg5GKPH8oXNhAhlnsY6kxMkZ3hYgjuNEAkPUw
	ErFqUB/V04mU8zFotYEIUkvr182lWJCmjA/mvhUWl3hnCfEdLsCyev6SnYRRTDy5UeUaEhBPrAl
	mrlLlk1vPLn0yXxyybZLpBfycKgPKMu2kmU9MntqsTS9WZHJO+jl4CP3BdRb1bDnIS+CPcjb3zO
	kwDWEWTXgrQT+kI3BKGdrDlbnKFWPs58gNHlcCrJGA+zNJ26WMHXxnuT3xLYiU2zNCNT857ZgXE
	Q733EQftNFBgfmZw/MqWAgDk+UxiG/+GOTGIWl3qQE71Cg8Pc1UCvvbzZvKvS14bzJwT5ykOwCe
	Y1mRme0S7gDsykPdy+Jud9YeBRBVVzCGLY7dGD5feovZmiuz+BISFQndgMBeGnhXy6IQ9AjBGB1
	0rzk9iRTzGCyLiezNSR9f1ZWViWY8xmNwCN0p0O71IvqfJSWr/FowEiqEmeZuVvBEAZ2G5xLxfW
	dGh8NlUIRyrEHDLqGoH2KeUHxnHfURHWXz8Xm6cYdk6PBw266/ik8q1q9y5Gl9Yyq6FOcmKMcEr
	Y3BbiyYV95+1wOkFfnLzQfi+gzWvzyHdLe0r3yaJ1UTW7jAOUtY+5e23EpkvrQJNzCtaKGE9s0G
	4RLGDYNCXjjE=
X-Received: by 2002:a05:6000:2512:b0:4b7:75cf:37fc with SMTP id ffacd0b85a97d-4b775cf386amr58214131f8f.52.1796313525812;
        Thu, 03 Dec 2026 07:58:45 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm82333075f8f.30.2026.12.03.07.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:58:45 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
X-Google-Original-From: Alexander Kanavin <alex@linutronix.de>
To: yocto-patches@lists.yoctoproject.org
Cc: daniel.turull@ericsson.com,
	Alexander Kanavin <alex@linutronix.de>
Subject: [auh][PATCH 2/2] modules/statistics.py: rework and include first-seen statistics in status reports
Date: Thu,  3 Dec 2026 16:58:30 +0100
Message-ID: <20261203155830.3136352-2-alex@linutronix.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203155830.3136352-1-alex@linutronix.de>
References: <20261203155830.3136352-1-alex@linutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 03 Dec 2026 15:58:57 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5662
Content-Type: text/plain; charset="utf-8"

This module's code quality wasn't great (non-pythonic code, excessive amout of unneeded class data,
producing a not particularly useful per-maintainer report), so I took the opportunity to clean it all
up.

The status reports now includes information about how long ago the current
and new versions were first seen. This helps identify recipes which are
falling behind upstream development: if either the current or new version
was first seen many days ago, then updating that recipe should be prioritized:

INFO: Recipe upgrade statistics:

    * Succeeded: 1
        gpgme, 2.2.0 (first seen 117 day(s) ago) -> 2.3.1 (first seen 117 day(s) ago), Unassigned

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 modules/state.py      |  14 ++++++
 modules/statistics.py | 107 +++++++++++++++++++-----------------------
 upgrade-helper.py     |   2 +-
 3 files changed, 64 insertions(+), 59 deletions(-)

diff --git a/modules/state.py b/modules/state.py
index 1a99760..6d67118 100644
--- a/modules/state.py
+++ b/modules/state.py
@@ -137,3 +137,17 @@ class State:
         return {'skip': True,
                 'reason': "%slast attempt %s result=%s; will retry in %d day(s)"
                           % (prefix, when, result, retry_in)}
+
+    def get_oldver_firstseen_days(self, pkg, ver):
+        if self.data[pkg]['oldversion'] == ver:
+            firstseen = time.time() - self.data[pkg]['oldversion_firstseen']
+        else:
+            firstseen = 0
+        return int(firstseen / SECONDS_PER_DAY)
+
+    def get_newver_firstseen_days(self, pkg, ver):
+        if self.data[pkg]['newversion'] == ver:
+            firstseen = time.time() - self.data[pkg]['newversion_firstseen']
+        else:
+            firstseen = 0
+        return int(firstseen / SECONDS_PER_DAY)
diff --git a/modules/statistics.py b/modules/statistics.py
index 5126a39..0cc7ab8 100644
--- a/modules/statistics.py
+++ b/modules/statistics.py
@@ -25,16 +25,10 @@
 
 class Statistics(object):
     def __init__(self):
-        self.succeeded = dict()
-        self.failed = dict()
-        self.succeeded["total"] = 0
-        self.failed["total"] = 0
         self.upgrade_stats = dict()
-        self.maintainers = set()
-        self.total_attempted = 0
         self.skipped = []
 
-    def _update(self, pn, new_ver, maintainer, error):
+    def _update(self, p, error):
         if error is None:
             status = "Succeeded"
         else:
@@ -43,85 +37,82 @@ class Statistics(object):
         if not status in self.upgrade_stats:
             self.upgrade_stats[status] = []
 
-        self.upgrade_stats[status].append((pn, new_ver, maintainer))
-
-        # add maintainer to the set of unique maintainers
-        self.maintainers.add(maintainer)
-
-        if not maintainer in self.succeeded:
-            self.succeeded[maintainer] = 0
-        if not maintainer in self.failed:
-            self.failed[maintainer] = 0
-
-        if status == "Succeeded":
-            self.succeeded["total"] += 1
-            self.succeeded[maintainer] += 1
-        else:
-            self.failed["total"] += 1
-            self.failed[maintainer] += 1
-
-        self.total_attempted += 1
+        self.upgrade_stats[status].append(p)
 
     def update(self, group):
         for p in group['pkgs']:
-            self._update(p['PN'],p['NPV'],p['MAINTAINER'],group['error'])
+            self._update(p,group['error'])
 
     def skip(self, group, reason):
         for p in group['pkgs']:
-            self.skipped.append((p['PN'],p['NPV'],p['MAINTAINER'],reason))
+            self.skipped.append((p,reason))
 
-    def _pkg_stats(self):
+    def _pkg_stats(self, state):
         stat_msg = "Recipe upgrade statistics:\n\n"
         for status in self.upgrade_stats:
             list_len = len(self.upgrade_stats[status])
             if list_len > 0:
-                stat_msg += "    * " + status + ": " + str(list_len) + "\n"
+                stat_msg += "    * {}: {}\n".format(status, str(list_len))
 
-                for pkg, new_ver, maintainer in self.upgrade_stats[status]:
-                    stat_msg += "        " + pkg + ", " + new_ver
-                    if maintainer:
-                        stat_msg += ", " + maintainer
-                    stat_msg += "\n"
+                for p in self.upgrade_stats[status]:
+                    pkg = p['PN']
+                    old_ver = p['PV']
+                    old_ver_firstseen = state.get_oldver_firstseen_days(pkg, old_ver)
+                    new_ver = p['NPV']
+                    new_ver_firstseen = state.get_newver_firstseen_days(pkg, new_ver)
+                    maintainer = p['MAINTAINER']
+                    stat_msg += "        {}, {} (first seen {} day(s) ago) -> {} (first seen {} day(s) ago), {}\n".format(pkg, old_ver, old_ver_firstseen, new_ver, new_ver_firstseen,maintainer)
 
         if self.skipped:
             stat_msg += "    * Skipped: {}\n".format(len(self.skipped))
-            for (pkg, new_ver, maintainer, reason) in self.skipped:
-                stat_msg += "        {}, {}, {}, {}\n".format(pkg, new_ver, reason, maintainer)
 
-        if self.total_attempted == 0:
-            percent_succeded = 0
+            skipped_with_firstseen = [{'p':p, 'reason':reason,
+                                       'oldver_firstseen':state.get_oldver_firstseen_days(p['PN'], p['PV']),
+                                       'newver_firstseen':state.get_newver_firstseen_days(p['PN'], p['NPV'])}
+                                       for (p, reason) in self.skipped]
+            skipped_with_firstseen.sort(key=lambda item: item['oldver_firstseen'] if item['oldver_firstseen'] > item['newver_firstseen'] else item['newver_firstseen'], reverse=True)
+
+            for s in skipped_with_firstseen:
+                p = s['p']
+                old_ver_firstseen = s['oldver_firstseen']
+                new_ver_firstseen = s['newver_firstseen']
+                pkg = p['PN']
+                old_ver = p['PV']
+                new_ver = p['NPV']
+                maintainer = p['MAINTAINER']
+                stat_msg += "        {}, {} (first seen {} day(s) ago) -> {} (first seen {} day(s) ago), {}, {}\n".format(pkg, old_ver, old_ver_firstseen, new_ver, new_ver_firstseen, s['reason'], maintainer)
+
+        attempted = 0
+        succeeded = 0
+        failed = 0
+        for k,v in self.upgrade_stats.items():
+            attempted = attempted + len(v)
+            if k == 'Succeeded':
+                succeeded = len(v)
+            else:
+                failed = failed + len(v)
+
+        if attempted == 0:
+            percent_succeeded = 0
             percent_failed = 0
         else:
-            percent_succeded = self.succeeded["total"] * 100.0 / self.total_attempted
-            percent_failed = self.failed["total"] * 100.0 / self.total_attempted
+            percent_succeeded = succeeded * 100.0 / attempted
+            percent_failed = failed * 100.0 / attempted
         stat_msg += "\n    TOTAL: attempted=%d succeeded=%d(%.2f%%) failed=%d(%.2f%%)\n\n" % \
-                    (self.total_attempted, self.succeeded["total"],
-                    percent_succeded,
-                    self.failed["total"],
+                    (attempted, succeeded,
+                    percent_succeeded,
+                    failed,
                     percent_failed)
 
         return stat_msg
 
-    def _maintainer_stats(self):
-        stat_msg = "Recipe upgrade statistics per Maintainer:\n\n"
-        for m in self.maintainers:
-            attempted = self.succeeded[m] + self.failed[m]
-            stat_msg += "    %s: attempted=%d succeeded=%d(%.2f%%) failed=%d(%.2f%%)\n" % \
-                        (m.split("@")[0] if m else "Maintainerless", attempted, self.succeeded[m],
-                        self.succeeded[m] * 100.0 / attempted,
-                        self.failed[m],
-                        self.failed[m] * 100.0 / attempted)
-
-        return stat_msg
-
-    def get_summary(self, publish_work_url, workdir):
+    def get_summary(self, publish_work_url, workdir, state):
         msg = ''
 
         if publish_work_url:
             msg += "AUH finished upgrade batch the result patches/logs can be found at:\n" \
                    "%s/%s, next are the statistics:\n\n" % (publish_work_url, workdir)
 
-        msg += self._pkg_stats()
-        msg += self._maintainer_stats()
+        msg += self._pkg_stats(state)
 
         return msg
diff --git a/upgrade-helper.py b/upgrade-helper.py
index 4e9249e..d85941e 100755
--- a/upgrade-helper.py
+++ b/upgrade-helper.py
@@ -623,7 +623,7 @@ class Updater(object):
                     attach_tarball = False
 
             statistics_summary = self.statistics.get_summary(
-                    publish_work_url, os.path.basename(self.uh_work_dir))
+                    publish_work_url, os.path.basename(self.uh_work_dir), self.state)
 
             statistics_file = os.path.join(self.uh_work_dir,
                     "statistics_summary")
-- 
2.47.3

