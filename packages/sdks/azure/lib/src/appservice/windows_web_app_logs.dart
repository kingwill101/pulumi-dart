// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_logs_application_logs.dart';
import 'windows_web_app_logs_http_logs.dart';

class const WindowsWebAppLogs({
  /// A `applicationLogs` block as defined above.
  final pulumi.Input<WindowsWebAppLogsApplicationLogs?>? applicationLogs,

  /// Should detailed error messages be enabled.
  final pulumi.Input<bool?>? detailedErrorMessages,

  /// Should tracing be enabled for failed requests.
  final pulumi.Input<bool?>? failedRequestTracing,

  /// A `httpLogs` block as defined above.
  final pulumi.Input<WindowsWebAppLogsHttpLogs?>? httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppLogsApplicationLogs,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessages': ?detailedErrorMessages,
      'failedRequestTracing': ?failedRequestTracing,
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppLogsHttpLogs,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        WindowsWebAppLogsApplicationLogs.fromMap,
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
        WindowsWebAppLogsHttpLogs.fromMap,
      ),
    );
  }
}
