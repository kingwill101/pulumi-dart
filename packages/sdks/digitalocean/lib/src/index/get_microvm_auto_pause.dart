// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmAutoPause({
  /// Whether auto-pause is enabled.
  required final pulumi.Input<bool> enabled,

  /// How long the MicroVM must be idle before it pauses.
  required final pulumi.Input<String> idleTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'idleTimeout': idleTimeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      idleTimeout: pulumi.decodeInput(map['idleTimeout'], pulumi.decodeString),
    );
  }
}
