update Location filter .id = <uuid>$id set {
  type := <str>$type,
  name := <str>$name,
  address := <str>$address,
  position := (
    with itemId := .position.id,
    update Point filter .id = itemId set {
      latitude := <float64>$positionLatitude,
      longitude := <float64>$positionLongitude,
    }
  ),
  contact := <optional str>$contact,
  description := <optional str>$description,
  incharge := <optional str>$incharge,
}
