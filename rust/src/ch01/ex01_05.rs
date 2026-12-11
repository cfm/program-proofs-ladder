#[hax_lib::requires(
    x <= u32::MAX / 3 &&
    x % 10 == 0
)]
#[hax_lib::ensures(|res| res == 3 * x)]
pub fn triple(x: u32) -> u32 {
    let y = x / 2;
    6 * y
}
