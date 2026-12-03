// Tests issue #8444 https://github.com/odin-lang/Odin/issues/8444
// `type_is_sliceable` and `type_is_indexable` must report true for #soa types
package test_issue_8444

import "base:intrinsics"

E :: struct { x: int }

#assert(intrinsics.type_is_sliceable(#soa[4]E))
#assert(intrinsics.type_is_indexable(#soa[4]E))
#assert(intrinsics.type_is_sliceable(#soa[]E))
#assert(intrinsics.type_is_indexable(#soa[]E))
#assert(intrinsics.type_is_sliceable(#soa[dynamic]E))
#assert(intrinsics.type_is_indexable(#soa[dynamic]E))
#assert(intrinsics.type_is_sliceable(#soa[dynamic; 4]E))
#assert(intrinsics.type_is_indexable(#soa[dynamic; 4]E))

#assert(!intrinsics.type_is_sliceable(#soa^#soa[4]E))
#assert(!intrinsics.type_is_indexable(#soa^#soa[4]E))
#assert(!intrinsics.type_is_sliceable(E))
#assert(!intrinsics.type_is_indexable(E))
