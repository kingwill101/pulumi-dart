// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkloadConfig defines the flags to enable or disable the workload configurations for the cluster.
class const WorkloadConfigResponse({
  /// Sets which mode of auditing should be used for the cluster's workloads.
  required final pulumi.Input<String> auditMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'auditMode': auditMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditMode: pulumi.decodeInput(map['auditMode'], pulumi.decodeString),
    );
  }
}
