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
} filter .id = <uuid>$id