select User {
  id,
  authName,
  type,
  name,
  roles:= .<auths[is Role] {
    id,
    name,
  },
} filter .id = <uuid>$id