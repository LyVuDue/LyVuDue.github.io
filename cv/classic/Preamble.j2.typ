#set document(author: "{{ cv._plain_name }}", title: "{{ settings.pdf_title }}")
#set page(
  paper: "a4",
  margin: (top: 1.3cm, bottom: 1.25cm, left: 1.45cm, right: 1.45cm),
)
#set text(
  font: "Be Vietnam Pro",
  size: 8.7pt,
  weight: 400,
  fill: rgb("#27272a"),
  lang: "{{ locale.language_iso_639_1 }}",
  hyphenate: false,
  ligatures: true,
)
#set par(leading: 0.56em, spacing: 0.56em, justify: false)

#let std-link = link
#let link(dest, body, icon: false, if-underline: false, if-color: false) = std-link(dest, body)

#let swiss-header(name, role, conns) = {
  let sep = [ #h(4.5pt) #text(fill: rgb("#a1a1aa"), weight: 500)[·] #h(4.5pt) ]
  let line1 = if conns.len() >= 3 {
    conns.slice(0, 3).join(sep)
  } else {
    conns.join(sep)
  }
  let line2 = if conns.len() > 3 {
    conns.slice(3).join(sep)
  } else {
    none
  }

  block(width: 100%, breakable: false)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 16pt,
      align: (left + bottom, right + bottom),
      [
        #block(spacing: 0pt)[
          #text(size: 20pt, weight: 700, tracking: -0.25pt, fill: rgb("#111827"))[#name]
        ]
        #v(10.5pt)
        #block(spacing: 0pt)[
          #text(size: 9.4pt, weight: 500, fill: rgb("#52525b"))[#role]
        ]
      ],
      [
        #set par(leading: 0.65em, spacing: 0.65em)
        #set text(size: 8.3pt, weight: 400, fill: rgb("#52525b"))
        #block(spacing: 0pt)[#line1]
        #if line2 != none [
          #v(6pt)
          #block(spacing: 0pt)[#text(weight: 500, fill: rgb("#18181b"))[#line2]]
        ]
      ],
    )
    #v(9.5pt)
    #line(length: 100%, stroke: 0.9pt + rgb("#18181b"))
    #v(2pt)
  ]
}

#let swiss-section(title) = {
  v(10.5pt)
  block(width: 100%, sticky: true, above: 0pt, below: 6.5pt)[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 9pt,
      align: horizon,
      text(size: 8.1pt, weight: 700, tracking: 0.85pt, fill: rgb("#111827"))[#upper(title)],
      line(length: 100%, stroke: 0.55pt + rgb("#d4d4d8")),
    )
  ]
}

#let swiss-bullets(content) = {
  set list(
    marker: text(fill: rgb("#71717a"), size: 7.5pt)[•],
    indent: 1pt,
    body-indent: 5.5pt,
    spacing: 0.46em,
  )
  set par(leading: 0.54em)
  content
}

#let swiss-edu(institution, degree-text, location, date-str, highlights) = {
  block(width: 100%, breakable: false, above: 0pt, below: 4pt)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + horizon, right + horizon),
      text(size: 9.35pt, weight: 700, fill: rgb("#111827"))[#institution],
      text(size: 8.3pt, weight: 500, fill: rgb("#52525b"))[#date-str],
    )
    #v(3.5pt)
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + horizon, right + horizon),
      text(size: 8.65pt, weight: 500, fill: rgb("#3f3f46"))[#degree-text],
      text(size: 8.2pt, weight: 400, fill: rgb("#71717a"))[#location],
    )
    #if highlights != none [
      #v(4.5pt)
      #swiss-bullets(highlights)
    ]
  ]
}

#let swiss-skill(label, details) = {
  block(width: 100%, breakable: false, above: 0pt, below: 4.5pt)[
    #grid(
      columns: (4.25cm, 1fr),
      column-gutter: 10pt,
      align: (left + top, left + top),
      text(size: 8.6pt, weight: 600, fill: rgb("#111827"))[#label],
      text(size: 8.6pt, weight: 400, fill: rgb("#3f3f46"))[#details],
    )
  ]
}

#let swiss-project(name, stack, repo, highlights) = {
  block(width: 100%, breakable: false, above: 0pt, below: 7.5pt)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, right + horizon),
      [
        #text(size: 9.35pt, weight: 700, fill: rgb("#111827"))[#name]
        #if stack != none [
          #h(4pt)
          #text(fill: rgb("#d4d4d8"), weight: 400)[/]
          #h(4pt)
          #text(size: 8.25pt, weight: 400, fill: rgb("#52525b"))[#stack]
        ]
      ],
      [
        #show std-link: set text(fill: rgb("#3f3f46"))
        #text(size: 8.15pt, weight: 400, fill: rgb("#71717a"))[#repo]
      ],
    )
    #if highlights != none [
      #v(3.8pt)
      #swiss-bullets(highlights)
    ]
  ]
}
