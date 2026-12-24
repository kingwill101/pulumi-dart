// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionLogConfig({
  /// Enabled represents whether logging is enabled or not for a connection.
  required final pulumi.Input<bool> enabled,

  /// Log configuration level.
  /// Possible values are: `LOG_LEVEL_UNSPECIFIED`, `ERROR`, `INFO`, `DEBUG`.
  final pulumi.Input<String?>? level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
    );
  }
}
