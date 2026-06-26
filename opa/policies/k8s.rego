package kubernetes.admission

deny[msg] {
  input.spec.containers[_].securityContext.privileged == true
  msg := "privileged containers are not allowed"
}

deny[msg] {
  not input.metadata.labels.team
  msg := "team label is required"
}

deny[msg] {
  input.spec.containers[_].image == img
  endswith(img, ":latest")
  msg := "latest tag is not allowed"
}
