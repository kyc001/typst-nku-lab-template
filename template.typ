#import "imports.typ": *

#let Songti = ("Times New Roman", "SimSun", "Songti SC", "Songti TC")
#let Heiti = ("Times New Roman", "SimHei", "Heiti SC", "Heiti TC")
#let Mono = ("Consolas", "SF Mono", "SimSun", "Songti SC")

#let indent() = {
  box(width: 2em)
}

#let info_key(body) = {
  rect(width: 100%, inset: 2pt, stroke: none, text(font: Songti, size: 16pt, body))
}

#let info_value(body) = {
  rect(
    width: 100%,
    inset: 2pt,
    stroke: (bottom: 1pt + black),
    text(font: Songti, size: 16pt, bottom-edge: "descender")[ #body ],
  )
}

#let project(
  course: "COURSE",
  lab_name: "LAB NAME",
  stu_name: "NAME",
  stu_num: "1234567",
  major: "MAJOR",
  department: "DEPARTMENT",
  date: (2077, 1, 1),
  show_content_figure: false,
  watermark: "",
  body,
) = {
  set page("a4")

  // 封面
  align(center)[
    #v(-2em)
    #image("./img/NKU-name.png", width: 60%)
    #set text(
      size: 26pt,
      font: Songti,
      weight: "bold",
    )

    // 课程名
    #text(size: 25pt, font: Songti)[
      _#course _课程实验报告
    ]
    #v(1em)

    // 报告名
    #text(size: 22pt, font: Songti)[
      _#lab_name _
    ]
    #image("./img/NKU-logo.png", width: 40%)
    #v(0.5em)

    // 个人信息
    #grid(
      columns: (70pt, 160pt),
      rows: (40pt, 40pt),
      gutter: 3pt,
      info_key("学院"),
      info_value(department),
      info_key("专业"),
      info_value(major),
      info_key("姓名"),
      info_value(stu_name),
      info_key("学号"),
      info_value(stu_num),
    )
    #v(1pt)

    // 日期
    #text(font: Songti, size: 14pt)[
      #date.at(0) 年 #date.at(1) 月 #date.at(2) 日
    ]
  ]
  pagebreak()

  // 目录
  show outline.entry.where(level: 1): it => {
    v(10pt, weak: true)
    strong(it)
  }
  show outline.entry: it => {
    set text(
      font: Songti,
      size: 11.5pt,
    )
    it
  }
  outline(
    title: text(font: Songti, size: 16pt)[目录],
    indent: auto,
    depth: 2,
  )
  if show_content_figure {
    text(font: Songti, size: 10pt)[
      #i-figured.outline(title: [图表])
    ]
  }
  pagebreak()

  // 页眉页脚设置
  show: chic.with(
    chic-header(
      left-side: text(size: 9.5pt, font: Songti, fill: luma(38%))[
        #course -- #lab_name
      ],
      right-side: text(size: 9.5pt, font: Songti, fill: luma(38%))[
        #context {
          let titles = query(heading.where(level: 1)).filter(it =>
            it.numbering != none and it.location().page() <= here().page()
          )
          if titles.len() > 0 { titles.last().body }
        }
      ],
      side-width: (50%, 0%, 48%),
    ),
    chic-footer(
      center-side: text(size: 10.5pt, font: Songti)[
        #chic-page-number()
      ],
    ),
    chic-separator(on: "header", stroke(thickness: 0.55pt, paint: luma(55%))),
    chic-separator(on: "footer", stroke(dash: "loosely-dashed", paint: gray)),
    chic-offset(40%),
    chic-height(2cm),
  )

  // 正文基础设置
  show: thmbox-init()
  set heading(numbering: "1.1")
  set figure(supplement: [图], gap: 7pt)

  set text(
    font: Songti,
    size: 11.5pt,
    lang: "zh",
    top-edge: "ascender",
    bottom-edge: "descender",
  )
  set par(
    justify: true,
    leading: 0.56em,
    spacing: 0.96em,
    first-line-indent: (amount: 2em, all: true),
  )
  set list(spacing: 0.72em)
  set enum(spacing: 0.72em)

  show heading: i-figured.reset-counters.with(level: 1)

  // 标题样式（防孤立标题，一级标题采用低饱和靛青灰左边框块）
  show heading: it => if it.level == 1 {
    block(
      width: 100%,
      sticky: true,
      fill: rgb("#EEF2F5"),
      stroke: (left: 2.5pt + rgb("#3F5D73")),
      inset: (x: 9pt, y: 6.5pt),
      above: 11pt,
      below: 7pt,
    )[
      #set par(first-line-indent: 0pt)
      #set text(font: Songti, size: 15pt, weight: "bold", fill: rgb("#233B4D"))
      #if it.numbering != none {
        counter(heading).display()
        h(0.65em)
      }
      #it.body
    ]
  } else if it.level == 2 {
    block(width: 100%, sticky: true, above: 8pt, below: 5pt)[
      #set par(first-line-indent: 0pt)
      #set text(font: Songti, size: 12.5pt, weight: "bold", fill: rgb("#3F5D73"))
      #if it.numbering != none {
        counter(heading).display()
        h(0.6em)
      }
      #it.body
    ]
  } else {
    block(width: 100%, sticky: true, above: 6pt, below: 4pt)[
      #set par(first-line-indent: 0pt)
      #set text(font: Songti, size: 11.5pt, weight: "bold", fill: rgb("#233B4D"))
      #if it.numbering != none {
        counter(heading).display()
        h(0.5em)
      }
      #it.body
    ]
  }

  show figure.where(kind: image): i-figured.show-figure.with(level: 1)
  show figure.where(kind: table): i-figured.show-figure.with(level: 1)
  show math.equation: i-figured.show-equation.with(numbering: "(1)", level: 0, only-labeled: true)

  show link: it => {
    set text(fill: rgb("#233B4D"))
    it
  }
  show figure.caption: it => {
    set par(first-line-indent: 0pt)
    set text(size: 10pt)
    it
  }

  // gentle-clues 提示块与复选框
  show: gentle-clues.with(
    headless: false,
    breakable: true,
    header-inset: 0.4em,
    content-inset: 1em,
    stroke-width: 2pt,
    border-radius: 2pt,
    border-width: 0.5pt,
  )
  show: checklist.with(fill: luma(95%), stroke: blue, radius: .2em)

  // 代码段设置（codly）
  show raw: set text(font: Mono, size: 8.6pt)
  show: codly-init.with()
  codly(
    languages: codly-languages,
    zebra-fill: rgb("#F7F9FA"),
    stroke: 0.45pt + rgb("#CBD5DF"),
    radius: 2pt,
  )

  // 水印（仅在非空时启用）
  if watermark != "" {
    set page(background: rotate(
      -60deg,
      text(100pt, fill: rgb("#faf2f1"))[#strong()[#watermark]],
    ))
    body
  } else {
    body
  }
}
