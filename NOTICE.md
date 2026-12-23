# Notice

This repository is under the MIT licence ([LICENSE](LICENSE)), except for the files below. They change other
projects, or come from them, and keep those projects' licences. The texts are in [licenses/](licenses/).

"The same author" is alpha-liu-01, whose own files from giuliac-ut and stone-ut (GPL-3.0) are used here under MIT.

| Files | From | Licence |
| --- | --- | --- |
| `mesa/patches/0000` | panxiao81's, from Droidian's Mesa (github.com/panxiao81/debian-mesa), carried to 26.3.1 | MIT (Mesa's) |
| `mesa/patches/0001` to `0018` | the same author's UTDeck, on Mesa 26.3.1 | MIT (Mesa's) |
| `compositor/patches/mir1/`, `compositor/patches/x11/mir1/` | ours, on Mir 1.8.3 (Canonical) with UBports' packaging | GPL-2.0 or GPL-3.0 |
| `compositor/patches/mir-android2-platform/`, `qtmir/`, `qtubuntu/`, `x11/qtmir/` | ours, on UBports' projects of these names | LGPL-3.0 |
| `compositor/patches/lomiri-system-settings/`, `x11/lomiri/`, `x11/lxc-android-config/` | ours, on UBports' projects of these names | GPL-3.0 |
| `compositor/patches/x11/xwayland/` | ours, on Xwayland 23.2.6 (X.Org). `0002`, and `0003` on top of it, are based on the libhybris part of UBports' xwayland-hybris (Alfred Neumayer), and carry libhybris' `wayland-android.xml` (Collabora) | MIT/X11; the protocol file under the notice in it |
| `*/ubports.gpg`, `*/*/ubports.gpg`, `*/*/*/ubports.gpg` | UBports' public package signing key | none |

`package/refresh-rate` runs with python3-gbinder, which is GPL-3.0 and part of Ubuntu Touch.

**In the releases.** The archive also has the built libraries, each under its project's licence: see
[package/LICENSES.md](package/LICENSES.md), which is `licenses/README.md` in the archive. `compositor/sources.sh` packs the source
of the GPL and LGPL ones, which each release has beside it.
