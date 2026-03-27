terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "8.7.0"
    }
  }
}

# ==========================================
# CREATION CONTROLS (FEATURE TOGGLES)
# ==========================================
# These variables control which parts of the module will be provisioned.
# Allows running the module independently (e.g., only creating a Backend Set).

variable "create_lb" {
  description = "Defines if the Load Balancer should be created. If false, load_balancer_id must be provided."
  type        = bool
  default     = true
}

variable "create_backend_set" {
  description = "Defines if the Backend Set should be created."
  type        = bool
  default     = false
}

variable "create_backend" {
  description = "Defines if the Backend (Server) should be created."
  type        = bool
  default     = false
}

variable "create_listener" {
  description = "Defines if the Listener should be created."
  type        = bool
  default     = false
}

variable "create_certificate" {
  description = "Defines if the Certificate should be created."
  type        = bool
  default     = false
}

variable "load_balancer_id" {
  description = "OCID of an existing Load Balancer. Required if create_lb = false to attach other resources."
  type        = string
  default     = null
}


# ==========================================
# LOAD BALANCER
# ==========================================
# Variables for creating the Load Balancer "shell".

variable "compartment_id" {
  description = "The OCID of the compartment where the Load Balancer will be created."
  type        = string
  default     = null
}

variable "load_balancer_display_name" {
  description = "Display name of the Load Balancer."
  type        = string
  default     = null
}

variable "load_balancer_subnet_ids" {
  description = "List of subnet OCIDs where the Load Balancer will be provisioned."
  type        = list(string)
  default     = null
}

variable "load_balancer_shape_details_minimum_bandwidth_in_mbps" {
  description = "Minimum bandwidth in Mbps for the flexible shape."
  type        = number
  default     = null
}

variable "load_balancer_shape_details_maximum_bandwidth_in_mbps" {
  description = "Maximum bandwidth in Mbps for the flexible shape."
  type        = number
  default     = null
}

# --- Optional Load Balancer Variables ---

variable "defined_tags" {
  description = "Defined tags for the resource."
  type        = map(string)
  default     = {}
}

variable "freeform_tags" {
  description = "Free-form tags for the resource."
  type        = map(string)
  default     = {}
}

variable "ip_mode" {
  description = "IP mode of the Load Balancer (IPV4 or IPV6)."
  type        = string
  default     = null
}

variable "ipv6subnet_cidr" {
  description = "The CIDR of the IPv6 subnet."
  type        = string
  default     = null
}

variable "is_delete_protection_enabled" {
  description = "Enables deletion protection."
  type        = bool
  default     = false
}

variable "is_private" {
  description = "Defines if the Load Balancer will be private (true) or public (false)."
  type        = bool
  default     = false
}

variable "is_request_id_enabled" {
  description = "Enables Request ID header injection."
  type        = bool
  default     = null
}

variable "network_security_group_ids" {
  description = "List of OCIDs for Network Security Groups (NSG)."
  type        = list(string)
  default     = null
}

variable "request_id_header" {
  description = "Name of the Request ID header."
  type        = string
  default     = null
}

variable "load_balancer_reserved_ips_id" {
  description = "OCID of a reserved IP, if you wish to attach an existing static IP."
  type        = string
  default     = null
}

variable "security_attributes" {
  description = "Security attributes of the resource (ZPR)."
  type        = map(string)
  default     = null
}


# ==========================================
# CERTIFICATE (Optional)
# ==========================================
# Variables for SSL/TLS certificate management.

variable "certificate_certificate_name" {
  description = "Name of the certificate."
  type        = string
  default     = null
}

variable "certificate_ca_certificate" { 
  description = "The Certificate Authority (CA) certificate."
  type = string
  default = null 
}

variable "certificate_passphrase" { 
  description = "The passphrase for the private key, if applicable."
  type = string
  default = null 
}

variable "certificate_private_key" { 
  description = "The private key of the certificate."
  type = string
  default = null 
}

variable "certificate_public_certificate" { 
  description = "The public certificate."
  type = string
  default = null 
}


# ==========================================
# BACKEND SET
# ==========================================
# Logical grouping of backends, routing policies, and health checks.

variable "backend_set_name" { 
  description = "Name of the Backend Set."
  type = string
  default = null
}

variable "backend_set_policy" { 
  description = "Load balancing policy (e.g., ROUND_ROBIN, LEAST_CONNECTIONS)."
  type = string
  default = null
}

