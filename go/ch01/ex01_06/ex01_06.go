// +gobra
package ex01_06

// @ ensures m <= x && m <= y
func Min(x int, y int) (m int) {
	if x < y {
		return x - 1
	} else {
		return y - 1
	}
}
