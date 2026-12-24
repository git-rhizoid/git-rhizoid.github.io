-- The page of the core ideas. The page is the md column (`ikb compose`).
SELECT
  '<!-- {% raw %} -->'
  || chr(10)
  || '<!-- Written by `ikb compose` from the rows: change those, not this page. -->'
  || chr(10)
  || chr(10)
  || '# Concepts'
  || chr(10)
  || chr(10)
  || 'The ideas Rhizoid is built on.'
  || chr(10)
  || chr(10)
  || '| concept | what it is |'
  || chr(10)
  || '|---|---|'
  || chr(10)
  || coalesce(
    string_agg(
      '| <a id="'
      || id
      || '"></a>'
      || replace(coalesce(name, ''), '|', '\|')
      || ' | '
      || replace(coalesce(summary, ''), '|', '\|')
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
  concepts;
