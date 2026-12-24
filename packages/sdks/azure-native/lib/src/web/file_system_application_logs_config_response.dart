// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application logs to file system configuration.
class FileSystemApplicationLogsConfigResponse {
  /// Log level.
  final pulumi.Input<String?>? level;

  /// Creates a new [FileSystemApplicationLogsConfigResponse].
  /// [level] Log level.
  new({pulumi.Input<String?>? level})
    : level = level ?? pulumi.Input.fromValue('Off');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
    );
  }
}
