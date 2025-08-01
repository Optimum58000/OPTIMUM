#!/bin/bash

# Crée immédiatement toute la structure nécessaire
mkdir -p src/api src/utils

# Crée immédiatement tous les fichiers manquants
touch src/api/mod.rs
touch src/api/chatgpt.rs
touch src/email_validator.rs
touch src/dns.rs
touch src/cloudflare_kv.rs
touch src/utils/mod.rs
touch src/utils/config.rs
touch src/utils/logger.rs

echo "✅ Structure Optimus créée avec succès !"

