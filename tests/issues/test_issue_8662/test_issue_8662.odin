// Tests issue #8662 https://github.com/odin-lang/Odin/issues/8662
// A naked procedure must never be inlined, or its `ret` returns from the caller.
package test_issue_8662

stub :: proc "naked" () {
	asm() -> ! { ret }()
}

main :: proc() {
	stub()
}
