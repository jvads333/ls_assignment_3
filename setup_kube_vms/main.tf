module "kvm" {
  providers = {
    libvirt = libvirt.local
  }
    source = "git::git@gitlab.os3.nl:terraform/tf_module_libvirt.git"
   vm_settings = var.vms
}
