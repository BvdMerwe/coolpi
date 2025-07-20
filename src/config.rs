use anyhow::Result;
use serde_derive::Deserialize;
use std::fs;

#[derive(PartialEq, Debug, Deserialize)]
pub struct Config {
    pub gpio: GpioConfig,
    pub temperature: TemperatureConfig,
    pub fan: FanConfig,
    pub api: ApiConfig,
}

#[derive(PartialEq, Debug, Deserialize)]
pub struct GpioConfig {
    pub fan_pin: u8,
    pub temp_sensor_pin: u8,
}

#[derive(PartialEq, Debug, Deserialize)]
pub struct TemperatureConfig {
    pub enable_temp_control: bool,
    pub temp_threshold_low: f32,
    pub temp_threshold_high: f32,
    pub check_interval_seconds: u16,
}

#[derive(PartialEq, Debug, Deserialize)]
pub struct FanConfig {
    pub min_speed: u8,
    pub max_speed: u8,
    pub default_speed: u8,
}

#[derive(PartialEq, Debug, Deserialize)]
pub struct ApiConfig {
    pub host: String,
    pub port: u16,
}

impl Config {
    pub fn from_file(path: &str) -> Result<Config> {
        let config_contents = fs::read_to_string(path)?;
        let config = toml::from_str(&config_contents)?;

        Ok(config)
    }
}
