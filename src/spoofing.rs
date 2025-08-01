use uuid::Uuid;
use rand::seq::SliceRandom;
use chrono::Utc;

pub fn dynamic_subdomain(domain: &str) -> String {
    format!("{}.track.{}", Uuid::new_v4(), domain)
}

pub fn generate_dynamic_x_headers() -> Vec<(String, String)> {
    let x_headers = vec![
        ("X-Priority", vec!["1 (Highest)", "3 (Normal)", "5 (Lowest)"]),
        ("X-Mailer", vec!["Mozilla Thunderbird", "Outlook", "Apple Mail"]),
        ("X-Originating-IP", vec!["203.0.113.45", "198.51.100.23", "192.0.2.12"]),
    ];

    x_headers
        .iter()
        .map(|(k, v)| {
            let value = v.choose(&mut rand::thread_rng()).unwrap();
            (k.to_string(), value.to_string())
        })
        .collect()
}

pub fn generate_dynamic_message_id(domain: &str) -> String {
    format!("<{}.{}@{}>", Utc::now().timestamp(), Uuid::new_v4(), domain)
}

