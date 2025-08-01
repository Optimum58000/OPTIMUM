#!/bin/bash

# 🚀 Script professionnel d'installation immédiate OPTIMUS 2.0

echo "✅ Création des dossiers professionnels..."
mkdir -p ~/optimus/{config,templates,assets,src}

echo "✅ Création configuration SMTP claire et intuitive..."
cat <<EOF > ~/optimus/config/smtp.json
{
  "smtp_host": "smtp.gmail.com",
  "smtp_port": 587,
  "username": "ntihemuka1980@gmail.com",
  "password": "yknq xduv smsq cejw",
  "from": "ntihemuka1980@gmail.com",
  "to": "lumiere58000@gmail.com"
}
EOF

echo "✅ Génération immédiate email HTML avancé (avec image & lien)..."
cat <<EOF > ~/optimus/templates/email.html
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Email Test OPTIMUS</title>
</head>
<body style="font-family:sans-serif;">
  <h1 style="color:#3498db;">Bienvenue chez OPTIMUS 🚀</h1>
  <p>Email HTML avancé avec image et lien :</p>
  <img src="https://ton_domaine.com/assets/image.jpg" width="500" alt="Image Optimus">
  <br>
  <a href="https://ton_domaine.com/offre-speciale" style="color:#fff;background:#27ae60;padding:10px;text-decoration:none;border-radius:5px;">
    Voir l'offre spéciale
  </a>
</body>
</html>
EOF

echo "✅ Génération immédiate Cargo.toml professionnel..."
cat <<EOF > ~/optimus/Cargo.toml
[package]
name = "optimus"
version = "0.1.0"
edition = "2021"

[dependencies]
tokio = { version = "1", features = ["full"] }
lettre = { version = "0.11.18", default-features = false, features = ["smtp-transport", "builder", "tokio1", "tokio1-native-tls"] }
rand = "0.9"
serde = { version = "1", features = ["derive"] }
serde_json = "1"
tracing = "0.1"
tracing-subscriber = "0.3"
dotenv = "0.15"
uuid = { version = "1", features = ["v4"] }
regex = "1"
base64 = "0.22"
sha2 = "0.10"
blake3 = "1"
rayon = "1"
prometheus = "0.13"
EOF

echo "✅ Génération immédiate src/main.rs professionnel..."
cat <<EOF > ~/optimus/src/main.rs
use lettre::{AsyncSmtpTransport, AsyncTransport, Message, Tokio1Executor};
use lettre::transport::smtp::authentication::Credentials;
use lettre::message::{header, SinglePart};
use serde::Deserialize;
use tokio::fs;

#[derive(Deserialize)]
struct SmtpConfig {
    smtp_host: String,
    smtp_port: u16,
    username: String,
    password: String,
    from: String,
    to: String
}

#[tokio::main]
async fn main() {
    let config: SmtpConfig = serde_json::from_str(&fs::read_to_string("config/smtp.json").await.unwrap()).unwrap();
    let creds = Credentials::new(config.username, config.password);

    let mailer = AsyncSmtpTransport::<Tokio1Executor>::starttls_relay(&config.smtp_host)
        .unwrap()
        .port(config.smtp_port)
        .credentials(creds)
        .build();

    let html_content = fs::read_to_string("templates/email.html").await.unwrap();

    let email_html = Message::builder()
        .from(config.from.parse().unwrap())
        .to(config.to.parse().unwrap())
        .subject("🚀 Test OPTIMUS - Email HTML avancé")
        .singlepart(
            SinglePart::builder()
                .header(header::ContentType::TEXT_HTML)
                .body(html_content)
        )
        .unwrap();

    match mailer.send(email_html).await {
        Ok(_) => println!("✅ Email HTML avancé envoyé avec succès !"),
        Err(e) => eprintln!("❌ Erreur Email HTML avancé : {:?}", e),
    }
}
EOF

echo "🚀 Installation complète terminée en quelques secondes !"

