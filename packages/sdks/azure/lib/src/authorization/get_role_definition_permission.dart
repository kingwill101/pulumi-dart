// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoleDefinitionPermission({
  /// A list of actions supported by this role.
  required final pulumi.Input<List<String>> actions,

  /// The conditions on this role definition, which limits the resources it can be assigned to.
  required final pulumi.Input<String> condition,

  /// The version of the condition.
  required final pulumi.Input<String> conditionVersion,

  /// A list of data actions allowed by this role.
  final pulumi.Input<List<String>?>? dataActions,

  /// A list of actions which are denied by this role.
  required final pulumi.Input<List<String>> notActions,

  /// A list of data actions which are denied by this role.
  final pulumi.Input<List<String>?>? notDataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'condition': condition,
      'conditionVersion': conditionVersion,
      'dataActions': ?dataActions,
      'notActions': notActions,
      'notDataActions': ?notDataActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      conditionVersion: pulumi.decodeInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      dataActions: pulumi.decodeOptionalInput(
        map['dataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notActions: pulumi.decodeInput(
        map['notActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notDataActions: pulumi.decodeOptionalInput(
        map['notDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
