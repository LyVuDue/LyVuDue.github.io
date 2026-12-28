#editorial-project(
  [{{ entry.name }}],
  {% if entry.stack %}[{{ entry.stack }}]{% else %}none{% endif %},
  [{{ entry.repo }}],
  (
{% for item in entry.highlights %}
    [{{ item }}],
{% endfor %}
  ),
)
