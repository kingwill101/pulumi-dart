// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedHardwareSecurityModuleRoleDefinitionPermission({
  /// A list of action permission granted.
  required final pulumi.Input<List<String>> actions,

  /// A list of data action permission granted.
  required final pulumi.Input<List<String>> dataActions,

  /// A list of action permission excluded (but not denied).
  required final pulumi.Input<List<String>> notActions,

  /// A list of data action permission granted.
  required final pulumi.Input<List<String>> notDataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'dataActions': dataActions,
      'notActions': notActions,
      'notDataActions': notDataActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataActions: pulumi.decodeInput(
        map['dataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notActions: pulumi.decodeInput(
        map['notActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notDataActions: pulumi.decodeInput(
        map['notDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
