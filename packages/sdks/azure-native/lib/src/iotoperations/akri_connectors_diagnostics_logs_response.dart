// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsDiagnostic Log properties.
class AkriConnectorsDiagnosticsLogsResponse {
  /// The log level. Examples - 'debug', 'info', 'warn', 'error', 'trace'.
  final pulumi.Input<String?>? level;

  /// Creates a new [AkriConnectorsDiagnosticsLogsResponse].
  /// [level] The log level. Examples - 'debug', 'info', 'warn', 'error', 'trace'.
  new({pulumi.Input<String?>? level})
    : level = level ?? pulumi.Input.fromValue('info');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
    );
  }
}
