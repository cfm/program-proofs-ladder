// +gobra
package ex01_05

// @ requires x % 10 == 0
// @ ensures r == 3 * x
func Triple(x int) (r int) {
	y := x / 2
	return 6 * y
}
