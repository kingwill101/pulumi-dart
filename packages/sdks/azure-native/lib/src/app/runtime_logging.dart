// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logger_setting.dart';

/// Capabilities on the java logging scenario.
class const RuntimeLogging({
  /// Settings of the logger for the java app.
  final pulumi.Input<List<LoggerSetting>?>? loggerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggerSetting>,
            List<Map<String, dynamic>>
          >(
            loggerSettings,
            (value) =>
                pulumi.Input.encodeList<LoggerSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggerSettings: pulumi.decodeOptionalInput(
        map['loggerSettings'],
        (value) => pulumi.decodeObjectList(value, LoggerSetting.fromMap),
      ),
    );
  }
}
