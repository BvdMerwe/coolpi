mod config;

use config::Config;

fn main() {
    let config: Config = Config::from_file("../config.toml").unwrap();
}
