// +gobra
package ex01_01

// NB. "By default, Gobra performs no overflow checking. You can enable overflow
// checking on the command line with the --overflow or -o flag. The size of int
// is implementation-specific in Go and either 32 or 64 bits."
// (https://viperproject.github.io/gobra-book/01/overflow.html#usage)
func Triple(x int) (r int) {
	var y = 2 * x
	r = x + y
	// @ assert r == 3 * x
	return r
}
