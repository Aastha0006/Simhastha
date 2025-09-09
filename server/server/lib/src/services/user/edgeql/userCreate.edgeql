insert User  {
  authName := <str>$authName,
  password := <str>$password,
  name := <str>$name,
  roles := assert_exists((select Role filter contains(<array<uuid>>$roles, .id))) if len(<array<uuid>>$roles) > 0 else {},
}
