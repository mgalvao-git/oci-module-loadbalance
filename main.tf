
# ==========================================
# LOAD BALANCER
# ==========================================
resource "oci_load_balancer_load_balancer" "this" {
  count = var.create_lb ? 1 : 0

  # Obrigatórios lógicos (exigidos pelo OCI se create_lb = true)
  compartment_id = var.compartment_id
  display_name   = var.load_balancer_display_name
  shape          = "flexible" # Mantido fixo conforme sua regra de negócio
  subnet_ids     = var.load_balancer_subnet_ids

  shape_details {
    maximum_bandwidth_in_mbps = var.load_balancer_shape_details_maximum_bandwidth_in_mbps
    minimum_bandwidth_in_mbps = var.load_balancer_shape_details_minimum_bandwidth_in_mbps
  }

  # Opcionais
  defined_tags                 = local.defined_tags
  freeform_tags                = var.freeform_tags
  ip_mode                      = var.ip_mode
  ipv6subnet_cidr              = var.ipv6subnet_cidr
  is_delete_protection_enabled = var.is_delete_protection_enabled
  is_private                   = var.is_private
  is_request_id_enabled        = var.is_request_id_enabled
  network_security_group_ids   = var.network_security_group_ids
  request_id_header            = var.request_id_header
  security_attributes          = var.security_attributes

  # IP Reservado (Opcional)
  dynamic "reserved_ips" {
    for_each = var.load_balancer_reserved_ips_id != null ? [1] : []
    content {
      id = var.load_balancer_reserved_ips_id
    }
  }
}

# ==========================================
# CERTIFICATE (Opcional / Requer Licença/Certificado)
# ==========================================
resource "oci_load_balancer_certificate" "this" {
  count = var.create_certificate ? 1 : 0

  # Obrigatórios
  certificate_name = var.certificate_certificate_name
  load_balancer_id = local.lb_id

  # Opcionais
  ca_certificate     = var.certificate_ca_certificate
  passphrase         = var.certificate_passphrase
  private_key        = var.certificate_private_key
  public_certificate = var.certificate_public_certificate

  lifecycle {
    create_before_destroy = true
  }
}

# ==========================================
# BACKEND SET
# ==========================================
resource "oci_load_balancer_backend_set" "this" {
  count = var.create_backend_set ? 1 : 0

  # Obrigatórios
  name             = var.backend_set_name
  load_balancer_id = local.lb_id
  policy           = var.backend_set_policy

  health_checker {
    # Obrigatório do Health Checker
    protocol = var.backend_set_health_checker_protocol
    
    # Opcionais do Health Checker
    interval_ms         = var.backend_set_health_checker_interval_ms
    is_force_plain_text = var.backend_set_health_checker_is_force_plain_text
    port                = var.backend_set_health_checker_port
    response_body_regex = var.backend_set_health_checker_response_body_regex
    retries             = var.backend_set_health_checker_retries
    return_code         = var.backend_set_health_checker_return_code
    timeout_in_millis   = var.backend_set_health_checker_timeout_in_millis
    url_path            = var.backend_set_health_checker_url_path
  }

  # Opcionais
  backend_max_connections = var.backend_set_backend_max_connections

  dynamic "lb_cookie_session_persistence_configuration" {
    for_each = var.backend_set_lb_cookie_session_persistence_configuration_cookie_name != null ? [1] : []
    content {
      cookie_name        = var.backend_set_lb_cookie_session_persistence_configuration_cookie_name
      disable_fallback   = var.backend_set_lb_cookie_session_persistence_configuration_disable_fallback
      domain             = var.backend_set_lb_cookie_session_persistence_configuration_domain
      is_http_only       = var.backend_set_lb_cookie_session_persistence_configuration_is_http_only
      is_secure          = var.backend_set_lb_cookie_session_persistence_configuration_is_secure
      max_age_in_seconds = var.backend_set_lb_cookie_session_persistence_configuration_max_age_in_seconds
      path               = var.backend_set_lb_cookie_session_persistence_configuration_path
    }
  }

  dynamic "session_persistence_configuration" {
    for_each = var.backend_set_session_persistence_configuration_cookie_name != null ? [1] : []
    content {
      cookie_name      = var.backend_set_session_persistence_configuration_cookie_name
      disable_fallback = var.backend_set_session_persistence_configuration_disable_fallback
    }
  }

  dynamic "ssl_configuration" {
    for_each = var.backend_set_ssl_configuration_certificate_name != null ? [1] : []
    content {
      certificate_name                  = var.backend_set_ssl_configuration_certificate_name
      certificate_ids                   = var.backend_set_ssl_configuration_certificate_ids
      cipher_suite_name                 = var.backend_set_ssl_configuration_cipher_suite_name
      protocols                         = var.backend_set_ssl_configuration_protocols
      server_order_preference           = var.backend_set_ssl_configuration_server_order_preference
      trusted_certificate_authority_ids = var.backend_set_ssl_configuration_trusted_certificate_authority_ids
      verify_depth                      = var.backend_set_ssl_configuration_verify_depth
      verify_peer_certificate           = var.backend_set_ssl_configuration_verify_peer_certificate
    }
  }
}

