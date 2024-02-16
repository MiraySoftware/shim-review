Confirm the following are included in your repo, checking each box:

 - [X] completed README.md file with the necessary information
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/README.md
 - [X] shim.efi to be signed
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/shim_mirayx64.efi
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/shim_mirayaa64.efi
 - [X] public portion of your certificate(s) embedded in shim (the file passed to VENDOR_CERT_FILE)
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/MiraySoftwareAG2023.DER.cer
 - [X] binaries, for which hashes are added to vendor_db ( if you use vendor_db and have hashes allow-listed )
 Not used
 - [x] any extra patches to shim via your own git tree or as files
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/shim-patches
 - [X] any extra patches to grub via your own git tree or as files
 https://github.com/MiraySoftware/grub2/tree/sysload_2_8
 - [X] build logs
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/build.x64.log
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/build.aa64.log
 - [X] a Dockerfile to reproduce the build of the provided shim EFI binaries
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216/Dockerfile

*******************************************************************************
### What is the link to your tag in a repo cloned from rhboot/shim-review?
*******************************************************************************
`https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240216`

*******************************************************************************
### What is the SHA256 hash of your final SHIM binary?
*******************************************************************************

shim_mirayx64.efi: f380dc1d382483c3229305c1fec4b57395edf04f515c439445aa09cc9b3feb94

shim_mirayaa64.efi: 3bab2c22c4c658be2fe63b528485b1f19c256d23e5585b3154e403db2e8683ef


*******************************************************************************
### What is the link to your previous shim review request (if any, otherwise N/A)?
*******************************************************************************

Resubmit for 15.7 because of missing patch file:
https://github.com/rhboot/shim-review/issues/355

Request for 15.7:
https://github.com/rhboot/shim-review/issues/351

Last accepted:
https://github.com/rhboot/shim-review/issues/247


