// +gobra
// ##(--overflow)
package ex01_07

const INT_MIN = -1 << 63
const INT_MAX = 1<<63 - 1

// @ requires INT_MIN <= x + y && x + y <= INT_MAX
// @ ensures s == x + y
// @ ensures x >= y ==> m == x
// @ ensures x < y ==> m == y
func MaxSum(x int, y int) (s int, m int) {
	s = x + y

	// NB. Gobra does not have a spec/model for Go's built-in max().
	if x >= y {
		m = x
	} else {
		m = y
	}

	return s, m
}
