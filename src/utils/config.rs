pub struct Config {
    pub chatgpt_api_key: String,
}

impl Config {
    pub fn load() -> Self {
        Self { chatgpt_api_key: "cle_test_temporaire".into() }
    }
}