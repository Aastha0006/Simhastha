update User filter .id = <uuid>$id set {
  authName := <str>$authName,
  name := <str>$name,
  roles := assert_exists((select Role filter contains(<array<uuid>>$roles, .id))) if len(<array<uuid>>$roles) > 0 else {},
}
