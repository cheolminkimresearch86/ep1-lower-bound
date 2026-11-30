module

public import W10RGrid20Trees

@[expose] public section
set_option maxRecDepth 65536
set_option maxHeartbeats 10000000
open W10RGridReflection
namespace W10DualFixedPoint.Grid20
theorem chunk_169 : checkThrough (fun j => margin 400 20 200000000000 (169+j) atomsTree knotsTree centersTree) 7 = true := by decide +kernel
end W10DualFixedPoint.Grid20
