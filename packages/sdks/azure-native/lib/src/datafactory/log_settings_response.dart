// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_activity_log_settings_response.dart';
import 'log_location_settings_response.dart';

/// Log settings.
class const LogSettingsResponse({
  /// Specifies settings for copy activity log.
  final pulumi.Input<CopyActivityLogSettingsResponse?>? copyActivityLogSettings,

  /// Specifies whether to enable copy activity log. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableCopyActivityLog,

  /// Log location settings customer needs to provide when enabling log.
  required final pulumi.Input<LogLocationSettingsResponse> logLocationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyActivityLogSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CopyActivityLogSettingsResponse,
            Map<String, dynamic>
          >(copyActivityLogSettings, (value) => value.toMap()),
      'enableCopyActivityLog': ?enableCopyActivityLog,
      'logLocationSettings':
          pulumi.Input.mapInputValue<
            LogLocationSettingsResponse,
            Map<String, dynamic>
          >(logLocationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyActivityLogSettings: pulumi.decodeOptionalObjectInput(
        map['copyActivityLogSettings'],
        CopyActivityLogSettingsResponse.fromMap,
      ),
      enableCopyActivityLog: pulumi.decodeOptionalInput(
        map['enableCopyActivityLog'],
        (value) => value,
      ),
      logLocationSettings: pulumi.decodeObjectInput(
        map['logLocationSettings'],
        LogLocationSettingsResponse.fromMap,
      ),
    );
  }
}
