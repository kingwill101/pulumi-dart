// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGroupArmRoleReceiver({
  /// Specifies the name of the Action Group.
  required final pulumi.Input<String> name,

  /// The arm role id.
  required final pulumi.Input<String> roleId,

  /// Indicates whether to use common alert schema.
  required final pulumi.Input<bool> useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'roleId': roleId,
      'useCommonAlertSchema': useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
