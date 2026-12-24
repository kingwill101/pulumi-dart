// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_iam_binding_condition.dart';

/// {@template pulumi_securesourcemanager_instance_iam_binding_instance_iam_binding_args_doc}
/// The set of arguments for InstanceIamBinding.
/// {@endtemplate}
/// {@macro pulumi_securesourcemanager_instance_iam_binding_instance_iam_binding_args_doc}
class const InstanceIamBindingArgs({
  final pulumi.Input<InstanceIamBindingCondition?>? condition,
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<List<String>> members,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceIamBindingCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'instanceId': instanceId,
      'location': ?location,
      'members': members,
      'project': ?project,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        InstanceIamBindingCondition.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
