mod utils;
mod api;
mod email_validator;
mod dns;
mod cloudflare_kv;

use dotenv::dotenv;
use tracing::info;
use uuid::Uuid;
use lettre::{Message, AsyncSmtpTransport, Tokio1Executor, AsyncTransport, message::Mailbox};
use crate::email_validator::debouncer;
use crate::cloudflare_kv::save_subdomain;

#[tokio::main]
async fn main() {
    dotenv().ok();
    utils::logger::init();

    info!("🚀 Optimus démarré avec succès!");

    // Exemple : liste d'emails à valider immédiatement
    let emails = vec![
        "test@gmail.com".into(),
        "invalide@fake.com".into(),
        "valid@yahoo.com".into(),
    ];

    // Validation intelligente (Debouncer Rust + ChatGPT + DNS MX)
    let emails_valides = debouncer(emails).await;
    info!("✅ Emails validés : {:?}", emails_valides);

    // Génération dynamique du sous-domaine pour rotation
    let sous_domaine = Uuid::new_v4().simple().to_string();
    let domaine_complet = format!("{}.promedia-group.com", sous_domaine);

    // Sauvegarde immédiate du sous-domaine via Cloudflare KV
    if save_subdomain(&domaine_complet).await {
        info!("🌍 Sous-domaine sauvegardé : {}", domaine_complet);
    } else {
        info!("❌ Échec sauvegarde sous-domaine !");
    }

    // Envoi SMTP Direct (DNS MX)
    for destinataire in emails_valides {
        if let Some(mx_server) = dns::get_mx_server(&destinataire).await {
            let email = Message::builder()
                .from("sender@promedia-group.com".parse::<Mailbox>().unwrap())
                .to(destinataire.parse::<Mailbox>().unwrap())
                .subject("🚀 Test Optimus")
                .body(String::from("Mail envoyé immédiatement par Optimus."))
                .unwrap();

            let mailer = AsyncSmtpTransport::<Tokio1Executor>::builder_dangerous(&mx_server)
                .port(25)
                .build();

            match mailer.send(email).await {
                Ok(_) => info!("📧 Envoyé avec succès à {}", destinataire),
                Err(e) => info!("❌ Échec envoi à {}: {:?}", destinataire, e),
            }
        } else {
            info!("❌ Aucun MX pour {}", destinataire);
        }
    }
}

