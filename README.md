This repo is for review of requests for signing shim.  To create a request for review:

- clone this repo
- edit the template below
- add the shim.efi to be signed
- add build logs
- add any additional binaries/certificates/SHA256 hashes that may be needed
- commit all of that
- tag it with a tag of the form "myorg-shim-arch-YYYYMMDD"
- push that to github
- file an issue at https://github.com/rhboot/shim-review/issues with a link to your tag
- approval is ready when the "accepted" label is added to your issue

Note that we really only have experience with using GRUB2 on Linux, so asking
us to endorse anything else for signing is going to require some convincing on
your part.

Here's the template:

-------------------------------------------------------------------------------
### What organization or people are asking to have this signed?
-------------------------------------------------------------------------------

We are the Miray Software AG, producers of microkernel OS "Symobi" and the
widely known Stand-Alone-Tools "HDClone" and "HDShredder" as well as other
hardware related tools, running without an installed operating system.
https://www.miray-software.com/

-------------------------------------------------------------------------------
### What product or service is this for?
-------------------------------------------------------------------------------

The product is a Self-Booting system (typically from a USB flash drive or a CD,
containing one of our Stand-Alone-Tools, based on either our own microkernel
OS "Symobi" or a Linux kernel with our application framework on top.
A similar version, which runs as a normal Windows application, also exists, but
isn’t actually considered to be "Stand-Alone", as it requires an existing
Windows installation and is limited in several aspects that require direct
hardware access.

We have used a Microsoft SecureBoot signed Shim since 2014 and the focus and
requirements of our products have not changed since then.

-------------------------------------------------------------------------------
### What's the justification that this really does need to be signed for the whole world to be able to boot it?
-------------------------------------------------------------------------------

We make software tools for Data Cloning, Backup/Recovery and Secure Deletion,
as well as other specialized tools for computer technicians, companies and
industrial use. Our tools are well known and used worldwide in more than 160
countries. Many of the tasks our software performs requires direct hardware 
acces and is usually not possible to perform under a Windows environment.
Especially restoring system backups, deployment of master images, data rescue
and forensic imaging requires our software to boot directly on SecureBoot systems.


-------------------------------------------------------------------------------
### Who is the primary contact for security updates, etc.?
-------------------------------------------------------------------------------
- Name: Alexander Roalter
- Position: Head of Development 
- Email address: <ar@miray.de>
- PGP key fingerprint: 3EE6 23F1 9DEC 8A00 0773 2ABC FC8B 2517 5C00 B621

(Key should be signed by the other security contacts, pushed to a keyserver
like keyserver.ubuntu.com, and preferably have signatures that are reasonably
well known in the Linux community.)

Key included as ar.asc in this submission and uploaded to keyserver.ubuntu.com

-------------------------------------------------------------------------------
### Who is the secondary contact for security updates, etc.?
-------------------------------------------------------------------------------
- Name: Thomas Frauendorfer
- Position: Shim, Grub & Linux Buildroot Development
- Email address: <tf@miray.de>
- PGP key fingerprint: 1D14 5EC6 E6FA 6A48 571F A8CE 8837 9A48 8016 CE28

(Key should be signed by the other security contacts, pushed to a keyserver
like keyserver.ubuntu.com, and preferably have signatures that are reasonably
well known in the Linux community.)

Key included as th.asc in this submission and uploaded to keyserver.ubuntu.com

-------------------------------------------------------------------------------
### Were these binaries created from the 15.6 shim release tar?
Please create your shim binaries starting with the 15.6 shim release tar file: https://github.com/rhboot/shim/releases/download/15.6/shim-15.6.tar.bz2

This matches https://github.com/rhboot/shim/releases/tag/15.6 and contains the appropriate gnu-efi source.

-------------------------------------------------------------------------------

Yes

-------------------------------------------------------------------------------
### URL for a repo that contains the exact code which was built to get this binary:
-------------------------------------------------------------------------------

https://github.com/rhboot/shim/tree/15.6

The applied patches are in subdirectory shim-patches of this submission

-------------------------------------------------------------------------------
### What patches are being applied and why:
-------------------------------------------------------------------------------

* 0001-Disable-Command-line-handling.patch

Command line handling caused probmems in earlier shim versions.
We already disabled the command line handling there so for now we keep doing that


* 0002-Don-t-try-to-load-fallback-or-mokmanager.patch

Remove code that tries to start fallback or MokManager as we neither ship nor use them

-------------------------------------------------------------------------------
### If shim is loading GRUB2 bootloader what exact implementation of Secureboot in GRUB2 do you have? (Either Upstream GRUB2 shim_lock verifier or Downstream RHEL/Fedora/Debian/Canonical-like implementation)
-------------------------------------------------------------------------------

We use upstream GRUB2 shim_lock verifier. 

-------------------------------------------------------------------------------
### If shim is loading GRUB2 bootloader and your previously released shim booted a version of grub affected by any of the CVEs in the July 2020 grub2 CVE list, the March 2021 grub2 CVE list, or the June 7th 2022 grub2 CVE list:
* CVE-2020-14372
* CVE-2020-25632
* CVE-2020-25647
* CVE-2020-27749
* CVE-2020-27779
* CVE-2021-20225
* CVE-2021-20233
* CVE-2020-10713
* CVE-2020-14308
* CVE-2020-14309
* CVE-2020-14310
* CVE-2020-14311
* CVE-2020-15705
* CVE-2021-3418 (if you are shipping the shim_lock module)

* CVE-2021-3695
* CVE-2021-3696
* CVE-2021-3697
* CVE-2022-28733
* CVE-2022-28734
* CVE-2022-28735
* CVE-2022-28736
* CVE-2022-28737

### Were old shims hashes provided to Microsoft for verification and to be added to future DBX updates?
### Does your new chain of trust disallow booting old GRUB2 builds affected by the CVEs?
-------------------------------------------------------------------------------

hashes for shims without SBAT support have been provided.

GRUB2 is only loaded directly by SHIM, which checks agains SBAT entries.
* GRUB2 chainloader module is disabled
* Linux kexec is disabled
* Symobi does not support loading other kernels.


-------------------------------------------------------------------------------
### If your boot chain of trust includes a Linux kernel:
### Is upstream commit [1957a85b0032a81e6482ca4aab883643b8dae06e "efi: Restrict efivar_ssdt_load when the kernel is locked down"](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1957a85b0032a81e6482ca4aab883643b8dae06e) applied?
### Is upstream commit [75b0cea7bf307f362057cc778efe89af4c615354 "ACPI: configfs: Disallow loading ACPI tables when locked down"](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=75b0cea7bf307f362057cc778efe89af4c615354) applied?
### Is upstream commit [eadb2f47a3ced5c64b23b90fd2a3463f63726066 "lockdown: also lock down previous kgdb use"](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=eadb2f47a3ced5c64b23b90fd2a3463f63726066) applied?

-------------------------------------------------------------------------------

Yes

We use linux lts kernel 5.15.46

1957a85b0032a81e6482ca4aab883643b8dae06e is included since upstream Linux version 5.4.0
75b0cea7bf307f362057cc778efe89af4c615354 in included since upstream Linux versions 5.7.7 and 5.8.0
eadb2f47a3ced5c64b23b90fd2a3463f63726066 was merged in upstream Linux version 5.15.42

We have not signed any Linux kernels with kgdb support, so our older Linux kernels are also not affected by eadb2f47a3ced5c64b23b90fd2a3463f63726066

-------------------------------------------------------------------------------
### If you use vendor_db functionality of providing multiple certificates and/or hashes please briefly describe your certificate setup.
### If there are allow-listed hashes please provide exact binaries for which hashes are created via file sharing service, available in public with anonymous access for verification.
-------------------------------------------------------------------------------

Not used, no binaries allow-listed

-------------------------------------------------------------------------------
### If you are re-using a previously used (CA) certificate, you will need to add the hashes of the previous GRUB2 binaries exposed to the CVEs to vendor_dbx in shim in order to prevent GRUB2 from being able to chainload those older GRUB2 binaries. If you are changing to a new (CA) certificate, this does not apply.
### Please describe your strategy.
-------------------------------------------------------------------------------

We disable the chainloader module when secure boot is active.
So GRUB2 cannot chainload older versions.

-------------------------------------------------------------------------------
### What OS and toolchain must we use to reproduce this build?  Include where to find it, etc.  We're going to try to reproduce your build as closely as possible to verify that it's really a build of the source tree you tell us it is, so these need to be fairly thorough. At the very least include the specific versions of gcc, binutils, and gnu-efi which were used, and where to find those binaries.
### If the shim binaries can't be reproduced using the provided Dockerfile, please explain why that's the case and what the differences would be.
-------------------------------------------------------------------------------

We use Ubuntu 22.04 on x86_64 as build environment for shim.

You can use the Dockerfile to verify the build.


-------------------------------------------------------------------------------
### Which files in this repo are the logs for your build?
This should include logs for creating the buildroots, applying patches, doing the build, creating the archives, etc.

-------------------------------------------------------------------------------

'build.x64.log' holds the complete build run, starting with cleanup of old
files, checkout, build and packaging the built file into a .cab file for x86_64.

'build.aa64.log' holds the complete build run, starting with cleanup of old
files, checkout, build and packaging the built file into a .cab file for arm64.

-------------------------------------------------------------------------------
### What changes were made since your SHIM was last signed?
-------------------------------------------------------------------------------

Last accepted review:
https://github.com/rhboot/shim-review/issues/180

Updated to shim 15.6

Additional shim for arm64

Adjusted patch to remove command line handling to new code
Added new patch to remove code to load fallback or mokmanager

New GPG key for Alexander Roalter

-------------------------------------------------------------------------------
### What is the SHA256 hash of your final SHIM binary?
-------------------------------------------------------------------------------

shim_mirayx64.efi: 5d60df8bd84f53cad8c783b128cd5ab25694bcc3c406e8821449e459c18609fe

shim_mirayaa64.efi: c37a25f1e95f7464df4e47d1bf2bc11c3e8b6a23102ede1eb6d0408c4a00f7a6

-------------------------------------------------------------------------------
### How do you manage and protect the keys used in your SHIM?
-------------------------------------------------------------------------------

Keys are stored in a hardware token. Access to the token is restricted.

-------------------------------------------------------------------------------
### Do you use EV certificates as embedded certificates in the SHIM?
-------------------------------------------------------------------------------

Yes, EV certificate issued by DigiCert.

-------------------------------------------------------------------------------
### Do you add a vendor-specific SBAT entry to the SBAT section in each binary that supports SBAT metadata ( grub2, fwupd, fwupdate, shim + all child shim binaries )?
### Please provide exact SBAT entries for all SBAT binaries you are booting or planning to boot directly through shim.
### Where your code is only slightly modified from an upstream vendor's, please also preserve their SBAT entries to simplify revocation.
-------------------------------------------------------------------------------

Shim:
sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
shim,2,UEFI shim,shim,1,https://github.com/rhboot/shim
shim.miray,2,Miray Software,shim,miray-15.6,https://www.miray-software.com

Grub:
sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
grub,2,Free Software Foundation,grub,2.06,https://www.gnu.org/software/grub/
grub.miray,2,Miray Software,grub2,sysload_$(VERSION),https://github.com/MiraySoftware/grub2


-------------------------------------------------------------------------------
### Which modules are built into your signed grub image?
-------------------------------------------------------------------------------

```
acpi
archelp
bitmap
bitmap_scale
boot
bufio
configfile
cpuid
crypto
datetime
disk
efi_gop
efi_uga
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
multiboot
multiboot2
net
normal
ntfs
part_gpt
part_msdos
png
priority_queue
probe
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

boothelper
boothelper_net
lzmaio
miray
miray_boottime
miray_gfx
miray_module2_videoinfo
miray_module_videoinfo
zzio
```

-------------------------------------------------------------------------------
### What is the origin and full version number of your bootloader (GRUB or other)?
-------------------------------------------------------------------------------

sysload_2.7.0 
Based on GRUB 2.06

Patches include 
- EFI net patches from fedora
- Secureboot patches for linux from fedora
- Secureboot adjustments to use upstream grub lockdown checks instead of secureboot checks
- Update to lzma code and custom lzma decompression filter
- Multiboot protocol adjustments and allowing it in secureboot
- custom menu code
- Patches to support multiboot on arm

The source tree is available from
https://github.com/MiraySoftware/grub2/tree/sysload_2_7


-------------------------------------------------------------------------------
### If your SHIM launches any other components, please provide further details on what is launched.
-------------------------------------------------------------------------------

Shim is only used to launch the GRUB based bootloader.
GRUB launches Linux kernel and Symobi kernel.

-------------------------------------------------------------------------------
### If your GRUB2 launches any other binaries that are not the Linux kernel in SecureBoot mode, please provide further details on what is launched and how it enforces Secureboot lockdown.
-------------------------------------------------------------------------------

We launch our own microkernel operating system Symobi through the multiboot or multiboot2 protocol.

* Symobi:
  - Symobi is a microkernel operating system wiht a minimal kernel.
    Hardware drivers are loaded as separate processes from a core file system.
    The kernel validates the core file system against a SHA2 hash which
    is embedded in the signed kernel.
    Only drivers stored in that core file system are allowed to access hardware.
  - MMIO, I/O space and DMA access is only allowed for drivers in the core file system.
  - Symobi does NOT support changing or writing to ACPI data.
  - Manual hardware configuration is NOT supported.
    All hardware configuration is done through PCI and ACPI information
  - EFI Bootservices are disabled by GRUB before the operating system is started
  - Launching other kernels is NOT supported.
  - Access to kernel memory is restricted to the kernel itself.
  - Access to MSRs (Model specific register) is restricted to the kernel.
  - Symobi does NOT support swap files or hibernation.
  - IOMMU is used if available.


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
> We currently automatically inject a boot parameter through the multiboot
> command if SecureBoot is active and grub is locked down.
> This forces the use of an IOMMU.
> All other restrictions are always active, even if SecureBoot is not enabled.

-------------------------------------------------------------------------------
### How do the launched components prevent execution of unauthenticated code?
-------------------------------------------------------------------------------

Loaded code is validated through shim.
Linux and Symobi are validated through upstream shim_lock.
Other grub loader modules are blocked while SecureBoot is active.

-------------------------------------------------------------------------------
### Does your SHIM load any loaders that support loading unsigned kernels (e.g. GRUB)?
-------------------------------------------------------------------------------

No, we use SHIM only to load GRUB2 with shim_lock module and SecureBoot patches from rhboot.
GRUB2 Chainloader module is disabled
Linux kexec is disabled
Symobi does not support loading other kernels

-------------------------------------------------------------------------------
### What kernel are you using? Which patches does it includes to enforce Secure Boot?
-------------------------------------------------------------------------------

* Linux: Version 5.15.46 with additional lockdown patches from Debian.
  - Automatic lockdown if booted in SecureBoot
  - Linux option to start other kernels (kexec) is DISABLED
  - Linux option CONFIG_KGDB is disabled
  - Applied patches are
    * features/all/lockdown/efi-add-an-efi_secure_boot-flag-to-indicate-secure-b.patch
    * features/all/lockdown/efi-lock-down-the-kernel-if-booted-in-secure-boot-mo.patch
    * features/all/lockdown/mtd-disable-slram-and-phram-when-locked-down.patch
    * features/all/lockdown/arm64-add-kernel-config-option-to-lock-down-when.patch
    The patches are currently available through
    https://salsa.debian.org/kernel-team/linux/tree/master/
    commit hash 20fd32da6e7e0ddc31f3af13de8d112d54e67d57


-------------------------------------------------------------------------------
### Add any additional information you think we may need to validate this shim.
-------------------------------------------------------------------------------

Submission ID 	14165325071249366
