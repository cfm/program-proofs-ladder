// +gobra
// ##(--overflow)
package ex01_05

const INT_MIN = -1 << 63
const INT_MAX = 1<<63 - 1

// @ requires INT_MIN <= x * 3 && x * 3 <= INT_MAX
// @ requires x % 10 == 0
// @ ensures r == 3 * x
func Triple(x int) (r int) {
	y := x / 2
	// @ assert x == 2 * y
	return 6 * y
}
