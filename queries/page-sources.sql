-- The page of what was researched, with its links. The page is the md column (`ikb compose`).
SELECT
  '<!-- {% raw %} -->'
  || chr(10)
  || '<!-- Written by `ikb compose` from the rows: change those, not this page. -->'
  || chr(10)
  || chr(10)
  || '# Sources'
  || chr(10)
  || chr(10)
  || 'What was researched before this was built.'
  || chr(10)
  || chr(10)
  || '| source | author | year |'
  || chr(10)
  || '|---|---|---|'
  || chr(10)
  || coalesce(
    string_agg(
      '| <a id="'
      || id
      || '"></a>['
      || replace(coalesce(title, ''), '|', '\|')
      || ']('
      || url
      || ') | '
      || replace(coalesce(author, ''), '|', '\|')
      || ' | '
      || coalesce(CAST(year AS VARCHAR), '')
      || ' |',
      chr(10)
      ORDER BY
        id
    ),
    ''
  )
  || chr(10)
  || '<!-- {% endraw %} -->'
  || chr(10) AS md
FROM
  sources;
