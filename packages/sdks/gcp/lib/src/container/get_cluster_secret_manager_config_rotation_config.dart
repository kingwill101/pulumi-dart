// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterSecretManagerConfigRotationConfig({
  /// Enable the Secret manager auto rotation.
  required final pulumi.Input<bool> enabled,

  /// The interval between two consecutive rotations. Default rotation interval is 2 minutes
  required final pulumi.Input<String> rotationInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rotationInterval': rotationInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rotationInterval: pulumi.decodeInput(
        map['rotationInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
