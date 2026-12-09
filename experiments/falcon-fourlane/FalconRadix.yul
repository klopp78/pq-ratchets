// SPDX-License-Identifier: CC0-1.0 OR MIT OR Apache-2.0
// Original four-lane rational NTT with q-multiple radix, klopp78/Codex.
// Range checks and padded norm prefix: pq-ratchets PR122/47.
// Rational-twiddle precedent: PR154; new four-lane digit recovery here.
object "FalconFourLane64" { code {
 if or(lt(calldatasize(),8196), xor(shr(224,calldataload(0)),0x71a98004)) { revert(0,0) }
 // Reject any of the 256 input words outside the field.
 let bad := 0
 bad := or(bad,or(or(or(gt(calldataload(4),12288), gt(calldataload(36),12288)), or(gt(calldataload(68),12288), gt(calldataload(100),12288))), or(or(gt(calldataload(132),12288), gt(calldataload(164),12288)), or(gt(calldataload(196),12288), gt(calldataload(228),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(260),12288), gt(calldataload(292),12288)), or(gt(calldataload(324),12288), gt(calldataload(356),12288))), or(or(gt(calldataload(388),12288), gt(calldataload(420),12288)), or(gt(calldataload(452),12288), gt(calldataload(484),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(516),12288), gt(calldataload(548),12288)), or(gt(calldataload(580),12288), gt(calldataload(612),12288))), or(or(gt(calldataload(644),12288), gt(calldataload(676),12288)), or(gt(calldataload(708),12288), gt(calldataload(740),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(772),12288), gt(calldataload(804),12288)), or(gt(calldataload(836),12288), gt(calldataload(868),12288))), or(or(gt(calldataload(900),12288), gt(calldataload(932),12288)), or(gt(calldataload(964),12288), gt(calldataload(996),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(1028),12288), gt(calldataload(1060),12288)), or(gt(calldataload(1092),12288), gt(calldataload(1124),12288))), or(or(gt(calldataload(1156),12288), gt(calldataload(1188),12288)), or(gt(calldataload(1220),12288), gt(calldataload(1252),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(1284),12288), gt(calldataload(1316),12288)), or(gt(calldataload(1348),12288), gt(calldataload(1380),12288))), or(or(gt(calldataload(1412),12288), gt(calldataload(1444),12288)), or(gt(calldataload(1476),12288), gt(calldataload(1508),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(1540),12288), gt(calldataload(1572),12288)), or(gt(calldataload(1604),12288), gt(calldataload(1636),12288))), or(or(gt(calldataload(1668),12288), gt(calldataload(1700),12288)), or(gt(calldataload(1732),12288), gt(calldataload(1764),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(1796),12288), gt(calldataload(1828),12288)), or(gt(calldataload(1860),12288), gt(calldataload(1892),12288))), or(or(gt(calldataload(1924),12288), gt(calldataload(1956),12288)), or(gt(calldataload(1988),12288), gt(calldataload(2020),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(2052),12288), gt(calldataload(2084),12288)), or(gt(calldataload(2116),12288), gt(calldataload(2148),12288))), or(or(gt(calldataload(2180),12288), gt(calldataload(2212),12288)), or(gt(calldataload(2244),12288), gt(calldataload(2276),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(2308),12288), gt(calldataload(2340),12288)), or(gt(calldataload(2372),12288), gt(calldataload(2404),12288))), or(or(gt(calldataload(2436),12288), gt(calldataload(2468),12288)), or(gt(calldataload(2500),12288), gt(calldataload(2532),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(2564),12288), gt(calldataload(2596),12288)), or(gt(calldataload(2628),12288), gt(calldataload(2660),12288))), or(or(gt(calldataload(2692),12288), gt(calldataload(2724),12288)), or(gt(calldataload(2756),12288), gt(calldataload(2788),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(2820),12288), gt(calldataload(2852),12288)), or(gt(calldataload(2884),12288), gt(calldataload(2916),12288))), or(or(gt(calldataload(2948),12288), gt(calldataload(2980),12288)), or(gt(calldataload(3012),12288), gt(calldataload(3044),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(3076),12288), gt(calldataload(3108),12288)), or(gt(calldataload(3140),12288), gt(calldataload(3172),12288))), or(or(gt(calldataload(3204),12288), gt(calldataload(3236),12288)), or(gt(calldataload(3268),12288), gt(calldataload(3300),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(3332),12288), gt(calldataload(3364),12288)), or(gt(calldataload(3396),12288), gt(calldataload(3428),12288))), or(or(gt(calldataload(3460),12288), gt(calldataload(3492),12288)), or(gt(calldataload(3524),12288), gt(calldataload(3556),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(3588),12288), gt(calldataload(3620),12288)), or(gt(calldataload(3652),12288), gt(calldataload(3684),12288))), or(or(gt(calldataload(3716),12288), gt(calldataload(3748),12288)), or(gt(calldataload(3780),12288), gt(calldataload(3812),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(3844),12288), gt(calldataload(3876),12288)), or(gt(calldataload(3908),12288), gt(calldataload(3940),12288))), or(or(gt(calldataload(3972),12288), gt(calldataload(4004),12288)), or(gt(calldataload(4036),12288), gt(calldataload(4068),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(4100),12288), gt(calldataload(4132),12288)), or(gt(calldataload(4164),12288), gt(calldataload(4196),12288))), or(or(gt(calldataload(4228),12288), gt(calldataload(4260),12288)), or(gt(calldataload(4292),12288), gt(calldataload(4324),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(4356),12288), gt(calldataload(4388),12288)), or(gt(calldataload(4420),12288), gt(calldataload(4452),12288))), or(or(gt(calldataload(4484),12288), gt(calldataload(4516),12288)), or(gt(calldataload(4548),12288), gt(calldataload(4580),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(4612),12288), gt(calldataload(4644),12288)), or(gt(calldataload(4676),12288), gt(calldataload(4708),12288))), or(or(gt(calldataload(4740),12288), gt(calldataload(4772),12288)), or(gt(calldataload(4804),12288), gt(calldataload(4836),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(4868),12288), gt(calldataload(4900),12288)), or(gt(calldataload(4932),12288), gt(calldataload(4964),12288))), or(or(gt(calldataload(4996),12288), gt(calldataload(5028),12288)), or(gt(calldataload(5060),12288), gt(calldataload(5092),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(5124),12288), gt(calldataload(5156),12288)), or(gt(calldataload(5188),12288), gt(calldataload(5220),12288))), or(or(gt(calldataload(5252),12288), gt(calldataload(5284),12288)), or(gt(calldataload(5316),12288), gt(calldataload(5348),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(5380),12288), gt(calldataload(5412),12288)), or(gt(calldataload(5444),12288), gt(calldataload(5476),12288))), or(or(gt(calldataload(5508),12288), gt(calldataload(5540),12288)), or(gt(calldataload(5572),12288), gt(calldataload(5604),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(5636),12288), gt(calldataload(5668),12288)), or(gt(calldataload(5700),12288), gt(calldataload(5732),12288))), or(or(gt(calldataload(5764),12288), gt(calldataload(5796),12288)), or(gt(calldataload(5828),12288), gt(calldataload(5860),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(5892),12288), gt(calldataload(5924),12288)), or(gt(calldataload(5956),12288), gt(calldataload(5988),12288))), or(or(gt(calldataload(6020),12288), gt(calldataload(6052),12288)), or(gt(calldataload(6084),12288), gt(calldataload(6116),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(6148),12288), gt(calldataload(6180),12288)), or(gt(calldataload(6212),12288), gt(calldataload(6244),12288))), or(or(gt(calldataload(6276),12288), gt(calldataload(6308),12288)), or(gt(calldataload(6340),12288), gt(calldataload(6372),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(6404),12288), gt(calldataload(6436),12288)), or(gt(calldataload(6468),12288), gt(calldataload(6500),12288))), or(or(gt(calldataload(6532),12288), gt(calldataload(6564),12288)), or(gt(calldataload(6596),12288), gt(calldataload(6628),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(6660),12288), gt(calldataload(6692),12288)), or(gt(calldataload(6724),12288), gt(calldataload(6756),12288))), or(or(gt(calldataload(6788),12288), gt(calldataload(6820),12288)), or(gt(calldataload(6852),12288), gt(calldataload(6884),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(6916),12288), gt(calldataload(6948),12288)), or(gt(calldataload(6980),12288), gt(calldataload(7012),12288))), or(or(gt(calldataload(7044),12288), gt(calldataload(7076),12288)), or(gt(calldataload(7108),12288), gt(calldataload(7140),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(7172),12288), gt(calldataload(7204),12288)), or(gt(calldataload(7236),12288), gt(calldataload(7268),12288))), or(or(gt(calldataload(7300),12288), gt(calldataload(7332),12288)), or(gt(calldataload(7364),12288), gt(calldataload(7396),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(7428),12288), gt(calldataload(7460),12288)), or(gt(calldataload(7492),12288), gt(calldataload(7524),12288))), or(or(gt(calldataload(7556),12288), gt(calldataload(7588),12288)), or(gt(calldataload(7620),12288), gt(calldataload(7652),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(7684),12288), gt(calldataload(7716),12288)), or(gt(calldataload(7748),12288), gt(calldataload(7780),12288))), or(or(gt(calldataload(7812),12288), gt(calldataload(7844),12288)), or(gt(calldataload(7876),12288), gt(calldataload(7908),12288)))))
 bad := or(bad,or(or(or(gt(calldataload(7940),12288), gt(calldataload(7972),12288)), or(gt(calldataload(8004),12288), gt(calldataload(8036),12288))), or(or(gt(calldataload(8068),12288), gt(calldataload(8100),12288)), or(gt(calldataload(8132),12288), gt(calldataload(8164),12288)))))
 if bad { revert(0,0) }
 // The pad is 10000 times the first norm outside the permitted range.
 let norm := 42543410000
 { let v := calldataload(4) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(36) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(68) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(100) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(132) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(164) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(196) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(228) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(260) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(292) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(324) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(356) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(388) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(420) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(452) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(484) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(516) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(548) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(580) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(612) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(644) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(676) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(708) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(740) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(772) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(804) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(836) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(868) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(900) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(932) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(964) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(996) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1028) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1060) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1092) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1124) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1156) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1188) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1220) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1252) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1284) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1316) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1348) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1380) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1412) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1444) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1476) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1508) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1540) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1572) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1604) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1636) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1668) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1700) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1732) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1764) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1796) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1828) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1860) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1892) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1924) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1956) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(1988) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2020) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2052) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2084) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2116) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2148) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2180) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2212) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2244) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2276) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2308) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2340) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2372) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2404) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2436) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2468) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2500) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2532) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2564) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2596) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2628) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2660) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2692) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2724) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2756) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2788) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2820) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2852) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2884) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2916) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2948) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(2980) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3012) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3044) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3076) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3108) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3140) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3172) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3204) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3236) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3268) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3300) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3332) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3364) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3396) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3428) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3460) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3492) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3524) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3556) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3588) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3620) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3652) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3684) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3716) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3748) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3780) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3812) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3844) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3876) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3908) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3940) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(3972) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(4004) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(4036) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 { let v := calldataload(4068) let m := add(v,mul(sub(12289,add(v,v)),div(add(v,6144),12289))) norm := add(norm,mul(m,m)) }
 mstore(2048,norm)
 mstore(0,add(add(sub(calldataload(4),calldataload(4100)),mul(55344735820756025344,sub(calldataload(36),calldataload(4132)))),add(mul(3063039783069275118274380818480770318336,calldataload(2052)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2084)))))
 mstore(32,add(add(sub(calldataload(68),calldataload(4164)),mul(55344735820756025344,sub(calldataload(100),calldataload(4196)))),add(mul(3063039783069275118274380818480770318336,calldataload(2116)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2148)))))
 mstore(64,add(add(sub(calldataload(132),calldataload(4228)),mul(55344735820756025344,sub(calldataload(164),calldataload(4260)))),add(mul(3063039783069275118274380818480770318336,calldataload(2180)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2212)))))
 mstore(96,add(add(sub(calldataload(196),calldataload(4292)),mul(55344735820756025344,sub(calldataload(228),calldataload(4324)))),add(mul(3063039783069275118274380818480770318336,calldataload(2244)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2276)))))
 mstore(128,add(add(sub(calldataload(260),calldataload(4356)),mul(55344735820756025344,sub(calldataload(292),calldataload(4388)))),add(mul(3063039783069275118274380818480770318336,calldataload(2308)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2340)))))
 mstore(160,add(add(sub(calldataload(324),calldataload(4420)),mul(55344735820756025344,sub(calldataload(356),calldataload(4452)))),add(mul(3063039783069275118274380818480770318336,calldataload(2372)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2404)))))
 mstore(192,add(add(sub(calldataload(388),calldataload(4484)),mul(55344735820756025344,sub(calldataload(420),calldataload(4516)))),add(mul(3063039783069275118274380818480770318336,calldataload(2436)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2468)))))
 mstore(224,add(add(sub(calldataload(452),calldataload(4548)),mul(55344735820756025344,sub(calldataload(484),calldataload(4580)))),add(mul(3063039783069275118274380818480770318336,calldataload(2500)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2532)))))
 mstore(256,add(add(sub(calldataload(516),calldataload(4612)),mul(55344735820756025344,sub(calldataload(548),calldataload(4644)))),add(mul(3063039783069275118274380818480770318336,calldataload(2564)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2596)))))
 mstore(288,add(add(sub(calldataload(580),calldataload(4676)),mul(55344735820756025344,sub(calldataload(612),calldataload(4708)))),add(mul(3063039783069275118274380818480770318336,calldataload(2628)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2660)))))
 mstore(320,add(add(sub(calldataload(644),calldataload(4740)),mul(55344735820756025344,sub(calldataload(676),calldataload(4772)))),add(mul(3063039783069275118274380818480770318336,calldataload(2692)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2724)))))
 mstore(352,add(add(sub(calldataload(708),calldataload(4804)),mul(55344735820756025344,sub(calldataload(740),calldataload(4836)))),add(mul(3063039783069275118274380818480770318336,calldataload(2756)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2788)))))
 mstore(384,add(add(sub(calldataload(772),calldataload(4868)),mul(55344735820756025344,sub(calldataload(804),calldataload(4900)))),add(mul(3063039783069275118274380818480770318336,calldataload(2820)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2852)))))
 mstore(416,add(add(sub(calldataload(836),calldataload(4932)),mul(55344735820756025344,sub(calldataload(868),calldataload(4964)))),add(mul(3063039783069275118274380818480770318336,calldataload(2884)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2916)))))
 mstore(448,add(add(sub(calldataload(900),calldataload(4996)),mul(55344735820756025344,sub(calldataload(932),calldataload(5028)))),add(mul(3063039783069275118274380818480770318336,calldataload(2948)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(2980)))))
 mstore(480,add(add(sub(calldataload(964),calldataload(5060)),mul(55344735820756025344,sub(calldataload(996),calldataload(5092)))),add(mul(3063039783069275118274380818480770318336,calldataload(3012)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3044)))))
 mstore(512,add(add(sub(calldataload(1028),calldataload(5124)),mul(55344735820756025344,sub(calldataload(1060),calldataload(5156)))),add(mul(3063039783069275118274380818480770318336,calldataload(3076)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3108)))))
 mstore(544,add(add(sub(calldataload(1092),calldataload(5188)),mul(55344735820756025344,sub(calldataload(1124),calldataload(5220)))),add(mul(3063039783069275118274380818480770318336,calldataload(3140)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3172)))))
 mstore(576,add(add(sub(calldataload(1156),calldataload(5252)),mul(55344735820756025344,sub(calldataload(1188),calldataload(5284)))),add(mul(3063039783069275118274380818480770318336,calldataload(3204)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3236)))))
 mstore(608,add(add(sub(calldataload(1220),calldataload(5316)),mul(55344735820756025344,sub(calldataload(1252),calldataload(5348)))),add(mul(3063039783069275118274380818480770318336,calldataload(3268)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3300)))))
 mstore(640,add(add(sub(calldataload(1284),calldataload(5380)),mul(55344735820756025344,sub(calldataload(1316),calldataload(5412)))),add(mul(3063039783069275118274380818480770318336,calldataload(3332)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3364)))))
 mstore(672,add(add(sub(calldataload(1348),calldataload(5444)),mul(55344735820756025344,sub(calldataload(1380),calldataload(5476)))),add(mul(3063039783069275118274380818480770318336,calldataload(3396)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3428)))))
 mstore(704,add(add(sub(calldataload(1412),calldataload(5508)),mul(55344735820756025344,sub(calldataload(1444),calldataload(5540)))),add(mul(3063039783069275118274380818480770318336,calldataload(3460)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3492)))))
 mstore(736,add(add(sub(calldataload(1476),calldataload(5572)),mul(55344735820756025344,sub(calldataload(1508),calldataload(5604)))),add(mul(3063039783069275118274380818480770318336,calldataload(3524)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3556)))))
 mstore(768,add(add(sub(calldataload(1540),calldataload(5636)),mul(55344735820756025344,sub(calldataload(1572),calldataload(5668)))),add(mul(3063039783069275118274380818480770318336,calldataload(3588)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3620)))))
 mstore(800,add(add(sub(calldataload(1604),calldataload(5700)),mul(55344735820756025344,sub(calldataload(1636),calldataload(5732)))),add(mul(3063039783069275118274380818480770318336,calldataload(3652)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3684)))))
 mstore(832,add(add(sub(calldataload(1668),calldataload(5764)),mul(55344735820756025344,sub(calldataload(1700),calldataload(5796)))),add(mul(3063039783069275118274380818480770318336,calldataload(3716)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3748)))))
 mstore(864,add(add(sub(calldataload(1732),calldataload(5828)),mul(55344735820756025344,sub(calldataload(1764),calldataload(5860)))),add(mul(3063039783069275118274380818480770318336,calldataload(3780)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3812)))))
 mstore(896,add(add(sub(calldataload(1796),calldataload(5892)),mul(55344735820756025344,sub(calldataload(1828),calldataload(5924)))),add(mul(3063039783069275118274380818480770318336,calldataload(3844)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3876)))))
 mstore(928,add(add(sub(calldataload(1860),calldataload(5956)),mul(55344735820756025344,sub(calldataload(1892),calldataload(5988)))),add(mul(3063039783069275118274380818480770318336,calldataload(3908)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(3940)))))
 mstore(960,add(add(sub(calldataload(1924),calldataload(6020)),mul(55344735820756025344,sub(calldataload(1956),calldataload(6052)))),add(mul(3063039783069275118274380818480770318336,calldataload(3972)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(4004)))))
 mstore(992,add(add(sub(calldataload(1988),calldataload(6084)),mul(55344735820756025344,sub(calldataload(2020),calldataload(6116)))),add(mul(3063039783069275118274380818480770318336,calldataload(4036)),mul(169523127602434875885475494770017636463082147932824963907584,calldataload(4068)))))
 { let u:=mul(mload(0),25) let v:=mul(mload(512),108) mstore(0,add(u,v)) mstore(512,sub(u,v)) }
 { let u:=mul(mload(32),25) let v:=mul(mload(544),108) mstore(32,add(u,v)) mstore(544,sub(u,v)) }
 { let u:=mul(mload(64),25) let v:=mul(mload(576),108) mstore(64,add(u,v)) mstore(576,sub(u,v)) }
 { let u:=mul(mload(96),25) let v:=mul(mload(608),108) mstore(96,add(u,v)) mstore(608,sub(u,v)) }
 { let u:=mul(mload(128),25) let v:=mul(mload(640),108) mstore(128,add(u,v)) mstore(640,sub(u,v)) }
 { let u:=mul(mload(160),25) let v:=mul(mload(672),108) mstore(160,add(u,v)) mstore(672,sub(u,v)) }
 { let u:=mul(mload(192),25) let v:=mul(mload(704),108) mstore(192,add(u,v)) mstore(704,sub(u,v)) }
 { let u:=mul(mload(224),25) let v:=mul(mload(736),108) mstore(224,add(u,v)) mstore(736,sub(u,v)) }
 { let u:=mul(mload(256),25) let v:=mul(mload(768),108) mstore(256,add(u,v)) mstore(768,sub(u,v)) }
 { let u:=mul(mload(288),25) let v:=mul(mload(800),108) mstore(288,add(u,v)) mstore(800,sub(u,v)) }
 { let u:=mul(mload(320),25) let v:=mul(mload(832),108) mstore(320,add(u,v)) mstore(832,sub(u,v)) }
 { let u:=mul(mload(352),25) let v:=mul(mload(864),108) mstore(352,add(u,v)) mstore(864,sub(u,v)) }
 { let u:=mul(mload(384),25) let v:=mul(mload(896),108) mstore(384,add(u,v)) mstore(896,sub(u,v)) }
 { let u:=mul(mload(416),25) let v:=mul(mload(928),108) mstore(416,add(u,v)) mstore(928,sub(u,v)) }
 { let u:=mul(mload(448),25) let v:=mul(mload(960),108) mstore(448,add(u,v)) mstore(960,sub(u,v)) }
 { let u:=mul(mload(480),25) let v:=mul(mload(992),108) mstore(480,add(u,v)) mstore(992,sub(u,v)) }
 { let u:=mul(mload(0),76) let v:=mul(mload(256),43) mstore(0,sub(u,v)) mstore(256,add(u,v)) }
 { let u:=mul(mload(32),76) let v:=mul(mload(288),43) mstore(32,sub(u,v)) mstore(288,add(u,v)) }
 { let u:=mul(mload(64),76) let v:=mul(mload(320),43) mstore(64,sub(u,v)) mstore(320,add(u,v)) }
 { let u:=mul(mload(96),76) let v:=mul(mload(352),43) mstore(96,sub(u,v)) mstore(352,add(u,v)) }
 { let u:=mul(mload(128),76) let v:=mul(mload(384),43) mstore(128,sub(u,v)) mstore(384,add(u,v)) }
 { let u:=mul(mload(160),76) let v:=mul(mload(416),43) mstore(160,sub(u,v)) mstore(416,add(u,v)) }
 { let u:=mul(mload(192),76) let v:=mul(mload(448),43) mstore(192,sub(u,v)) mstore(448,add(u,v)) }
 { let u:=mul(mload(224),76) let v:=mul(mload(480),43) mstore(224,sub(u,v)) mstore(480,add(u,v)) }
 { let u:=mul(mload(512),43) let v:=mul(mload(768),76) mstore(512,add(u,v)) mstore(768,sub(u,v)) }
 { let u:=mul(mload(544),43) let v:=mul(mload(800),76) mstore(544,add(u,v)) mstore(800,sub(u,v)) }
 { let u:=mul(mload(576),43) let v:=mul(mload(832),76) mstore(576,add(u,v)) mstore(832,sub(u,v)) }
 { let u:=mul(mload(608),43) let v:=mul(mload(864),76) mstore(608,add(u,v)) mstore(864,sub(u,v)) }
 { let u:=mul(mload(640),43) let v:=mul(mload(896),76) mstore(640,add(u,v)) mstore(896,sub(u,v)) }
 { let u:=mul(mload(672),43) let v:=mul(mload(928),76) mstore(672,add(u,v)) mstore(928,sub(u,v)) }
 { let u:=mul(mload(704),43) let v:=mul(mload(960),76) mstore(704,add(u,v)) mstore(960,sub(u,v)) }
 { let u:=mul(mload(736),43) let v:=mul(mload(992),76) mstore(736,add(u,v)) mstore(992,sub(u,v)) }
 { let u:=mul(mload(0),107) let v:=mul(mload(128),66) mstore(0,sub(u,v)) mstore(128,add(u,v)) }
 { let u:=mul(mload(32),107) let v:=mul(mload(160),66) mstore(32,sub(u,v)) mstore(160,add(u,v)) }
 { let u:=mul(mload(64),107) let v:=mul(mload(192),66) mstore(64,sub(u,v)) mstore(192,add(u,v)) }
 { let u:=mul(mload(96),107) let v:=mul(mload(224),66) mstore(96,sub(u,v)) mstore(224,add(u,v)) }
 { let u:=mul(mload(256),15) let v:=mul(mload(384),17) mstore(256,sub(u,v)) mstore(384,add(u,v)) }
 { let u:=mul(mload(288),15) let v:=mul(mload(416),17) mstore(288,sub(u,v)) mstore(416,add(u,v)) }
 { let u:=mul(mload(320),15) let v:=mul(mload(448),17) mstore(320,sub(u,v)) mstore(448,add(u,v)) }
 { let u:=mul(mload(352),15) let v:=mul(mload(480),17) mstore(352,sub(u,v)) mstore(480,add(u,v)) }
 { let u:=mul(mload(512),17) let v:=mul(mload(640),15) mstore(512,add(u,v)) mstore(640,sub(u,v)) }
 { let u:=mul(mload(544),17) let v:=mul(mload(672),15) mstore(544,add(u,v)) mstore(672,sub(u,v)) }
 { let u:=mul(mload(576),17) let v:=mul(mload(704),15) mstore(576,add(u,v)) mstore(704,sub(u,v)) }
 { let u:=mul(mload(608),17) let v:=mul(mload(736),15) mstore(608,add(u,v)) mstore(736,sub(u,v)) }
 { let u:=mul(mload(768),66) let v:=mul(mload(896),107) mstore(768,add(u,v)) mstore(896,sub(u,v)) }
 { let u:=mul(mload(800),66) let v:=mul(mload(928),107) mstore(800,add(u,v)) mstore(928,sub(u,v)) }
 { let u:=mul(mload(832),66) let v:=mul(mload(960),107) mstore(832,add(u,v)) mstore(960,sub(u,v)) }
 { let u:=mul(mload(864),66) let v:=mul(mload(992),107) mstore(864,add(u,v)) mstore(992,sub(u,v)) }
 { let u:=mul(mload(0),65) let v:=mul(mload(64),59) mstore(0,sub(u,v)) mstore(64,add(u,v)) }
 { let u:=mul(mload(32),65) let v:=mul(mload(96),59) mstore(32,sub(u,v)) mstore(96,add(u,v)) }
 { let u:=mul(mload(128),50) let v:=mul(mload(192),7) mstore(128,sub(u,v)) mstore(192,add(u,v)) }
 { let u:=mul(mload(160),50) let v:=mul(mload(224),7) mstore(160,sub(u,v)) mstore(224,add(u,v)) }
 { let u:=mul(mload(256),71) let v:=mul(mload(320),29) mstore(256,add(u,v)) mstore(320,sub(u,v)) }
 { let u:=mul(mload(288),71) let v:=mul(mload(352),29) mstore(288,add(u,v)) mstore(352,sub(u,v)) }
 { let u:=mul(mload(384),97) let v:=mul(mload(448),95) mstore(384,add(u,v)) mstore(448,sub(u,v)) }
 { let u:=mul(mload(416),97) let v:=mul(mload(480),95) mstore(416,add(u,v)) mstore(480,sub(u,v)) }
 { let u:=mul(mload(512),95) let v:=mul(mload(576),97) mstore(512,sub(u,v)) mstore(576,add(u,v)) }
 { let u:=mul(mload(544),95) let v:=mul(mload(608),97) mstore(544,sub(u,v)) mstore(608,add(u,v)) }
 { let u:=mul(mload(640),29) let v:=mul(mload(704),71) mstore(640,sub(u,v)) mstore(704,add(u,v)) }
 { let u:=mul(mload(672),29) let v:=mul(mload(736),71) mstore(672,sub(u,v)) mstore(736,add(u,v)) }
 { let u:=mul(mload(768),7) let v:=mul(mload(832),50) mstore(768,add(u,v)) mstore(832,sub(u,v)) }
 { let u:=mul(mload(800),7) let v:=mul(mload(864),50) mstore(800,add(u,v)) mstore(864,sub(u,v)) }
 { let u:=mul(mload(896),59) let v:=mul(mload(960),65) mstore(896,add(u,v)) mstore(960,sub(u,v)) }
 { let u:=mul(mload(928),59) let v:=mul(mload(992),65) mstore(928,add(u,v)) mstore(992,sub(u,v)) }
 { let u:=mul(mload(0),79) let v:=mul(mload(32),14) mstore(0,sub(u,v)) mstore(32,add(u,v)) }
 { let u:=mul(mload(64),91) let v:=mul(mload(96),51) mstore(64,sub(u,v)) mstore(96,add(u,v)) }
 { let u:=mul(mload(128),48) let v:=mul(mload(160),13) mstore(128,add(u,v)) mstore(160,sub(u,v)) }
 { let u:=mul(mload(192),17) let v:=mul(mload(224),103) mstore(192,sub(u,v)) mstore(224,add(u,v)) }
 { let u:=mul(mload(256),22) let v:=mul(mload(288),95) mstore(256,sub(u,v)) mstore(288,add(u,v)) }
 { let u:=mul(mload(320),97) let v:=mul(mload(352),22) mstore(320,sub(u,v)) mstore(352,add(u,v)) }
 { let u:=mul(mload(384),15) let v:=mul(mload(416),103) mstore(384,sub(u,v)) mstore(416,add(u,v)) }
 { let u:=mul(mload(448),91) let v:=mul(mload(480),45) mstore(448,sub(u,v)) mstore(480,add(u,v)) }
 { let u:=mul(mload(512),45) let v:=mul(mload(544),91) mstore(512,add(u,v)) mstore(544,sub(u,v)) }
 { let u:=mul(mload(576),103) let v:=mul(mload(608),15) mstore(576,add(u,v)) mstore(608,sub(u,v)) }
 { let u:=mul(mload(640),22) let v:=mul(mload(672),97) mstore(640,add(u,v)) mstore(672,sub(u,v)) }
 { let u:=mul(mload(704),95) let v:=mul(mload(736),22) mstore(704,add(u,v)) mstore(736,sub(u,v)) }
 { let u:=mul(mload(768),103) let v:=mul(mload(800),17) mstore(768,add(u,v)) mstore(800,sub(u,v)) }
 { let u:=mul(mload(832),13) let v:=mul(mload(864),48) mstore(832,sub(u,v)) mstore(864,add(u,v)) }
 { let u:=mul(mload(896),51) let v:=mul(mload(928),91) mstore(896,add(u,v)) mstore(928,sub(u,v)) }
 { let u:=mul(mload(960),14) let v:=mul(mload(992),79) mstore(960,add(u,v)) mstore(992,sub(u,v)) }
 let res := 0
 { let p:=add(mload(0),65780147003905969063770868779682572506712981022356380446841514899210599465) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,12149) let wd:=mul(d,12149) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6148)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6180)),12289)) }
 { let p:=add(mload(32),65780147003905969063770868779682572506712981022356380446841514899210599465) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,1853) let wd:=mul(d,1853) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6212)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6244)),12289)) }
 { let p:=add(mload(64),100438504026371692376508103004462441327400235886127220089253909045072184305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,726) let wd:=mul(d,726) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6276)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6308)),12289)) }
 { let p:=add(mload(96),100438504026371692376508103004462441327400235886127220089253909045072184305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,4611) let wd:=mul(d,4611) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6340)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6372)),12289)) }
 { let p:=add(mload(128),19833296145452808878764545264112815536562250619513372988047598696953347015) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,11112) let wd:=mul(d,11112) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6404)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6436)),12289)) }
 { let p:=add(mload(160),19833296145452808878764545264112815536562250619513372988047598696953347015) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,4255) let wd:=mul(d,4255) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6468)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6500)),12289)) }
 { let p:=add(mload(192),39016320284121707414106105286814378874938030426435909807901594995921831185) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,2768) let wd:=mul(d,2768) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6532)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6564)),12289)) }
 { let p:=add(mload(224),39016320284121707414106105286814378874938030426435909807901594995921831185) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,1635) let wd:=mul(d,1635) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6596)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6628)),12289)) }
 { let p:=add(mload(256),12344683024085087545030196367129490080562419946844541510059394019018147585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,2963) let wd:=mul(d,2963) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6660)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6692)),12289)) }
 { let p:=add(mload(288),12344683024085087545030196367129490080562419946844541510059394019018147585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,7393) let wd:=mul(d,7393) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6724)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6756)),12289)) }
 { let p:=add(mload(320),12555703246683409217336587378707870252005830799672243578380352934921059585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,2366) let wd:=mul(d,2366) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6788)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6820)),12289)) }
 { let p:=add(mload(352),12555703246683409217336587378707870252005830799672243578380352934921059585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,9238) let wd:=mul(d,9238) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6852)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6884)),12289)) }
 { let p:=add(mload(384),23904370818021148753974295981393155872232466464746060812681523432179666945) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,9198) let wd:=mul(d,9198) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6916)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(6948)),12289)) }
 { let p:=add(mload(416),23904370818021148753974295981393155872232466464746060812681523432179666945) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,12208) let wd:=mul(d,12208) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(6980)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7012)),12289)) }
 { let p:=add(mload(448),27550800264520147251428732661467565234774606001608752553267693498981986305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,11289) let wd:=mul(d,11289) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7044)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7076)),12289)) }
 { let p:=add(mload(480),27550800264520147251428732661467565234774606001608752553267693498981986305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,7969) let wd:=mul(d,7969) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7108)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7140)),12289)) }
 { let p:=add(mload(512),27550800264520147251428732661467565234774606001608752553267693498981986305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,8736) let wd:=mul(d,8736) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7172)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7204)),12289)) }
 { let p:=add(mload(544),27550800264520147251428732661467565234774606001608752553267693498981986305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,4805) let wd:=mul(d,4805) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7236)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7268)),12289)) }
 { let p:=add(mload(576),23904370818021148753974295981393155872232466464746060812681523432179666945) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,11227) let wd:=mul(d,11227) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7300)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7332)),12289)) }
 { let p:=add(mload(608),23904370818021148753974295981393155872232466464746060812681523432179666945) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,2294) let wd:=mul(d,2294) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7364)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7396)),12289)) }
 { let p:=add(mload(640),12555703246683409217336587378707870252005830799672243578380352934921059585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,9542) let wd:=mul(d,9542) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7428)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7460)),12289)) }
 { let p:=add(mload(672),12555703246683409217336587378707870252005830799672243578380352934921059585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,4846) let wd:=mul(d,4846) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7492)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7524)),12289)) }
 { let p:=add(mload(704),12344683024085087545030196367129490080562419946844541510059394019018147585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,9154) let wd:=mul(d,9154) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7556)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7588)),12289)) }
 { let p:=add(mload(736),12344683024085087545030196367129490080562419946844541510059394019018147585) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,8577) let wd:=mul(d,8577) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7620)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7652)),12289)) }
 { let p:=add(mload(768),39016320284121707414106105286814378874938030426435909807901594995921831185) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,9275) let wd:=mul(d,9275) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7684)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7716)),12289)) }
 { let p:=add(mload(800),39016320284121707414106105286814378874938030426435909807901594995921831185) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,3201) let wd:=mul(d,3201) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7748)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7780)),12289)) }
 { let p:=add(mload(832),19833296145452808878764545264112815536562250619513372988047598696953347015) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,7203) let wd:=mul(d,7203) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7812)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7844)),12289)) }
 { let p:=add(mload(864),19833296145452808878764545264112815536562250619513372988047598696953347015) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,10963) let wd:=mul(d,10963) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7876)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7908)),12289)) }
 { let p:=add(mload(896),100438504026371692376508103004462441327400235886127220089253909045072184305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,1170) let wd:=mul(d,1170) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(7940)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(7972)),12289)) }
 { let p:=add(mload(928),100438504026371692376508103004462441327400235886127220089253909045072184305) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,9970) let wd:=mul(d,9970) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(8004)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(8036)),12289)) }
 { let p:=add(mload(960),65780147003905969063770868779682572506712981022356380446841514899210599465) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,955) let wd:=mul(d,955) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(8068)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(8100)),12289)) }
 { let p:=add(mload(992),65780147003905969063770868779682572506712981022356380446841514899210599465) let a:=mod(p,12289) let b:=mod(div(p,55344735820756025344),12289) let c:=mod(div(p,3063039783069275118274380818480770318336),12289) let d:=mod(div(p,169523127602434875885475494770017636463082147932824963907584),12289) let wb:=mul(b,11499) let wd:=mul(d,11499) res:=add(res,addmod(add(a,wb),mul(add(c,wd),calldataload(8132)),12289)) res:=add(res,addmod(sub(add(a,151019521),wb),mul(sub(add(c,151019521),wd),calldataload(8164)),12289)) }
 mstore(0,eq(add(res,div(mload(2048),4254341)),10000))
 return(0,32)
} }
