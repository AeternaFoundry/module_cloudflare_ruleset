variable "rulesets" {
  description = <<EOT
Map of rulesets, attributes below
Required:
    - kind
    - name
    - phase
Optional:
    - account_id
    - description
    - rules
    - zone_id
EOT

  type = map(object({
    kind        = string
    name        = string
    phase       = string
    account_id  = optional(string)
    description = optional(string)
    rules = optional(list(object({
      action = string
      action_parameters = optional(object({
        additional_cacheable_ports = optional(list(number))
        algorithms = optional(list(object({
          name = optional(string)
        })))
        asset_name               = optional(string)
        automatic_https_rewrites = optional(bool)
        autominify = optional(object({
          css  = optional(bool)
          html = optional(bool)
          js   = optional(bool)
        }))
        bic = optional(bool)
        browser_ttl = optional(object({
          default = optional(number)
          mode    = string
        }))
        cache = optional(bool)
        cache_key = optional(object({
          cache_by_device_type  = optional(bool)
          cache_deception_armor = optional(bool)
          custom_key = optional(object({
            cookie = optional(object({
              check_presence = optional(list(string))
              include        = optional(list(string))
            }))
            header = optional(object({
              check_presence = optional(list(string))
              contains       = optional(map(any))
              exclude_origin = optional(bool)
              include        = optional(list(string))
            }))
            host = optional(object({
              resolved = optional(bool)
            }))
            query_string = optional(object({
              exclude = optional(object({
                all  = optional(bool)
                list = optional(list(string))
              }))
              include = optional(object({
                all  = optional(bool)
                list = optional(list(string))
              }))
            }))
            user = optional(object({
              device_type = optional(bool)
              geo         = optional(bool)
              lang        = optional(bool)
            }))
          }))
          ignore_query_strings_order = optional(bool)
        }))
        cache_reserve = optional(object({
          eligible          = bool
          minimum_file_size = optional(number)
        }))
        content           = optional(string)
        content_converter = optional(bool)
        content_type      = optional(string)
        cookie_fields = optional(list(object({
          name = string
        })))
        disable_apps  = optional(bool)
        disable_rum   = optional(bool)
        disable_zaraz = optional(bool)
        edge_ttl = optional(object({
          default = optional(number)
          mode    = string
          status_code_ttl = optional(list(object({
            status_code = optional(number)
            status_code_range = optional(object({
              from = optional(number)
              to   = optional(number)
            }))
            value = number
          })))
        }))
        email_obfuscation = optional(bool)
        expression        = optional(string)
        fonts             = optional(bool)
        from_list = optional(object({
          key  = string
          name = string
        }))
        from_value = optional(object({
          preserve_query_string = optional(bool)
          status_code           = optional(number)
          target_url = object({
            expression = optional(string)
            value      = optional(string)
          })
        }))
        headers = optional(map(object({
          expression = optional(string)
          operation  = string
          value      = optional(string)
        })))
        host_header        = optional(string)
        hotlink_protection = optional(bool)
        id                 = optional(string)
        immutable = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        increment = optional(number)
        matched_data = optional(object({
          public_key = string
        }))
        max_age = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
          value           = optional(number)
        }))
        mirage = optional(bool)
        must_revalidate = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        must_understand = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        no_cache = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
          qualifiers      = optional(list(string))
        }))
        no_store = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        no_transform = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        operation                = optional(string)
        opportunistic_encryption = optional(bool)
        origin = optional(object({
          host = optional(string)
          port = optional(number)
        }))
        origin_cache_control       = optional(bool)
        origin_error_page_passthru = optional(bool)
        origin_range_requests = optional(object({
          mode = string
        }))
        overrides = optional(object({
          action = optional(string)
          categories = optional(list(object({
            action            = optional(string)
            category          = string
            enabled           = optional(bool)
            sensitivity_level = optional(string)
          })))
          enabled = optional(bool)
          rules = optional(list(object({
            action            = optional(string)
            enabled           = optional(bool)
            id                = string
            score_threshold   = optional(number)
            sensitivity_level = optional(string)
          })))
          sensitivity_level = optional(string)
        }))
        phases = optional(list(string))
        polish = optional(string)
        private = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
          qualifiers      = optional(list(string))
        }))
        products = optional(list(string))
        proxy_revalidate = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        public = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
        }))
        raw_response_fields = optional(list(object({
          name                = string
          preserve_duplicates = optional(bool)
        })))
        read_timeout              = optional(number)
        redirects_for_ai_training = optional(bool)
        request_body_buffering    = optional(string)
        request_fields = optional(list(object({
          name = string
        })))
        respect_strong_etags = optional(bool)
        response = optional(object({
          content      = string
          content_type = string
          status_code  = number
        }))
        response_body_buffering = optional(string)
        response_fields = optional(list(object({
          name                = string
          preserve_duplicates = optional(bool)
        })))
        rocket_loader = optional(bool)
        rules         = optional(map(any))
        ruleset       = optional(string)
        rulesets      = optional(list(string))
        s_maxage = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
          value           = optional(number)
        }))
        security_level = optional(string)
        serve_stale = optional(object({
          disable_stale_while_updating = optional(bool)
        }))
        server_side_excludes = optional(bool)
        sni = optional(object({
          value = string
        }))
        ssl = optional(string)
        stale_if_error = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
          value           = optional(number)
        }))
        stale_while_revalidate = optional(object({
          cloudflare_only = optional(bool)
          operation       = string
          value           = optional(number)
        }))
        status_code         = optional(number)
        strip_etags         = optional(bool)
        strip_last_modified = optional(bool)
        strip_set_cookie    = optional(bool)
        sxg                 = optional(bool)
        transformed_request_fields = optional(list(object({
          name = string
        })))
        uri = optional(object({
          path = optional(object({
            expression = optional(string)
            value      = optional(string)
          }))
          query = optional(object({
            expression = optional(string)
            value      = optional(string)
          }))
        }))
        values = optional(list(string))
        vary = optional(object({
          default = object({
            action = string
          })
          headers = optional(map(object({
            action      = string
            languages   = optional(list(string))
            media_types = optional(list(string))
          })))
        }))
      }))
      description = optional(string)
      enabled     = optional(bool)
      exposed_credential_check = optional(object({
        password_expression = string
        username_expression = string
      }))
      expression = string
      logging = optional(object({
        enabled = optional(bool)
      }))
      ratelimit = optional(object({
        characteristics            = list(string)
        counting_expression        = optional(string)
        mitigation_timeout         = optional(number)
        period                     = number
        requests_per_period        = optional(number)
        requests_to_origin         = optional(bool)
        score_per_period           = optional(number)
        score_response_header_name = optional(string)
      }))
      ref = optional(string)
    })))
    zone_id = optional(string)
  }))
}

