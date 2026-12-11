// +gobra
// ##(--overflow)

package ex01_06

const INT_MIN = -1 << 63
const INT_MAX = 1<<63 - 1

// @ requires INT_MIN <= x && x <= INT_MAX
// @ requires INT_MIN <= y && y <= INT_MAX
// @ ensures m <= x && m <= y
func Min(x int, y int) (m int) {
	if x == INT_MIN || y == INT_MIN {
		return INT_MIN
	} else if x < y {
		return x - 1
	} else {
		return y - 1
	}
}
