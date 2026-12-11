use std::cmp::max;

pub struct MaxSum {
    pub s: u32,
    pub m: u32,
}

#[hax_lib::requires(x as u64 + y as u64 <= u32::MAX as u64)]
#[hax_lib::ensures(|res|
    res.s == x + y &&
    // x >= y ==> m == x
    (x < y || res.m == x) &&
    // x < y ==> m == y
    (x >= y || res.m == y)
)]
pub fn max_sum(x: u32, y: u32) -> MaxSum {
    MaxSum {
        s: x + y,
        m: max(x, y),
    }
}
