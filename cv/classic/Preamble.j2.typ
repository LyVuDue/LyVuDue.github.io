#set document(author: "{{ cv._plain_name }}", title: "{{ settings.pdf_title }}")
#set page(
  paper: "a4",
  margin: (top: 1.25cm, bottom: 1.2cm, left: 1.4cm, right: 1.4cm),
)
#set text(
  font: "Be Vietnam Pro",
  size: 8.65pt,
  weight: 400,
  fill: rgb("#1e293b"),
  lang: "{{ locale.language_iso_639_1 }}",
  hyphenate: false,
  ligatures: true,
)
#set par(leading: 0.56em, spacing: 0.56em, justify: false)

#let std-link = link
#let link(dest, body, icon: false, if-underline: false, if-color: false) = std-link(dest, body)

#let swiss-header(name, role, conns) = {
  let sep = [ #h(4.5pt) #text(fill: rgb("#64748b"), weight: 600)[·] #h(4.5pt) ]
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
          #text(size: 20.5pt, weight: 700, tracking: -0.3pt, fill: rgb("#0f172a"))[#name]
        ]
        #v(10.5pt)
        #block(spacing: 0pt)[
          #text(size: 9.5pt, weight: 500, fill: rgb("#1e40af"))[#role]
        ]
      ],
      [
        #set par(leading: 0.65em, spacing: 0.65em)
        #set text(size: 8.3pt, weight: 400, fill: rgb("#334155"))
        #block(spacing: 0pt)[#line1]
        #if line2 != none [
          #v(6pt)
          #block(spacing: 0pt)[#text(weight: 500, fill: rgb("#0f172a"))[#line2]]
        ]
      ],
    )
    #v(9.5pt)
    #line(length: 100%, stroke: 1.15pt + rgb("#0f172a"))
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
      text(size: 8.2pt, weight: 700, tracking: 0.9pt, fill: rgb("#1e3a8a"))[#upper(title)],
      line(length: 100%, stroke: 0.65pt + rgb("#cbd5e1")),
    )
  ]
}

#let swiss-bullets(content) = {
  set list(
    marker: text(fill: rgb("#64748b"), size: 7.5pt)[•],
    indent: 1pt,
    body-indent: 5.5pt,
    spacing: 0.48em,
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
      text(size: 9.4pt, weight: 700, fill: rgb("#0f172a"))[#institution],
      text(size: 8.3pt, weight: 600, fill: rgb("#334155"))[#date-str],
    )
    #v(3.5pt)
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + horizon, right + horizon),
      text(size: 8.65pt, weight: 500, fill: rgb("#475569"))[#degree-text],
      text(size: 8.2pt, weight: 400, fill: rgb("#64748b"))[#location],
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
      columns: (4.35cm, 1fr),
      column-gutter: 10pt,
      align: (left + top, left + top),
      text(size: 8.55pt, weight: 600, fill: rgb("#0f172a"))[#label],
      text(size: 8.55pt, weight: 400, fill: rgb("#334155"))[#details],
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
        #text(size: 9.35pt, weight: 700, fill: rgb("#0f172a"))[#name]
        #if stack != none [
          #h(4pt)
          #text(fill: rgb("#cbd5e1"), weight: 400)[|]
          #h(4pt)
          #text(size: 8.2pt, weight: 500, fill: rgb("#475569"))[#stack]
        ]
      ],
      [
        #show std-link: set text(fill: rgb("#1e40af"))
        #text(size: 8.1pt, weight: 500, fill: rgb("#475569"))[#repo]
      ],
    )
    #if highlights != none [
      #v(4pt)
      #swiss-bullets(highlights)
    ]
  ]
}
