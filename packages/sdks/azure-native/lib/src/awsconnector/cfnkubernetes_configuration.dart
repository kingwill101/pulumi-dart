// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfnkubernetes_audit_logs_configuration.dart';

/// Definition of CFNKubernetesConfiguration
class const CFNKubernetesConfiguration({
  /// Property auditLogs
  final pulumi.Input<CFNKubernetesAuditLogsConfiguration?>? auditLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogs':
          ?pulumi.Input.mapOptionalInputValue<
            CFNKubernetesAuditLogsConfiguration,
            Map<String, dynamic>
          >(auditLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogs: pulumi.decodeOptionalObjectInput(
        map['auditLogs'],
        CFNKubernetesAuditLogsConfiguration.fromMap,
      ),
    );
  }
}
