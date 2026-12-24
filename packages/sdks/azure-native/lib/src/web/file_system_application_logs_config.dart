// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_level.dart';

/// Application logs to file system configuration.
class FileSystemApplicationLogsConfig {
  /// Log level.
  final pulumi.Input<LogLevel?>? level;

  /// Creates a new [FileSystemApplicationLogsConfig].
  /// [level] Log level.
  new({pulumi.Input<LogLevel?>? level})
    : level = level ?? pulumi.Input.fromValue(LogLevel.fromValue('Off'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'level': ?pulumi.Input.mapOptionalInputValue<LogLevel, String>(
        level,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeEnumOptionalInput(map['level'], LogLevel.fromValue),
    );
  }
}
