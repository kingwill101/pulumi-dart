// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the use of Kubernetes Service Accounts in GCP IAM policies.
class const WorkloadIdentityConfigResponseContainerV1beta1({
  /// IAM Identity Namespace to attach all Kubernetes Service Accounts to.
  required final pulumi.Input<String> identityNamespace,

  /// identity provider is the third party identity provider.
  required final pulumi.Input<String> identityProvider,

  /// The workload pool to attach all Kubernetes service accounts to.
  required final pulumi.Input<String> workloadPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityNamespace': identityNamespace,
      'identityProvider': identityProvider,
      'workloadPool': workloadPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityNamespace: pulumi.decodeInput(
        map['identityNamespace'],
        pulumi.decodeString,
      ),
      identityProvider: pulumi.decodeInput(
        map['identityProvider'],
        pulumi.decodeString,
      ),
      workloadPool: pulumi.decodeInput(
        map['workloadPool'],
        pulumi.decodeString,
      ),
    );
  }
}
