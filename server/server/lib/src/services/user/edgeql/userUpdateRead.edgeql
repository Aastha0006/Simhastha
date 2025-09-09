select User {
  id,
  authName,
  name,
  roles:= .<auths[is Role] {
    id,
    name,
  },
} filter .id = <uuid>$id