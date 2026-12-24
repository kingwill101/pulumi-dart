// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_binaryauthorization_v1_get_policy_args_doc}
/// Arguments for getPolicy.
/// {@endtemplate}
/// {@macro pulumi_binaryauthorization_v1_get_policy_args_doc}
class const GetPolicyArgs({
  required final pulumi.Input<String> platformId,
  required final pulumi.Input<String> policyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'platformId': platformId,
      'policyId': policyId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      platformId: pulumi.decodeInput(map['platformId'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
