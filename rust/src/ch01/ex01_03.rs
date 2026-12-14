#[hax_lib::requires(x <= u32::MAX / 3)]
#[hax_lib::ensures(|r| r == 3 * x)]
pub fn triple(x: u32) -> u32 {
    let y = 2 * x;
    x + y
}

#[hax_lib::ensures(|_| true)]
pub fn caller() {
    let t = triple(18);
    assert!(t < 100);
}
