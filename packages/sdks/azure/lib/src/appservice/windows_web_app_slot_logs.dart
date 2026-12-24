// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_logs_application_logs.dart';
import 'windows_web_app_slot_logs_http_logs.dart';

class const WindowsWebAppSlotLogs({
  /// A `applicationLogs` block as defined above.
  final pulumi.Input<WindowsWebAppSlotLogsApplicationLogs?>? applicationLogs,

  /// Should detailed error messages be enabled.
  final pulumi.Input<bool?>? detailedErrorMessages,

  /// Should failed request tracing be enabled.
  final pulumi.Input<bool?>? failedRequestTracing,

  /// An `httpLogs` block as defined above.
  final pulumi.Input<WindowsWebAppSlotLogsHttpLogs?>? httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotLogsApplicationLogs,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessages': ?detailedErrorMessages,
      'failedRequestTracing': ?failedRequestTracing,
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotLogsHttpLogs,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        WindowsWebAppSlotLogsApplicationLogs.fromMap,
      ),
      detailedErrorMessages: pulumi.decodeOptionalInput(
        map['detailedErrorMessages'],
        pulumi.decodeBool,
      ),
      failedRequestTracing: pulumi.decodeOptionalInput(
        map['failedRequestTracing'],
        pulumi.decodeBool,
      ),
      httpLogs: pulumi.decodeOptionalObjectInput(
        map['httpLogs'],
        WindowsWebAppSlotLogsHttpLogs.fromMap,
      ),
    );
  }
}
