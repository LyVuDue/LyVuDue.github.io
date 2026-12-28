#swiss-project(
  [{{ entry.name }}],
  {% if entry.stack %}[{{ entry.stack }}]{% else %}none{% endif %},
  [{{ entry.repo }}],
{% if entry.HIGHLIGHTS %}
  [
{{ entry.HIGHLIGHTS|indent(4, true) }}
  ],
{% else %}
  none,
{% endif %}
)
