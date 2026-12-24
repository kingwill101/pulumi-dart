// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_workload_identity_pool_provider_get_workload_identity_pool_provider_args_doc}
/// Arguments for getWorkloadIdentityPoolProvider.
/// {@endtemplate}
/// {@macro pulumi_iam_get_workload_identity_pool_provider_get_workload_identity_pool_provider_args_doc}
class const GetWorkloadIdentityPoolProviderArgs({
  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The id of the pool which is the
  /// final component of the pool resource name.
  required final pulumi.Input<String> workloadIdentityPoolId,

  /// The id of the provider which is the
  /// final component of the resource name.
  ///
  /// - - -
  required final pulumi.Input<String> workloadIdentityPoolProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'workloadIdentityPoolId': workloadIdentityPoolId,
      'workloadIdentityPoolProviderId': workloadIdentityPoolProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workloadIdentityPoolId: pulumi.decodeInput(
        map['workloadIdentityPoolId'],
        pulumi.decodeString,
      ),
      workloadIdentityPoolProviderId: pulumi.decodeInput(
        map['workloadIdentityPoolProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
