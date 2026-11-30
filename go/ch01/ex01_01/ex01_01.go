// +gobra
package ex01_01

// @ ensures r == 3 * x
func Triple(x int) (r int) {
	var y = 2 * x
	r = x + y
	return r
}
