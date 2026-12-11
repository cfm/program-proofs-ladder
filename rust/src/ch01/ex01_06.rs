#[hax_lib::ensures(|res| res <= x && res <= y)]
pub fn min(x: u32, y: u32) -> u32 {
    if x == 0 || y == 0 {
        0
    } else if x < y {
        x - 1
    } else {
        y - 1
    }
}
