insert Location  {
  type := <str>$type,
  name := <str>$name,
  address := <str>$address,
  position := (
    insert Point  {
      latitude := <float64>$positionLatitude,
      longitude := <float64>$positionLongitude,
    }
  ),
  contact := <optional str>$contact,
  description := <optional str>$description,
  incharge := <optional str>$incharge,
}
