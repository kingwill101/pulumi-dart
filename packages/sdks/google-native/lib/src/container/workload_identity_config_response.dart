// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the use of Kubernetes Service Accounts in GCP IAM policies.
class const WorkloadIdentityConfigResponse({
  /// The workload pool to attach all Kubernetes service accounts to.
  required final pulumi.Input<String> workloadPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workloadPool': workloadPool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadPool: pulumi.decodeInput(
        map['workloadPool'],
        pulumi.decodeString,
      ),
    );
  }
}
