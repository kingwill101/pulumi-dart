// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_location_settings_response.dart';

/// Log settings of script activity.
class const ScriptActivityTypePropertiesLogSettingsResponse({
  /// The destination of logs. Type: string.
  required final pulumi.Input<String> logDestination,

  /// Log location settings customer needs to provide when enabling log.
  final pulumi.Input<LogLocationSettingsResponse?>? logLocationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestination': logDestination,
      'logLocationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogLocationSettingsResponse,
            Map<String, dynamic>
          >(logLocationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDestination: pulumi.decodeInput(
        map['logDestination'],
        pulumi.decodeString,
      ),
      logLocationSettings: pulumi.decodeOptionalObjectInput(
        map['logLocationSettings'],
        LogLocationSettingsResponse.fromMap,
      ),
    );
  }
}
