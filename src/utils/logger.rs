use tracing_subscriber::fmt::Subscriber;

pub fn init() {
    Subscriber::builder()
        .with_max_level(tracing::Level::INFO)
        .init();
}
