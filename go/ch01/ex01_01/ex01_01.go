// +gobra
package ex01_01

func Triple(x int) (r int) {
	var y = 2 * x
	r = x + y
	// @ assert r == 3 * x
	return r
}
