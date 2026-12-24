// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_iampolicy_audit_config_audit_log_config.dart';

class const GetIAMPolicyAuditConfig({
  /// A nested block that defines the operations you'd like to log.
  required final pulumi.Input<List<GetIAMPolicyAuditConfigAuditLogConfig>>
  auditLogConfigs,

  /// Defines a service that will be enabled for audit logging. For example, `storage.googleapis.com`, `cloudsql.googleapis.com`. `allServices` is a special value that covers all services.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogConfigs':
          pulumi.Input.mapInputValue<
            List<GetIAMPolicyAuditConfigAuditLogConfig>,
            List<Map<String, dynamic>>
          >(
            auditLogConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetIAMPolicyAuditConfigAuditLogConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogConfigs: pulumi.decodeInput(
        map['auditLogConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIAMPolicyAuditConfigAuditLogConfig.fromMap,
        ),
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
