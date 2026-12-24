// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_activity_log_settings.dart';
import 'log_location_settings.dart';

/// Log settings.
class const LogSettings({
  /// Specifies settings for copy activity log.
  final pulumi.Input<CopyActivityLogSettings?>? copyActivityLogSettings,

  /// Specifies whether to enable copy activity log. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableCopyActivityLog,

  /// Log location settings customer needs to provide when enabling log.
  required final pulumi.Input<LogLocationSettings> logLocationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyActivityLogSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CopyActivityLogSettings,
            Map<String, dynamic>
          >(copyActivityLogSettings, (value) => value.toMap()),
      'enableCopyActivityLog': ?enableCopyActivityLog,
      'logLocationSettings':
          pulumi.Input.mapInputValue<LogLocationSettings, Map<String, dynamic>>(
            logLocationSettings,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyActivityLogSettings: pulumi.decodeOptionalObjectInput(
        map['copyActivityLogSettings'],
        CopyActivityLogSettings.fromMap,
      ),
      enableCopyActivityLog: pulumi.decodeOptionalInput(
        map['enableCopyActivityLog'],
        (value) => value,
      ),
      logLocationSettings: pulumi.decodeObjectInput(
        map['logLocationSettings'],
        LogLocationSettings.fromMap,
      ),
    );
  }
}
