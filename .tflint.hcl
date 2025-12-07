config {
  format = "compact"
  plugin_dir = "~/.tflint.d/plugins"
  call_module_type = "local"
}
plugin "terraform" {
  enabled = true
  preset = "recommended"
}

