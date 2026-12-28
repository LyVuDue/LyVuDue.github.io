#set document(author: "{{ cv._plain_name }}", title: "{{ settings.pdf_title }}")
#set page(
  paper: "a4",
  margin: (top: 1.45cm, bottom: 1.35cm, left: 1.5cm, right: 1.5cm),
)
#set text(
  font: "Be Vietnam Pro",
  size: 8.75pt,
  weight: 400,
  tracking: 0.15pt,
  fill: rgb("#27272a"),
  lang: "{{ locale.language_iso_639_1 }}",
  hyphenate: false,
  ligatures: true,
)
#set par(leading: 0.78em, spacing: 0.78em, justify: false)

#let std-link = link
#let link(dest, body, icon: false, if-underline: false, if-color: false) = std-link(dest, body)

#let rail-width = 4.35cm
#let rail-gutter = 16pt

#let editorial-header(name, role, location, email, phone, web, github) = {
  block(width: 100%, breakable: false)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 20pt,
      align: (left + top, right + top),
      [
        #block(spacing: 0pt)[
          #text(size: 20.5pt, weight: 700, tracking: 0.15pt, fill: rgb("#111827"))[#name]
        ]
        #v(11.5pt)
        #block(spacing: 0pt)[
          #text(size: 9.35pt, weight: 400, tracking: 0.18pt, fill: rgb("#52525b"))[#role]
        ]
      ],
      [
        #set text(size: 8.3pt, tracking: 0.14pt, fill: rgb("#3f3f46"))
        #grid(
          columns: (auto, auto),
          column-gutter: 18pt,
          row-gutter: 7pt,
          align: (right, right),
          [#location], [#phone],
          [#email], [#text(weight: 500, fill: rgb("#111827"))[#web]],
          [], [#text(weight: 500, fill: rgb("#111827"))[#github]],
        )
      ],
    )
    #v(12pt)
    #line(length: 100%, stroke: 0.8pt + rgb("#18181b"))
  ]
}

#let editorial-section(title) = {
  v(14pt)
  block(width: 100%, sticky: true, above: 0pt, below: 9.5pt)[
    #grid(
      columns: (rail-width, 1fr),
      column-gutter: rail-gutter,
      align: horizon,
      text(size: 7.9pt, weight: 700, tracking: 1.25pt, fill: rgb("#111827"))[#upper(title)],
      line(length: 100%, stroke: 0.5pt + rgb("#e4e4e7")),
    )
  ]
}

#let editorial-edu(institution, degree-text, location, date-str, coursework) = {
  block(width: 100%, breakable: false, above: 0pt, below: 4pt)[
    #grid(
      columns: (rail-width, 1fr),
      column-gutter: rail-gutter,
      align: (left + top, left + top),
      [
        #block(spacing: 0pt)[#text(size: 8.35pt, weight: 500, fill: rgb("#3f3f46"))[#date-str]]
        #v(5.5pt)
        #block(spacing: 0pt)[#text(size: 8.15pt, fill: rgb("#71717a"))[#location]]
      ],
      [
        #block(spacing: 0pt)[#text(size: 9.35pt, weight: 700, fill: rgb("#111827"))[#institution]]
        #v(6pt)
        #block(spacing: 0pt)[#text(size: 8.65pt, weight: 400, fill: rgb("#3f3f46"))[#degree-text]]
      ],
    )
  ]
}

#let editorial-skill(label, details) = {
  block(width: 100%, breakable: false, above: 0pt, below: 7pt)[
    #grid(
      columns: (rail-width, 1fr),
      column-gutter: rail-gutter,
      align: (left + top, left + top),
      text(size: 8.55pt, weight: 600, fill: rgb("#18181b"))[#label],
      text(size: 8.6pt, weight: 400, fill: rgb("#3f3f46"))[#details],
    )
  ]
}

#let editorial-project(name, stack, repo, paragraphs) = {
  block(width: 100%, breakable: false, above: 0pt, below: 11.5pt)[
    #grid(
      columns: (rail-width, 1fr),
      column-gutter: rail-gutter,
      align: (left + top, left + top),
      [
        #block(spacing: 0pt)[
          #text(size: 9.15pt, weight: 700, fill: rgb("#111827"))[#name]
        ]
        #v(5.5pt)
        #block(spacing: 0pt)[
          #show std-link: set text(fill: rgb("#71717a"))
          #text(size: 8.0pt, weight: 400, fill: rgb("#71717a"))[#repo]
        ]
      ],
      [
        #if stack != none [
          #block(spacing: 0pt)[
            #text(size: 8.2pt, weight: 600, fill: rgb("#3f3f46"))[#stack]
          ]
          #v(5pt)
        ]
        #set par(leading: 0.78em, spacing: 0.65em)
        #for p in paragraphs [
          #block(above: 0pt, below: 0pt)[#p]
        ]
      ],
    )
  ]
}
