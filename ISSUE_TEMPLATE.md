Confirm the following are included in your repo, checking each box:

 - [X] completed README.md file with the necessary information
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/README.md
 - [X] shim.efi to be signed
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/shim_mirayx64.efi
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/shim_mirayaa64.efi
 - [X] public portion of your certificate(s) embedded in shim (the file passed to VENDOR_CERT_FILE)
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/MiraySoftwareAG2023.DER.cer
 - [X] binaries, for which hashes are added to vendor_db ( if you use vendor_db and have hashes allow-listed )
 Not used
 - [x] any extra patches to shim via your own git tree or as files
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/shim-patches
 - [X] any extra patches to grub via your own git tree or as files
 https://github.com/MiraySoftware/grub2/tree/sysload_2_8
 - [X] build logs
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/build.x64.log
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/build.aa64.log
 - [X] a Dockerfile to reproduce the build of the provided shim EFI binaries
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109/Dockerfile

*******************************************************************************
### What is the link to your tag in a repo cloned from rhboot/shim-review?
*******************************************************************************
`https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20231109`

*******************************************************************************
### What is the SHA256 hash of your final SHIM binary?
*******************************************************************************

shim_mirayx64.efi: 53120c5a0fac9274b8fac1ef445358f51b007edc9829d4ab3eac260c8f887de4

shim_mirayaa64.efi: a75cb5e1b8974bffe00c881ad545d2950c63f6de27ee2d58c9913b31c24520e3


*******************************************************************************
### What is the link to your previous shim review request (if any, otherwise N/A)?
*******************************************************************************
https://github.com/rhboot/shim-review/issues/247
