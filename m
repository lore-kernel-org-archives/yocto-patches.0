Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25175.1796920908927313003
 for <yocto-patches@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 08:41:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=aivCeD+o;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so28535e9.3
        for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 08:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796920907; x=1797525707; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oyeaIDtOl08ArYrIia9gGAXkf6p6QG4tOVy4roRUIig=;
        b=aivCeD+oaP2/ffwtAfxWsW2KXyzn0xglKKbQmIWXz9xFBx57wYXFjIDp6vJZvzilLu
         ZA9uDrDIffaeeRCo0mZnmqQjqi2LQCYI7+7qbkKMJuzugFdKDjphgGhh1S/D3SOvTM0J
         mg+Vm5vKRjgxunIX+wqS/Y4URWD3GxWYtWZ8w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920907; x=1797525707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oyeaIDtOl08ArYrIia9gGAXkf6p6QG4tOVy4roRUIig=;
        b=q8Iv9481q1+fA3YHHw6Jb2nGldW59Ssh3F1/IocYpEYPaaCqnH9oa6nZK2z9o1XXK6
         rOsIjdgv7DHpbbJD/CM0I52sronFpntBVYgZ0+jddBvv6Jckm556K4yx9bf8GcOir7Dd
         nBzyPvOFPNFMR6qN11txKeVksO1EqbKNb0rIeLyyVfOVET1ueSZf6vBEwYJfCEJi2+A8
         tzGT+0YQRZ1pq1fiNQSSKOp2e33gu5qwEFiBqaJYl17aeRxKsvMRtzxC3NmODZ4uWUCo
         0huELvm4R5u5zyS7+MPsXXnLNYK1YenkurReMrfW1D2v6hKQUQcFx6WBRjBy04UBjKZI
         1b3g==
X-Gm-Message-State: APuU4Z/ZczZmcGN82c/imQK7SAD1AsTq0Jqy6yuq+gG6NCdvvb+UpFqG
	9e+8Wn/68h9j8DONszRejfcVqz1TduQ4ZRrx6ifKKzoeWfNer2suyiqs8GO9SvMp+W3oQtUPin+
	ePTVUK2g=
X-Gm-Gg: AZFdTZcYKQuXDWnYbNycxCRZ6CK0iTbKsIgeUG6ul2UrQcLtBS0vSbPoE7tOIAhc7pA
	mtJA6YvIJLXr8dkZ8Jvgx+olI/W5W7q3kh3E5sNg02QV/OVGHeux/TPYaOiv6+q9z7hwX+QKnCr
	Ctjj84e50xdAsgdZEdq/6G7wZEG2UbM65gS8+FodpRrNEBpKDNaXC6OFu8w/MhAh0NT/irLupnd
	UB5fmObIEfMqKP4CBsbBsxVfIQdZkO5RMM8j+DEcfrmlORxmO8CLeknDGYqltphZ0hvH2/xXh2Y
	zhLyaUYLj7Ub6iSu+djrYMoD+sp3sB+IjGgaIYqwdyjK6eUiGMMMfxXQ1WvmjwfFt0QZZbOx3W2
	l5tvj9ob/hLeMEi8yykwOIxO6FD4LmvmsIh00Bwd+ywIvIOEeM/i5u9A4EU90p2wWKZIUFv7sHe
	Dm6pwtBUk+5RMy8LXCYivvzUNqEHvRSOohCGzsg4R1a6EP+V+d/6VdJ6tUqLys+etHWEvNVkKvJ
	Y6FaZZ/t4lg8Lz6gU8Y+QlEHWDDtpDF6O3cGyTvq8/U5H1XdkRSTDxM7/+6XSQ73SGJo7WdVzRo
	iXLDWhfwC4sHVJeH2ni1JTIOqxyOnQ9iwxVSYO7uS8uclAseysa4VFC3PA==
