# ==========================================
# ID ROUTING LOGIC
# ==========================================
locals {
  # If create_lb is true, use the ID of the newly created LB. If false, use the ID provided via variable.
  lb_id = var.create_lb ? oci_load_balancer_load_balancer.this[0].id : var.load_balancer_id
  
  # If create_backend_set is true, use the name of the newly created BS. If false, use the name provided via variable.
  bs_name = var.create_backend_set ? oci_load_balancer_backend_set.this[0].name : var.backend_set_name
}

# ==========================================
# TAGGING AND METADATA
# ==========================================
locals {
  default_tags = {
    "IT.resource"    : "Load Balancer"
    "IT.deployedby"  : "backstage"
    "IT.provider"    : "oci"
    "IT.create_date" : formatdate("DD/MM/YY hh:mm", timeadd(timestamp(), "-3h"))
  }
  
  # Merges default mandatory tags with any additional tags provided by the user
  defined_tags = merge(local.default_tags, var.defined_tags)
}