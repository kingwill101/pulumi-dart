// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logger_setting_response.dart';

/// Capabilities on the java logging scenario.
class const RuntimeResponseLogging({
  /// Settings of the logger for the java app.
  final pulumi.Input<List<LoggerSettingResponse>?>? loggerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggerSettingResponse>,
            List<Map<String, dynamic>>
          >(
            loggerSettings,
            (value) =>
                pulumi.Input.encodeList<
                  LoggerSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggerSettings: pulumi.decodeOptionalInput(
        map['loggerSettings'],
        (value) =>
            pulumi.decodeObjectList(value, LoggerSettingResponse.fromMap),
      ),
    );
  }
}
