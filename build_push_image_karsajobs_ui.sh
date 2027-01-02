#!/bin/bash
# Script untuk build dan push Docker image frontend Karsa Jobs UI ke GitHub Packages (GHCR)
# Sebelum menjalankan script, pastikan environment variable CR_PAT (GitHub Personal Access Token dengan scope write:packages) sudah di-set:
# export CR_PAT=<github_personal_access_token_anda>

# 1. Membuat (build) Docker image dari berkas Dockerfile dengan nama image untuk GitHub Packages (ghcr.io/dzikrimustaqim/karsajobs-ui:latest)
docker build -t ghcr.io/dzikrimustaqim/karsajobs-ui:latest .

# 2. Login ke GitHub Packages (ghcr.io) menggunakan username GitHub dan token yang disimpan pada environment variable CR_PAT
echo "$CR_PAT" | docker login ghcr.io -u dzikrimustaqim --password-stdin

# 3. Mengunggah (push) Docker image frontend Karsa Jobs UI ke GitHub Packages (ghcr.io)
docker push ghcr.io/dzikrimustaqim/karsajobs-ui:latest
