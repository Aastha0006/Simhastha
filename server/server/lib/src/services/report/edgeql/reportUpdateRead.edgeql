select Report {
  id,
  reporterName,
  concern,
  photo: {
    id,
    name,
  },
  description,
  aadharOfReporter: {
    id,
    name,
  },
  tags: {
    id,
    name,
  },
} filter .id = <uuid>$id