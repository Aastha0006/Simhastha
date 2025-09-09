select Parking {
  id,
  name,
  location,
  totalSlots,
  availableSlots,
  occupiedSlots,
  type,
} filter .id = <uuid>$id