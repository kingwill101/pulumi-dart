// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfnkubernetes_audit_logs_configuration_response.dart';

/// Definition of CFNKubernetesConfiguration
class const CFNKubernetesConfigurationResponse({
  /// Property auditLogs
  final pulumi.Input<CFNKubernetesAuditLogsConfigurationResponse?>? auditLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogs':
          ?pulumi.Input.mapOptionalInputValue<
            CFNKubernetesAuditLogsConfigurationResponse,
            Map<String, dynamic>
          >(auditLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogs: pulumi.decodeOptionalObjectInput(
        map['auditLogs'],
        CFNKubernetesAuditLogsConfigurationResponse.fromMap,
      ),
    );
  }
}
