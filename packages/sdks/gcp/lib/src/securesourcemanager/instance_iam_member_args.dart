// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_iam_member_condition.dart';

/// {@template pulumi_securesourcemanager_instance_iam_member_instance_iam_member_args_doc}
/// The set of arguments for InstanceIamMember.
/// {@endtemplate}
/// {@macro pulumi_securesourcemanager_instance_iam_member_instance_iam_member_args_doc}
class const InstanceIamMemberArgs({
  final pulumi.Input<InstanceIamMemberCondition?>? condition,
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> member,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceIamMemberCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'instanceId': instanceId,
      'location': ?location,
      'member': member,
      'project': ?project,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        InstanceIamMemberCondition.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