X-Received: by 2002:a05:600c:c172:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc1bc5713bmr43868765e9.11.1796920906910;
        Thu, 10 Dec 2026 08:41:46 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2245:98bb:a084:139b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc273244a2sm340505e9.15.2026.12.10.08.41.45
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:41:46 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: yocto-patches@lists.yoctoproject.org
Subject: [yocto-autobuilder2] [PATCH] yocto_console_view: keep build properties across live updates
Date: Thu, 10 Dec 2026 16:41:45 +0000
Message-ID: <20261210164145.2069837-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Thu, 10 Dec 2026 16:41:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5736
Content-Type: text/plain; charset="utf-8"

Builds that start after the console page has loaded end up in the
"Unresolved Revision" row until the page is reloaded.

The console asks for the yp_* properties only in its first builds
query. Builds that are added or updated later over the websocket
carry no properties, and Build.update() then resets
build.properties to {}. The revMapping/branchMapping fallback
remembers only the revision and branch, and only for builds that had
properties when the page loaded. So:

 - a build that starts after the page loaded never gets its revision
   and is shown as "Unresolved Revision";
 - a build that was loaded before its SetPropertyFromCommand step
   ran stays unresolved;
 - a build that finishes after the page loaded loses its other
   properties (use_bitbake_setup, repo/commit, publish_destination,
   reason), so its row can show wrong Error/Output links.

Replace revMapping/branchMapping with a cache of all console
properties for each build, filled from the initial query, and read
build properties only through it. Fetch missing properties in
batches (builds?buildid__eq=...&property=...) after rendering, for
builds that:

 - first appear after the initial load;
 - finish after their properties were read (once more, in case a
   property was set late);
 - are still running with no yp_build_revision (every 30s).

Wait 30s before retrying a failed fetch.

Also read commit_bitbake only when it is set (it was guarded by a
commit_oecore check), and stop reading build.properties without a
null check.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../src/views/ConsoleView/ConsoleView.tsx     | 234 ++++++++++++------
 1 file changed, 159 insertions(+), 75 deletions(-)

diff --git a/yocto_console_view/src/views/ConsoleView/ConsoleView.tsx b/yocto_console_view/src/views/ConsoleView/ConsoleView.tsx
index 28bfca37..a6a7a233 100644
--- a/yocto_console_view/src/views/ConsoleView/ConsoleView.tsx
+++ b/yocto_console_view/src/views/ConsoleView/ConsoleView.tsx
@@ -16,6 +16,7 @@
 */
 
 import './ConsoleView.scss'
+import {useEffect, useRef, useState} from "react";
 import {ObservableMap} from "mobx";
 import {observer, useLocalObservable} from "mobx-react";
 import {Link} from "react-router-dom";
@@ -167,43 +168,113 @@ function getHttpURL(url)
        return u.toString();
 }
 
