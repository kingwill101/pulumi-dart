// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_clouddeploy_custom_target_type_iam_policy_custom_target_type_iam_policy_args_doc}
/// The set of arguments for CustomTargetTypeIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_clouddeploy_custom_target_type_iam_policy_custom_target_type_iam_policy_args_doc}
class const CustomTargetTypeIamPolicyArgs({
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> policyData,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'policyData': policyData,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyData: pulumi.decodeInput(map['policyData'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
