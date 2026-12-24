// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigtableadmin_v2_get_instance_iam_policy_args_doc}
/// Arguments for getInstanceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_bigtableadmin_v2_get_instance_iam_policy_args_doc}
class const GetInstanceIamPolicyArgs({
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceId': instanceId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
