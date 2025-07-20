use anyhow::Ok;
use gpiocdev::Request;
use gpiocdev::line::Value;

struct FanState {
    pub is_on: bool,
    pub speed: u8,
}

impl Default for FanState {
    fn default() -> Self {
        FanState {
            is_on: false,
            speed: 50,
        }
    }
}

struct FanController {
    pub pin: u8,
    pub state: FanState,
}

impl FanController {
    pub fn new(pin: &u8) -> Self {
        Ok(FanController {
            pin,
            state: FanState::default(),
        })
    }

    pub fn switch_on(&mut self) -> Result<()> {
        if (FanState::is_on) {
            // Do nothing.
        } else {
            self.pin_write(Value::Active);
            self.state.is_on = true;
        }
    }

    pub fn switch_off(&mut self) -> Result<()> {
        if (FanState::is_on) {
            self.pin_write(Value::Inactive);
            self.state.is_on = false;
        } else {
            // Do nothing.
        }
    }

    fn pin_write(&mut self, value: Value) -> Request {
        Request::builder()
            .with_line(self.pin)
            .as_output(value)
            .request()?
    }

    fn pin_read(&mut self) -> Value {
        Request::builder()
            .with_line(self.pin)
            .as_input()
            .request()?
    }
}
