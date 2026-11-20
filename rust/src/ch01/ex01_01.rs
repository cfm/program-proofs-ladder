#[hax_lib::requires(x <= u32::MAX / 3)]
pub fn triple(x: u32) -> u32 {
    let y = 2 * x;
    let r = x + y;
    assert!(r == 3 * x);
    r
}
