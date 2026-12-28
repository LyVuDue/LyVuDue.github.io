#swiss-edu(
  [{{ entry.institution }}],
  [{% if locale.present == "Hiện tại" %}{{ entry.degree }} ngành {{ entry.area }}{% else %}{{ entry.degree }} in {{ entry.area }}{% endif %}],
  [{{ entry.location }}],
  [{{ entry.DATE }}],
{% if entry.HIGHLIGHTS %}
  [
{{ entry.HIGHLIGHTS|indent(4, true) }}
  ],
{% else %}
  none,
{% endif %}
)
