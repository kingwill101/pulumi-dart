// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Logger settings for java workloads.
class const LoggerSetting({
  /// The specified logger's log level.
  required final pulumi.Input<dynamic> level,

  /// Logger name.
  required final pulumi.Input<String> logger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': level, 'logger': logger};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeInput(map['level'], (value) => value),
      logger: pulumi.decodeInput(map['logger'], pulumi.decodeString),
    );
  }
}