+// Build properties the console needs.
+const CONSOLE_PROPERTIES = [
+  "yp_build_revision", "yp_build_branch", "repo_poky", "repo_oecore", "commit_oecore",
+  "branch_oecore", "repo_bitbake", "commit_bitbake", "branch_bitbake", "reason",
+  "publish_destination", "use_bitbake_setup",
+];
+
+// Live (websocket) build updates do not carry properties, and Build.update()
+// resets build.properties to {} when they are missing. Keep the last known
+// properties for each build here, so that builds which start, change or finish
+// after the page loaded still find their revision.
+type BuildProperties = {[key: string]: [any, string]};
+const propertiesCache = new Map<number, BuildProperties>();
+// buildid -> state of the build when its properties were last fetched
+const propertiesChecked = new Map<number, {complete: boolean, at: number}>();
+const propertiesPending = new Set<number>();
+// buildid -> time of the last failed fetch
+const propertiesFailedAt = new Map<number, number>();
+// How often to re-check running builds that have no yp_build_revision yet
+const PROPERTIES_RETRY_MS = 30000;
+const PROPERTIES_BATCH_SIZE = 50;
+
+function hasRevision(props: BuildProperties | null | undefined): boolean {
+  return props !== null && props !== undefined && ('yp_build_revision' in props);
+}
+
+function getBuildProperties(build: Build): BuildProperties {
+  if (hasRevision(build.properties)) {
+    return build.properties;
+  }
+  return propertiesCache.get(build.buildid) ?? build.properties ?? {};
+}
+
+function prop(props: BuildProperties, name: string): any {
+  return (name in props) ? props[name][0] : undefined;
+}
+
+async function fetchBuildProperties(buildids: number[]): Promise<boolean> {
+  const params = new URLSearchParams();
+  for (const id of buildids) {
+    params.append('buildid__eq', id.toString());
+  }
+  for (const p of CONSOLE_PROPERTIES) {
+    params.append('property', p);
+  }
+  const url = new URL('api/v2/builds?' + params.toString(), document.baseURI);
+  const res = await fetch(url.toString(), {headers: {accept: 'application/json'}});
+  if (!res.ok) {
+    throw new Error(`HTTP ${res.status}`);
+  }
+  const data = await res.json();
+  let changed = false;
+  for (const b of data.builds ?? []) {
+    const props: BuildProperties = b.properties ?? {};
+    const old = propertiesCache.get(b.buildid);
+    if (JSON.stringify(old) !== JSON.stringify(props)) {
+      changed = true;
+    }
+    propertiesCache.set(b.buildid, props);
+    propertiesChecked.set(b.buildid, {complete: b.complete, at: Date.now()});
+  }
+  return changed;
+}
+
+// Returns the builds whose properties should be (re)fetched.
+function buildsNeedingProperties(builds: Build[]): number[] {
+  const now = Date.now();
+  const needed: number[] = [];
+  for (const build of builds) {
+    if (propertiesPending.has(build.buildid)) {
+      continue;
+    }
+    const failedAt = propertiesFailedAt.get(build.buildid);
+    if (failedAt !== undefined && now - failedAt < PROPERTIES_RETRY_MS) {
+      continue;
+    }
+    const checked = propertiesChecked.get(build.buildid);
+    if (checked === undefined) {
+      needed.push(build.buildid);
+    } else if (!checked.complete && build.complete) {
+      // Properties can still be set late in a build: read them once more
+      // when it finishes.
+      needed.push(build.buildid);
+    } else if (!checked.complete && !hasRevision(propertiesCache.get(build.buildid))
+               && now - checked.at > PROPERTIES_RETRY_MS) {
+      needed.push(build.buildid);
+    }
+  }
+  return needed;
+}
+
 // Adjusts changesByFakeId for any new fake changes that are created
 function selectChangeForBuild(build: Build, buildset: Buildset,
                               changesBySsid: Map<number, ChangeInfo>,
                               changesByRevision: Map<string, ChangeInfo>,
-                              changesByFakeId: Map<string, ChangeInfo>,
-                              revMapping: Map<int, string>,
-                              branchMapping: Map<int, string>)
+                              changesByFakeId: Map<string, ChangeInfo>)
                               {
-  if ((build.properties !== null && ('yp_build_revision' in build.properties))  || (build.buildid in revMapping)) {
-    let revision;
+  const props = getBuildProperties(build);
+  if (hasRevision(props)) {
     let change = undefined;
-    let oecore_revision = undefined, bitbake_revision = undefined;
-    let oecore_repo = undefined, bitbake_repo = undefined, poky_repo = undefined;
-    let use_bitbake_setup = false;
-    if (build.properties !== null && ('yp_build_revision' in build.properties)) {
-      revision = build.properties['yp_build_revision'][0];
-      if ('commit_oecore' in build.properties) {
-        oecore_revision = build.properties['commit_oecore'][0];
-      }
-      if ('repo_oecore' in build.properties) {
-        oecore_repo = getHttpURL(build.properties['repo_oecore'][0]);
-      }
-      if ('commit_oecore' in build.properties) {
-        bitbake_revision = build.properties['commit_bitbake'][0];
-      }
-      if ('repo_bitbake' in build.properties) {
-        bitbake_repo = getHttpURL(build.properties['repo_bitbake'][0]);
-      }
-      if ('repo_poky' in build.properties) {
-        poky_repo = getHttpURL(build.properties['repo_poky'][0]);
-      }
-      if ('use_bitbake_setup' in build.properties) {
-        use_bitbake_setup = build.properties['use_bitbake_setup'][0];
-      }
-    } else {
-      revision = revMapping[build.buildid];
-    }
+    const revision = prop(props, 'yp_build_revision');
+    const oecore_revision = prop(props, 'commit_oecore');
+    const bitbake_revision = prop(props, 'commit_bitbake');
+    const oecore_repo = ('repo_oecore' in props) ? getHttpURL(prop(props, 'repo_oecore')) : undefined;
+    const bitbake_repo = ('repo_bitbake' in props) ? getHttpURL(prop(props, 'repo_bitbake')) : undefined;
+    const poky_repo = ('repo_poky' in props) ? getHttpURL(prop(props, 'repo_poky')) : undefined;
+    const use_bitbake_setup = prop(props, 'use_bitbake_setup') ?? false;
     // got_revision can be per codebase or just the revision string
     if (typeof(revision) === "string") {
       change = changesByRevision.get(revision);
@@ -214,13 +285,7 @@ function selectChangeForBuild(build: Build, buildset: Buildset,
         change = resolveFakeChange(revision, build.started_at, revision, changesByFakeId);
       }
 
-      change.change.caption = "Commit";
-      if (build.properties !== null && ('yp_build_revision' in build.properties)) {
-        change.change.caption = build.properties['yp_build_branch'][0];
-      }
-      if (build.buildid in branchMapping) {
-        change.change.caption = branchMapping[build.buildid];
-      }
+      change.change.caption = prop(props, 'yp_build_branch') ?? "Commit";
 
       if (!use_bitbake_setup) {
         if (poky_repo !== undefined) {
@@ -243,23 +308,19 @@ function selectChangeForBuild(build: Build, buildset: Buildset,
         change.change.errorlink = "http://errors.yoctoproject.org/Errors/Latest/?filter=" + oecore_revision + "&type=commit&limit=150";
       }
 
-      let bid = build.buildid;
-      if ((buildset !== null) && (buildset.parent_buildid != null)) {
-        bid = buildset.parent_buildid;
+      if ('reason' in props) {
+        change.change.reason = prop(props, 'reason');
       }
-      if (build.properties !== null && ('reason' in build.properties)) {
-        change.change.reason = build.properties['reason'][0];
-      }
-      if (build.properties !== null && ('publish_destination' in build.properties)) {
-        change.change.publishurl = build.properties['publish_destination'][0].replace("/srv/autobuilder/autobuilder.yoctoproject.org/", "https://autobuilder.yocto.io/");
+      if ('publish_destination' in props) {
+        change.change.publishurl = prop(props, 'publish_destination').replace("/srv/autobuilder/autobuilder.yoctoproject.org/", "https://autobuilder.yocto.io/");
         change.change.publishurl = change.change.publishurl.replace("/srv/autobuilder/autobuilder.yocto.io/", "https://autobuilder.yocto.io/");
         change.change.publishurl = change.change.publishurl.replace("/srv/autobuilder/valkyrie.yocto.io/", "https://valkyrie.yocto.io/");
       }
-      if ('branch_oecore' in build.properties) {
-        change.change.oecore_branch = build.properties['branch_oecore'][0];
+      if ('branch_oecore' in props) {
+        change.change.oecore_branch = prop(props, 'branch_oecore');
       }
-      if ('branch_bitbake' in build.properties) {
-        change.change.bitbake_branch = build.properties['branch_bitbake'][0];
+      if ('branch_bitbake' in props) {
+        change.change.bitbake_branch = prop(props, 'branch_bitbake');
       }
     }
 
@@ -277,9 +338,6 @@ function selectChangeForBuild(build: Build, buildset: Buildset,
   return fakeChange
 }
 
-const revMapping = new Map<int, string>();
-const branchMapping = new Map<int, string>();
-
 export const ConsoleView = observer(() => {
   const accessor = useDataAccessor([]);
 
@@ -307,11 +365,14 @@ export const ConsoleView = observer(() => {
   const buildsQuery = useDataApiQuery(() => Build.getAll(accessor, {query: {
       limit: buildFetchLimit,
       order: '-started_at',
-      property: ["yp_build_revision", "yp_build_branch", "repo_poky", "repo_oecore", "commit_oecore", "branch_oecore", "repo_bitbake", "commit_bitbake", "branch_bitbake", "reason", "publish_destination", "use_bitbake_setup"],
+      property: CONSOLE_PROPERTIES,
     }}));
 
   const windowSize = useWindowSize()
   const changeIsExpandedByChangeId = useLocalObservable(() => new ObservableMap<number, boolean>());
+  // Bumped when fetched properties change, to redraw the table
+  const [, setPropertiesVersion] = useState(0);
+  const initialPropertiesRecorded = useRef(false);
 
   const queriesResolved =
     buildsetsQuery.resolved &&
@@ -320,6 +381,49 @@ export const ConsoleView = observer(() => {
     buildrequestsQuery.resolved &&
     buildsQuery.resolved;
 
+  useEffect(() => {
+    if (!buildsQuery.resolved) {
+      return;
+    }
+    const builds = buildsQuery.array;
+    if (!initialPropertiesRecorded.current) {
+      // The initial query fetched properties, so builds already in it do not
+      // need a separate request.
+      initialPropertiesRecorded.current = true;
+      const now = Date.now();
+      for (const build of builds) {
+        const props = build.properties ?? {};
+        if (hasRevision(props) || !propertiesCache.has(build.buildid)) {
+          propertiesCache.set(build.buildid, props);
+        }
+        propertiesChecked.set(build.buildid, {complete: build.complete, at: now});
+      }
+    }
+    for (const build of builds) {
+      if (hasRevision(build.properties)) {
+        propertiesCache.set(build.buildid, build.properties);
+      }
+    }
+    const needed = buildsNeedingProperties(builds);
+    for (let i = 0; i < needed.length; i += PROPERTIES_BATCH_SIZE) {
+      const batch = needed.slice(i, i + PROPERTIES_BATCH_SIZE);
+      batch.forEach(id => propertiesPending.add(id));
+      fetchBuildProperties(batch)
+        .then(changed => {
+          if (changed) {
+            setPropertiesVersion(v => v + 1);
+          }
+        })
+        .catch(e => {
+          console.error('console view: failed to fetch build properties:', e);
+          // Retry later rather than on every render
+          const now = Date.now();
+          batch.forEach(id => propertiesFailedAt.set(id, now));
+        })
+        .finally(() => batch.forEach(id => propertiesPending.delete(id)));
+    }
+  });
+
   // FIXME: fa-spin
   if (!queriesResolved) {
     return (
@@ -335,26 +439,6 @@ export const ConsoleView = observer(() => {
     builderIdsWithBuilds.add(build.builderid);
   }
 
-  for (const build of buildsQuery.array) {
-    let change = false;
-    let {
-      buildid
-    } = build;
-    if (build.properties !== null && ('yp_build_revision' in build.properties)) {
-      revMapping[build.buildid] = build.properties['yp_build_revision'][0];
-      change = true;
-    }
-    if (build.properties !== null && ('yp_build_branch' in build.properties)) {
-      branchMapping[build.buildid] = build.properties.yp_build_branch[0];
-      change = true;
-    }
-  }
-
-  function getBuildProperty(properties, property) {
-    const hasProperty = properties && properties.hasOwnProperty(property);
-    if (hasProperty) { return properties[property][0]; } else { return null; }
-  }
-
   const buildersWithBuilds = buildersQuery.array.filter(b => builderIdsWithBuilds.has(b.builderid));
   const [buildersToShow, builderGroups] = getBuildersGroups(buildersWithBuilds);
 
@@ -384,7 +468,7 @@ export const ConsoleView = observer(() => {
     }
 
     const change = selectChangeForBuild(build, buildset, changesBySsid, changesByRevision,
-      changesByFakeId, revMapping, branchMapping);
+      changesByFakeId);
 
     pushIntoMapOfArrays(change.buildsByBuilderId, build.builderid, build);
   }