# ==========================================
# BACKEND (Servidor)
# ==========================================
resource "oci_load_balancer_backend" "this" {
  count = var.create_backend ? 1 : 0

  # Obrigatórios
  backendset_name  = local.bs_name
  ip_address       = var.backend_ip_address
  load_balancer_id = local.lb_id
  port             = var.backend_port

  # Opcionais
  backup          = var.backend_backup
  drain           = var.backend_drain
  max_connections = var.backend_max_connections
  offline         = var.backend_offline
  weight          = var.backend_weight
}

# ==========================================
# LISTENER
# ==========================================
resource "oci_load_balancer_listener" "this" {
  count = var.create_listener ? 1 : 0

  # Obrigatórios
  default_backend_set_name = local.bs_name
  load_balancer_id         = local.lb_id
  name                     = var.listener_name
  port                     = var.listener_port
  protocol                 = var.listener_protocol

  # Opcionais
  hostname_names      = var.listener_hostname_names
  path_route_set_name = var.listener_path_route_set_name
  routing_policy_name = var.listener_routing_policy_name
  rule_set_names      = var.listener_rule_set_names

  dynamic "connection_configuration" {
    for_each = var.listener_connection_configuration_idle_timeout_in_seconds != null ? [1] : []
    content {
      idle_timeout_in_seconds            = var.listener_connection_configuration_idle_timeout_in_seconds
      backend_tcp_proxy_protocol_options = var.listener_connection_configuration_backend_tcp_proxy_protocol_options
      backend_tcp_proxy_protocol_version = var.listener_connection_configuration_backend_tcp_proxy_protocol_version
    }
  }

  dynamic "ssl_configuration" {
    for_each = var.listener_ssl_configuration_certificate_name != null ? [1] : []
    content {
      certificate_name                  = var.listener_ssl_configuration_certificate_name
      has_session_resumption            = var.listener_ssl_configuration_has_session_resumption
      certificate_ids                   = var.listener_ssl_configuration_certificate_ids
      cipher_suite_name                 = var.listener_ssl_configuration_cipher_suite_name
      protocols                         = var.listener_ssl_configuration_protocols
      server_order_preference           = var.listener_ssl_configuration_server_order_preference
      trusted_certificate_authority_ids = var.listener_ssl_configuration_trusted_certificate_authority_ids
      verify_depth                      = var.listener_ssl_configuration_verify_depth
      verify_peer_certificate           = var.listener_ssl_configuration_verify_peer_certificate
    }
  }

lifecycle {
    ignore_changes = [
      defined_tags["IT.create_date"]
    ]
  }
}

