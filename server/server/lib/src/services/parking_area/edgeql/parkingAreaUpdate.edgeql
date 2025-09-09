update ParkingArea filter .id = <uuid>$id set {
  parking := assert_exists((select Parking filter contains(<array<uuid>>$parking, .id))) if len(<array<uuid>>$parking) > 0 else {},
}
