select Timetable {
  id,
  event,
  dateTime,
  location,
  description,
} filter .id = <uuid>$id