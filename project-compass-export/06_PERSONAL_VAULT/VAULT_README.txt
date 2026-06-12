=====================================================================
  PROJECT COMPASS — PERSONAL VAULT
  AES-256 Encrypted Document Storage
=====================================================================

---------------------------------------------------------------------
DISCLAIMER
---------------------------------------------------------------------
Encryption only protects data as well as the passphrase and handling
behind it. There is no backdoor and no recovery mechanism built into
this system — if a passphrase is lost or forgotten, the encrypted
contents are permanently unrecoverable.

This vault is provided "as is," with no warranty. You are responsible
for choosing a strong, memorable passphrase, storing it safely and
separately from the drive itself, and testing that encryption and
decryption both work on your target machines before relying on this
vault to hold anything you cannot afford to lose.

This directory stores encrypted personal documents.
Files with the .gpg extension are AES-256 encrypted.

NO PLAINTEXT SENSITIVE DATA IS STORED HERE.
If you find a plaintext file in this directory that contains
sensitive information, encrypt and shred it immediately using
the instructions below.

---------------------------------------------------------------------
CONTENTS
---------------------------------------------------------------------

  family/         Identification, family records, photos
  medical/        Medical history, prescriptions, vaccination records
  legal/          Wills, deeds, insurance policies, contracts
  credentials/    Passwords, PINs, account numbers

---------------------------------------------------------------------
SETUP (FIRST TIME)
---------------------------------------------------------------------

  bash 06_PERSONAL_VAULT/vault.sh init

This creates the directory structure and confirms GPG is available.

---------------------------------------------------------------------
BASIC USAGE
---------------------------------------------------------------------

  Encrypt a file:
    bash vault.sh encrypt myfile.pdf

  Decrypt a file:
    bash vault.sh decrypt myfile.pdf.gpg

  List encrypted files:
    bash vault.sh list

  Shred a plaintext file after encrypting:
    bash vault.sh shred myfile.pdf

---------------------------------------------------------------------
NOTES
---------------------------------------------------------------------

- GPG must be installed on the target machine (gpg or gpg2).
- On Windows: use GPG4Win (https://www.gpg4win.org).
- On macOS:   brew install gnupg, or use GPG Suite.
- On Linux:   apt install gnupg  /  dnf install gnupg2
- Passphrase is NEVER stored. Memorise it or store it separately
  from this drive — a locked note, printed paper in a safe, etc.

=====================================================================
