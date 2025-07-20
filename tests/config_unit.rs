use coolpi::config::{ApiConfig, Config, FanConfig, GpioConfig, TemperatureConfig};

#[test]
fn config_loads_from_file() {
    let config = Config::from_file("config.example.toml").unwrap();

    assert_eq!(
        config.gpio,
        GpioConfig {
            fan_pin: 18,
            temp_sensor_pin: 4,
        }
    );

    assert_eq!(
        config.temperature,
        TemperatureConfig {
            enable_temp_control: true,
            temp_threshold_low: 50.0,
            temp_threshold_high: 70.0,
            check_interval_seconds: 5,
        }
    );

    assert_eq!(
        config.fan,
        FanConfig {
            default_speed: 50,
            max_speed: 100,
            min_speed: 30,
        }
    );

    assert_eq!(
        config.api,
        ApiConfig {
            host: "0.0.0.0".to_string(),
            port: 8080
        }
    );
}
