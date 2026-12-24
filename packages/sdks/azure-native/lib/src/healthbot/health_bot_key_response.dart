// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An entry of HealthBotKeysResponse
class const HealthBotKeyResponse({
  /// The name of the key.
  final pulumi.Input<String?>? keyName,

  /// The value of the key.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyName': ?keyName, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
