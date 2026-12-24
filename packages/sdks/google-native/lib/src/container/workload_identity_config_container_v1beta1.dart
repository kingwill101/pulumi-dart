// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the use of Kubernetes Service Accounts in GCP IAM policies.
class const WorkloadIdentityConfigContainerV1beta1({
  /// IAM Identity Namespace to attach all Kubernetes Service Accounts to.
  final pulumi.Input<String?>? identityNamespace,

  /// identity provider is the third party identity provider.
  final pulumi.Input<String?>? identityProvider,

  /// The workload pool to attach all Kubernetes service accounts to.
  final pulumi.Input<String?>? workloadPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityNamespace': ?identityNamespace,
      'identityProvider': ?identityProvider,
      'workloadPool': ?workloadPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityNamespace: pulumi.decodeOptionalInput(
        map['identityNamespace'],
        pulumi.decodeString,
      ),
      identityProvider: pulumi.decodeOptionalInput(
        map['identityProvider'],
        pulumi.decodeString,
      ),
      workloadPool: pulumi.decodeOptionalInput(
        map['workloadPool'],
        pulumi.decodeString,
      ),
    );
  }
}
