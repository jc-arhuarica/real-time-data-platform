resource "aws_mskconnect_worker_configuration" "this" {

  name = var.name

  properties_file_content = join(
    "\n",
    [
      for k, v in var.properties :
      "${k}=${v}"
    ]
  )

}