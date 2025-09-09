update Report filter .id = <uuid>$id set {
  reporterName := <str>$reporterName,
  concern := <str>$concern,
  photo := assert_exists((select FileObject filter .id = <uuid>$photo)),
  description := <str>$description,
  aadharOfReporter := assert_exists((select FileObject filter .id = <uuid>$aadharOfReporter)),
  tags := assert_exists((select Tags filter contains(<array<uuid>>$tags, .id))) if len(<array<uuid>>$tags) > 0 else {},
}
