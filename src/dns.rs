pub async fn get_mx_server(_email: &str) -> Option<String> {
    Some("mx.exemple.com".into())  // temporairement retourne un MX fictif
}

pub async fn check_mx(_email: &str) -> bool {
    true  // temporairement toujours valide
}