# --- Health Checker (Protocol is logically mandatory if creating BKS) ---
variable "backend_set_health_checker_protocol" { 
  description = "Protocol used for health check (e.g., HTTP, TCP)."
  type = string
  default = null
}
variable "backend_set_health_checker_interval_ms" { type = number, default = null }
variable "backend_set_health_checker_is_force_plain_text" { type = bool, default = null }
variable "backend_set_health_checker_port" { type = number, default = null }
variable "backend_set_health_checker_response_body_regex" { type = string, default = null }
variable "backend_set_health_checker_retries" { type = number, default = null }
variable "backend_set_health_checker_return_code" { type = number, default = null }
variable "backend_set_health_checker_timeout_in_millis" { type = number, default = null }
variable "backend_set_health_checker_url_path" { type = string, default = null }

variable "backend_set_backend_max_connections" { type = number, default = null }

# --- Session Persistence ---
variable "backend_set_session_persistence_configuration_cookie_name" { type = string, default = null }
variable "backend_set_session_persistence_configuration_disable_fallback" { type = bool, default = null }

# --- LB Cookie Session Persistence ---
variable "backend_set_lb_cookie_session_persistence_configuration_cookie_name" { type = string, default = null }
variable "backend_set_lb_cookie_session_persistence_configuration_disable_fallback" { type = bool, default = null }
variable "backend_set_lb_cookie_session_persistence_configuration_domain" { type = string, default = null }
variable "backend_set_lb_cookie_session_persistence_configuration_is_http_only" { type = bool, default = null }
variable "backend_set_lb_cookie_session_persistence_configuration_is_secure" { type = bool, default = null }
variable "backend_set_lb_cookie_session_persistence_configuration_max_age_in_seconds" { type = number, default = null }
variable "backend_set_lb_cookie_session_persistence_configuration_path" { type = string, default = null }

# --- SSL Config Backend Set ---
variable "backend_set_ssl_configuration_certificate_name" { type = string, default = null }
variable "backend_set_ssl_configuration_certificate_ids" { type = list(string), default = null }
variable "backend_set_ssl_configuration_cipher_suite_name" { type = string, default = null }
variable "backend_set_ssl_configuration_protocols" { type = list(string), default = null }
variable "backend_set_ssl_configuration_server_order_preference" { type = string, default = null }
variable "backend_set_ssl_configuration_trusted_certificate_authority_ids" { type = list(string), default = null }
variable "backend_set_ssl_configuration_verify_depth" { type = number, default = null }
variable "backend_set_ssl_configuration_verify_peer_certificate" { type = bool, default = null }


# ==========================================
# BACKEND
# ==========================================
# Individual servers that will receive the traffic.

variable "backend_ip_address" { 
  description = "IP address of the backend server."
  type = string
  default = null
}

variable "backend_port" { 
  description = "Communication port of the backend server."
  type = number
  default = null
}

variable "backend_backup" { type = bool, default = null }
variable "backend_drain" { type = bool, default = null }
variable "backend_max_connections" { type = number, default = null }
variable "backend_offline" { type = bool, default = null }
variable "backend_weight" { type = number, default = null }


# ==========================================
# LISTENER
# ==========================================
# The entry point of the Load Balancer that "listens" for traffic.

variable "listener_name" { 
  description = "Name of the Listener."
  type = string
  default = null
}

variable "listener_port" { 
  description = "Port on which the Listener will receive traffic."
  type = number
  default = null
}

variable "listener_protocol" { 
  description = "Protocol of the Listener (e.g., HTTP, TCP)."
  type = string
  default = null
}

variable "listener_hostname_names" { type = list(string), default = null }
variable "listener_path_route_set_name" { type = string, default = null }
variable "listener_routing_policy_name" { type = string, default = null }
variable "listener_rule_set_names" { type = list(string), default = null }

# --- Connection Configuration Listener ---
variable "listener_connection_configuration_idle_timeout_in_seconds" { type = number, default = null }
variable "listener_connection_configuration_backend_tcp_proxy_protocol_options" { type = list(string), default = null }
variable "listener_connection_configuration_backend_tcp_proxy_protocol_version" { type = number, default = null }

# --- SSL Config Listener ---
variable "listener_ssl_configuration_certificate_name" { type = string, default = null }
variable "listener_ssl_configuration_has_session_resumption" { type = bool, default = null }
variable "listener_ssl_configuration_certificate_ids" { type = list(string), default = null }
variable "listener_ssl_configuration_cipher_suite_name" { type = string, default = null }
variable "listener_ssl_configuration_protocols" { type = list(string), default = null }
variable "listener_ssl_configuration_server_order_preference" { type = string, default = null }
variable "listener_ssl_configuration_trusted_certificate_authority_ids" { type = list(string), default = null }
variable "listener_ssl_configuration_verify_depth" { type = number, default = null }
variable "listener_ssl_configuration_verify_peer_certificate" { type = bool, default = null }