// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The role management policy rule target.
class const RoleManagementPolicyRuleTargetResponse({
  /// The caller of the setting.
  final pulumi.Input<String?>? caller,

  /// The list of enforced settings.
  final pulumi.Input<List<String>?>? enforcedSettings,

  /// The list of inheritable settings.
  final pulumi.Input<List<String>?>? inheritableSettings,

  /// The assignment level to which rule is applied.
  final pulumi.Input<String?>? level,

  /// The type of operation.
  final pulumi.Input<List<String>?>? operations,

  /// The list of target objects.
  final pulumi.Input<List<String>?>? targetObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caller': ?caller,
      'enforcedSettings': ?enforcedSettings,
      'inheritableSettings': ?inheritableSettings,
      'level': ?level,
      'operations': ?operations,
      'targetObjects': ?targetObjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caller: pulumi.decodeOptionalInput(map['caller'], pulumi.decodeString),
      enforcedSettings: pulumi.decodeOptionalInput(
        map['enforcedSettings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inheritableSettings: pulumi.decodeOptionalInput(
        map['inheritableSettings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetObjects: pulumi.decodeOptionalInput(
        map['targetObjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
