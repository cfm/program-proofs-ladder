#[hax_lib::requires(x <= u32::MAX / 3)]
#[hax_lib::ensures(|r| r == 3 * x)]
pub fn Triple(x: u32) -> u32 {
    let y = 2 * x;
    let r = x + y;
    r
}
