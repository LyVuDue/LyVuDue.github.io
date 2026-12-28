#swiss-header(
  [{{ cv.name }}],
  [{{ cv.headline }}],
  (
{% for connection in cv._connections %}
    [{{ connection }}],
{% endfor %}
  ),
)
