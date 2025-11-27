vms= {
    kubevm01 = {
      name = "kubevm01"
      user_config_file = "cloudinit/cloud_init_kubevm01.cfg"
      network_config_file = "cloudinit/network_kubevm01.cfg"
      memory = "4096"
      vcpu = 4
      cpumode = "host-passthrough"
      network_interfaces = {
        net_int1 = {
          bridge = "kvmbr1"
        }
      }

      vm_disks = {
        vm_disk_1 = {
          disk_label            = "kubevm01"
          disk_datastore        = "default"
          disk_format           = "qcow2"
          disk_size             = 50000
          disk_image            = "noble-server-cloudimg-amd64.img"
        }
      }
      graphics = {
        graphic_1 = {
          type                  = "vnc"
          listen_type           = "address"
          autoport              = true
        }
      }
      console = {
        console_1 = {
          type                  = "pty"
          target_type           = "serial"
          target_port           = "0"
        }
        console_2 = {
          type                  = "pty"
          target_type           = "virtio"
          target_port           = "1"
        }
      }
   }
    kubevm02 = {
      name = "kubevm02"
      user_config_file = "cloudinit/cloud_init_kubevm02.cfg"
      network_config_file = "cloudinit/network_kubevm02.cfg"
      memory = "4096"
      vcpu = 4
      cpumode = "host-passthrough"
      network_interfaces = {
        net_int1 = {
          bridge = "kvmbr1"
        }
      }

      vm_disks = {
        vm_disk_1 = {
          disk_label            = "kubevm02"
          disk_datastore        = "default"
          disk_format           = "qcow2"
          disk_size             = 30000
          disk_image            = "noble-server-cloudimg-amd64.img"
        }
      }
      graphics = {
        graphic_1 = {
          type                  = "vnc"
          listen_type           = "address"
          autoport              = true
        }
      }
      console = {
        console_1 = {
          type                  = "pty"
          target_type           = "serial"
          target_port           = "0"
        }
        console_2 = {
          type                  = "pty"
          target_type           = "virtio"
          target_port           = "1"
        }
      }
   }
}
