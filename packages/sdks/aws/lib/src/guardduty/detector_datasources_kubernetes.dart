// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'detector_datasources_kubernetes_audit_logs.dart';

class const DetectorDatasourcesKubernetes({
  /// Configures Kubernetes audit logs as a data source for [Kubernetes protection](https://docs.aws.amazon.com/guardduty/latest/ug/kubernetes-protection.html). See `auditLogs` below for more details.
  required final pulumi.Input<DetectorDatasourcesKubernetesAuditLogs> auditLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogs':
          pulumi.Input.mapInputValue<
            DetectorDatasourcesKubernetesAuditLogs,
            Map<String, dynamic>
          >(auditLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogs: pulumi.decodeObjectInput(
        map['auditLogs'],
        DetectorDatasourcesKubernetesAuditLogs.fromMap,
      ),
    );
  }
}
