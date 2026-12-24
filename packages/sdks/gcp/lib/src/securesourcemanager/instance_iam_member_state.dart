// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_iam_member_condition.dart';

/// Input properties used for looking up and filtering InstanceIamMember resources.
class const InstanceIamMemberState({
  final pulumi.Input<InstanceIamMemberCondition?>? condition,
  final pulumi.Input<String?>? etag,
  final pulumi.Input<String?>? instanceId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? member,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceIamMemberCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'etag': ?etag,
      'instanceId': ?instanceId,
      'location': ?location,
      'member': ?member,
      'project': ?project,
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        InstanceIamMemberCondition.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      member: pulumi.decodeOptionalInput(map['member'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
