output "resource_actions_id" {
  description = "Map of id values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.id }
}
output "resource_actions_action" {
  description = "Map of action values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.action }
}
output "resource_actions_body" {
  description = "Map of body values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.body }
}
output "resource_actions_exist" {
  description = "Map of exist values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.exist }
}
output "resource_actions_headers" {
  description = "Map of headers values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.headers }
}
output "resource_actions_ignore_not_found" {
  description = "Map of ignore_not_found values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.ignore_not_found }
}
output "resource_actions_locks" {
  description = "Map of locks values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.locks }
}
output "resource_actions_method" {
  description = "Map of method values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.method }
}
output "resource_actions_output" {
  description = "Map of output values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.output }
}
output "resource_actions_query_parameters" {
  description = "Map of query_parameters values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.query_parameters }
}
output "resource_actions_resource_id" {
  description = "Map of resource_id values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.resource_id }
}
output "resource_actions_response_export_values" {
  description = "Map of response_export_values values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.response_export_values }
}
output "resource_actions_retry" {
  description = "Map of retry values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.retry }
}
output "resource_actions_sensitive_body_version" {
  description = "Map of sensitive_body_version values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.sensitive_body_version }
}
output "resource_actions_sensitive_output" {
  description = "Map of sensitive_output values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.sensitive_output }
  sensitive   = true
}
output "resource_actions_sensitive_response_export_values" {
  description = "Map of sensitive_response_export_values values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.sensitive_response_export_values }
}
output "resource_actions_type" {
  description = "Map of type values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.type }
}
output "resource_actions_when" {
  description = "Map of when values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in azapi_resource_action.resource_actions : k => v.when }
}

