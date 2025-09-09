with search := str_trim(str_lower(<optional str>$search)),
select {
  items := (
    select Location {
      id,
      type,
      name,
      address,
      position: {
        id,
        latitude,
        longitude,
      },
      contact,
      description,
      incharge,
    }
    filter all({
      contains(<optional array<str>>$typeIn, .type),
      .name > <optional str>$nameMin or all({.name = <optional str>$nameMin, .id > <optional uuid>$cursor}),
      .name < <optional str>$nameMax or all({.name = <optional str>$nameMax, .id > <optional uuid>$cursor}),
      any({
        contains(str_lower(<str>.name), search),
      }) if exists(search) and search != <str>'' else <bool>{},
      .id > <optional uuid>$cursor if not exists <optional str>$sort else true,
    })
    order by
      .name if <optional str>$sort = 'nameAsc' else <str>{} empty last
      then .name if <optional str>$sort = 'nameDesc' else <str>{} desc empty last
      then .id empty last
    limit <int32>$limit
  ),
}
