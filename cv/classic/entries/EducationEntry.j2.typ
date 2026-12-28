#editorial-edu(
  [{{ entry.institution }}],
  [{% if locale.present == "Hiện tại" %}{{ entry.degree }} ngành {{ entry.area }}{% else %}{{ entry.degree }} in {{ entry.area }}{% endif %}],
  [{{ entry.location }}],
  [{{ entry.DATE }}],
{% if entry.highlights and entry.highlights|length > 0 %}
  [{{ entry.highlights[0] }}],
{% else %}
  none,
{% endif %}
)
