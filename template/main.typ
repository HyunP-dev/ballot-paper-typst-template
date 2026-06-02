#import "@local/ballot-paper:0.1.0": *

#let members = (
  "요이사키 카나데",
  "아사히나 마후유",
  "시노노메 에나",
  "아키야마 미즈키",
)

#show: ballot.with(
  subject: "니고멤버최애투표", 
  names: members
)
