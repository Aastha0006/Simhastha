select ParkingArea {
  id,
  parking: {
    id,
    name,
  },
} filter .id = <uuid>$id