#swiss-project(
  [{{ entry.name }}],
  {% if entry.stack %}[{{ entry.stack }}]{% else %}none{% endif %},
  {% if entry.repo %}[{{ entry.repo }}]{% else %}none{% endif %},
  (
{% for item in entry.highlights %}
    [{{ item }}],
{% endfor %}
  ),
)
