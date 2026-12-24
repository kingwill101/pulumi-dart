// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audit_log_config_response_compute_beta.dart';

/// Specifies the audit configuration for a service. The configuration determines which permission types are logged, and what identities, if any, are exempted from logging. An AuditConfig must have one or more AuditLogConfigs. If there are AuditConfigs for both `allServices` and a specific service, the union of the two AuditConfigs is used for that service: the log_types specified in each AuditConfig are enabled, and the exempted_members in each AuditLogConfig are exempted. Example Policy with multiple AuditConfigs: { "audit_configs": [ { "service": "allServices", "audit_log_configs": [ { "log_type": "DATA_READ", "exempted_members": [ "user:jose@example.com" ] }, { "log_type": "DATA_WRITE" }, { "log_type": "ADMIN_READ" } ] }, { "service": "sampleservice.googleapis.com", "audit_log_configs": [ { "log_type": "DATA_READ" }, { "log_type": "DATA_WRITE", "exempted_members": [ "user:aliya@example.com" ] } ] } ] } For sampleservice, this policy enables DATA_READ, DATA_WRITE and ADMIN_READ logging. It also exempts jose@example.com from DATA_READ logging, and aliya@example.com from DATA_WRITE logging.
class const AuditConfigResponseComputeBeta({
  /// The configuration for logging of each type of permission.
  required final pulumi.Input<List<AuditLogConfigResponseComputeBeta>>
  auditLogConfigs,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<List<String>> exemptedMembers,

  /// Specifies a service that will be enabled for audit logging. For example, `storage.googleapis.com`, `cloudsql.googleapis.com`. `allServices` is a special value that covers all services.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogConfigs':
          pulumi.Input.mapInputValue<
            List<AuditLogConfigResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            auditLogConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AuditLogConfigResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exemptedMembers': exemptedMembers,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogConfigs: pulumi.decodeInput(
        map['auditLogConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AuditLogConfigResponseComputeBeta.fromMap,
        ),
      ),
      exemptedMembers: pulumi.decodeInput(
        map['exemptedMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
