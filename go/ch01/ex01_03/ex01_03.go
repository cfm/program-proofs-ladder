// +gobra
// ##(--overflow)
package ex01_03

const INT_MIN = -1 << 63
const INT_MAX = 1<<63 - 1

// @ requires INT_MIN <= x * 3 && x * 3 <= INT_MAX
// @ ensures r == 3 * x
func Triple(x int) (r int) {
	var y = 2 * x
	r = x + y
	return r
}

func Caller() (t int) {
	t = Triple(18)
	// @ assert t < 100;
	return t
}
