-- The page of the session log, the newest first. The page is the md column (`ikb compose`).
SELECT
  '<!-- {% raw %} -->'
  || chr(10)
  || '<!-- Written by `ikb compose` from the rows: change those, not this page. -->'
  || chr(10)
  || chr(10)
  || '# Session log'
  || chr(10)
  || chr(10)
  || 'One entry per significant decision, the newest first.'
  || chr(10)
  || chr(10)
  || '| date | entry | done | considered | rejected |'
  || chr(10)
  || '|---|---|---|---|---|'
  || chr(10)
  || coalesce(
    string_agg(
      '| '
      || CAST(entry_date AS VARCHAR)
      || ' | '
      || replace(coalesce(title, ''), '|', '\|')
      || ' | '
      || replace(coalesce(done, ''), '|', '\|')
      || ' | '
      || replace(coalesce(considered, ''), '|', '\|')
      || ' | '
      || replace(coalesce(rejected, ''), '|', '\|')
      || ' |',
      chr(10)
      ORDER BY
        entry_date DESC,
        id
    ),
    ''
  )
  || chr(10)
  || '<!-- {% endraw %} -->'
  || chr(10) AS md
FROM
  session_log;
