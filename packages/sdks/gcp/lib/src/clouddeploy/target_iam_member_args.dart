// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_iam_member_condition.dart';

/// {@template pulumi_clouddeploy_target_iam_member_target_iam_member_args_doc}
/// The set of arguments for TargetIamMember.
/// {@endtemplate}
/// {@macro pulumi_clouddeploy_target_iam_member_target_iam_member_args_doc}
class const TargetIamMemberArgs({
  final pulumi.Input<TargetIamMemberCondition?>? condition,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> member,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            TargetIamMemberCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'location': ?location,
      'member': member,
      'name': ?name,
      'project': ?project,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        TargetIamMemberCondition.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
