// +gobra
// ##(--overflow)
package ex01_01

const INT_MIN = -1 << 63
const INT_MAX = 1<<63 - 1

// @ requires INT_MIN <= x * 3 && x * 3 <= INT_MAX
func Triple(x int) (r int) {
	var y = 2 * x
	r = x + y
	// @ assert r == 3 * x
	return r
}
