Confirm the following are included in your repo, checking each box:

 - [X] completed README.md file with the necessary information
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/README.md
 - [X] shim.efi to be signed
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/shim_mirayx64.efi
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/shim_mirayaa64.efi
 - [X] public portion of your certificate(s) embedded in shim (the file passed to VENDOR_CERT_FILE)
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/MiraySoftwareAG2023.DER.cer
 - [X] binaries, for which hashes are added to vendor_db ( if you use vendor_db and have hashes allow-listed )
 Not used
 - [x] any extra patches to shim via your own git tree or as files
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/shim-patches
 - [X] any extra patches to grub via your own git tree or as files
 https://github.com/MiraySoftware/grub2/tree/sysload_2_8
 - [X] build logs
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/build.x64.log
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/build.aa64.log
 - [X] a Dockerfile to reproduce the build of the provided shim EFI binaries
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110/Dockerfile

*******************************************************************************
### What is the link to your tag in a repo cloned from rhboot/shim-review?
*******************************************************************************
`https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20240110`

*******************************************************************************
### What is the SHA256 hash of your final SHIM binary?
*******************************************************************************

shim_mirayx64.efi: 9618b067b7b43621f5121394bd3cdebfdde9123317c91dafb003420bedbfc1c4

shim_mirayaa64.efi: e9e5843dd4d339fcf797d70f76a05833e7ff7286d980c1ca86d43979d38591ff


*******************************************************************************
### What is the link to your previous shim review request (if any, otherwise N/A)?
*******************************************************************************
Last request, superseeded by this request:
https://github.com/rhboot/shim-review/issues/351

Last accepted:
https://github.com/rhboot/shim-review/issues/247


