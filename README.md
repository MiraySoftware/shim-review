This repo is for review of requests for signing shim. To create a request for review:

- clone this repo (preferably fork it)
- edit the template below
- add the shim.efi to be signed
- add build logs
- add any additional binaries/certificates/SHA256 hashes that may be needed
- commit all of that
- tag it with a tag of the form "myorg-shim-arch-YYYYMMDD"
- push it to GitHub
- file an issue at https://github.com/rhboot/shim-review/issues with a link to your tag
- approval is ready when the "accepted" label is added to your issue

Note that we really only have experience with using GRUB2 or systemd-boot on Linux, so
asking us to endorse anything else for signing is going to require some convincing on
your part.

Hint: check the [docs](./docs/) directory in this repo for guidance on submission and getting your shim signed.

Here's the template:

*******************************************************************************
### What organization or people are asking to have this signed?
*******************************************************************************
Organization name and website:  

We are the Miray Software AG, producers of microkernel OS "Symobi" and the
widely known Stand-Alone-Tools "HDClone" and "HDShredder" as well as other
hardware related tools, running without an installed operating system.
https://www.miray-software.com/

*******************************************************************************
### What's the legal data that proves the organization's genuineness?
The reviewers should be able to easily verify, that your organization is a legal entity, to prevent abuse.
Provide the information, which can prove the genuineness with certainty.
*******************************************************************************
Company/tax register entries or equivalent:  
(a link to the organization entry in your jurisdiction's register will do)  



The Common Register Portal of the German federal states does not support direct links.
The information can be looked up at https://www.handelsregister.de through the 'Normal search' page.

On that page either search for

Company or keywords: "Miray Software AG"

or use the fields in section "Information on main office only"

Type of Register: "HRB"
Register number: "164551"
Register court: "München"



The public details of both your organization and the issuer in the EV certificate used for signing .cab files at Microsoft Hardware Dev Center File Signing Services.  
(**not** the CA certificate embedded in your shim binary)

Example:

```
Issuer: O=MyIssuer, Ltd., CN=MyIssuer EV Code Signing CA
Subject: C=XX, O=MyCompany, Inc., CN=MyCompany, Inc.
```

Issuer: O = DigiCert, Inc., CN = DigiCert Trusted G4 Code Signing RSA4096 SHA384 2021 CA1
Subject: C = DE, O = Miray Software AG, CN = Miray Software AG, L = München

*******************************************************************************
### What product or service is this for?
*******************************************************************************
The product is a Self-Booting system (typically from a USB flash drive or a CD,
containing one of our Stand-Alone-Tools, based on either our own microkernel
OS "Symobi" or a Linux kernel with our application framework on top.
A similar version, which runs as a normal Windows application, also exists, but
isn’t actually considered to be "Stand-Alone", as it requires an existing
Windows installation and is limited in several aspects that require direct
hardware access.

We have used a Microsoft SecureBoot signed Shim since 2014 and the focus and
requirements of our products have not changed since then.

*******************************************************************************
### What's the justification that this really does need to be signed for the whole world to be able to boot it?
*******************************************************************************

We make software tools for Data Cloning, Backup/Recovery and Secure Deletion,
as well as other specialized tools for computer technicians, companies and
industrial use. Our tools are well known and used worldwide in more than 160
countries. Many of the tasks our software performs requires direct hardware
acces and is usually not possible to perform under a Windows environment.
Especially restoring system backups, deployment of master images, data rescue
and forensic imaging requires our software to boot directly on SecureBoot systems.

*******************************************************************************
### Why are you unable to reuse shim from another distro that is already signed?
*******************************************************************************
We use Grub to boot our own operating system.
We also provide our own Grub and Linux kernel builds.

*******************************************************************************
### Who is the primary contact for security updates, etc.?
The security contacts need to be verified before the shim can be accepted. For subsequent requests, contact verification is only necessary if the security contacts or their PGP keys have changed since the last successful verification.

An authorized reviewer will initiate contact verification by sending each security contact a PGP-encrypted email containing random words.
You will be asked to post the contents of these mails in your `shim-review` issue to prove ownership of the email addresses and PGP keys.
*******************************************************************************
- Name: Alexander Roalter
- Position: Head of Development
- Email address: <ar@miray.de>
- PGP key fingerprint: 3EE6 23F1 9DEC 8A00 0773 2ABC FC8B 2517 5C00 B621

(Key should be signed by the other security contacts, pushed to a keyserver
like keyserver.ubuntu.com, and preferably have signatures that are reasonably
well known in the Linux community.)

Key included as ar.asc in this submission

*******************************************************************************
### Who is the secondary contact for security updates, etc.?
*******************************************************************************
- Name: Thomas Frauendorfer
- Position: Shim, Grub & Linux Buildroot Development
- Email address: <tf@miray.de>
- PGP key fingerprint: 9F6E D0B9 A13D EE35 D57A 2E51 76C6 CEB6 B767 D718

(Key should be signed by the other security contacts, pushed to a keyserver
like keyserver.ubuntu.com, and preferably have signatures that are reasonably
well known in the Linux community.)

Key included as tf.asc in this submission

*******************************************************************************
### Were these binaries created from the 16.1 shim release tar?
Please create your shim binaries starting with the 16.1 shim release tar file: https://github.com/rhboot/shim/releases/download/16.1/shim-16.1.tar.bz2

This matches https://github.com/rhboot/shim/releases/tag/16.1 and contains the appropriate gnu-efi source.

Make sure the tarball is correct by verifying your download's checksum
(SHA256, SHA512) with the following ones:

```
46319cd228d8f2c06c744241c0f342412329a7c630436fce7f82cf6936b1d603  shim-16.1.tar.bz2
ca5f80e82f3b80b622028f03ef23105c98ee1b6a25f52a59c823080a3202dd4b9962266489296e99f955eb92e36ce13e0b1d57f688350006bba45f2718f159fb  shim-16.1.tar.bz2
```

Make sure that you've verified that your build process uses that file
as a source of truth (excluding external patches) and its checksum
matches. You can also further validate the release by checking the PGP
signature: there's [a detached
signature](https://github.com/rhboot/shim/releases/download/16.1/shim-16.1.tar.bz2.asc)

The release is signed by the maintainer Peter Jones - his master key
has the fingerprint `B00B48BC731AA8840FED9FB0EED266B70F4FEF10` and the
signing sub-key in the signature here has the fingerprint
`02093E0D19DDE0F7DFFBB53C1FD3F540256A1372`. A copy of his public key
is included here for reference:
[pjones.asc](https://github.com/rhboot/shim-review/blob/main/pjones.asc)

Once you're sure that the tarball you are using is correct and
authentic, please confirm this here with a simple *yes*.

A short guide on verifying public keys and signatures should be available in the [docs](./docs/) directory.
*******************************************************************************
Yes

*******************************************************************************
### URL for a repo that contains the exact code which was built to result in your binary:
Hint: If you attach all the patches and modifications that are being used to your application, you can point to the URL of your application here (*`https://github.com/YOUR_ORGANIZATION/shim-review`*).

You can also point to your custom git servers, where the code is hosted.
*******************************************************************************
https://github.com/rhboot/shim/tree/16.1

The applied patches are in subdirectory shim-patches of this submission

*******************************************************************************
### What patches are being applied and why:
Mention all the external patches and build process modifications, which are used during your building process, that make your shim binary be the exact one that you posted as part of this application.
*******************************************************************************

* 0001-Disable-Command-line-handling.patch

Command line handling caused problems in earlier shim versions.
We already disabled the command line handling there so for now we keep doing that


* 0002-Don-t-try-to-load-fallback-or-mokmanager.patch

Remove code that tries to start fallback or MokManager as we neither ship nor use them

* 0003-adjust-default-path.patch

This fixes an issue with http boot

*******************************************************************************
### Do you have the NX bit set in your shim? If so, is your entire boot stack NX-compatible and what testing have you done to ensure such compatibility?

See https://techcommunity.microsoft.com/t5/hardware-dev-center/nx-exception-for-shim-community/ba-p/3976522 for more details on the signing of shim without NX bit.
*******************************************************************************
NX bit is not set


*******************************************************************************
### What exact implementation of Secure Boot in GRUB2 do you have? (Either Upstream GRUB2 shim_lock verifier or Downstream RHEL/Fedora/Debian/Canonical-like implementation)
Skip this, if you're not using GRUB2.
*******************************************************************************
We use upstream GRUB2 shim_lock verifier.

*******************************************************************************
### Do you have fixes for all the following GRUB2 CVEs applied?
**Skip this, if you're not using GRUB2, otherwise make sure these are present and confirm with _yes_.**

* 2020 July - BootHole
  * Details: https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00034.html
  * CVE-2020-10713
  * CVE-2020-14308
  * CVE-2020-14309
  * CVE-2020-14310
  * CVE-2020-14311
  * CVE-2020-15705
  * CVE-2020-15706
  * CVE-2020-15707
* March 2021
  * Details: https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00007.html
  * CVE-2020-14372
  * CVE-2020-25632
  * CVE-2020-25647
  * CVE-2020-27749
  * CVE-2020-27779
  * CVE-2021-3418 (if you are shipping the shim_lock module)
  * CVE-2021-20225
  * CVE-2021-20233
* June 2022
  * Details: https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00035.html, SBAT increase to 2
  * CVE-2021-3695
  * CVE-2021-3696
  * CVE-2021-3697
  * CVE-2022-28733
  * CVE-2022-28734
  * CVE-2022-28735
  * CVE-2022-28736
  * CVE-2022-28737
* November 2022
  * Details: https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00059.html, SBAT increase to 3
  * CVE-2022-2601
  * CVE-2022-3775
* October 2023 - NTFS vulnerabilities
  * Details: https://lists.gnu.org/archive/html/grub-devel/2023-10/msg00028.html, SBAT increase to 4
  * CVE-2023-4693
  * CVE-2023-4692
*******************************************************************************
Yes, we use the fedora-42 (2.06-104.fc39) from July 28th, 2025 as base which includes the patches for CVEs up to 2023

*******************************************************************************
### If shim is loading GRUB2 bootloader, and if these fixes have been applied, is the upstream global SBAT generation in your GRUB2 binary set to 4?
Skip this, if you're not using GRUB2, otherwise do you have an entry in your GRUB2 binary similar to:  
`grub,4,Free Software Foundation,grub,GRUB_UPSTREAM_VERSION,https://www.gnu.org/software/grub/`?
*******************************************************************************
Yes

*******************************************************************************
### Were old shims hashes provided to Microsoft for verification and to be added to future DBX updates?
### Does your new chain of trust disallow booting old GRUB2 builds affected by the CVEs?
If you had no previous signed shim, say so here. Otherwise a simple _yes_ will do.
*******************************************************************************
hashes for shims without SBAT support have been provided.

GRUB2 is only loaded directly by SHIM, which checks against SBAT entries.
* GRUB2 non-EFI chainloader module is disabled
* GRUB2 EFI chainloader respects the chain of trust
* Linux kexec is disabled
* Symobi does not support loading other kernels.


*******************************************************************************
### If your boot chain of trust includes a Linux kernel:
### Is upstream commit [1957a85b0032a81e6482ca4aab883643b8dae06e "efi: Restrict efivar_ssdt_load when the kernel is locked down"](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1957a85b0032a81e6482ca4aab883643b8dae06e) applied?
### Is upstream commit [75b0cea7bf307f362057cc778efe89af4c615354 "ACPI: configfs: Disallow loading ACPI tables when locked down"](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=75b0cea7bf307f362057cc778efe89af4c615354) applied?
### Is upstream commit [eadb2f47a3ced5c64b23b90fd2a3463f63726066 "lockdown: also lock down previous kgdb use"](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=eadb2f47a3ced5c64b23b90fd2a3463f63726066) applied?
Hint: upstream kernels should have all these applied, but if you ship your own heavily-modified older kernel version, that is being maintained separately from upstream, this may not be the case.  
If you are shipping an older kernel, double-check your sources; maybe you do not have all the patches, but ship a configuration, that does not expose the issue(s).
*******************************************************************************
Yes, We use linux lts kernel 6.12.40 which includes all these patches

1957a85b0032a81e6482ca4aab883643b8dae06e is included since upstream Linux version 5.4.0
75b0cea7bf307f362057cc778efe89af4c615354 is included since upstream Linux version 5.8.0
eadb2f47a3ced5c64b23b90fd2a3463f63726066 is included since upstream Linux version 5.19.0

We have not signed any Linux kernels with kgdb support, so our older Linux kernels are also not affected by eadb2f47a3ced5c64b23b90fd2a3463f63726066

While not explicitly asked for yet:
543ce63b664e2c2f9533d089a4664b559c3e6b5b "lockdown: Fix kexec lockdown bypass with ima policy" is also included since upstream Linux version 5.19.0 
We also have not signed any Linux kernels with kexec support, so our older Linux kernels are also not affected by 543ce63b664e2c2f9533d089a4664b559c3e6b5b

*******************************************************************************
### How does your signed kernel enforce lockdown when your system runs
### with Secure Boot enabled?
Hint: If it does not, we are not likely to sign your shim.
*******************************************************************************

We apply the patches used by Debian to enforce Linux kernel lockdown when Secureboot is enabled

*******************************************************************************
### Do you build your signed kernel with additional local patches? What do they do?
*******************************************************************************
We apply the SecureBoot lockdown patches from Debian

We silence bootup log messages regarding SecureBoot status
We disable hashing of pointers in debug messages
We add an additional pci_device_id entry to ahci


*******************************************************************************
### Do you use an ephemeral key for signing kernel modules?
### If not, please describe how you ensure that one kernel build does not load modules built for another kernel.
*******************************************************************************
Yes, we discard the autogenerated module signing keys after module_install

*******************************************************************************
### If you use vendor_db functionality of providing multiple certificates and/or hashes please briefly describe your certificate setup.
### If there are allow-listed hashes please provide exact binaries for which hashes are created via file sharing service, available in public with anonymous access for verification.
*******************************************************************************
Not used, no binaries allow-listed

*******************************************************************************
### If you are re-using the CA certificate from your last shim binary, you will need to add the hashes of the previous GRUB2 binaries exposed to the CVEs mentioned earlier to vendor_dbx in shim. Please describe your strategy.
This ensures that your new shim+GRUB2 can no longer chainload those older GRUB2 binaries with issues.

If this is your first application or you're using a new CA certificate, please say so here.
*******************************************************************************
We rely on SBAT. Every GRUB signed with the current certificate has an SBAT section

*******************************************************************************
### Is the Dockerfile in your repository the recipe for reproducing the building of your shim binary?
A reviewer should always be able to run `docker build .` to get the exact binary you attached in your application.

Hint: Prefer using *frozen* packages for your toolchain, since an update to GCC, binutils, gnu-efi may result in building a shim binary with a different checksum.

If your shim binaries can't be reproduced using the provided Dockerfile, please explain why that's the case, what the differences would be and what build environment (OS and toolchain) is being used to reproduce this build? In this case please write a detailed guide, how to setup this build environment from scratch.
*******************************************************************************
We use Ubuntu 24.04 on x86_64 as build environment for shim.

You can use the Dockerfile to verify the build.


*******************************************************************************
### Which files in this repo are the logs for your build?
This should include logs for creating the buildroots, applying patches, doing the build, creating the archives, etc.
*******************************************************************************
'build.x64.log' holds the complete build run, starting with cleanup of old
files, checkout, build and packaging the built file into a .cab file for x86_64.

'build.aa64.log' holds the complete build run, starting with cleanup of old
files, checkout, build and packaging the built file into a .cab file for arm64.

*******************************************************************************
### What changes were made in the distro's secure boot chain since your SHIM was last signed?
For example, signing new kernel's variants, UKI, systemd-boot, new certs, new CA, etc..

Skip this, if this is your first application for having shim signed.
*******************************************************************************
Last accepted review:
https://github.com/rhboot/shim-review/issues/367

Changes for Shim:
- Updated to shim 16.1

Changes for Grub:
- Changed base to fedora-42 and rebased our own patches on top of that branch
- Reapplied patchset



*******************************************************************************
### What is the SHA256 hash of your final shim binary?
*******************************************************************************
shim_mirayx64.efi: 501583ec5172af77e715d9f3348ce23ba970caab3b892334658676be29085860

shim_mirayaa64.efi: d8f2c2a4683fdafa4ea7f4d2515dcda7201ca51e676f53adfb6c3f2a9a9f1f6e

*******************************************************************************
### How do you manage and protect the keys used in your shim?
Describe the security strategy that is used for key protection. This can range from using hardware tokens like HSMs or Smartcards, air-gapped vaults, physical safes to other good practices.
*******************************************************************************
Private keys are stored in a hardware token provided by our EV Certificate Issuer. Access to the token is restricted.

*******************************************************************************
### Do you use EV certificates as embedded certificates in the shim?
A _yes_ or _no_ will do. There's no penalty for the latter.
*******************************************************************************
Yes, EV certificate issued by DigiCert.

*******************************************************************************
### Are you embedding a CA certificate in your shim?
A _yes_ or _no_ will do. There's no penalty for the latter. However,
if _yes_: does that certificate include the X509v3 Basic Constraints
to say that it is a CA? See the [docs](./docs/) for more guidance
about this.
*******************************************************************************
no

*******************************************************************************
### Do you add a vendor-specific SBAT entry to the SBAT section in each binary that supports SBAT metadata ( GRUB2, fwupd, fwupdate, systemd-boot, systemd-stub, shim + all child shim binaries )?
### Please provide the exact SBAT entries for all binaries you are booting directly through shim.
Hint: The history of SBAT and more information on how it works can be found [here](https://github.com/rhboot/shim/blob/main/SBAT.md). That document is large, so for just some examples check out [SBAT.example.md](https://github.com/rhboot/shim/blob/main/SBAT.example.md)

If you are using a downstream implementation of GRUB2 (e.g. from Fedora or Debian), make sure you have their SBAT entries preserved and that you **append** your own (don't replace theirs) to simplify revocation.

**Remember to post the entries of all the binaries. Apart from your bootloader, you may also be shipping e.g. a firmware updater, which will also have these.**

Hint: run `objcopy --only-section .sbat -O binary YOUR_EFI_BINARY /dev/stdout` to get these entries. Paste them here. Preferably surround each listing with three backticks (\`\`\`), so they render well.
*******************************************************************************
Shim:
sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
shim,4,UEFI shim,shim,1,https://github.com/rhboot/shim
shim.miray,1,Miray Software,shim,miray-16.1,https://www.miray-software.com

Grub:
sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
grub,4,Free Software Foundation,grub,2.12,https://www.gnu.org/software/grub/
grub.miray,1,Miray Software,grub2,sysload_2.9.1,https://github.com/MiraySoftware/grub2

Symobi:
sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
symobi,1,Miray Software GbR,Symobi,1.9.3,https://www.miray-software.com/
symobi.miray,1,Miray Software AG,Symobi,1.9.3,https://www.miray-software.com/

*******************************************************************************
### If shim is loading GRUB2 bootloader, which modules are built into your signed GRUB2 image?
Skip this, if you're not using GRUB2.

Hint: this is about those modules that are in the binary itself, not the `.mod` files in your filesystem.
*******************************************************************************
```
archelp
bitmap
bitmap_scale
boot
bufio
chain
configfile
crypto
cryptodisk
datetime
disk
efi_gop
efinet
exfat
extcmd
fat
font
fshelp
gcry_crc
gfxmenu
gfxterm
gzio
hexdump
iso9660
linux
loadenv
ls
memdisk
minicmd
mmap
net
normal
ntfs
part_gpt
part_msdos
png
priority_queue
probe
procfs
relocator
search
search_fs_file
search_fs_uuid
search_label
smbios
tar
terminal
terminfo
test
tftp
trig
true
video
video_colors
video_fb
videoinfo
xzio

acpi
cpuid
efi_uga
elf
multiboot
multiboot2
random

gcry_crc
fdt

boothelper
boothelper_net
lzmaio
miray
miray_boottime
miray_gfx
miray_memobj
miray_proc_videoinfo
zzio
```

*******************************************************************************
### If you are using systemd-boot on arm64 or riscv, is the fix for [unverified Devicetree Blob loading](https://github.com/systemd/systemd/security/advisories/GHSA-6m6p-rjcq-334c) included?
*******************************************************************************
Not used

*******************************************************************************
### What is the origin and full version number of your bootloader (GRUB2 or systemd-boot or other)?
*******************************************************************************

sysload_2.9.1
Based on GRUB2 from fedora-42 branch from July 28, 2025.

Additional Patches on top of that:
- Secureboot adjustments to use upstream grub lockdown checks instead of secureboot checks
- Update to lzma code and custom lzma decompression filter
- custom menu code

Removed patches since last review
- Ntfs OOB fixes from grub main (CVE-2023-4692, CVE-2023-4693, non-cve fixes)
  => Patches are already included upstream
- Patches to support multiboot2 on arm

The source tree is available from
https://github.com/MiraySoftware/grub2/tree/sysload_2_9


*******************************************************************************
### If your shim launches any other components apart from your bootloader, please provide further details on what is launched.
Hint: The most common case here will be a firmware updater like fwupd.
*******************************************************************************

Shim is only used to launch the GRUB2 based bootloader.

*******************************************************************************
### If your GRUB2 or systemd-boot launches any other binaries that are not the Linux kernel in SecureBoot mode, please provide further details on what is launched and how it enforces Secureboot lockdown.
Skip this, if you're not using GRUB2 or systemd-boot.
*******************************************************************************

We launch our own microkernel operating system Symobi through the multiboot or multiboot2 protocol.

* Symobi:
  - Symobi is a microkernel operating system with a minimal kernel.
    Hardware drivers are loaded as separate processes from a core file system.
    The kernel validates the core file system against a SHA2 hash which
    is embedded in the signed kernel.
    Only drivers stored in that core file system are allowed to access hardware.
  - MMIO, I/O space and DMA access is only allowed for drivers in the core file system.
  - Symobi does NOT support changing or writing to ACPI data.
  - Manual hardware configuration is NOT supported.
    All hardware configuration is done through PCI and ACPI information
  - Launching other kernels is NOT supported.
  - Access to kernel memory is restricted to the kernel itself.
  - Access to MSRs (Model specific register) is restricted to the kernel.
  - Symobi does NOT support swap files or hibernation.
  - IOMMU is used if available.
  - When started through Multiboot:
    - EFI Bootservices are disabled by GRUB before the operating system is started
  - When started through Chainloader / EFI entry point
    - EFI Bootservices are disabled by kernel early in kernel init code
    - NX support is enabled / used

> Side by side comparison against Coverage section of
> https://man7.org/linux/man-pages/man7/kernel_lockdown.7.html
>
> The whole section is in blockquotes
> Information about Symobi is added like this
> > parts are taken from the Coverage section are quoted separately
>
> Overview:
> The Symobi OS microkernel (Sphere) does not load any external components into kernel memory.
> In order to start the rest of the system, it needs to start user mode code (basic drivers
> and services), which is located in the "core file system". It is located in one blob/file,
> which is secured by SHA256 hash. This hash is embedded in the signed kernel image (both are
> built in the same process). The kernel will then validate the core file system with this hash
> before accessing it, therefore maintaining the chain of trust.
>
> Access to kernel memory (direct and indirect) is restricted to the microkernel only. All
> drivers run as user space processes, hence with zero access to kernel memory. Direct access
> to hardware resources other than memory (register space) is restricted to drivers loaded
> from the (verified) core file system.
>
> The above mechanisms are always in effect, independent from whether SecureBoot is active or not.
>
>
> > When lockdown is in effect, a number of features are disabled or
> > have their use restricted.  This includes special device files
> > and kernel services that allow direct access of the kernel image:
> >
> >        /dev/mem
> >        /dev/kmem
> >        /dev/kcore
> >        /dev/ioports
> >        BPF
> >        kprobes
> >
> > and the ability to directly configure and control devices, so as
> > to prevent the use of a device to access or modify a kernel
> > image:
>
> Special device files or other interfaces to access kernel memory are not provided.
> IO port access is only granted for drivers from the core file system.
>
> > * The use of module parameters that directly specify hardware
> >   parameters to drivers through the kernel command line or when
> >   loading a module.
>
> Directly specifying hardware parameters is not supported for any driver.
> Hardware drivers are configured through PCI or ACPI information or through
> fixed information stored in the core file system.
>
> > * The use of direct PCI BAR access.
>
> Direct PCI BAR access is only allowed for hardware drivers in the core file system.
>
> > * The use of the ioperm and iopl instructions on x86.
>
> ioperm and iopl functions are not available in Symobi.
>
> > * The use of the KD*IO console ioctls.
>
> KD*IO console ioctls or similar functionality is not available in Symobi.
>
> > * The use of the TIOCSSERIAL serial ioctl.
>
> Serial port configuration is not supported .
>
> > * The alteration of MSR registers on x86.
>
> Access to MSRs is restricted to the kernel.
>
> > * The replacement of the PCMCIA CIS.
>
> replacement of the PCMCIA CIS is not supported by Symobi.
>
> > * The overriding of ACPI tables.
>
> overriding of ACPI tables is not supported by Symobi.
>
> > * The use of ACPI error injection.
>
> ACPI error injection is not supported by Symobi.
>
> > * The specification of the ACPI RDSP address.
>
> specification of the ACPI RDSP address is not supported in Symobi.
>
> > * The use of ACPI custom methods.
>
> Custom ACPI methods are not supported by Symobi.
>
> > Certain facilities are restricted:
> >
> > * Only validly signed modules may be loaded (waived if the module
> >   file being loaded is vouched for by IMA appraisal).
>
> Kernel modules as in Linux are not supported in Symobi.
> Hardware access is only allowed for drivers in the core file system.
>
> > * Only validly signed binaries may be kexec'd (waived if the
>     binary image file to be executed is vouched for by IMA
>     appraisal).
>
> Kexec (or similar functionality) is not supported by Symobi.
>
> > * Unencrypted hibernation/suspend to swap are disallowed as the
> >   kernel image is saved to a medium that can then be accessed.
>
> Hibernation is not supported by Symobi.
>
> > * Use of debugfs is not permitted as this allows a whole range of
> >   actions including direct configuration of, access to and
> >   driving of hardware.
>
> debugfs is not supported in Symobi.
> Some hardware drivers can output current configuration information, but
> configuration or custom commands are not supported.
>
> > * IMA requires the addition of the "secure_boot" rules to the
> >   policy, whether or not they are specified on the command line,
> >   for both the built-in and custom policies in secure boot
> >   lockdown mode.
>
> We currently automatically inject a boot parameter through the MultiBoot
> or EFI chain loader command if SecureBoot is active and grub is locked down.
> This forces the use of an IOMMU and usage of NX.
> All other restrictions are always active, even if SecureBoot is not enabled.

*******************************************************************************
### How do the launched components prevent execution of unauthenticated code?
Summarize in one or two sentences, how your secure bootchain works on higher level.
*******************************************************************************

Loaded code is validated through shim.
Linux and Symobi are validated through upstream shim_lock.
Other grub loader modules are blocked while SecureBoot is active.

*******************************************************************************
### Does your shim load any loaders that support loading unsigned kernels (e.g. certain GRUB2 configurations)?
*******************************************************************************

No, we use SHIM only to load GRUB2 with shim_lock module and SecureBoot patches from rhboot.
Linux kexec is disabled
Symobi does not support loading other kernels

*******************************************************************************
### What kernel are you using? Which patches and configuration does it include to enforce Secure Boot?
*******************************************************************************

* Linux: Version 6.12.40 with additional lockdown patches from Debian.
  - Automatic lockdown if booted in SecureBoot
  - Linux option to start other kernels (kexec) is DISABLED
  - Linux option CONFIG_KGDB is disabled
  - Applied patches are
    * features/all/lockdown/efi-add-an-efi_secure_boot-flag-to-indicate-secure-b.patch
    * features/all/lockdown/efi-lock-down-the-kernel-if-booted-in-secure-boot-mo.patch
    * features/all/lockdown/mtd-disable-slram-and-phram-when-locked-down.patch
    * features/all/lockdown/arm64-add-kernel-config-option-to-lock-down-when.patch
    * features/all/db-mok-keyring/0003-MODSIGN-checking-the-blacklisted-hash-before-loading-a-kernel-module.patch
    * features/all/db-mok-keyring/KEYS-Make-use-of-platform-keyring-for-module-signature.patch
    * patches/features/all/db-mok-keyring/trust-machine-keyring-by-default.patch
    The patches are currently available through
    https://salsa.debian.org/kernel-team/linux/-/tree/debian/latest/
    commit hash 8c0d869c5aed75b15dc1d593e14d0c1a00560b8c

*******************************************************************************
### What contributions have you made to help us review the applications of other applicants?
The reviewing process is meant to be a peer-review effort and the best way to have your application reviewed faster is to help with reviewing others. We are in most cases volunteers working on this venue in our free time, rather than being employed and paid to review the applications during our business hours. 

A reasonable timeframe of waiting for a review can reach 2-3 months. Helping us is the best way to shorten this period. The more help we get, the faster and the smoother things will go.

For newcomers, the applications labeled as [*easy to review*](https://github.com/rhboot/shim-review/issues?q=is%3Aopen+is%3Aissue+label%3A%22easy+to+review%22) are recommended to start the contribution process.
*******************************************************************************
overall 2

*******************************************************************************
### Add any additional information you think we may need to validate this shim signing application.
*******************************************************************************

