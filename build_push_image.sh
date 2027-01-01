#!/bin/bash
# Script untuk build dan push Docker image item-app ke GitHub Packages (GHCR)
# Pastikan environment variable CR_PAT (GitHub Personal Access Token dengan scope write:packages) sudah di-set sebelum menjalankan script ini:
# export CR_PAT=<github_personal_access_token_anda>

# 1. Membuat Docker image dari Dockerfile pada direktori saat ini dengan nama item-app dan tag v1
docker build -t item-app:v1 .

# 2. Menampilkan daftar Docker image yang tersedia di lokal untuk memastikan item-app:v1 berhasil dibuat
docker images

# 3. Mengubah nama (re-tag) image lokal agar sesuai dengan format GitHub Container Registry (GitHub Packages)
docker tag item-app:v1 ghcr.io/dzikrimustaqim/item-app:v1

# 4. Login ke GitHub Packages (ghcr.io) melalui terminal menggunakan token yang disimpan pada environment variable CR_PAT
echo "$CR_PAT" | docker login ghcr.io -u dzikrimustaqim --password-stdin

# 5. Mengunggah (push) Docker image item-app:v1 ke GitHub Packages (ghcr.io)
docker push ghcr.io/dzikrimustaqim/item-app:v1
