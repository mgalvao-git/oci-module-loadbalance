# ==========================================
# LOAD BALANCER
# ==========================================
output "load_balancer_id" {
  description = "The OCID of the Load Balancer created in this execution. Returns null if create_lb is false."
  value       = try(oci_load_balancer_load_balancer.this[0].id, null)
}

output "load_balancer_active_id" {
  description = "The OCID of the Load Balancer used in the current execution (either newly created or injected via variable)."
  value       = local.lb_id
}

output "load_balancer_ip_addresses" {
  description = "List of all IP addresses (Public or Private) associated with the created Load Balancer."
  value       = try(oci_load_balancer_load_balancer.this[0].ip_address_details[*].ip_address, [])
}

output "load_balancer_state" {
  description = "The current state of the created Load Balancer (e.g., ACTIVE)."
  value       = try(oci_load_balancer_load_balancer.this[0].state, null)
}

output "load_balancer_display_name" {
  description = "The display name of the created Load Balancer."
  value       = try(oci_load_balancer_load_balancer.this[0].display_name, null)
}

# ==========================================
# BACKEND SET
# ==========================================
output "backend_set_name" {
  description = "The name of the Backend Set created in this execution. Returns null if create_backend_set is false."
  value       = try(oci_load_balancer_backend_set.this[0].name, null)
}

output "backend_set_active_name" {
  description = "The name of the Backend Set used in the current execution (either newly created or injected via variable)."
  value       = local.bs_name
}

# ==========================================
# BACKEND (SERVER)
# ==========================================
output "backend_ip_address" {
  description = "The IP address of the Backend server added to the Backend Set in this execution."
  value       = try(oci_load_balancer_backend.this[0].ip_address, null)
}

output "backend_port" {
  description = "The port of the Backend server configured in this execution."
  value       = try(oci_load_balancer_backend.this[0].port, null)
}

# ==========================================
# LISTENER
# ==========================================
output "listener_name" {
  description = "The name of the Listener created in this execution."
  value       = try(oci_load_balancer_listener.this[0].name, null)
}

# ==========================================
# CERTIFICATE
# ==========================================
output "certificate_name" {
  description = "The name of the SSL Certificate generated and associated with the Load Balancer."
  value       = try(oci_load_balancer_certificate.this[0].certificate_name, null)
}