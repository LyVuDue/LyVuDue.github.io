#set document(author: "{{ cv._plain_name }}", title: "{{ settings.pdf_title }}")
#set page(
  paper: "a4",
  margin: (top: 1.65cm, bottom: 1.6cm, left: 1.65cm, right: 1.65cm),
)
#set text(
  font: "Be Vietnam Pro",
  size: 9.2pt,
  weight: 400,
  tracking: 0pt,
  fill: rgb("#27272a"),
  lang: "{{ locale.language_iso_639_1 }}",
  hyphenate: false,
  ligatures: true,
)
#set par(leading: 0.85em, spacing: 0.65em, justify: false)

#let std-link = link
#let link(dest, body, icon: false, if-underline: false, if-color: false) = std-link(dest, body)

#let swiss-header(name, role, conns) = {
  let sep = [ #h(5.5pt) #text(fill: rgb("#d4d4d8"), weight: 400)[|] #h(5.5pt) ]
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
          #text(size: 21pt, weight: 700, tracking: -0.25pt, fill: rgb("#111827"))[#name]
        ]
        #v(11pt)
        #block(spacing: 0pt)[
          #text(size: 9.8pt, weight: 500, fill: rgb("#52525b"))[#role]
        ]
      ],
      [
        #set par(leading: 0.7em, spacing: 0.7em)
        #set text(size: 8.6pt, weight: 400, fill: rgb("#52525b"))
        #block(spacing: 0pt)[#line1]
        #if line2 != none [
          #v(6.5pt)
          #block(spacing: 0pt)[#text(weight: 500, fill: rgb("#18181b"))[#line2]]
        ]
      ],
    )
    #v(11pt)
    #line(length: 100%, stroke: 0.9pt + rgb("#18181b"))
    #v(3pt)
  ]
}

#let swiss-section(title) = {
  v(14pt)
  block(width: 100%, sticky: true, above: 0pt, below: 8.5pt)[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 10pt,
      align: horizon,
      text(size: 8.4pt, weight: 700, tracking: 0.9pt, fill: rgb("#111827"))[#upper(title)],
      line(length: 100%, stroke: 0.55pt + rgb("#d4d4d8")),
    )
  ]
}

#let swiss-edu(institution, degree-text, location, date-str) = {
  block(width: 100%, breakable: false, above: 0pt, below: 4pt)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + horizon, right + horizon),
      text(size: 9.8pt, weight: 700, fill: rgb("#111827"))[#institution],
      text(size: 8.7pt, weight: 500, fill: rgb("#52525b"))[#date-str],
    )
    #v(5pt)
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + horizon, right + horizon),
      text(size: 9.1pt, weight: 500, fill: rgb("#3f3f46"))[#degree-text],
      text(size: 8.5pt, weight: 400, fill: rgb("#71717a"))[#location],
    )
  ]
}

#let swiss-skill(label, details) = {
  block(width: 100%, breakable: false, above: 0pt, below: 7.5pt)[
    #set par(leading: 0.88em)
    #grid(
      columns: (4.45cm, 1fr),
      column-gutter: 12pt,
      align: (left + top, left + top),
      text(size: 9.0pt, weight: 600, fill: rgb("#111827"))[#label],
      text(size: 9.0pt, weight: 400, fill: rgb("#3f3f46"))[#details],
    )
  ]
}

#let swiss-project(name, stack, repo, paragraphs) = {
  block(width: 100%, breakable: false, above: 0pt, below: 13.5pt)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, right + horizon),
      [
        #text(size: 9.8pt, weight: 700, fill: rgb("#111827"))[#name]
        #if stack != none [
          #h(5pt)
          #text(fill: rgb("#d4d4d8"), weight: 400)[/]
          #h(5pt)
          #text(size: 8.6pt, weight: 400, fill: rgb("#52525b"))[#stack]
        ]
      ],
      [
        #if repo != none [
          #show std-link: set text(fill: rgb("#3f3f46"))
          #text(size: 8.5pt, weight: 400, fill: rgb("#71717a"))[#repo]
        ]
      ],
    )
    #if paragraphs.len() > 0 [
      #v(6pt)
      #set par(leading: 0.96em, spacing: 0.7em)
      #for p in paragraphs [
        #p
      ]
    ]
  ]
}
