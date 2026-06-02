#let ballot(subject: "", names: (), body) = {
  set page(
    width: 10cm,
    height: auto,
    margin: (x: 0.5cm, y: 1cm),
    background: context {
      rect(
        width: 100%,
        height: 100%,
        stroke: 0.5pt + black,
      )
    },
  )
  
  set text(font: "NanumMyeongjo")
  set text(weight: "bold")
  
  show heading.where(level: 1): it => [
    #set align(center)
    #set text(size: 20pt)
    #set block(above: 1.5cm, below: 1cm)
    #it
  ]
  set text(size: 16pt)
  [= #subject]
  table(
    columns: (1cm, 1fr, 1.5cm),
    rows: 1.5cm,
    align: center + horizon,
    row-gutter: 0.5cm,
    stroke: (x, y) => {
      if x == 2 {
        1pt
      } else {
        0.5pt
      }
    },
    ..names.enumerate().map(((index, value)) => (str(index + 1), value, "")).flatten(),
  )
  v(0.25cm)
  
  set text(size: 12pt)
  pad(left: 1cm, table(
    columns: 2.5cm,
    rows: (auto, 2cm),
    align: center + horizon,
    stroke: 0.5pt,
    [투표관리관],
    []
  ))
  
  body
}