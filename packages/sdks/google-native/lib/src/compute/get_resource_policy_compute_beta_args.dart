// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_resource_policy_compute_beta_args_doc}
/// Arguments for getResourcePolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_resource_policy_compute_beta_args_doc}
class const GetResourcePolicyComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
  required final pulumi.Input<String> resourcePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'region': region,
      'resourcePolicy': resourcePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourcePolicy: pulumi.decodeInput(
        map['resourcePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
