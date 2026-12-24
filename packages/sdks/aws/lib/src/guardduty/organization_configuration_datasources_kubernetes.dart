// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_datasources_kubernetes_audit_logs.dart';

class const OrganizationConfigurationDatasourcesKubernetes({
  /// Enable Kubernetes Audit Logs Monitoring automatically for new member accounts. [Kubernetes protection](https://docs.aws.amazon.com/guardduty/latest/ug/kubernetes-protection.html). See `auditLogs` below for more details.
  required final pulumi.Input<
    OrganizationConfigurationDatasourcesKubernetesAuditLogs
  >
  auditLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogs':
          pulumi.Input.mapInputValue<
            OrganizationConfigurationDatasourcesKubernetesAuditLogs,
            Map<String, dynamic>
          >(auditLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogs: pulumi.decodeObjectInput(
        map['auditLogs'],
        OrganizationConfigurationDatasourcesKubernetesAuditLogs.fromMap,
      ),
    );
  }
}
