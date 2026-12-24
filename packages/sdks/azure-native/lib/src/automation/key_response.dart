// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Automation key which is used to register a DSC Node
class const KeyResponse({
  /// Automation key name.
  required final pulumi.Input<String> keyName,

  /// Automation key permissions.
  required final pulumi.Input<String> permissions,

  /// Value of the Automation Key used for registration.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'permissions': permissions,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
