// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An arm role receiver.
class ArmRoleReceiverResponse {
  /// The name of the arm role receiver. Names must be unique across all receivers within an action group.
  final pulumi.Input<String> name;

  /// The arm role id.
  final pulumi.Input<String> roleId;

  /// Indicates whether to use common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema;

  /// Creates a new [ArmRoleReceiverResponse].
  /// [name] The name of the arm role receiver. Names must be unique across all receivers within an action group.
  /// [roleId] The arm role id.
  /// [useCommonAlertSchema] Indicates whether to use common alert schema.
  new({
    required this.name,
    required this.roleId,
    pulumi.Input<bool?>? useCommonAlertSchema,
  }) : useCommonAlertSchema =
           useCommonAlertSchema ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'roleId': roleId,
      'useCommonAlertSchema': ?useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
