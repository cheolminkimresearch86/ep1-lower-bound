module

public import W10RMargin20Chunk001
public import W10RMargin20Chunk009
public import W10RMargin20Chunk017
public import W10RMargin20Chunk025
public import W10RMargin20Chunk033
public import W10RMargin20Chunk041
public import W10RMargin20Chunk049
public import W10RMargin20Chunk057
public import W10RMargin20Chunk065
public import W10RMargin20Chunk073
public import W10RMargin20Chunk081
public import W10RMargin20Chunk089
public import W10RMargin20Chunk097
public import W10RMargin20Chunk105
public import W10RMargin20Chunk113
public import W10RMargin20Chunk121
public import W10RMargin20Chunk129
public import W10RMargin20Chunk137
public import W10RMargin20Chunk145
public import W10RMargin20Chunk153
public import W10RMargin20Chunk161
public import W10RMargin20Chunk169
public import W10RMargin20Chunk177
public import W10RMargin20Chunk185
public import W10RMargin20Chunk193

@[expose] public section
set_option maxRecDepth 65536
set_option maxHeartbeats 10000000
open W10RGridReflection
namespace W10DualFixedPoint.Grid20
theorem margins_all (r : Nat) (hr : 0 < r) (hh : r ≤ 200) : finiteMargin 400 20 200000000000 atoms knots centers r = true := by
  rw [← margin_eq 400 20 200000000000 r (by decide) hh atomsTree knotsTree centersTree atoms knots centers atomsTree_eq knotsTree_eq centersTree_eq]
  by_cases h1 : r ≤ 8
  · have he : 1+(r-1) = r := by omega
    rw [← he]
    exact checked chunk_1 (r-1) (by omega)
  by_cases h9 : r ≤ 16
  · have he : 9+(r-9) = r := by omega
    rw [← he]
    exact checked chunk_9 (r-9) (by omega)
  by_cases h17 : r ≤ 24
  · have he : 17+(r-17) = r := by omega
    rw [← he]
    exact checked chunk_17 (r-17) (by omega)
  by_cases h25 : r ≤ 32
  · have he : 25+(r-25) = r := by omega
    rw [← he]
    exact checked chunk_25 (r-25) (by omega)
  by_cases h33 : r ≤ 40
  · have he : 33+(r-33) = r := by omega
    rw [← he]
    exact checked chunk_33 (r-33) (by omega)
  by_cases h41 : r ≤ 48
  · have he : 41+(r-41) = r := by omega
    rw [← he]
    exact checked chunk_41 (r-41) (by omega)
  by_cases h49 : r ≤ 56
  · have he : 49+(r-49) = r := by omega
    rw [← he]
    exact checked chunk_49 (r-49) (by omega)
  by_cases h57 : r ≤ 64
  · have he : 57+(r-57) = r := by omega
    rw [← he]
    exact checked chunk_57 (r-57) (by omega)
  by_cases h65 : r ≤ 72
  · have he : 65+(r-65) = r := by omega
    rw [← he]
    exact checked chunk_65 (r-65) (by omega)
  by_cases h73 : r ≤ 80
  · have he : 73+(r-73) = r := by omega
    rw [← he]
    exact checked chunk_73 (r-73) (by omega)
  by_cases h81 : r ≤ 88
  · have he : 81+(r-81) = r := by omega
    rw [← he]
    exact checked chunk_81 (r-81) (by omega)
  by_cases h89 : r ≤ 96
  · have he : 89+(r-89) = r := by omega
    rw [← he]
    exact checked chunk_89 (r-89) (by omega)
  by_cases h97 : r ≤ 104
  · have he : 97+(r-97) = r := by omega
    rw [← he]
    exact checked chunk_97 (r-97) (by omega)
  by_cases h105 : r ≤ 112
  · have he : 105+(r-105) = r := by omega
    rw [← he]
    exact checked chunk_105 (r-105) (by omega)
  by_cases h113 : r ≤ 120
  · have he : 113+(r-113) = r := by omega
    rw [← he]
    exact checked chunk_113 (r-113) (by omega)
  by_cases h121 : r ≤ 128
  · have he : 121+(r-121) = r := by omega
    rw [← he]
    exact checked chunk_121 (r-121) (by omega)
  by_cases h129 : r ≤ 136
  · have he : 129+(r-129) = r := by omega
    rw [← he]
    exact checked chunk_129 (r-129) (by omega)
  by_cases h137 : r ≤ 144
  · have he : 137+(r-137) = r := by omega
    rw [← he]
    exact checked chunk_137 (r-137) (by omega)
  by_cases h145 : r ≤ 152
  · have he : 145+(r-145) = r := by omega
    rw [← he]
    exact checked chunk_145 (r-145) (by omega)
  by_cases h153 : r ≤ 160
  · have he : 153+(r-153) = r := by omega
    rw [← he]
    exact checked chunk_153 (r-153) (by omega)
  by_cases h161 : r ≤ 168
  · have he : 161+(r-161) = r := by omega
    rw [← he]
    exact checked chunk_161 (r-161) (by omega)
  by_cases h169 : r ≤ 176
  · have he : 169+(r-169) = r := by omega
    rw [← he]
    exact checked chunk_169 (r-169) (by omega)
  by_cases h177 : r ≤ 184
  · have he : 177+(r-177) = r := by omega
    rw [← he]
    exact checked chunk_177 (r-177) (by omega)
  by_cases h185 : r ≤ 192
  · have he : 185+(r-185) = r := by omega
    rw [← he]
    exact checked chunk_185 (r-185) (by omega)
  by_cases h193 : r ≤ 200
  · have he : 193+(r-193) = r := by omega
    rw [← he]
    exact checked chunk_193 (r-193) (by omega)
  omega
end W10DualFixedPoint.Grid20
