// +gobra
package ex01_03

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
