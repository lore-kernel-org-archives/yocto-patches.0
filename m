Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13762.1798631071000346620
 for <yocto-patches@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 03:44:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WDc79jPV;
 spf=pass (domain: gmail.com, ip: 209.85.128.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so49405335e9.0
        for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 03:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631069; x=1799235869; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rf64JPBV1NBR1IZ+hOoY7f7hfWWaJUxvGJqxHacE9hA=;
        b=WDc79jPVX13JzxRYpKbpi+U9bo7SMNnEOjwte3oyeX61kPLtl1LQPdoIdw/Z+xvIJQ
         P4svlZA2DwTITbZelW2RneqsQBo3TQY1lxS5IiqXkRcWmUHEsSNXQCC7p+sL5zYs8Kf+
         9zzX0uvry/DPmBmVB4CWhSN293Py7hIz/zEJmvox+UdHJZgTM6GdVoWBoMZ/uAU7HNeH
         8nRabPLeKJt7sGBpXTpJvb9w4lb1o5W/ySg3MnnAzKY4qU/5q4imbiBYWyyztaLu/AxD
         xcqyrSD5aFZbTwFQ6Hu2OcZlqFovXibmwRNtOMKR/57GU1RHTwZFJd/LPawcV9MApAo/
         H3/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631069; x=1799235869;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rf64JPBV1NBR1IZ+hOoY7f7hfWWaJUxvGJqxHacE9hA=;
        b=Dcozodh1XBdjWhWpF4qN6XBgKUHIPmH2RLqVyzvwg0welPSMcWtU2+4y5My1NcST05
         dAe8KSDoDn0Gum4JcLa5oX0Do0r6fu0p7k+5Hf67D5zNLRynQLZtGQtT5+uuJbAzUS3D
         jTHV+WG7UG+bJ6LmVrAiOpITMdq2RUpnJj3yyEd77KN+Yr8MVpXyefP1DIY1tEAk+ukH
         nJduL5k9PguvtV6mjVVDQbGSWeI7KgfqvG5gJSTtKp+Ts5MfTLOZYOv9IFiDL0Xl9FDN
         gDQuNxyrkVaQVBg65089CNsSEq5YoMY+zN3ceH/utKx+VmfwjaEZFxnty2nmmbv1aS5t
         tTdw==
X-Gm-Message-State: AB4q+uEFBgwdvcADlnxcbtuB6G9wcVAgzUxLmQZylgejN3h6bVNjsy/2
	6hfPPgdt2pbUikMimbD1n57nf1c5nuJLlvS4aFqd6+le4AJ/crWRsGyjgz41vg==
X-Gm-Gg: AZFdTZeXcSx/Pw/fVSY6igBFZAM1t7r1XViC/iLSqtg0hFkv1V8rrYO3F2sqVCIdYjm
	0gr/rAoUlP1r295/rIBTIWC+vScnoq+30o/oJewduSg6PPwHg1bETV5/nO1azb9rGcHm03EqgZD
	MK8l3KEyon4EbQ7SeaKaXD5prEiZUyjhPV3p4CN0Vxc553X1TaspvFlauOFjcaEUbwjRAhoy05l
	Pw/+yOlKhWPRq+o1lt5w7JonAAflwQWgD4zAMqk+Nefujx6TqEHOEDKag43mypv5x2WPnhS2oyC
	l/R6TlwRgVF8cL6FwXrMl3Gkc9ulhopyC6S8Mzy5+fBBd2C+FyZ9SiG1iSd8qvYFdPGtyj+ZrZl
	z2R10FzA/xj7kf/heIBLVePNNYVpbqeloRvn1jJaFbN7W31mjeOxEnRXQrn5eylxAD3QBtnhwUB
	bDwc7N77JANst+pBVlyYgjNxnsjg4g8aQ4TFL2R4LrgnHeVAdSBxBvole8/oo7zq49+Z52htnsw
	IKKw7lkVy7Av3bTaGdBgZxJBK83kz9S0Kg7uZIcdCHWOdR2waluhMdpPuOXfZFlRLj4SYB4YZ8G
	v/3KmLwocriH2MX9BWCAg8gSNFoBgdkOtEC1ivHyWk1RAYILlmkz6Zzd3RyIlwYCy5piQ1uXMrj
	KBaj4AT64wISxpT+1JLXJdNPv3lhx7sFH9U1XOzw6VmjRwEQ=
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr392273495e9.14.1798631069480;
        Wed, 30 Dec 2026 03:44:29 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm53751410f8f.33.2026.12.30.03.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:44:29 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
X-Google-Original-From: Alexander Kanavin <alex@linutronix.de>
To: yocto-patches@lists.yoctoproject.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [auh][PATCH] state, statistics: identify recipes by version or by commit
Date: Wed, 30 Dec 2026 12:44:18 +0100
Message-ID: <20261230114420.730640-1-alex@linutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 30 Dec 2026 11:44:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5854
Content-Type: text/plain; charset="utf-8"

The version of a recipe that tracks commits stays the same whatever commit
it or upstream are at, so the state module could not tell its states apart and its
first-seen ages grew without bound. Identify the old and the new state of a
recipe by its commit if it tracks commits, and by its version otherwise,
and let the state record and compare these as opaque strings.

It follows that a new upstream commit makes check() retry such a recipe
like a new version does for other recipes. Active projects that continously
add commits should be added to the retry-any-version set of recipes in the config
file, to limit how often they are tried.

Status mails show the abbreviated commit next to the version of such
recipes. The mail subject, the commit message and 'devtool upgrade' use
'tracks_commits' property from oe-core instead of matching a version suffix. This
requires an oe-core that provides it, and the current revision as
'cur_revision'; with an older oe-core AUH fails with a KeyError.

Existing state entries do not match the new identities, so recipes that
track commits will be attempted once more when this merges.

AI-Generated: Claude Sonnet 5.5
Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 modules/state.py               |  6 +++-
 modules/statistics.py          | 16 ++++++++---
 modules/steps.py               |  4 +--
 modules/utils/devtool.py       |  2 +-
 tests/test_state_statistics.py | 52 ++++++++++++++++++++++++++++++++--
 upgrade-helper.py              | 24 +++++++++++-----
 6 files changed, 87 insertions(+), 17 deletions(-)

diff --git a/modules/state.py b/modules/state.py
index 1f3aebf..2b5feaf 100644
--- a/modules/state.py
+++ b/modules/state.py
@@ -43,7 +43,11 @@ DEFAULT_SUCCESS_MAX_AGE_DAYS = 30
 class State:
     """Tracks upgrade attempts as a flat dict, one entry per recipe:
     {recipe: {oldversion, oldversion_firstseen, newversion, newversion_firstseen,
-              timestamp, result}}."""
+              timestamp, result}}.
+
+    The 'versions' are opaque strings that identify the old and new state of a
+    recipe: its version, or for recipes that track commits and keep their
+    version whatever commit they are at, the commit."""
 
     def __init__(self, state_dir,
                  retry_same_version_days=DEFAULT_RETRY_SAME_VERSION_DAYS,
diff --git a/modules/statistics.py b/modules/statistics.py
index 6174cec..363bb20 100644
--- a/modules/statistics.py
+++ b/modules/statistics.py
@@ -56,17 +56,25 @@ class Statistics(object):
         """(old version, new version) days since first seen; (0, 0) without state."""
         if state is None:
             return (0, 0)
-        return (state.get_oldver_firstseen_days(p['PN'], p['PV']),
-                state.get_newver_firstseen_days(p['PN'], p['NPV']))
+        return (state.get_oldver_firstseen_days(p['PN'], p['OLD_ID']),
+                state.get_newver_firstseen_days(p['PN'], p['NEW_ID']))
+
+    @staticmethod
+    def _version(version, ident, tracks_commits):
+        """Version, followed by the abbreviated commit for recipes tracking commits
+        (which are identified by their commit, others by their version)."""
+        return "{}@{}".format(version, ident[:8]) if tracks_commits else version
 
     @staticmethod
     def _pkg_line(p, old_days, new_days, state, reason=None):
         """One report line; first-seen ages are only shown when state is in use."""
+        old = Statistics._version(p['PV'], p['OLD_ID'], p['TRACKS_COMMITS'])
+        new = Statistics._version(p['NPV'], p['NEW_ID'], p['TRACKS_COMMITS'])
         if state is None:
-            line = "{}, {} -> {}".format(p['PN'], p['PV'], p['NPV'])
+            line = "{}, {} -> {}".format(p['PN'], old, new)
         else:
             line = "{}, {} (first seen {} day(s) ago) -> {} (first seen {} day(s) ago)".format(
-                p['PN'], p['PV'], old_days, p['NPV'], new_days)
+                p['PN'], old, old_days, new, new_days)
         if reason:
             line += ", " + reason
         if p['MAINTAINER']:
diff --git a/modules/steps.py b/modules/steps.py
index 9dc637f..a22a8c8 100644
--- a/modules/steps.py
+++ b/modules/steps.py
@@ -72,7 +72,7 @@ def _extract_license_diff(devtool_output):
 
 def _make_commit_msg(group):
     def _get_version(p):
-        if p['NPV'].endswith("new-commits-available"):
+        if p['TRACKS_COMMITS']:
             return "to latest revision"
         else:
             return "{} -> {}".format(p['PV'], p['NPV'])
@@ -124,7 +124,7 @@ def _append_changelog_to_commit_msg(group, opts):
 
 def _devtool_upgrade(devtool, bb, git, opts, pkg_ctx, workdir):
     try:
-        devtool_output = devtool.upgrade(pkg_ctx['PN'], pkg_ctx['NPV'], pkg_ctx['NSRCREV'])
+        devtool_output = devtool.upgrade(pkg_ctx['PN'], None if pkg_ctx['TRACKS_COMMITS'] else pkg_ctx['NPV'], pkg_ctx['NSRCREV'])
         D(" 'devtool upgrade' printed:\n%s" %(devtool_output))
         # Copy changelog before checking for conflicts — it's useful even on failure
         pkg_ctx['devtool_upgrade_metadata'] = _get_devtool_json(pkg_ctx['PN'])
diff --git a/modules/utils/devtool.py b/modules/utils/devtool.py
index 4d4307f..257c4e5 100644
--- a/modules/utils/devtool.py
+++ b/modules/utils/devtool.py
@@ -22,7 +22,7 @@ class Devtool(object):
 
     def upgrade(self, recipe, version = None, revision = None):
         cmd = " upgrade " + recipe
-        if version and not version.endswith("-new-commits-available"):
+        if version:
             cmd = cmd + " -V " + version
         if revision and revision != "N/A":
             cmd = cmd + " -S " + revision
diff --git a/tests/test_state_statistics.py b/tests/test_state_statistics.py
index 73a3517..db528e5 100644
--- a/tests/test_state_statistics.py
+++ b/tests/test_state_statistics.py
@@ -18,8 +18,18 @@ from modules.state import State, STATE_FILENAME, SECONDS_PER_DAY
 from modules.statistics import Statistics
 
 
-def pkg(pn, pv="1.0", npv="1.1", maintainer="a@b.c"):
-    return {"PN": pn, "PV": pv, "NPV": npv, "MAINTAINER": maintainer}
+def pkg(pn, pv="1.0", npv="1.1", maintainer="a@b.c", old_id=None, new_id=None):
+    # OLD_ID and NEW_ID identify the states: the version, or the commit for
+    # recipes that track commits.
+    return {"PN": pn, "PV": pv, "NPV": npv, "MAINTAINER": maintainer,
+            "TRACKS_COMMITS": bool(old_id or new_id),
+            "OLD_ID": old_id or pv, "NEW_ID": new_id or npv}
+
+
+OLD = "1111111111111111111111111111111111111111"
+OLD2 = "2222222222222222222222222222222222222222"
+NEW = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
+NEW2 = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
 
 
 def group(*pkgs, error=None):
@@ -149,6 +159,27 @@ class StateTests(unittest.TestCase):
         self.assertEqual(st.get_newver_firstseen_days("a", "9.9"), 0)
 
 
+    # Recipes that track commits are identified by their commits, as their
+    # version stays the same: the state treats them like any other version.
+    def test_commits_as_versions(self):
+        st = State(self.dir)
+        st.record("g", OLD, NEW, state_mod.RESULT_SUCCESS)
+        self.assertTrue(st.check("g", OLD, NEW)["skip"])
+        self.assertFalse(st.check("g", OLD2, NEW)["skip"])   # moved to another commit
+        self.assertFalse(st.check("g", OLD, NEW2)["skip"])   # new upstream commit
+
+    def test_commits_reset_ages_per_side(self):
+        st = State(self.dir)
+        st.record("g", OLD, NEW, state_mod.RESULT_SUCCESS)
+        st.data["g"]["oldversion_firstseen"] -= 20 * SECONDS_PER_DAY
+        st.data["g"]["newversion_firstseen"] -= 10 * SECONDS_PER_DAY
+        st.record("g", OLD, NEW2, state_mod.RESULT_SUCCESS)   # upstream moved
+        self.assertEqual(st.get_oldver_firstseen_days("g", OLD), 20)
+        self.assertEqual(st.get_newver_firstseen_days("g", NEW2), 0)
+        st.record("g", OLD2, NEW2, state_mod.RESULT_SUCCESS)  # recipe moved
+        self.assertEqual(st.get_oldver_firstseen_days("g", OLD2), 0)
+
+
 class StatisticsTests(unittest.TestCase):
     def setUp(self):
         self.tmp = tempfile.TemporaryDirectory()
@@ -203,6 +234,23 @@ class StatisticsTests(unittest.TestCase):
         out = s.get_summary("", "w", self.st)
         self.assertIn("c, 1.0 (first seen 0 day(s) ago)", out)
 
+
+    def test_summary_shows_abbreviated_commits(self):
+        s = Statistics()
+        s.update(group(pkg("g", "git", "git", old_id=OLD, new_id=NEW)))
+        out = s.get_summary("", "w", None)
+        self.assertIn("g, git@11111111 -> git@aaaaaaaa, a@b.c", out)
+
+    def test_skipped_commit_tracking_recipe_ages(self):
+        self.st.record("g", OLD, NEW, state_mod.RESULT_SUCCESS)
+        self.st.data["g"]["oldversion_firstseen"] -= 20 * SECONDS_PER_DAY + 60
+        self.st.data["g"]["newversion_firstseen"] -= 3 * SECONDS_PER_DAY + 60
+        s = Statistics()
+        s.skip(group(pkg("g", "git", "git", old_id=OLD, new_id=NEW)), "reason")
+        out = s.get_summary("", "w", self.st)
+        self.assertIn("g, git@11111111 (first seen 20 day(s) ago) -> "
+                      "git@aaaaaaaa (first seen 3 day(s) ago)", out)
+
     def test_empty_maintainer(self):
         s = Statistics()
         s.update(group(pkg("a", maintainer="")))
diff --git a/upgrade-helper.py b/upgrade-helper.py
index a93a31c..9f9e986 100755
--- a/upgrade-helper.py
+++ b/upgrade-helper.py
@@ -351,7 +351,7 @@ class Updater(object):
                 cc_addr = settings["cc_recipients"].split()
 
         newversions = ",".join(dict.fromkeys(
-                pkg_ctx['NPV'] if not pkg_ctx['NPV'].endswith("new-commits-available") else pkg_ctx['NSRCREV']
+                pkg_ctx['NPV'] if not pkg_ctx['TRACKS_COMMITS'] else pkg_ctx['NSRCREV']
                 for pkg_ctx in g['pkgs']))
         pns = ",".join([pkg_ctx['PN'] for pkg_ctx in g['pkgs']])
         subject = "[AUH] " + pns + ": upgrading to " + newversions
@@ -473,13 +473,15 @@ class Updater(object):
             pkgs_ctx = []
 
             for pkg_to_upgrade in pkgs_to_upgrade:
-                I(" %s, %s, %s, %s, %s, %s" % (
+                I(" %s, %s, %s, %s, %s, %s, %s, %s" % (
                     pkg_to_upgrade["layer_name"],
                     pkg_to_upgrade["pn"],
                     pkg_to_upgrade["cur_ver"],
                     pkg_to_upgrade["next_ver"],
                     pkg_to_upgrade["maintainer"],
                     pkg_to_upgrade["revision"],
+                    pkg_to_upgrade["cur_revision"],
+                    pkg_to_upgrade["tracks_commits"],
                 ))
 
                 pkg_ctx = {}
@@ -488,6 +490,12 @@ class Updater(object):
                 pkg_ctx['NPV'] = pkg_to_upgrade["next_ver"]
                 pkg_ctx['MAINTAINER'] = pkg_to_upgrade["maintainer"]
                 pkg_ctx['NSRCREV'] = pkg_to_upgrade["revision"]
+                pkg_ctx['TRACKS_COMMITS'] = pkg_to_upgrade["tracks_commits"]
+                # What identifies the old and the new state of the recipe: its
+                # version, or its commit if it tracks commits, as the version of
+                # such recipes stays the same whatever commit they are at.
+                pkg_ctx['OLD_ID'] = pkg_to_upgrade["cur_revision"] if pkg_ctx['TRACKS_COMMITS'] else pkg_ctx['PV']
+                pkg_ctx['NEW_ID'] = pkg_to_upgrade["revision"] if pkg_ctx['TRACKS_COMMITS'] else pkg_ctx['NPV']
                 pkgs_ctx.append(pkg_ctx)
 
             pkggroups_ctx.append({"name":",".join([pkg_ctx['PN'] for pkg_ctx in pkgs_ctx]),"pkgs":pkgs_ctx,"error":None, 'base_dir':self.uh_recipes_all_dir})
@@ -496,7 +504,7 @@ class Updater(object):
             kept = []
             for g in pkggroups_ctx:
                 pn, opv, npv = g['pkgs'][0]['PN'], g['pkgs'][0]['PV'], g['pkgs'][0]['NPV']
-                r = self.state.check(pn, opv, npv)
+                r = self.state.check(pn, g['pkgs'][0]['OLD_ID'], g['pkgs'][0]['NEW_ID'])
                 if r['skip']:
                     I(" %s %s -> %s: skipping (%s)" % (pn, opv, npv, r['reason']))
                     self.statistics.skip(g, r['reason'])
@@ -576,7 +584,7 @@ class Updater(object):
                 # upgrades them atomically; individual outcomes are not tracked.
                 for pkg_ctx in g['pkgs']:
                     I(" %s %s: recording result=%s" % (pkg_ctx['PN'], pkg_ctx['NPV'], result))
-                    self.state.record(pkg_ctx['PN'], pkg_ctx['PV'], pkg_ctx['NPV'], result)
+                    self.state.record(pkg_ctx['PN'], pkg_ctx['OLD_ID'], pkg_ctx['NEW_ID'], result)
 
         if self.state:
             self.state.save()
@@ -727,7 +735,7 @@ class UniverseUpdater(Updater):
     def _get_packagegroups_to_upgrade(self, packages=None):
 
         # Prepare a single pkg dict data (or None is not upgradable) from recipeutils.get_recipe_upgrade_status data.
-        def _get_pkg_to_upgrade(self, layer_name, pn, status, cur_ver, next_ver, maintainer, revision, no_upgrade_reason):
+        def _get_pkg_to_upgrade(self, layer_name, pn, status, cur_ver, next_ver, maintainer, revision, cur_revision, tracks_commits, no_upgrade_reason):
             pkg_to_upgrade = None
 
             if self.args.to_version:
@@ -741,7 +749,9 @@ class UniverseUpdater(Updater):
                         "cur_ver": cur_ver,
                         "next_ver": next_ver,
                         "maintainer": maintainer,
-                        "revision": revision
+                        "revision": revision,
+                        "cur_revision": cur_revision,
+                        "tracks_commits": tracks_commits
                     }
             else:
                 if no_upgrade_reason:
@@ -769,7 +779,7 @@ class UniverseUpdater(Updater):
                     maintainer = pkg['maintainer']
                     if not maintainer and 'global_maintainer_override' in settings:
                         maintainer = settings['global_maintainer_override']
-                    pkg_to_upgrade = _get_pkg_to_upgrade(self, layer_name, pkg['pn'], pkg['status'], pkg['cur_ver'], pkg['next_ver'], maintainer, pkg['revision'], pkg['no_upgrade_reason'])
+                    pkg_to_upgrade = _get_pkg_to_upgrade(self, layer_name, pkg['pn'], pkg['status'], pkg['cur_ver'], pkg['next_ver'], maintainer, pkg['revision'], pkg['cur_revision'], pkg['tracks_commits'], pkg['no_upgrade_reason'])
                     if pkg_to_upgrade:
                         upgrade_group.append(pkg_to_upgrade)
                 if upgrade_group:
-- 
2.47.3

