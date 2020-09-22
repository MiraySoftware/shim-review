Confirm the following are included in your repo, checking each box:

 - [X] completed README.md file with the necessary information
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/README.md
 - [X] shim.efi to be signed
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/shim_mirayx64.efi
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/shim_mirayaa64.efi
 - [X] public portion of your certificate(s) embedded in shim (the file passed to VENDOR_CERT_FILE)
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/MiraySoftwareAG2020.DER.cer
 - [X] binaries, for which hashes are added to vendor_db ( if you use vendor_db and have hashes allow-listed )
 Not used
 - [X] any extra patches to shim via your own git tree or as files
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/shim-patches
 - [X] any extra patches to grub via your own git tree or as files
 https://github.com/MiraySoftware/grub2/tree/sysload_2_7
 - [X] build logs
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/build.x64.log
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/build.aa64.log
 - [ ] a Dockerfile to reproduce the build of the provided shim EFI binaries
 https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20220613/Dockerfile

-------------------------------------------------------------------------------
### What is the link to your tag in a repo cloned from rhboot/shim-review?
-------------------------------------------------------------------------------
`https://github.com/MiraySoftware/shim-review/tree/miraysoftware-shim-x64+aa64-20210610`

-------------------------------------------------------------------------------
### What is the SHA256 hash of your final SHIM binary?
-------------------------------------------------------------------------------

shim_mirayx64.efi: 5d60df8bd84f53cad8c783b128cd5ab25694bcc3c406e8821449e459c18609fe

shim_mirayaa64.efi: c37a25f1e95f7464df4e47d1bf2bc11c3e8b6a23102ede1eb6d0408c4a00f7a6
