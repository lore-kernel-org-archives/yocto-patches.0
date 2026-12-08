Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14810.1796743814978923091
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 07:30:15 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.crashing.org, ip: 63.228.1.57, mailfrom: mark.hatle@kernel.crashing.org)
Received: from kernel.crashing.org (70-99-78-136.nuveramail.net [70.99.78.136] (may be forged))
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6B8FUAZB3600616;
	Tue, 8 Dec 2026 09:30:10 -0600
Received: from [192.168.2.97] ([192.168.2.97])
	by kernel.crashing.org (8.14.7/8.14.7) with ESMTP id 6B8FU9tu005130;
	Tue, 8 Dec 2026 09:30:09 -0600
Message-ID: <abb1d6c9-be5f-41d0-9ef0-060edb457e54@kernel.crashing.org>
Date: Tue, 8 Dec 2026 09:30:09 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [pseudo PATCH RFC 0/7] pseudo: Fix tests on
 various env variations
To: yocto-patches@lists.yoctoproject.org
Cc: =?UTF-8?Q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
References: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
Content-Language: en-US
From: Mark Hatle <mark.hatle@kernel.crashing.org>
In-Reply-To: <20261208-multi_env-v1-0-02b925c18a38@est.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by gate.crashing.org id 6B8FUAZB3600616
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 15:30:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5706

I'll try to get this reviewed today or tomorrow.

Do you have any suggestion on configuring a docker environment that mimic=
s what=20
you are using with the unshare, and other issues?

--Mark

On 12/8/26 7:47 AM, David Nystr=C3=B6m wrote:
> pseudo needs to run in various environments, make sure testcases
> are skipped in cases where they can't run.
>=20
> Also, Fix a minor issue with close_range unshare on docker unpriv.
> It might be even better to reject UNSHARE flag when seen, since it intr=
oduces
> another path towards thread safety issues. This fix
> ensures consistent behaviour across envs, but introduces the thread
> safety issue in Docker envs as well.
>=20
> Document thread-safety issues with fd unshare.
>=20
> Host failures are due to Rust coreutils, with nonatomic 'ln' on local m=
achine.
>=20
> 'make test' in tested envs:
> --
> Host: 2 Fails
>    test-parallel-ops: Failed.
>    test-parallel-symlinks: Failed.
> docker default unpriv: 0 Fails
> docker+gVisor: 0 Fails
>=20
> Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
> ---
> David Nystr=C3=B6m (7):
>        [RFC] ports/linux/guts: close_range: Unshare without the unshare=
() syscall
>        AGENTS.md: Add instructions on runtime environments for test sco=
pe
>        test-open_tree: Skip when a sandbox refuses open_tree()
>        test-open_tree-syscall: Skip when the syscall is unavailable
>        test-seccomp: Compare the seccomp state across the call
>        test-exec: Run the test itself through fexecve()
>        pseudo.1: Document issues with unshared descriptor tables
>=20
>   AGENTS.md                      |  2 ++
>   ports/linux/guts/close_range.c |  2 +-
>   ports/linux/portdefs.h         | 12 ++++-------
>   ports/linux/pseudo_wrappers.c  | 11 ++++++++++
>   pseudo.1                       | 20 ++++++++++++++++++
>   test/test-exec.c               | 22 ++++++++++++++++----
>   test/test-exec.sh              |  3 ++-
>   test/test-open_tree-syscall.c  | 18 +++++++++++++++++
>   test/test-open_tree-syscall.sh | 16 +++++++++++++--
>   test/test-open_tree.c          | 13 +++++++++---
>   test/test-open_tree.sh         |  3 ++-
>   test/test-seccomp.c            | 46 ++++++++++++++++++++++++++++-----=
---------
>   12 files changed, 133 insertions(+), 35 deletions(-)
> ---
> base-commit: 0aad512ab73cb51f1deaed0aa14f1c6638bdd1c1
> change-id: 20261204-multi_env-3ab5956604bc
>=20
> Best regards,
> --
> David Nystr=C3=B6m <david.nystrom@est.tech>
>=20
>=20
>=20
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#5695): https://lists.yoctoproject.org/g/yocto-patch=
es/message/5695
> Mute This Topic: https://lists.yoctoproject.org/mt/122653882/3616948
> Group Owner: yocto-patches+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/yocto-patches/leave/13201=
099/3616948/947757854/xyzzy [mark.hatle@kernel.crashing.org]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>=20
>=20
