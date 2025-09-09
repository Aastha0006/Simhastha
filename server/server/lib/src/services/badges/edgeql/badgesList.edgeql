with search := str_trim(str_lower(<optional str>$search)),
select {
  items := (
    select Badges {
      id,
      name,
      engagement,
      status,
    }
    filter all({
      .id > <optional uuid>$cursor if not exists <optional str>$sort else true,
    })
    order by
      .id empty last
    limit <int32>$limit
  ),
}
